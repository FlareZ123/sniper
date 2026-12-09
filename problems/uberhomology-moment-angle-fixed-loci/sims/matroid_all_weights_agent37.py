#!/usr/bin/env python3
"""Independent count-profile checks for arbitrary block-polymatroid contractions.
Direct ranks are computed by deletion recurrence, not by the min-rank theorem.
Enumerate every flat profile and every independent-flat profile in each case.
Also enumerate slot-label sets for small atomistic lattices to certify minimum rank.
"""
from itertools import product, combinations
from functools import lru_cache
from math import comb
from collections import Counter


def leq(x,y): return x & y == x

def coverage(supports):
    m=len(supports)
    return [len(set().union(*(supports[i] for i in range(m) if x>>i&1))) for x in range(1<<m)]


def check(f, name):
    m=(len(f)-1).bit_length(); N=(1<<m)-1
    assert f[0]==0
    assert all(f[1<<i]>0 for i in range(m))
    for x,y in product(range(N+1),repeat=2):
        assert f[x]+f[y]>=f[x|y]+f[x&y]
        if leq(x,y):assert f[x]<=f[y]
    n=tuple(f[1<<i]+1 for i in range(m))
    cs=list(product(*(range(k+1) for k in n)))
    def csum(c,x):return sum(c[i] for i in range(m) if x>>i&1)
    def independent(c):return all(csum(c,x)<=f[x] for x in range(N+1))
    def inc(c,i,j=1):return c[:i]+(c[i]+j,)+c[i+1:]
    @lru_cache(None)
    def rank(c):
        if independent(c):return sum(c)
        return max(rank(inc(c,i,-1)) for i in range(m) if c[i])
    def cl(c):return tuple(n[i] if c[i]<n[i] and rank(inc(c,i))==rank(c) else c[i] for i in range(m))
    def F(x,c):return tuple(n[i] if x>>i&1 else c[i] for i in range(m))
    def full(c):return sum(1<<i for i in range(m) if c[i]==n[i])
    def sub(c,d):return all(a<=b for a,b in zip(c,d))
    def join_masks(xs):
        s=0
        for x in xs:s|=x
        return s
    def pcl(x):return join_masks(y for y in range(N+1) if leq(x,y) and f[x]==f[y])
    P=[x for x in range(N+1) if pcl(x)==x]; assert 0 in P and N in P
    flats=[c for c in cs if cl(c)==c]; iflats=[c for c in flats if rank(c)==sum(c)]
    pairs=0; mults=Counter()
    for c in cs:
        v=[f[x]-csum(c,x) for x in range(N+1)]
        assert rank(c)==sum(c)+min(v[x] for x in P)
        if independent(c):assert (cl(c)==c)==all(v[x]>0 for x in P if x)
    for c in iflats:
        w=sum(c);v=[f[x]-csum(c,x) for x in range(N+1)]
        Q=[x for x in P if all(v[y]>v[x] for y in P if y!=x and leq(x,y))]
        def gamma(x):
            vmin=min(v[y] for y in P if leq(x,y))
            return join_masks(y for y in P if leq(x,y) and v[y]==vmin)
        assert 0 in Q and N in Q
        for x in P:
            y=gamma(x);assert y in Q and leq(x,y)
            assert rank(F(x,c))==w+v[y]
            assert cl(F(x,c))==F(y,c)
        for x,y in product(Q,repeat=2):
            if leq(x,y) and x!=y:assert v[x]<v[y]
        for d in flats:
            if not sub(c,d) or rank(d)==sum(d):continue
            x=full(d);assert x and x in Q
            image=F(x,c);assert sub(image,d) and rank(image)<sum(image) and cl(image)==image
            assert all(sub(F(y,c),d)==leq(y,x) for y in Q)
            pairs+=1
        mult=1
        for a,b in zip(n,c):mult*=comb(a,b)
        mults[w]+=mult
    direct=Counter()
    for c in cs:
        if rank(c)==sum(c) and cl(c)==c:
            mul=1
            for a,b in zip(n,c):mul*=comb(a,b)
            direct[sum(c)]+=mul
    assert direct==mults
    print(name,'PASS',len(P),'original label flats;',len(cs),'profiles;',len(iflats),'independent flat profiles;',pairs,'dependent-flat/profile pairs; weights',dict(sorted(mults.items())))
    return len(cs),len(iflats),pairs


