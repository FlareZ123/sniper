#!/usr/bin/env python3
"""Certified Radon-moment upper bounds for signed distance energy on [-1,1]^2.
Python stdlib only. All interval operations use outward-rounded dyadic integers.
"""
from fractions import Fraction as Q
from math import factorial
import argparse
BITS=768
S=1<<BITS
class I:
    def __init__(self,l,h=None,raw=False):
        if raw: self.l,self.h=l,h; return
        a=Q(l); b=Q(l if h is None else h)
        self.l=a.numerator*S//a.denominator
        self.h=-((-b.numerator*S)//b.denominator)
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l,True)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-Q(b))
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        p=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(p)//S,-((-max(p))//S),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        assert b.l>0 or b.h<0, 'zero divisor interval'
        p=[Q(x*S,y) for x in (a.l,a.h) for y in (b.l,b.h)]
        lo,hi=min(p),max(p)
        return I(lo.numerator//lo.denominator,-((-hi.numerator)//hi.denominator),True)
    def __repr__(a):return f'[{float(Q(a.l,S)):.15g}, {float(Q(a.h,S)):.15g}]'

def add(a,b):
    c=a.copy()
    for i,v in b.items():c[i]=c.get(i,Q(0))+v
    return {i:v for i,v in c.items() if v}
def scale(a,q):return {i:v*q for i,v in a.items() if v*q}
def mul(a,b):
    c={}
    for i,v in a.items():
        for j,w in b.items():c[i+j]=c.get(i+j,Q(0))+v*w
    return {i:v for i,v in c.items() if v}
def shift(a,j):return {i+j:v for i,v in a.items()}
def legendre(n):
    return {n-2*k:Q((-1)**k*factorial(2*n-2*k),2**n*factorial(k)*factorial(n-k)*factorial(n-2*k)) for k in range(n//2+1)}
def harmonics(n):
    # cos(4l theta) = T_l(-2 z^2 + 4z -1), z=h^2
    c=[{0:Q(1)}]
    if n: c.append({2:Q(-2),1:Q(4),0:Q(-1)})
    while len(c)<=n:c.append(add(scale(mul(c[1],c[-1]),2),scale(c[-2],-1)))
    return c

def certified(r):
    # J_l = integral h^(1+2l) dtheta, theta 0..pi/4.
    # J_-1 = sum_{n>=0} 2^(-n-1)/(2n+1); tail bound.
    N=BITS+32
    t=sum((I(Q(1,(1<<(n+1))*(2*n+1))) for n in range(N)),I(0))
    t=t+I(0,Q(1,(1<<N)*(2*N+1)))
    J={0:I(1),-1:t}
    for l in range(-1,-2*r,-1):
        n=1+2*l;J[l-1]=(J[l]*n-I(1))/(2*(n-1))
    idx=[(j,k) for j in range(1,r+1) for k in range(j//2+1)]
    H=harmonics(r//2)
    Nvar=len(idx)
    G=[[I(0) for _ in range(Nvar+1)] for _ in range(Nvar+1)]
    for m in range(1,r+1):
        coeff={j:legendre(2*m-1)[2*j-1]/(2*j) for j in range(1,m+1)}
        # r_m/h = sum_j coeff_j (1-q_2j / h^2j)
        P=[scale(shift(H[k],-j),-coeff[j]) if j<=m else {} for j,k in idx]
        P.append({0:sum(coeff.values())})
        for i in range(Nvar+1):
            if not P[i]:continue
            for j in range(i,Nvar+1):
                if not P[j]:continue
                poly=mul(P[i],P[j]); v=sum((J[l]*q for l,q in poly.items()),I(0))*(2*(4*m-1))
                G[i][j]=G[i][j]+v
    # Schur complement of positive definite moment Gram, last row is constant.
    for i in range(Nvar):
        pivot=G[i][i];assert pivot.l>0, (r,i,pivot)
        for j in range(i+1,Nvar+1):
            for k in range(j,Nvar+1):G[j][k]=G[j][k]-G[i][j]*G[i][k]/pivot
    gap=G[-1][-1]
    upper=I(2)-gap
    return Nvar,gap,upper

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-r',type=int,default=15);a=p.parse_args()
    for r in range(1,a.max_r+1):
        n,g,u=certified(r)
        D=10**12; up=-((-u.h*D)//S)
        print(f'degree={2*r:2d} variables={n:3d} gap={g} upper <= {up//D}.{up%D:012d}',flush=True)
if __name__=='__main__':main()
