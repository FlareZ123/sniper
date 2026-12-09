#!/usr/bin/env python3
"""Exact replay of the A=1,C=2 opposite-generator sign formula."""
from fractions import Fraction as F
from math import comb, prod
from random import Random

def rising(x, n):
    return prod(range(x, x+n))

def closed(p,q,B,k):
    S=p+q+2; L=S+B
    bracket=F(q-2*p-B-2*k-3)+F((1-B)*k*(q+1),S)
    T=(k+2)*rising(q+1,k+1)*(B+p+1)*(B+p+2) + rising(p+1,k+2)*(B+q+1)-rising(S,k)*B*(B+1)*bracket
    return T/((L-1)*rising(L,k+3))

def dirichlet(p,q,B,k):
    L=B+p+q+2; A,C=1,2
    T=0
    for i in range(k+1):
      for r in range(C+1):
       for s in range(A+1):
        f=comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(r+s)*comb(C,r)*comb(A,s)*comb(k+r+s,i+r)
        T+=f*rising(q+1,i+r)*rising(p+1,k-i+s)*rising(L+k+r+s,A+C-r-s)
    return F(T,(L-1)*rising(L,k+A+C))

# Independent increasing-rook DP on incomparable cells.
def rook(p,q,B,k):
    m=p+B+q+1;n=k+3; a=p+1;c=a+B;d=k+2
    old=[[1]+[0]*min(m,n) for _ in range(n+1)]
    for i in range(1,m+1):
        new=[[1]+[0]*min(m,n)]
        for j in range(1,n+1):
            prev=old[j]; left=new[-1]; diag=old[j-1]
            inc=not (j<=1 and i>=a) and not (i<=c and j>=d)
            row=[1]+[prev[z]+left[z]-diag[z]+(diag[z-1] if inc else 0) for z in range(1,min(m,n)+1)]
            new.append(row)
        old=new
    N=m+n
    return sum((F((-1)**j*val,N*comb(N-1,j)) for j,val in enumerate(old[-1])), F(0))

rng=Random(641829)
for _ in range(500):
    p,q,B,k=rng.randrange(12),rng.randrange(12),rng.randrange(1,8),rng.randrange(15)
    assert closed(p,q,B,k)==dirichlet(p,q,B,k)==rook(p,q,B,k),(p,q,B,k)
p,q,B,k=79,348,1,85
x=closed(p,q,B,k)
assert x==dirichlet(p,q,B,k)<0
print('500 exact three-way tests; 517-element witness c1 =', x)
h=128
assert 56*h**3*F(6,7)**h + 54*h**2*F(2,7)**h < 1
assert F(h+1,h)**3*F(6,7)<1 and F(h+1,h)**2*F(2,7)<1
for h in (128,129,160,256):
    assert closed(h,5*h,1,h)==dirichlet(h,5*h,1,h)<0
print('All-h>=128 uniform certificate passed (base inequalities and monotonic ratios).')
