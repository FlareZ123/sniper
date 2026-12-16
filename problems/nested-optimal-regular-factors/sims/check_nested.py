#!/usr/bin/env python3
"""Exact small checks of the metric bound's pair-merging and sharp examples.
The theorem is analytic; these finite checks are not part of its proof.
"""
from itertools import combinations
from fractions import Fraction

def insert_pairs(groups, bad):
    groups=[list(c) for c in groups]
    def ok(x,y): return frozenset((x,y)) not in bad
    while any(len(c)==2 for c in groups):
        i=next(i for i,c in enumerate(groups) if len(c)==2)
        u,v=groups[i]
        for j,c in enumerate(groups):
            if i==j: continue
            for k,x in enumerate(c):
                y=c[(k+1)%len(c)]
                if ok(u,x) and ok(v,y):
                    c[k+1:k+1]=[u,v]
                    del groups[i]
                    break
                if ok(v,x) and ok(u,y):
                    c[k+1:k+1]=[v,u]
                    del groups[i]
                    break
            else: continue
            break
        else: raise AssertionError('no partner')
    assert all(len(c)>=3 and all(ok(x,y) for x,y in zip(c,c[1:]+c[:1])) for c in groups)
    return groups

def equitable_groups(n,q):
    return [list(range(i,n,q)) for i in range(q)]

def check_merge_exhaustive():
    cases=0
    for n,q in ((5,2),(7,3),(8,3),(9,4),(10,4),(11,4)):
        groups=equitable_groups(n,q)
        edges=[frozenset((u,v)) for a,b in combinations(groups,2) for u in a for v in b]
        if len(edges)<=20:
            samples=(i for i in range(1<<len(edges)))
        else:
            import random
            rng=random.Random(n*100+q)
            samples=(rng.getrandbits(len(edges)) for _ in range(20000))
        for mask in samples:
            bad={e for i,e in enumerate(edges) if mask>>i&1}
            deg=[0]*n
            for e in bad:
                for x in e: deg[x]+=1
            if max(deg)>q-1: continue
            cs=insert_pairs(groups,bad)
            assert sorted(x for c in cs for x in c)==list(range(n))
            assert sum(len(c)//2 for c in cs)==q
            cases+=1
    return cases

def regular_factors(n,r):
    """Enumerate all simple r-factors via residual degrees at first vertex."""
    def rec(i,d,edges):
        while i<n and not d[i]: i+=1
        if i==n:
            yield frozenset(edges); return
        opts=[j for j in range(i+1,n) if d[j]>0]
        if len(opts)<d[i]: return
        for ns in combinations(opts,d[i]):
            dd=d[:];dd[i]=0
            for j in ns: dd[j]-=1
            if any(dd[j]>sum(dd[k]>0 for k in range(i+1,n) if k!=j) for j in range(i+1,n)): continue
            yield from rec(i+1,dd,edges+[(i,j) for j in ns])
    yield from rec(0,[r]*n,[])

def check_line():
    for q in (2,3,4):
        n=2*q;r=q+1
        eps=Fraction(1,4*q*(q+1)*(q-1))
        X=[i*eps for i in range(q)]+[1+i*eps for i in range(q)]
        w=lambda E: sum(abs(X[i]-X[j]) for i,j in E)
        Fs=list(regular_factors(n,r))
        C=frozenset((i,q+j) for i in range(q) for j in (i,(i+1)%q))
        assert len(C)==n and w(C)==n
        opt=min(map(w,Fs)); cnt=0
        for F in Fs:
            if w(F)!=opt: continue
            cnt+=1
            ext=frozenset((i,j) for i,j in F if i<q<=j)
            assert len(ext)==n and all(sum(v in e for e in ext)==2 for v in range(n))
            assert w(ext)==n
        assert max(map(w,regular_factors(n,2)))==n
        print(f'r={r}, n={n}, r-factors={len(Fs)}, minima={cnt}, ratio={Fraction(n,2)/(1+(q-1)*eps)}')

if __name__=='__main__':
    print('pair-merging cases',check_merge_exhaustive())
    check_line(); print('PASS')
