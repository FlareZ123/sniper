#!/usr/bin/env python3
"""Exact tests for section-depth-spectrum-agent23.md; standard library only."""
from itertools import combinations
from math import comb, gcd
from functools import reduce
from fractions import Fraction
import random

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def kernel(d,j):
    return (j+1)*(d-j-2) if 0<=j<=d-3 else 0

def det3(rows):
    a,b,c=rows
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))

def equation(triple):
    rows=[(x*x+y*y,x,y,1) for x,y in triple]
    v=[(-1)**i*det3([[row[j] for j in range(4) if j!=i] for row in rows])
       for i in range(4)]
    g=reduce(gcd,v)
    assert g>0
    v=tuple(a//g for a in v)
    return v if next(a for a in v if a)!=abs(next(a for a in v if a)) else tuple(-a for a in v)

def data(points):
    equations={equation(t) for t in combinations(points,3)}
    result=[]
    for a,b,c,d in equations:
        vals=[a*(x*x+y*y)+b*x+c*y+d for x,y in points]
        on=frozenset(i for i,v in enumerate(vals) if v==0)
        pos=frozenset(i for i,v in enumerate(vals) if v>0)
        neg=frozenset(i for i,v in enumerate(vals) if v<0)
        assert len(on)>=3
        result.append((on,pos,neg))
    return result

def check(points, weighted=False):
    m=len(points)
    D=data(points)
    coeff=[0]*max(0,m-2)
    for on,pos,neg in D:
        d=len(on)
        for side in (pos,neg):
            h=len(side)
            for j in range(d-2):
                coeff[h+j]+=kernel(d,j)
    assert coeff==[2*kernel(m,k) for k in range(max(0,m-2))], (points,coeff)
    if weighted:
        # Exact facet count for every subset T, and arbitrary product probabilities.
        prob=[Fraction((i%5)+1,7) for i in range(m)]
        left=right=Fraction(0)
        for mask in range(1<<m):
            T=frozenset(i for i in range(m) if mask>>i&1)
            lhs=sum(max(0,len(T&on)-2) for on,pos,neg in D
                    for side in (pos,neg) if not T&side)
            rhs=2*max(0,len(T)-2)
            assert lhs==rhs,(points,T,lhs,rhs)
            w=Fraction(1)
            for i,p in enumerate(prob):
                w*=p if i in T else 1-p
            left+=w*lhs
            right+=w*rhs
        assert left==right
        # Independently calculate the expectation using side/boundary independence.
        factored=Fraction(0)
        for on,pos,neg in D:
            masses=[Fraction(1)]
            for i in on:
                p=prob[i]
                masses=[(masses[k]*(1-p) if k<len(masses) else 0)
                        +(masses[k-1]*p if k>0 else 0)
                        for k in range(len(masses)+1)]
            boundary=sum(max(0,k-2)*w for k,w in enumerate(masses))
            for side in (pos,neg):
                w=Fraction(1)
                for i in side:
                    w*=1-prob[i]
                factored+=w*boundary
        assert factored==right
    # Finite bin inequality for all r; degree-two sections can only add to rb.
    for r in range(8,m+2):
        width=r//4
        bins={}
        for on,pos,neg in D:
            d=len(on)
            h=min(len(pos),len(neg))
            if d>=r:
                bins.setdefault(h//width*width,[]).append((d,h))
        for a,pairs in bins.items():
            k=a+2*width-1
            assert 0<=k<=m-3
            assert all(16*kernel(d,k-h)>=r*d for d,h in pairs)
            assert r*sum(d for d,h in pairs)<=32*(k+1)*(m-k-2)
        assert r*sum(d for pairs in bins.values() for d,h in pairs)<=32*sum(
            (a+2*width)*(m-a-2*width-1) for a in bins)
    return len(D)

def main():
    for d in range(3,81):
        for a in range(3,d+2):
            assert sum(kernel(d,j)*choose(d-3-j,a-3) for j in range(d-2))==(a-2)*choose(d,a)
    cases=sections=0
    grid=[(x,y) for x in range(3) for y in range(3)]
    for mask in range(1<<len(grid)):
        pts=[p for i,p in enumerate(grid) if mask>>i&1]
        sections+=check(pts,weighted=True)
        cases+=1
    extra=[
        [(i,0) for i in range(21)],
        [(x,y) for x in range(-2,3) for y in range(-2,3)],
        [(x,y) for x in range(-5,6) for y in range(-5,6) if x*x+y*y==25],
        [(i,i*i) for i in range(1,21)],
        [(x,y) for x in range(-4,5) for y in range(-4,5)
         if x*x+y*y in (5,10,13,16)],
    ]
    rng=random.Random(2315)
    universe=[(x,y) for x in range(-8,9) for y in range(-8,9)]
    extra.extend(rng.sample(universe,rng.randrange(3,20)) for _ in range(120))
    for pts in extra:
        sections+=check(pts,weighted=len(pts)<=9)
        cases+=1
    print(f"PASS: binomial transform d<=80; {cases} exact point sets; {sections} distinct section occurrences; full coefficients, weighted facet identities and depth bins")

if __name__=="__main__":
    main()
