#!/usr/bin/env python3
"""Independent exact regression for grouped SDR packing. Standard library only."""
from itertools import product, combinations_with_replacement
from math import prod
from fractions import Fraction
from random import Random
from functools import lru_cache


def worst_deficiency(sizes, unions, k, t, h):
    a = max(k-h, 0)
    D = max(t-a, 0)
    return sum(s*D - min(D, max(0,u-h-s*a))
               for s,u in zip(sizes,unions))


def guaranteed(sizes, unions, k, t):
    return all(worst_deficiency(sizes,unions,k,t,h) <= t*h
               for h in range(sum(sizes)))


def pair_guaranteed(e, t):
    r = len(e)
    return t <= r and all(sum(min(t,max(0,x-l)) for x in e) >= t*(r-l)
                         for l in range(r))


def cuts_hold(rows, t):
    p = max(rows,default=0).bit_length()
    return all(sum(max(0,t-(a & ~T).bit_count()) for a in rows)
               <= t*T.bit_count() for T in range(1<<p))


def group_profile(rows, sizes):
    u=[]; j=0
    for s in sizes:
        m=0
        for x in rows[j:j+s]:m|=x
        u.append(m.bit_count());j+=s
    return tuple(u)


def extremal_cut_system(sizes, unions, k, h):
    """Construct an exact profile attaining the deficiency bound for every t."""
    ans=[]; nextc=h
    for s,u in zip(sizes,unions):
        if u<=h:
            ans.extend([(1<<u)-1]*s)
            continue
        v=u-h; a=max(0,k-h)
        outer=[1<<(nextc+j) for j in range(v)]
        nextc+=v
        inside=(1<<h)-1
        if v<=s*a:
            assert a>0 and v>=a
            for i in range(s):
                ans.append(inside|sum(outer[(i*a+j)%v] for j in range(a)))
        else:
            off=0
            for i in range(s):
                length=a if i<s-1 else v-off
                ans.append(inside|sum(outer[off:off+length]));off+=length
            assert off==v
    return ans


def sdr_count(rows):
    if not rows:return 1
    rows=sorted(rows,key=int.bit_count)
    choices=rows[0]; total=0
    while choices:
        bit=choices&-choices;choices-=bit
        total+=sdr_count([x&~bit for x in rows[1:]])
    return total


def stable_lower(n,t):
    if t<1:return Fraction(0)
    G=lambda d:Fraction(d-1,d)**(d-1) if d>1 else Fraction(1)
    return t**n*prod(G(min(t,j)) for j in range(2,n+1))


def comp(n):
    if n==0:yield ();return
    for a in range(1,n+1):
        for b in comp(n-a):yield (a,)+b


def run():
    rng=Random(20261202)
    checked=0; countchecks=0
    for n in range(1,5):
        systems=product(range(1,1<<n),repeat=n) if n<=3 else (
            tuple(rng.randint(1,15) for i in range(4)) for _ in range(6000))
        for rows in systems:
            k=min(a.bit_count() for a in rows)
            direct=[cuts_hold(rows,t) for t in range(1,k+1)]
            cnt=None
            for sizes in comp(n):
                u=group_profile(rows,sizes)
                for t in range(1,k+1):
                    if guaranteed(sizes,u,k,t):
                        assert direct[t-1],(rows,sizes,u,k,t)
                        if cnt is None:cnt=sdr_count(list(rows))
                        assert cnt>=stable_lower(n,t),(rows,sizes,u,k,t,cnt)
                        countchecks+=1
                    checked+=1
    print('square-profile/cut implications:',checked,'permanent implications:',countchecks,flush=True)
    sharp=0
    for _ in range(10000):
        g=rng.randint(1,7); sizes=[rng.randint(1,5) for i in range(g)]
        n=sum(sizes); k=rng.randint(0,8)
        u=[rng.randint(k,k+10) for i in range(g)]
        h=rng.randrange(n)
        rows=extremal_cut_system(sizes,u,k,h)
        assert group_profile(rows,sizes)==tuple(u)
        assert all(x.bit_count()>=k for x in rows)
        T=(1<<h)-1
        for t in range(1,11):
            lhs=sum(max(0,t-(x&~T).bit_count()) for x in rows)
            assert lhs==worst_deficiency(sizes,u,k,t,h),(sizes,u,k,t,h,lhs)
            sharp+=1
    print('constructive exact cut-deficiency equalities:',sharp,flush=True)
    profiles=0
    for r in range(1,7):
        for e in combinations_with_replacement(range(r+3),r):
            for t in range(1,r+2):
                v=pair_guaranteed(e,t)
                assert v==guaranteed([2]*r,[r+x for x in e],r,t),(r,e,t)
                if t<=r:
                    w=all(sum(max(0,x-l) for x in e[:q])>=t*(q-l)
                          for q in range(1,r+1) for l in range(q))
                    assert v==w,(r,e,t)
                profiles+=1
    print('paired profile equivalences:',profiles,flush=True)
    virtual=0
    for _ in range(500):
        j=rng.randint(1,4);x=rng.randint(j,2*j+2);a=x-j
        K=x+rng.randint(0,3)
        R=rng.sample(range(K),x)
        d=sorted(rng.randint(0,K) for i in range(j))
        opts=[]
        for z in d:
            opts.append([(p,q) for p in R for q in R if p!=q or p>=K-z])
        @lru_cache(None)
        def vc(i,used):
            if i==j:return 1
            ans=0
            for p,q in opts[i]:
                bits=(1<<p)|(1<<q)
                if not bits&used:ans+=vc(i+1,used|bits)
            return ans
        v=vc(0,0)
        p=min(j,a)
        B=prod((x-2*i)*(x-2*i-1)+d[i] for i in range(p))
        B*=prod(max(0,z-i+1) for i,z in enumerate(d[p:],1))
        assert B>=v,(j,x,d,R,B,v)
        virtual+=1
    print('direct virtual completion tests with palette holes:',virtual,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':run()
