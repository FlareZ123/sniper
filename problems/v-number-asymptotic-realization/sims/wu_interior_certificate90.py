#!/usr/bin/env python3
"""Exact certificate over Z[1/2] for the 13-vertex orbit complex and deletion.
Every nonzero pivot is a power of 2 up to sign, so it remains invertible
in every field of characteristic different from 2. No floating point.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
N=13
SEEDS=(159,287,335,311,663,933)

def bits(s): return [i for i in range(N) if s>>i&1]
def act(s,a,b): return sum(1<<((a*i+b)%N) for i in bits(s))
def subsets(s):
    t=s
    while True:
        yield t
        if not t:return
        t=(t-1)&s
def faces_of(facets):return {t for s in facets for t in subsets(s)}
def signed_boundary(s):return {s^(1<<i):(-1)**j for j,i in enumerate(bits(s))}
def unit(x):
    return x and (abs(x.numerator)&(abs(x.numerator)-1))==0 and (x.denominator&(x.denominator-1))==0
def exact_rank(cols):
    pivots=[]; maxpow=0
    for col0 in cols:
        col={i:Fraction(c) for i,c in col0.items()}
        for h,piv in pivots:
            a=col.get(h,0)
            if not a:continue
            for i,b in piv.items():
                c=col.get(i,0)-a*b
                if c:col[i]=c
                else:col.pop(i,None)
        if not col:continue
        possible=[i for i,a in col.items() if unit(a)]
        assert possible,('nonunit pivot',col)
        h=min(possible,key=lambda i:(abs(col[i])!=1,-i));a=col[h]
        maxpow=max(maxpow,abs(a.numerator).bit_length()-1,a.denominator.bit_length()-1)
        pivots.append((h,{i:c/a for i,c in col.items()}))
    return len(pivots),maxpow
def homology(F):
    d=max(map(int.bit_count,F));levels=[sorted(s for s in F if s.bit_count()==k) for k in range(d+1)]
    ranks=[0];piv=0;maxpow=0
    for k in range(1,d+1):
        rank,m=exact_rank(signed_boundary(s) for s in levels[k])
        ranks.append(rank);piv+=rank;maxpow=max(maxpow,m)
    ranks.append(0)
    return tuple(len(levels[k])-ranks[k]-ranks[k+1] for k in range(d+1)),piv,maxpow
def main():
    facets={act(f,a,b) for f in SEEDS for a in (1,3,9) for b in range(N)}
    F=faces_of(facets)
    assert tuple(sum(s.bit_count()==k for s in F) for k in range(1,7))==(13,78,286,533,468,156)
    E={sum(1<<i for i in I) for I in combinations(range(N),4)}-F
    assert len(E)==182
    for s in range(1<<N):
        assert (s in F)==(not any(e&s==e for e in E))
        if s.bit_count()==5:assert sum(e&s==e for e in E) in (0,2)
    x=1<<12;M={s for s in F if not s&x};MF={f for f in facets if not f&x}
    assert M==faces_of(MF) and len(MF)==84
    E0={e for e in E if not e&x};T={e^x for e in E if e&x}
    assert len(E0)==126 and len(T)==56
    seen=set();counts=Counter();totalpiv=0;maxpow=0
    for s in sorted(M):
        if s in seen:continue
        seen.update(act(s,a,12*(1-a)) for a in (1,3,9))
        lk={f^s for f in M if f&s==s}
        h,piv,pow2=homology(lk);totalpiv+=piv;maxpow=max(maxpow,pow2)
        d=6-s.bit_count();assert len(h)==d+1
        expect=[0]*(d+1);expect[-1]=int((s|x) not in F)
        assert h==tuple(expect),(s,h,expect)
        counts[(s.bit_count(),expect[-1])]+=1
    assert seen==M
    print('PASS: facet/missing-face properties; link homology over every char != 2')
    print('faces of deletion',len(M),'link orbit representatives',sum(counts.values()),'pivot count',totalpiv,'max power of 2',maxpow)
    print('link representatives (face size, top rank):',sorted(counts.items()))
    assert all(t in M and t.bit_count()==3 for t in T)
    assert all((s|x) in F or any(s&t==t for t in T) for s in M)
    a=3*(12-6);v=36;r=12*3-6-3*(3-1);G=min(v,2*a-1)+2;D=r+1
    assert (a,v,r,G,D)==(18,36,24,37,25)
    print('PASS: weighted label (alpha,v,reg)=(18,36,24); (G,D)=(37,25)')
if __name__=='__main__':main()
