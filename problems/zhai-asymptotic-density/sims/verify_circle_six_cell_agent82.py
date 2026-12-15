#!/usr/bin/env python3
"""Exhaustive integer/rational certificates for five/six-cell hybrid moments.

This is a finite proof of the chamber inequalities, not a sampled search.
See ../im-results/circle-six-cell-agent82.md for reduction to these checks.
Only the standard library is needed.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd,lcm

SHAPES = [
    ("32", [(0,0),(1,0),(2,0),(0,1),(1,1)], False),
    ("42", [(0,0),(1,0),(2,0),(3,0),(0,1),(1,1)], False),
    ("33", [(0,0),(1,0),(2,0),(0,1),(1,1),(2,1)], False),
    ("321-equal", [(0,0),(1,0),(2,0),(0,1),(1,1),(0,2)], True),
]
EXPECTED = {
    "32": [(6,55,F(36),0),(6,64,F(32),0),(6,55,F(56),0)],
    "42": [(6,230,F(72),0),(6,259,F(8),0),(12,222,F(288,11),1),(12,179,F(1248,5),0)],
    "33": [(6,230,F(72),0),(12,259,F(288),0),(12,221,F(288),0)],
    "321-equal": [(12,48,F(288),0),(12,43,F(144),0),(12,30,F(144),0),(12,24,F(288),0)],
}

def dot(p,v):
    return p[0]*v[0]+p[1]*v[1]

def chambers(cells):
    rays={(1,0),(0,1)}
    for p,q in product(cells,repeat=2):
        dx,dy=p[0]-q[0],p[1]-q[1]
        if dx*dy<0:
            g=gcd(abs(dx),abs(dy))
            rays.add((abs(dy)//g,abs(dx)//g))
    rays=sorted(rays,key=lambda v:F(v[1],v[0]) if v[0] else F(10**6))
    for r,s in zip(rays,rays[1:]):
        R=max(dot(p,r) for p in cells)
        S=max(dot(p,s) for p in cells)
        K=lcm(6,R,S)
        v=[(0,0),(r[0]*K//R,r[1]*K//R),(s[0]*K//S,s[1]*K//S)]
        mid=(r[0]+s[0],r[1]+s[1])
        order=sorted(range(len(cells)),key=lambda i:dot(cells[i],mid))
        assert len({dot(p,mid) for p in cells})==len(cells)
        yield r,s,K,v,order

def certificate(cells,equal,K,verts,order):
    n=len(cells)
    rank={i:r for r,i in enumerate(order)}
    edges=[(i,j) for i in range(n) for j in range(n)
           if i!=j and all(cells[i][k]<=cells[j][k] for k in (0,1))]
    total=exceptions=0
    smallest=None
    for a in product(*(range(rank[i],n) for i in range(n))):
        if any(a[i]>a[j] for i,j in edges):
            continue
        if equal and not (a[1]==a[2]==a[4]):
            continue
        # A nonzero cap at rank a[i] has l=1-C, C=cost of target.
        # For a barycentric vertex with coordinates scaled by K:
        # l=(K-C_K)/K, second factor=(K/3-2c_K+C_K)/(2K).
        factors=[]
        for i,t in enumerate(a):
            p,q=cells[i],cells[order[t]]
            factors.append([(K-dot(q,v),K//3-2*dot(p,v)+dot(q,v)) for v in verts])
        def coeff(i,j):
            return sum(L[i][0]*L[j][1]+(L[j][0]*L[i][1] if i!=j else 0)
                       for L in factors)
        A,B,C,X,Y,Z=(coeff(i,j) for i,j in ((0,0),(1,1),(2,2),(0,1),(0,2),(1,2)))
        assert A>0 and B>=0 and C>=0 and Z>=0
        xx,yy=min(X,0),min(Y,0)
        assert B or not xx
        assert C or not yy
        residual=F(A)-F(xx*xx,4*(B or 1))-F(yy*yy,4*(C or 1))
        if residual<=0:
            # Positive-definite full 2x2 square completion, retaining Z.
            exceptions+=1
            den=4*B*C-Z*Z
            assert B>0 and den>0
            residual=F(A)-F(C*X*X-Z*X*Y+B*Y*Y,den)
        assert residual>0,(cells,a,A,B,C,X,Y,Z,residual)
        smallest=residual if smallest is None else min(smallest,residual)
        total+=1
    assert total>0
    return K,total,smallest,exceptions

def main():
    all_cases=0
    for name,cells,equal in SHAPES:
        got=[]
        for r,s,K,v,o in chambers(cells):
            result=certificate(cells,equal,K,v,o)
            got.append(result)
            all_cases+=result[1]
            print(name,r,s,"K, assignments, min-residual, full-square:",result)
        assert got==EXPECTED[name],(name,got,EXPECTED[name])
    print("All",all_cases,"exact full-support cap assignments certified.")
if __name__=="__main__":
    main()
