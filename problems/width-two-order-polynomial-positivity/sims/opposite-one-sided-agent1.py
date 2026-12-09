#!/usr/bin/env python3
"""Exact replay of the one-sided fringe O(C^2) formula and phase theorem."""
from fractions import Fraction as F
from math import comb, prod, factorial
from random import Random

def rising(x,n): return prod(range(x,x+n))
def closed(p,q,B,C,k):
    S=p+q+2; L=S+B; M=k+C+1
    plus=comb(k+C,C-1)*rising(q+1,k+1)*rising(p+B+1,C)+rising(p+1,k+C)*(q+B+1)
    correction=F(0)
    for ell in range(1,C+1):
        H=F(comb(k+ell-1,ell-1)*rising(q+1,ell-1)*rising(p+1,C-ell),(k+1)*rising(S,C-1))
        correction+=H*sum(comb(C,j)*comb(j-1,ell-1)*rising(S,k+C-j)*rising(B,j)*((ell-1)*(L+k+C)-(k+ell)*(B+j)) for j in range(ell,C+1))
    return (plus-correction)/((L-1)*rising(L,M))
def dirichlet(p,q,B,C,k):
    L=B+p+q+2; M=C+k+1; T=0
    for i in range(k+1):
      for r in range(C+1):
       for s in range(2):
        f=comb(i+C-1,C-1)*(-1)**(r+s)*comb(C,r)*comb(k+r+s,i+r)
        T+=f*rising(q+1,i+r)*rising(p+1,k-i+s)*rising(L+k+r+s,C+1-r-s)
    return F(T,(L-1)*rising(L,M))
def rook(p,q,B,C,k):
    m=p+B+q+1;n=k+C+1; a=p+1;c=a+B;d=k+2
    old=[[1]+[0]*min(m,n) for _ in range(n+1)]
    for i in range(1,m+1):
        new=[[1]+[0]*min(m,n)]
        for j in range(1,n+1):
            prev=old[j];left=new[-1];diag=old[j-1]
            inc=not (j<=1 and i>=a) and not (i<=c and j>=d)
            row=[1]+[prev[z]+left[z]-diag[z]+(diag[z-1] if inc else 0) for z in range(1,min(m,n)+1)]
            new.append(row)
        old=new
    N=m+n
    return sum((F((-1)**j*val,N*comb(N-1,j)) for j,val in enumerate(old[-1])),F(0))
def phase(alpha,beta,kappa,B,C):
    s=alpha+beta; x=F(beta,s); y=1-x; t=F(kappa,s)
    G=sum(F(comb(C,ell)*rising(B,ell),factorial(ell-1))*x**(ell-1)*y**(C-ell)*t**(ell-1)*((ell-1)-t*(B+1))/(1+t)**(ell+1) for ell in range(1,C+1))
    return -G/(s**3*t*(1+t)**B)
rng=Random(851041)
for _ in range(500):
    p,q,B,C,k=rng.randrange(12),rng.randrange(12),rng.randrange(1,8),rng.randrange(1,9),rng.randrange(15)
    a=closed(p,q,B,C,k);b=dirichlet(p,q,B,C,k);c=rook(p,q,B,C,k)
    assert a==b==c,(p,q,B,C,k,a,b,c)
    S=p+q+2
    if max((ell-1)*(S+C-ell-1) for ell in range(1,C+1)) <= (B+1)*(k+1):
        assert a>0
print('500 exact three-way tests and finite sufficient positivity criterion passed.')
for alpha,beta,kappa,B,C in [(1,5,1,1,2),(4,1,1,1,2),(1,8,2,3,4),(1,2,5,3,4),(1,9,1,2,5),(2,9,2,3,5),(1,5,3,1,1)]:
    limit=phase(alpha,beta,kappa,B,C)
    print('ray', (alpha,beta,kappa,B,C),'limit', float(limit))
    for h in (500,1000):
        x=closed(alpha*h,beta*h,B,C,kappa*h)*h**3
        assert x*limit>0
        assert abs(x/limit-1)<F(1,4),(alpha,beta,kappa,B,C,h,float(x),float(limit))
print('14 exact ray diagnostics passed.')
