#!/usr/bin/env python3
"""Explicit finite cutoff for the normalized quotient curvature approximation."""
from fractions import Fraction as F
from math import ceil
import argparse

def cutoff(g, eta):
    assert g>=2 and eta>0
    s=g-1
    kappa=F(4,g*g)
    B=3*(4/kappa)**2
    T=ceil(2/kappa)
    while True:
        X=s*T
        M=s*(g-1)+4*X
        N=M*M+M
        E0=F(3*(1+2*T)**2,2**int(kappa*T))
        A=g*s*s*B*B*E0
        if A<=F(1,2) and A*A*(29*M*M+25*M+4)<=eta/4:break
        T*=2
    k=3
    while F(M*M+2*M+N+(1+4*g*N)*k,2**k)>eta/4:k+=1
    eps=F(1,2**k*12*X*(1+2*X)**2)
    return T,k,eps,ceil(X/eps)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('g',type=int)
    p.add_argument('eta',type=F)
    a=p.parse_args()
    T,k,eps,B0=cutoff(a.g,a.eta)
    print('T=',T,'k=',k,'epsilon=',eps,'B0=',B0)