def slot_lattice_check(supports,name):
    m=len(supports); top=(1<<m)-1; f=coverage(supports)
    def pcl(x):
        z=set().union(*(supports[i] for i in range(m) if x>>i&1))
        return sum(1<<i for i in range(m) if supports[i]<=z)
    P=[x for x in range(top+1) if pcl(x)==x]
    assert all((1<<i) in P for i in range(m))
    covers=[(x,y) for x in P for y in P if x!=y and leq(x,y) and not any(z not in (x,y) and leq(x,z) and leq(z,y) for z in P)]
    MI=[x for x in P if sum(a==x for a,b in covers)==1]
    def slots(labels):return [set(j for j,y in enumerate(labels) if not (y>>i&1)) for i in range(m)]
    def connected(S):
        reached={0}
        while True:
            T=reached|{j for j in range(m) if any(S[i]&S[j] for i in reached)}
            if T==reached:return len(T)==m
            reached=T
    def valid(labels):
        U={x:tuple(j for j,y in enumerate(labels) if not leq(x,y)) for x in P}
        return len(set(U.values()))==len(P)
    assert valid(MI)
    delta=not connected(slots(MI))
    for b in (0,1,3):
        labels=[y for y in MI for _ in range(b+1)]+([0] if delta else [])
        assert valid(labels) and connected(slots(labels))
        ranks={x:sum(not leq(x,y) for y in labels) for x in P}
        assert min(ranks[y]-ranks[x] for x,y in covers)>=b+1
    L=[x for x in P if x!=top]; assert len(L)<=18
    best=len(L)+1;bestconn=len(L)+1; tested=0
    for mask in range(1<<len(L)):
        labels=[y for i,y in enumerate(L) if mask>>i&1]
        if not valid(labels):continue
        tested+=1;best=min(best,len(labels))
        if connected(slots(labels)):bestconn=min(bestconn,len(labels))
    assert best==len(MI) and bestconn==len(MI)+delta
    print(name,'SLOT PASS',len(P),'elements;',len(MI),'meet-irreducibles; delta',int(delta),';',1<<len(L),'label subsets;',tested,'valid')
    return 1<<len(L)


if __name__=='__main__':
    cases=[(coverage([{0,1},{1,2},{2,3}]),'three-overlap'),
           (coverage([{0,1},{1,2},{0,2}]),'three-cycle'),
           (coverage([{0,1},{0,1,2},{2,3}]),'nested-nonatomistic'),
           (coverage([{0},{1},{2}]),'boolean-disjoint'),
           (coverage([{0,1},{1,2},{2,3},{3,0}]),'four-cycle'),
           ([2*min(2,x.bit_count()) for x in range(8)],'scaled-uniform-polymatroid'),
           ([min(3,x.bit_count()) for x in range(16)],'uniform-matroid-labels'),
           (coverage([{0,1,4},{1,2,4},{2,3,4},{0,3,4}]),'common-slot'),
           ([0,1,2,2,2,3,3,3],'noncoverage-polymatroid')]
    totals=[0,0,0]
    for f,name in cases:
        a=check(f,name)
        totals=[x+y for x,y in zip(totals,a)]
    print('TOTAL profiles, independent flat profiles, dependent-flat/profile checks:',totals)
    slots=[([{0,1},{1,2},{0,2}],'U23'),([{0},{1},{2}],'Boolean3'),([{0,1},{1,2},{2,3},{3,0}],'cycle4'),([{0,1},{1,2},{3},{4}],'product')]
    print('TOTAL slot label subsets',sum(slot_lattice_check(S,name) for S,name in slots))
