#!/usr/bin/env python3
"""Uniform rational two-disk certificate for d>=64, N=t+1>=N0.
All inequalities use rational arithmetic; failures are not classifications.
"""
from fractions import Fraction as Q
from math import comb,factorial
import sys
CS=tuple(map(Q,['1/10','1/5','3/10','1/3','2/5','1/2','3/5','2/3','7/10','3/4','4/5','17/20','9/10','19/20']))
class Cert:
    def __init__(self,d,N):
        self.d,self.N,self.fac=d,N,factorial(d)
        self.P={};self.U={};self.lo={};self.hi={}
    def B(self,n):return comb(self.N+n-1,n)
    def Pbound(self,n):
        if n not in self.P:
            a=Q(self.d*(self.d-1),2*self.B(n));assert a<1
            self.P[n]=1/(1-a)
        return self.P[n]
    def Ubound(self,n):
        if n not in self.U:
            N,d=self.N,self.d
            self.U[n]=Q(n*(N+n),(n+1)*(N+n-1))**d*self.Pbound(n-1)
        return self.U[n]
    def amps(self,n,c):
        d,N=self.d,self.N
        if n not in self.lo:
            self.lo[n]=Q(self.B(n)*(n+1)**n,(N+n)**n)**d/self.fac
            self.hi[n]=Q((n+1)**n,factorial(n))**d*self.Pbound(n)**(n+1)/self.fac
        return c**n*self.lo[n],c**n*self.hi[n]
    def rem(self,k,c):
        L=self.Ubound(k)/c if k>=2 else Q(0);R=c*self.Ubound(k+1)
        if max(L,R)>=1:return None
        left=L/(1-L);right=c/(1-R)
        return left+right,left+right+c/(k*(1-R)**2)
    def circles(self,k,c):
        u=self.rem(k,c)
        if u is None or u[1]>=1:return False,False
        lo,hi=self.amps(k,c)
        return hi*(1+u[0])<1,u[0]+1/lo<1
    def minimum(self,j,ci,co):
        c=Q(j,j+1);eps=Q(1,10*(j+1));a,b=c-eps,c+eps
        if ci>=a or b*self.Ubound(j+1)>=co:return None
        L=self.Ubound(j)/a if j>=2 else Q(0);R=b*self.Ubound(j+1)
        if max(L,R)>=1:return None
        omitted=L/(1-L)+b*R/(1-R)
        deriv=L/(1-L)+b*(Q(j+1,j)*R/(1-R)+R/(j*(1-R)**2))
        if deriv>=Q(1,10*j):return None
        lo,hi=self.amps(j,c);_,ub=self.amps(j,b)
        if hi/(j+1)+ub*omitted<1:return 1
        if lo*(Q(1,j+1)-omitted)>1:return -1
        return None
    def later(self,k):
        d,N=self.d,self.N;n=k+1
        if k>25 or self.B(2)<=d*(N-1) or self.Ubound(2)>=1:return False
        # All subsequent centered signs: base curvature>1.42, correction<.01.
        if Q(d*(d-1),2*self.B(k))>=Q(1,100):return False
        # Squared centered amplitude; monotone in N and n thereafter.
        a=(Q(self.B(n)**2)*Q(self.B(n-1),self.B(n+1))**n)**d/self.fac**2
        if a<=10000:return False
        # R_{J-2}/2<1.37 for seam; J>=27.
        if Q(d*(d-1),4*self.B(25))>=Q(137,100):return False
        return True
    def solve(self):
        inners={}
        for k in range(1,26):
            outer=[]
            for c in CS:
                i,o=self.circles(k,c)
                if i:inners[k]=c
                if o:outer.append(c)
            if not outer or not self.later(k):continue
            for co in outer:
                if k in inners and inners[k]<co:return k-k%2,k,k,'generic'
                j=k-1
                if j not in inners or inners[j]*self.Ubound(k)>=co:continue
                if j%2==0:return j,j,k,'even-break'
                sg=self.minimum(j,inners[j],co)
                if sg is not None:return j+1 if sg>0 else j-1,j,k,'min+' if sg>0 else 'min-'
        return None
if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3])
    for d in range(lo,hi+1):
        N=10*d*d
        for _ in range(8):
            a=Cert(d,N).solve()
            if a is not None:break
            N*=2
        print(d,N,a,flush=True)
