#!/usr/bin/env python3
"""Exact polynomial diagnostic for the diagonal/sunflower continuation theorem.
No external dependencies. Coefficients are integer dictionaries in x=q^{-1}.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations_with_replacement
from math import comb

def add(a,b):
    out=a.copy()
    for i,c in b.items(): out[i]=out.get(i,0)+c
    return {i:c for i,c in out.items() if c}

def mul(a,b):
    out=defaultdict(int)
    for i,c in a.items():
        for j,d in b.items(): out[i+j]+=c*d
    return {i:c for i,c in out.items() if c}

def scale_shift(a,c,e): return {i+e:c*v for i,v in a.items() if c*v}

def numerator(rs):
    sums={0}
    for r in rs:
        if r: sums |= {s+r for s in sums}
    d=[{0:1}]
    for g in sorted(sums):
        for _ in range(rs.count(0)+1):
            v=[{} for _ in range(len(d)+1)]
            for k,dk in enumerate(d):
                v[k]=add(v[k],dk)
                v[k+1]=add(v[k+1],scale_shift(dk,-1,g))
            d=v
    c=[]; coords=[{0:1} for _ in rs]
    for k in range(len(d)+1):
        if k:
            for i,r in enumerate(rs): coords[i]=add(coords[i],{r*k:1,r*k+1:-1})
        w={0:1}
        for v in coords: w=mul(w,v)
        c.append(w)
    n=[]
    for k in range(len(c)):
        v={}
        for j in range(min(k,len(d)-1)+1): v=add(v,mul(d[j],c[k-j]))
        n.append(v)
    assert n[0]=={0:1} and not n[-1] and not n[-2], rs
    return n

def eulerian(m):
    return {b:sum((-1)**j*comb(m+1,j)*(b-j+1)**m for j in range(b+1)) for b in range(m)}

def check(rs):
    n=numerator(rs)
    r=rs[0]; d=rs[1]-r; m=rs.count(r)
    exp=Fraction(r)+min(Fraction(1),Fraction(d,2))
    actual=min(Fraction(e,b) for b,nb in enumerate(n) if b for e,c in nb.items())
    assert actual==exp,(rs,actual,exp)
    face={b:c for b,nb in enumerate(n) for e,c in nb.items() if e==exp*b}
    if m>=2:
        expected=eulerian(m) if r==0 else {0:1,1:m-1}
    else:
        m2=rs.count(rs[1]); expected={0:1,2:-m2} if d==1 else {0:1,1:-1,2:-m2} if d==2 else {0:1,1:-1}
    assert face==expected,(rs,face,expected)
    if m==2:
        eval_neg={}
        for b,nb in enumerate(n): eval_neg=add(eval_neg,scale_shift(nb,(-1)**b,-r*b))
        assert eval_neg,rs
    if m==1 and (d>=3 or (d==1 and rs.count(rs[1])==1)):
        eval_one={}
        for b,nb in enumerate(n):
            for e,c in nb.items():
                e2=2*(Fraction(e)-exp*b)
                assert e2.denominator==1
                eval_one[e2.numerator]=eval_one.get(e2.numerator,0)+c
        eval_one={e:c for e,c in eval_one.items() if c}
        first=min(eval_one)
        assert (first,eval_one[first])==((2*(d-2),-rs.count(rs[1])) if d>=3 else (1,-1)), (rs,first,eval_one[first])

if __name__=='__main__':
    cases=[]
    for n in range(2,6):
        cases.extend(combinations_with_replacement(range(5 if n<=4 else 3),n))
    for rs in cases: check(rs)
    print(f'{len(cases)} exact numerator, face, and applicable ghost-evaluation checks PASS')
