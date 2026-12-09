#!/usr/bin/env python3
"""Finite instances of the selective projective-plane blowup.
Only prime q implemented; proof applies to prime powers. No external dependencies.
"""
from itertools import combinations
from math import isqrt

def plane(q):
    assert q >= 2 and all(q % d for d in range(2, isqrt(q)+1))
    P = [(x,y) for x in range(q) for y in range(q)] + [(q,a) for a in range(q+1)]
    L = [set((x,(a*x+b)%q) for x in range(q)) | {(q,a)}
         for a in range(q) for b in range(q)]
    L += [{(b,y) for y in range(q)} | {(q,q)} for b in range(q)]
    L += [{(q,a) for a in range(q+1)}]
    return P,L

def construct(q,k,mode):
    P,L = plane(q)
    if mode == 'two-parabolas':
        assert q+5 <= k and k+1 < 2*q
        S = {(x,(x*x+c)%q) for x in range(q) for c in (0,1)}
        assert len(S)==2*q and max(map(lambda E:len(E&S),L)) <= 4
    elif mode == 'three-arc':
        assert q>=7 and k==q+4
        c=next(c for c in range(1,q) if c not in {x*x%q for x in range(q)})
        S={(x,x*x%q) for x in range(q)} | {(q,q)} | {(x,c) for x in range(3)}
        assert len(S)==q+4 and max(map(lambda E:len(E&S),L))<=3
    else: raise ValueError(mode)
    V=[(p,i) for p in P for i in range(1+(p in S))]
    E=[]
    for l in L:
        B={(p,i) for p in l for i in range(1+(p in S))}
        B |= set([v for v in V if v not in B][:k-len(B)])
        E.append(frozenset(B))
    return V,E

def check(q,k,mode):
    V,E=construct(q,k,mode)
    assert len(set(V))==len(V)
    assert len(set(E))==len(E)==q*q+q+1
    assert all(len(e)==k for e in E)
    assert all(len(e&f)<=k-2 for e,f in combinations(E,2))
    pairs={frozenset((a,b)) for e in E for a,b in combinations(e,2)}
    assert len(pairs)==len(V)*(len(V)-1)//2
    assert len(E)+k<=len(V)
    print(mode, 'q=',q,'k=',k,'n=',len(V),'m=',len(E),'max overlap=',max(len(e&f) for e,f in combinations(E,2)), 'PASS')

if __name__=='__main__':
    for q in (7,11,13,17,19,23):
        check(q,q+4,'three-arc')
        for k in sorted({q+5,2*q-2}):
            check(q,k,'two-parabolas')
