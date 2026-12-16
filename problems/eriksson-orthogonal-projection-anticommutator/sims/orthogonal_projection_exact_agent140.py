#!/usr/bin/env python3
"""Independent exact Jacobi-orthogonal integral audit, all four rank parities.

Uses polynomial or cosine moments of the ordered determinant after changing
variables in the beta=1 density. No author code, skew-operator identity, or
numerical quadrature is used. Odd Pfaffian moment columns in the cosine case
are divided by pi, which cancels in the ratio of partition functions.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
import argparse


def mul(p,q):
    z=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return tuple(z)


def powpoly(p,n):
    r=(F(1),)
    for _ in range(n): r=mul(r,p)
    return r


def add(p,q,c=1):
    z=list(p)+[F(0)]*max(0,len(q)-len(p))
    for j,b in enumerate(q): z[j]+=c*b
    return tuple(z)


def evalpoly(p,x):
    v=F(0)
    for a in reversed(p): v=v*x+a
    return v


def coscoef(p):
    z=[F(0)]*len(p)
    for k,a in enumerate(p):
        for j in range(k+1):
            z[abs(k-2*j)]+=a*F(comb(k,j),2**k)
    return tuple(z)


@lru_cache(None)
def skew_basis(k,l,trig):
    if not trig: return (F(1,k+1)-F(1,l+1))/ (k+l+2)
    if l==0: return F(2*(1-(-1)**k),k*k) if k else F(0)
    def intsin(j): return F(2,j) if j%2 else F(0)
    return -(intsin(l+k)+intsin(l-k))/l


def skew(p,q,trig):
    return sum((a*b*skew_basis(k,l,trig) for k,a in enumerate(p)
                for l,b in enumerate(q) if a and b),F(0))


def one(p,trig):
    return p[0] if trig else sum((a/F(k+1) for k,a in enumerate(p)),F(0))


def pf(A):
    """Independent recursive Pfaffian, sufficient for the small test orders."""
    @lru_cache(None)
    def go(I):
        if not I: return F(1)
        i=I[0]
        return sum(((-1)**(j+1)*A[i][I[j]]*go(I[1:j]+I[j+1:])
                    for j in range(1,len(I))),F(0))
    return go(tuple(range(len(A))))


def moments(alpha,beta,m):
    # Ignore all positive constant Jacobian factors, which cancel in ratios.
    trig=(alpha%2==0 and beta%2==0)
    if trig:
        u=(F(1,2),F(-1,2)); v=(F(1,2),F(1,2))
        rho=mul(powpoly(u,alpha//2),powpoly(v,beta//2))
    elif alpha%2==0:
        u=(F(0),F(0),F(1)); v=(F(1),F(0),F(-1))
        rho=mul((F(0),)*alpha+(F(1),),powpoly(v,(beta-1)//2))
    elif beta%2==0:
        u=(F(1),F(0),F(-1)); v=(F(0),F(0),F(1))
        rho=mul((F(0),)*beta+(F(1),),powpoly(u,(alpha-1)//2))
        # t increasing makes u decreasing; determinant orientation is a
        # common sign (-1)^(m choose 2), and cancels in the ratio.
    else:
        u=(F(0),F(1)); v=(F(1),F(-1))
        rho=mul(powpoly(u,(alpha-1)//2),powpoly(v,(beta-1)//2))
    B=[]
    p=rho
    for _ in range(m+2):
        B.append(coscoef(p) if trig else p)
        p=mul(p,u)
    S=[[skew(p,q,trig) for q in B] for p in B]
    L=[one(p,trig) for p in B]
    assert all(S[i][j]==-S[j][i] for i in range(len(B)) for j in range(len(B)))
    return S,L


def partition(S,L,m,f):
    A=[[sum((a*b*S[i+k][j+l] for k,a in enumerate(f) for l,b in enumerate(f)),F(0))
        for j in range(m)] for i in range(m)]
    if m%2:
        T=[sum((a*L[i+k] for k,a in enumerate(f)),F(0)) for i in range(m)]
        for row,t in zip(A,T): row.append(t)
        A.append([-t for t in T]+[F(0)])
    return pf(A)


def monic_gram(alpha,beta,m):
    moment=[F(factorial(alpha+k)*factorial(beta),factorial(alpha+beta+k+1))
            for k in range(2*m+1)]
    def dot(p,q):
        return sum((a*b*moment[i+j] for i,a in enumerate(p) for j,b in enumerate(q)),F(0))
    B=[]; norms=[]
    for j in range(m+1):
        p=(F(0),)*j+(F(1),)
        for q,N in zip(B,norms): p=add(p,q,-dot(p,q)/N)
        N=dot(p,p); assert N>0
        B.append(p); norms.append(N)
    return B,norms


def audit(alpha,beta,m):
    S,L=moments(alpha,beta,m)
    base=partition(S,L,m,(F(1),)); assert base
    B,N=monic_gram(alpha,beta,m)
    lam=lambda j:j*(j+alpha+beta+1)
    g=lam(m+1)-lam(m)
    points=[F(0),F(1,2)]+[F(j) for j in range(2,2*m+1)]
    assert len({t*(t-1) for t in points})==2*m+1
    for t in points:
        x=t*(t-1); z=t*t; y=(1-t)**2
        actual=partition(S,L,m,(x*x,-2*x-1,F(1)))/base
        predicted=sum((F(lam(m+1)-lam(j))*evalpoly(p,z)*evalpoly(p,y)/N[j]
                       for j,p in enumerate(B)),F(0))*N[m]/g
        assert actual==predicted,(alpha,beta,m,t,actual,predicted)
    return len(points)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--parameter-max',type=int,default=3)
    p.add_argument('--mmax',type=int,default=6); a=p.parse_args()
    count=0; tests=0; parity={}
    for alpha in range(a.parameter_max+1):
        for beta in range(a.parameter_max+1):
            for m in range(1,a.mmax+1):
                tests+=audit(alpha,beta,m); count+=1
                key=(alpha%2,beta%2,m%2); parity[key]=parity.get(key,0)+1
    print(f'PASS {count} exact polynomial identities, {tests} distinct-point comparisons')
    print('by (alpha parity,beta parity,m parity):',sorted(parity.items()))
