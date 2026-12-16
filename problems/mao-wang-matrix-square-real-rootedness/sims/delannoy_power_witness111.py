#!/usr/bin/env python3
"""Exact integer sign certificates for Delannoy powers. No floating arithmetic."""
from math import comb

def row(n, r):
    D = [[sum(comb(i-k,j)*comb(k,j)*2**j for j in range(min(i-k,k)+1))
          for k in range(i+1)] for i in range(n+1)]
    a = [0]*n+[1]
    for _ in range(r):
        a = [sum(a[k]*D[k][j] for k in range(j,n+1)) for j in range(n+1)]
    return a

def hom(a, u, v, d=0):
    n = len(a)-1
    return sum(a[j]*(1 if d==0 else j if d==1 else j*(j-1))*u**(j-d)*v**(n-j)
               for j in range(d,n+1))

def laguerre(n,r,u,v):
    a=row(n,r)
    return hom(a,u,v,1)**2-hom(a,u,v)*hom(a,u,v,2)

def sample(n,r,b=256):
    a=row(n,r); points=[0]; sign=1
    for u in range(-1,-32*b,-1):
        z=hom(a,u,b)
        if sign*z<0:
            sign=-sign; points.append(u)
            if len(points)==n+1:return points
    raise AssertionError((n,r,points))

cases=[(3,n) for n in range(1,21)]+[(4,n) for n in range(1,7)]+[(r,n) for r in range(5,8) for n in range(1,5)]
for r,n in cases:
    points=sample(n,r)
    assert len(points)==n+1 and all(points[i]>points[i+1] for i in range(n))
    assert all((-1)**i*hom(row(n,r),u,256)>0 for i,u in enumerate(points))
    print(f'({r}, {n}, {points}),')
for n,r,u,v in [(21,3,-33,4),(7,4,-21,2),(5,5,-12,1),(5,6,-14,1),(5,7,-18,1)]:
    L=laguerre(n,r,u,v); assert L<0
    print(n,r,u,v,L)
