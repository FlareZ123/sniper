#!/usr/bin/env python3
"""Literal cover, head-ball allocation, capped test and threshold diagnostics."""
from functools import lru_cache
from itertools import product
import random


def partitions(n, cap=None, parts=None):
    if n == 0:
        yield ()
        return
    if parts == 0:
        return
    cap = min(n, n if cap is None else cap)
    for first in range(cap, 0, -1):
        for rest in partitions(n-first, first, None if parts is None else parts-1):
            yield (first,)+rest


def cost_tail(lengths, R, w, A):
    """All lengths <= 2R+1. Number of w-capacity balls after A large balls."""
    c=sorted(((x+w-1)//w for x in lengths if x>0), reverse=True)
    return sum(c[A:])


def covers_capped(arms,R,r,a,b):
    w=2*r+1
    assert all(0<x<=2*R for x in arms)
    for h,A,B in ((R,a-1,b),(r,a,b-1)):
        if A<0 or B<0: continue
        for j,z in [(-1,0)]+[(j,z) for j,L in enumerate(arms) for z in range(1,min(h,L)+1)]:
            tails=[max(0,L-h+z-(2*z if j==i else 0)) for i,L in enumerate(arms)]
            if cost_tail(tails,R,w,A)<=B:
                return True
    return False


def covers_general(arms,R,r,a,b):
    @lru_cache(None)
    def pack(demand,cap):
        if not demand: return True
        if not cap or sum(demand)>sum(cap): return False
        c=cap[0]
        for i,d in enumerate(demand):
            if i and d==demand[i-1]: continue
            nd=list(demand); nd[i]=max(0,d-c)
            if pack(tuple(sorted((x for x in nd if x),reverse=True)),cap[1:]):return True
        return False
    for h,A,B in ((R,a-1,b),(r,a,b-1)):
        if A<0 or B<0: continue
        cap=(2*R+1,)*A+(2*r+1,)*B
        for j,z in [(-1,0)]+[(j,z) for j,L in enumerate(arms) for z in range(1,min(h,L)+1)]:
            tails=tuple(sorted((max(0,L-h+z-(2*z if j==i else 0)) for i,L in enumerate(arms)),reverse=True))
            if pack(tuple(x for x in tails if x),cap):return True
    return False


def literal(arms,R,r,a,b):
    adj=[[]]
    for L in arms:
        p=0
        for _ in range(L):
            i=len(adj);adj.append([p]);adj[p].append(i);p=i
    n=len(adj);target=(1<<n)-1
    def balls(h):
        out=set()
        for v in range(n):
            seen={v};fr={v}
            for _ in range(h):
                fr={y for x in fr for y in adj[x]}-seen;seen|=fr
            out.add(sum(1<<x for x in seen))
        return out
    masks={R:balls(R),r:balls(r)}
    radii=(R,)*a+(r,)*b
    @lru_cache(None)
    def rec(k,covered):
        if covered==target:return True
        if k==len(radii):return False
        return any(rec(k+1,covered|m) for m in masks[radii[k]])
    return rec(0,0)


def bounds(R,r,a):
    w=2*r+1;D=R+1-w
    assert r>0 and D>0 and a>=2
    up=[];lo=[]
    for t in range(1,(R+w-1)//w+1):
        A=(a+1)*R-w-(a-1)*(t-1)*w
        up.append(t*(A//D))
        K=(A-w)//D
        if K>=2:lo.append((t*K-1,t,K))
    return max(lo)[0],max(up),lo,up


def universal_capped(R,r,a,b):
    C=a*(2*R+1)+b*(2*r+1)
    # All arm lengths <=2R. It suffices to test <=B+1 arms and orders <=C;
    # if fewer arms, one may extend by one new arm or extend an existing arm
    # until reaching C, keeping the cap; the exact count bound is unnecessary here.
    # Enumerate maximal capped spiders of exact order C, then use projection.
    # A shorter spider can be extended to C by adding arms of length one.
    for p in partitions(C-1,2*R):
        if not covers_capped(p,R,r,a,b):return False,p
    return True,None


def universal_general(R,r,a,b):
    C=a*(2*R+1)+b*(2*r+1)
    for p in partitions(C-1,parts=a+b+1):
        if not covers_general(p,R,r,a,b):return False,p
    return True,None


def main():
    rng=random.Random(660057)
    cases=0
    for R,r in [(3,1),(4,1),(5,1),(5,2),(6,2)]:
        for a,b in product(range(1,4),range(0,5)):
            if a*(2*R+1)+b*(2*r+1)>30:continue
            u,p=universal_capped(R,r,a,b)
            v,q=universal_general(R,r,a,b)
            assert u==v,(R,r,a,b,p,q)
            if a>=2:
                L,U,_,_=bounds(R,r,a)
                if b<L:assert not u,(R,r,a,b,L,U,p)
                if b>=U:assert u,(R,r,a,b,L,U,p)
            cases+=1
    literals=0
    for R,r in [(3,1),(4,1),(5,2)]:
        for _ in range(100):
            a=rng.randrange(1,4);b=rng.randrange(0,4)
            arms=tuple(rng.randrange(1,2*R+1) for _ in range(rng.randrange(0,5)))
            if sum(arms)>18:continue
            u=covers_capped(arms,R,r,a,b)
            assert u==covers_general(arms,R,r,a,b)==literal(arms,R,r,a,b),(R,r,a,b,arms)
            literals+=1
    balanced=0
    for R in range(3,60):
        for r in range(1,(R-1)//2+1):
            w=2*r+1;D=R+1-w
            for a in range(2,20):
                L,U,ls,_=bounds(R,r,a)
                assert L<=U
                for lo,t,K in ls:
                    b=lo-1;d=(t-1)*w+1
                    # Symmetry permits testing only one long arm as a head location.
                    k=a-1+K;ell=R+d
                    assert 1+k*ell<=a*(2*R+1)+b*w
                    for h,A,B in [(R,a-1,b),(r,a,b-1)]:
                        if B<0:continue
                        for z in range(min(h,ell)+1):
                            tail=max(0,ell-h+z);own=max(0,ell-h-z)
                            c=(tail+w-1)//w;e=(own+w-1)//w
                            # largest A tails have cost c; A <= k-1
                            demand=max(0,k-1-A)*c+e
                            assert demand>B,(R,r,a,t,K,b,h,z,demand)
                    balanced+=1
    duplicated=0
    for _ in range(1000):
        R=rng.randrange(3,11);r=rng.randrange(1,(R-1)//2+1)
        a=rng.randrange(1,5);b=rng.randrange(0,8)
        p=tuple(rng.randrange(1,2*R+1) for _ in range(rng.randrange(1,12)))
        assert covers_capped(p,R,r,a,b)==covers_capped(p+(max(p),),R,r,a+1,b),(R,r,a,b,p)
        duplicated+=1
    # Exact dual formula for discarding A largest integer costs.
    duals=0
    for _ in range(2000):
        c=[rng.randrange(0,9) for _ in range(rng.randrange(0,20))];A=rng.randrange(0,20)
        val=sum(sorted(c,reverse=True)[A:]);dual=max(sum(min(x,s) for x in c)-s*A for s in range(9))
        assert val==dual;duals+=1
    print('PASS',cases,'full/capped universality comparisons;',literals,'literal cover comparisons;',balanced,'balanced obstruction inequalities;',duplicated,'duplicate-arm comparisons;',duals,'dual identities')

if __name__=='__main__':main()
