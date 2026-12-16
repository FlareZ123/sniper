#!/usr/bin/env python3
"""Exact PL approximants to nonaffine continuous almost-Golomb solutions.
The limit, not a finite approximation, satisfies the equation exactly.
All interval endpoints and residuals use fractions.Fraction.
"""
from fractions import Fraction as Q
from bisect import bisect_right
from math import floor
import argparse


def parts(p):
    z=[Q(0)]
    for t in p:z.append(z[-1]+t)
    assert z[-1]==1 and all(t>0 for t in p)
    return z


def step(X,Y,u,p):
    """F_n(U_j(x))=P_j(F_{n-1}^{-1}(x))."""
    U,P=parts(u),parts(p);s=len(p)
    xx=[];yy=[]
    for j in range(s):
        xx.extend(U[j]+u[j]*x for x in Y[:-1])
        yy.extend(P[j]+p[j]*y for y in X[:-1])
    return xx+[Q(1)],yy+[Q(1)]


def ev(X,Y,x):
    k=floor(x);x-=k
    j=bisect_right(X,x)-1
    return k+Y[j]+(Y[j+1]-Y[j])*(x-X[j])/(X[j+1]-X[j])


def run(p,depth):
    s=len(p);r=s*s;u=[Q(1,s)]*s;P=parts(p)
    A=(sum(P[:-1])-Q((s-1)*(s+2),2))/(r-1);B=-s*A
    rho=max(u+p)
    X=Y=[Q(0),Q(1)]
    print('r=',r,'p=',p,'A=',A,'B=',B)
    for n in range(1,depth+1):
        oldX,oldY=X,Y;X,Y=step(X,Y,u,p)
        assert len(X)==s**n+1 and all(a<b for a,b in zip(X,X[1:]))
        assert all(a<b for a,b in zip(Y,Y[1:]))
        # Every inverse subdivision breakpoint: the difference of two PL
        # functions attains its maximum absolute value on this finite union.
        residual=Q(s)*max(abs(ev(Y,X,x)-ev(oldY,oldX,x)) for x in set(Y+oldY))
        assert residual<=s*rho**(n-1)
        # Verify the original sliding sum exactly, over all breakpoints
        # of its difference from the inverse. The residual is 1-periodic.
        # phi(y-j)=F_n((y-j)/s+A)+B has cuts at y=s(x-A+k)+j.
        cuts={Q(0),Q(1)}|{(y+B)%1 for y in Y}
        for x in X:cuts.add((s*(x-A))%1)
        phi=lambda x:ev(X,Y,x/s+A)+B
        inv=lambda x:s*(ev(Y,X,x-B)-A)
        direct=max(abs(sum(phi(x-j) for j in range(r))-inv(x)) for x in cuts)
        assert direct==residual
        assert all(ev(X,Y,Q(j,s))==P[j] for j in range(s+1))
        print(n,len(X)-1,'exact residual',residual,'bound',s*rho**(n-1))
    return A,B


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--depth',type=int,default=8);a=p.parse_args()
    run([Q(1,3),Q(2,3)],a.depth)
    run([Q(1,4),Q(1,2),Q(1,4)],min(a.depth,6))
    run([Q(1,10),Q(2,10),Q(3,10),Q(4,10)],min(a.depth,5))
