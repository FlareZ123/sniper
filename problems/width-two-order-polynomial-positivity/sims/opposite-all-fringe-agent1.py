#!/usr/bin/env python3
"""Finite Taylor formula and fixed-fringe scaling law for opposite generators."""
from fractions import Fraction as F
from math import comb, prod, factorial
from random import Random
from functools import lru_cache

@lru_cache(maxsize=16384)
def rising(x,n): return prod(range(x,x+n))
def full_dirichlet(p,q,B,A,C,k):
    L=B+p+q+2; M=A+C+k; T=0
    for i in range(k+1):
      for r in range(C+1):
       for s in range(A+1):
        f=comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(r+s)*comb(C,r)*comb(A,s)*comb(k+r+s,i+r)
        T+=f*rising(q+1,i+r)*rising(p+1,k-i+s)*rising(L+k+r+s,A+C-r-s)
    return F(T,(L-1)*rising(L,M))
def taylor(p,q,B,A,C,k):
    S=p+q+2; L=S+B; M=k+A+C; den=rising(L,M); T=0
    for degree,other,shape in [(C,A,q+1),(A,C,p+1)]:
        for j in range(degree):
            n=M-j
            for r in range(j+1):
                f=(-1)**r*comb(degree,j-r)
                for a in range(min(n,degree-j+r)+1):
                    e=n-a+r
                    T-=f*(-1)**a*comb(degree-j+r,a)*comb(n-a+r,r)*rising(shape,e)*rising(L+e,M-e)
    for i in range(A):
        for j in range(C):
            d=A+C-i-j; n=k+d
            for r in range(j+1):
              for s in range(i+1):
                m=r+s
                f=(-1)**m*comb(C,j-r)*comb(A,i-s)*comb(m,r)
                inner=0
                for a in range(min(n,d+m)+1):
                    e=n-a+m
                    inner+=(-1)**a*comb(d+m,a)*comb(n-a+m,m)*rising(S,e)*rising(L+e,M-e)
                T+=F(f*inner*rising(q+1,r)*rising(p+1,s),rising(S,m))
    return T/((L-1)*den)
def taylor_poles(p,q,B,A,C,k):
    S=p+q+2; L=S+B; M=k+A+C; out=F(0)
    for degree,other,shape in [(C,A,q+1),(A,C,p+1)]:
        for j in range(degree):
            n=M-j;d=degree-j
            for r in range(j+1):
                f=(-1)**r*comb(degree,j-r)
                for a in range(d,d+r+1):
                    e=n-d
                    out-=F(f*(-1)**a*comb(d+r,a)*comb(n+a-d,a-d)*rising(shape,e)*rising(L-shape,a),rising(L,e+a))
    for i in range(A):
      for j in range(C):
        d=A+C-i-j;n=k+d
        for r in range(j+1):
          for s in range(i+1):
            m=r+s
            f=(-1)**m*comb(C,j-r)*comb(A,i-s)*comb(m,r)
            inner=sum(F((-1)**a*comb(d+m,a)*comb(n+a-d,a-d)*rising(S,k)*rising(B,a),rising(L,k+a)) for a in range(d,d+m+1))
            out+=F(f*rising(q+1,r)*rising(p+1,s),rising(S,m))*inner
    return out/(L-1)
def phase(alpha,beta,kappa,B,A,C):
    s=alpha+beta;x=F(beta,s);y=1-x;t=F(kappa,s);z=t/(1+t)
    H=F(0)
    for r in range(C):
      for u in range(A):
        n=r+u
        H+=comb(C,r+1)*comb(A,u+1)*comb(n,r)*x**r*y**u*sum(F((-1)**(n+j)*comb(n+2,j)*rising(B+2,j-2),factorial(j-2))*z**(j-2) for j in range(2,n+3))
    return F(B*(B+1),s**3)/(1+t)**(B+2)*H
def one_sided_phase(alpha,beta,kappa,B,C):
    s=alpha+beta;x=F(beta,s);y=1-x;t=F(kappa,s)
    G=sum(F(comb(C,ell)*rising(B,ell),factorial(ell-1))*x**(ell-1)*y**(C-ell)*t**(ell-1)*((ell-1)-t*(B+1))/(1+t)**(ell+1) for ell in range(1,C+1))
    return -G/(s**3*t*(1+t)**B)
rng=Random(291462)
for _ in range(500):
    p,q,B,A,C,k=rng.randrange(10),rng.randrange(10),rng.randrange(1,6),rng.randrange(1,6),rng.randrange(1,6),rng.randrange(10)
    x=full_dirichlet(p,q,B,A,C,k)
    assert x==taylor(p,q,B,A,C,k)==taylor_poles(p,q,B,A,C,k),(p,q,B,A,C,k,x,taylor(p,q,B,A,C,k),taylor_poles(p,q,B,A,C,k))
print('500 exact tests of Taylor and pole formulae versus general Dirichlet sum passed.')
for _ in range(100):
    alpha,beta,kappa,B,C=(rng.randrange(1,8) for _ in range(5))
    assert phase(alpha,beta,kappa,B,1,C)==one_sided_phase(alpha,beta,kappa,B,C)
print('100 exact tests of equality with one-sided phase polynomial passed.')
for alpha,beta,kappa,B,A,C in [(1,5,1,1,1,2),(4,1,1,1,1,2),(1,8,2,3,1,4),(1,2,5,3,1,4),(1,9,1,2,1,5),(2,9,2,3,1,5),(1,5,3,1,1,1),(1,1,1,1,2,2),(1,1,3,1,2,2),(1,9,1,3,2,3),(1,20,1,2,3,4),(1,1,10,3,4,4)]:
    limit=phase(alpha,beta,kappa,B,A,C)
    print('ray', (alpha,beta,kappa,B,A,C),'limit',float(limit))
    if limit:
      for h in (1000,1500):
        a=taylor_poles(alpha*h,beta*h,B,A,C,kappa*h)*h**3
        assert a*limit>0
        assert abs(a/limit-1)<F(1,4),(alpha,beta,kappa,B,A,C,h,float(a),float(limit))
print('Exact large-ray diagnostics passed.')
