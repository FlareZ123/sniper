#!/usr/bin/env python3
"""Exact twisted-conjugacy orbit census for the generalized equality family.
P = (C_(2^(m+1)) x product C_(2^ei)) semidirect C_2^r.
No external libraries. All permutations are generated exactly.
"""
from itertools import product

def verify(m, exponents):
    r=len(exponents); mods=(2**(m+1),)+tuple(2**e for e in exponents)
    assert all(1<=e<=m for e in exponents)
    zero=(0,)*(r+1)
    def add(v,w):return tuple((a+b)%d for a,b,d in zip(v,w,mods))
    def neg(v):return tuple((-a)%d for a,d in zip(v,mods))
    def act(S,v):return (v[0],)+tuple((v[0]-v[i+1])%mods[i+1] if S>>i&1 else v[i+1] for i in range(r))
    def maskv(S):return (0,)+tuple((S>>i)&1 for i in range(r))
    def mul(g,h):
        v,S=g;w,T=h;return add(v,act(S,w)),S^T
    def inv(g):
        v,S=g;return neg(act(S,v)),S
    def sigma(g):
        v,S=g;return neg(add(v,maskv(S))),S
    identity=(zero,0)
    gens=[(tuple(int(j==i) for j in range(r+1)),0) for i in range(r+1)]+[(zero,1<<i) for i in range(r)]
    P=[(v,S) for v in product(*(range(d) for d in mods)) for S in range(1<<r)]
    F=sum(sigma(g)==g for g in P);assert F==2**(r+1)
    Y={g for g in P if mul(g,sigma(g))==identity}
    # Check automorphism on all group elements against generators.
    for g in P:
        assert sigma(sigma(g))==g and mul(g,inv(g))==identity
        for h in gens:assert sigma(mul(g,h))==mul(sigma(g),sigma(h))
    remaining=set(Y);counts={};sizes=[]
    twists=[(inv(g),sigma(g)) for g in gens]
    while remaining:
        p=min(remaining);remaining.remove(p);stack=[p];size=0
        label=p[0][0]%2,p[1]
        while stack:
            h=stack.pop();size+=1
            for u,v in twists:
                z=mul(mul(u,h),v)
                assert z in Y and (z[0][0]%2,z[1])==label
                if z in remaining:remaining.remove(z);stack.append(z)
        counts[label]=counts.get(label,0)+1;sizes.append(size)
    assert counts[(0,0)]==1
    assert set(counts)=={(0,0)}|{(1,S) for S in range(1<<r)}
    assert all(counts[(1,S)]==F//2 for S in range(1<<r))
    assert len(sizes)==1+F*F//4 and sum(sizes)==len(Y)
    print(f'm={m}, e={exponents}, |P|={len(P)}, F={F}, Y={len(Y)}, N={len(sizes)}, class sizes={sorted(set(sizes))}')

if __name__=='__main__':
    for m in range(1,4):
        for r in range(0,3):
            for e in product(range(1,m+1),repeat=r):verify(m,e)
    verify(2,(1,1,1));verify(2,(2,2,2));verify(3,(1,2,3))
