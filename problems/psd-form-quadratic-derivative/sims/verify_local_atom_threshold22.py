#!/usr/bin/env python3
"""Exact rational pure-load construction for all locality thresholds >=5.
No solver or floating point. Masks represent squared-coordinate atom columns.
Every square is expanded directly in t=x^2 and differentiated monomialwise.
"""
from fractions import Fraction as F
from collections import defaultdict

CASES = [
    (5, [3,4,3,3,4], [5,7,15,24,26,29], [[26,4],[29],[26,1],[16,7],[15]]),
    (6, [4,5,4,4], [3,12,13], [[12,2],[13],[8,3],[4,3]]),
    (7, [4,4,5,4], [3], [[2,4,8],[1,4,8],[3,8],[3,4]]),
    (7, [6,6,5], [6,5], [[6],[5],[1,2]]),
    (8, [6,6,5], [], [[2,4],[1,4],[1,2]]),
    (10,[9,8], [], [[2],[1]]),
    (17,[17], [], [[]]),
]

def check(k, ds, aux, rows):
    n=len(ds); allm=(1<<n)-1; assert sum(ds)==17
    masks=[1<<i for i in range(n)]; groups=[[i] for i in range(n)]; rel=[]
    for i,d in enumerate(ds):
        for _ in range(d-1):
            j=len(masks); groups[i].append(j); masks.append(1<<i); rel.append((j,[i]))
    for s in aux:
        a,b=next((a,b) for a in range(len(masks)) for b in range(a+1,len(masks))
                 if not masks[a]&masks[b] and masks[a]|masks[b]==s)
        assert 0<s<allm and s not in masks
        rel.append((len(masks),[a,b]));masks.append(s)
    m=len(masks);L=[F(0)]*m;pol=defaultdict(F); terms=[]
    def moment(js):
        s=allm
        for j in js:s &= masks[j]
        return sum(d for i,d in enumerate(ds) if s>>i&1)
    def add(c, coeffs, weight=F(1)):
        assert weight>0 and len(set(coeffs)|{c})<=k
        terms.append((c,coeffs,weight))
        for j,u in coeffs.items():
            for b,v in coeffs.items():
                mon=tuple(sorted((c,j,b)));coef=weight*u*v;pol[mon]+=coef
                for l in set(mon):
                    e=mon.count(l);rest=list(mon);rest.remove(l)
                    L[l]+=coef*2*e*(2*e-1)*moment(rest)
    def projected():
        return [sum(L[j] for j,s in enumerate(masks) if s>>i&1) for i in range(n)]
    for i,(d,row) in enumerate(zip(ds,rows)):
        assert d+len(row)<=k and sum(row)==allm^(1<<i)
        cover=0
        for s in row:assert not cover&s;cover|=s
        assert cover==allm^(1<<i)
        centers=groups[i] if n==1 else groups[i][:1]
        for c in centers:
            u={j:F(2,d)-(j==c) for j in groups[i]}
            u.update({masks.index(s):F(-1) for s in row})
            add(c,u,F(1,len(centers)))
    assert projected()==[-2]*n,(k,projected())
    if n>1:
        h=F(1,10**8);delta=F(1,100*m)
        for j,kids in reversed(rel):
            outside=allm^masks[j];assert outside
            i=(outside&-outside).bit_length()-1
            T=-L[j]-delta
            if T:
                sg=1 if T<0 else -1
                u={j:F(sg),i:-h};u.update({a:F(-sg) for a in kids})
                add(i,u,abs(T)/(4*h*ds[i]))
            assert L[j]==-delta
    assert max(L)<0,(k,L)
    # Independently re-evaluate the combined polynomial's derivative loads.
    L2=[F(0)]*m
    for mon,coef in pol.items():
        for l in set(mon):
            e=mon.count(l);rest=list(mon);rest.remove(l)
            L2[l]+=coef*2*e*(2*e-1)*moment(rest)
    assert L2==L
    print(f'k={k:2} atoms={n} coordinates={m:2} squares={len(terms):2} '
          f'max_load={max(L)} projected_min={min(projected())} PASS')

if __name__=='__main__':
    for case in CASES:check(*case)
