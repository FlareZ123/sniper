#!/usr/bin/env python3
"""Closed threshold formula; independent compressed head test and finite search."""
from collections import Counter
from functools import lru_cache
from itertools import product
import random
from two_level_check_agent66 import partitions, universal_general


def data(R,r,a):
    w=2*r+1;D=R+1-w
    assert a>=2 and 1<=r and w<=R
    result=[]
    for t in range(1,(R+w-1)//w+1):
        u=R-(t-1)*w
        Q,rem=divmod((a-1)*u-1,D)
        K=2+Q;E=t*K-1;S=w-1+rem
        U=min(w-1,u-1)
        x=y=M=None
        if U>=r:
            x=r if K-1<=a else w-1-U
            y=w-1-x
            M=(K-1)*x+a*y
        result.append((t,u,K,E,S,U,M,x,y))
    return result


def threshold(R,r,a):
    if a==1: return 0
    rows=data(R,r,a);E=max(x[3] for x in rows)
    return E+int(any(row[3]==E and row[6] is not None and row[6]<=row[4] for row in rows))


def covers_counts(arms,R,r,a,b):
    """Use a counter length -> count and exact largest-cost deletion."""
    arms=Counter({k:v for k,v in arms.items() if v})
    w=2*r+1
    for h,A,B in [(R,a-1,b),(r,a,b-1)]:
        if min(A,B)<0:continue
        for L0,z in [(0,0)]+[(L,z) for L in arms for z in range(1,min(h,L)+1)]:
            c=Counter()
            for L,n in arms.items():
                c[(max(0,L-h+z)+w-1)//w]+=n
            if z:
                c[(max(0,L0-h+z)+w-1)//w]-=1
                c[(max(0,L0-h-z)+w-1)//w]+=1
            free=A;demand=0
            for k,n in sorted(c.items(),reverse=True):
                q=min(free,n);free-=q;demand+=(n-q)*k
            if demand<=B:return True
    return False


def lower_witness(R,r,a):
    """Return exact noncoverable spider at one below predicted threshold."""
    w=2*r+1;rows=data(R,r,a);E=max(x[3] for x in rows)
    for t,u,K,e,S,U,M,x,y in rows:
        if e==E and M is not None and M<=S:
            L=R+(t-1)*w+1
            out=Counter();out[L+x]+=K-1;out[L+y]+=a
            return E,out
    t,u,K,e,S,U,M,x,y=next(row for row in rows if row[3]==E)
    b=E-1
    if t==1:return b,Counter({R+1:a+b,R:1})
    L=R+(t-1)*w+1
    return b,Counter({L:a+K-2,L-1:1})


def direct_capped(R,r,a,b):
    C=a*(2*R+1)+b*(2*r+1)
    for arms in partitions(C-1,2*R):
        if not covers_counts(Counter(arms),R,r,a,b):return False,Counter(arms)
    return True,None


def padded_partitions(total,cap,count):
    for p in partitions(total,cap,count):
        yield p+(0,)*(count-len(p))


def hub_failure_candidates(R,r,a,b):
    """Exact order-C enumeration restricted only by the necessary hub failure.
    No closed-form threshold, residue extremizer or shift saving is assumed.
    Enumerate cost deficits and actual arm length defects under the hub budget.
    """
    w=2*r+1;D=R+1-w;C=a*(2*R+1)+b*w
    for t in range(1,(R+w-1)//w+1):
        dt=(t-1)*w+1;Lt=R+dt
        A=(a+1)*R-w-(a-1)*(t-1)*w
        for K in range((b+1+t-1)//t,A//D+1):
            for F in range(max(b+1,K),min(t*K,b+1+(A-D*K)//w)+1):
                S=A-D*K-w*(F-b-1)
                deficit=t*K-F
                if S<0:continue
                for p in padded_partitions(deficit,t-1,K):
                    types=Counter(t-x for x in p)
                    if types[t]==0:continue
                    groups=sorted(types.items())
                    def rec(j,budget,res):
                        if j==len(groups):
                            # Top a-1 long arms, then all short arms, exact order C.
                            for e in range(budget+1):
                                for ds in padded_partitions(e,R-dt,a-1):
                                    top=Counter(Lt+x for x in ds)
                                    for short in partitions(budget-e,R):
                                        yield res+top+Counter(short)
                            return
                        cost,count=groups[j];d=(cost-1)*w+1;cap=min(w-1,R-d)
                        for e in range(min(budget,cap*count)+1):
                            for ds in padded_partitions(e,cap,count):
                                rr=Counter(R+d+x for x in ds)
                                yield from rec(j+1,budget-e,res+rr)
                    yield from rec(0,S,Counter())


def exact_pruned(R,r,a,b):
    count=0
    for arms in hub_failure_candidates(R,r,a,b):
        assert sum(k*v for k,v in arms.items())==a*(2*R+1)+b*(2*r+1)-1
        count+=1
        if not covers_counts(arms,R,r,a,b):return False,count,arms
    return True,count,None


def main():
    rng=random.Random(660106)
    witness=0;plus=0
    # Broad exact witness verification, including both correction outcomes.
    for R in range(3,81):
        for r in range(1,(R-1)//2+1):
            for a in range(2,31):
                B=threshold(R,r,a);b,arms=lower_witness(R,r,a)
                assert b==B-1
                assert 1+sum(k*v for k,v in arms.items())<=a*(2*R+1)+b*(2*r+1)
                assert not covers_counts(arms,R,r,a,b),(R,r,a,B,arms,data(R,r,a))
                witness+=1;plus+=int(B>max(x[3] for x in data(R,r,a)))
    print('Witness PASS',witness,'including',plus,'one-ball corrections',flush=True)
    exact=0;tested=0
    # Entire necessary hub-failure family, not just the predicted obstructions.
    for R in range(3,13):
        for r in range(1,(R-1)//2+1):
            for a in range(2,13):
                B=threshold(R,r,a)
                E=max(x[3] for x in data(R,r,a))
                for b in sorted({E-1,E,B}):
                    got,n,arms=exact_pruned(R,r,a,b)
                    assert got==(b>=B),(R,r,a,b,B,arms,data(R,r,a))
                    exact+=1;tested+=n
    print('Exact pruned PASS',exact,'profiles,',tested,'candidate spiders',flush=True)
    full=0
    for R in range(3,9):
        for r in range(1,(R-1)//2+1):
            for a in range(2,5):
                B=threshold(R,r,a)
                for b in [B-1,B]:
                    if a*(2*R+1)+b*(2*r+1)>36:continue
                    got,p=direct_capped(R,r,a,b)
                    assert got==(b>=B),(R,r,a,b,B,p)
                    orig,q=universal_general(R,r,a,b)
                    assert orig==got,(R,r,a,b,p,q)
                    full+=1
    print('Full/capped/pruned threshold PASS',full,'profiles',flush=True)
    # Explicit random large-profile exact-pruned boundaries with modest R.
    sampled=0;spiders=0
    for _ in range(50):
        R=rng.randrange(3,15);r=rng.randrange(1,(R-1)//2+1);a=rng.randrange(13,80)
        B=threshold(R,r,a)
        got,n,p=exact_pruned(R,r,a,B)
        assert got,(R,r,a,B,p)
        sampled+=1;spiders+=n
    print('Larger exact pruned PASS',sampled,'profiles,',spiders,'spiders',flush=True)

if __name__=='__main__':main()
