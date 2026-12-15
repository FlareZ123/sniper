#!/usr/bin/env python3
"""Certify whole d intervals with a common explicit N cutoff.
Uses endpoint/mode inequalities in d, not a sampled d sweep.
"""
from fractions import Fraction as Q
from math import comb,factorial
from odd_large_d_edge140 import Cert
import sys
class Range(Cert):
    def __init__(self,a,b,N):
        super().__init__(a,N)
        self.a,self.b=a,b
        self.facs={a:factorial(a),b:factorial(b)}
    def fac_at(self,d):
        if d not in self.facs:self.facs[d]=factorial(d)
        return self.facs[d]
    def bounds(self,x):
        # x^d/d! is unimodal, and its minimum over [a,b] is at an endpoint.
        a,b=self.a,self.b;m=max(a,min(b,x.numerator//x.denominator))
        return min(x**a/self.fac_at(a),x**b/self.fac_at(b)),x**m/self.fac_at(m)
    def Pbound(self,n):
        if n not in self.P:
            a=Q(self.b*(self.b-1),2*self.B(n));assert a<1
            self.P[n]=1/(1-a)
        return self.P[n]
    def Ubound(self,n):
        if n not in self.U:
            N=self.N
            self.U[n]=Q(n,n+1)**self.a*self.Pbound(n-1)/(1-Q(self.b,N+n-1))
        return self.U[n]
    def amps(self,n,c):
        N=self.N
        if n not in self.lo:
            lo,hi=self.bounds(Q((n+1)**n,factorial(n)))
            self.lo[n]=lo*(1-Q(self.b*n*(n+1),2*(N+n)))
            self.hi[n]=hi*self.Pbound(n)**(n+1)
        return c**n*self.lo[n],c**n*self.hi[n]
    def later(self,k):
        N=self.N;n=k+1
        if k>25 or self.B(2)<=self.b*(N-1) or self.Ubound(2)>=1:return False
        if Q(self.b*(self.b-1),2*self.B(k))>=Q(1,100):return False
        x=Q((n*(n+1))**n,factorial(n)**2)
        if min(x**a/self.fac_at(a)**2 for a in (self.a,self.b))*(1-Q(self.b*n*n,N+n-1))<=10000:return False
        if Q(self.b*(self.b-1),4*self.B(25))>=Q(137,100):return False
        return True

def run(a,b):
    N=10*b*b
    z=Range(a,b,N).solve()
    if z is not None:
        print(a,b,N,z,flush=True);return
    if a==b:
        for _ in range(7):
            N*=2;z=Range(a,b,N).solve()
            if z is not None:break
        print(a,b,N,z,flush=True);return
    m=(a+b)//2;run(a,m);run(m+1,b)
if __name__=='__main__':
    a,b=map(int,sys.argv[1:3]);run(a,b)
