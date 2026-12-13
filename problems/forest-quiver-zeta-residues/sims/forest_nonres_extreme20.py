#!/usr/bin/env python3
"""Exact unique maximal-component exterior test for distance-four extreme sectors."""
from forest_nonres_connector20 import cyc2,cyclo,phi,rem_monomial,M
from math import gcd
from functools import lru_cache

class Fiber:
    def __init__(self,K):
        self.K=K;h=gcd(M,K);t=K//h;v=M//h;N=cyc2(t)
        while gcd(N,K)>1:N//=gcd(N,K)
        assert N>1 and gcd(N,K)==1 and pow(2,t,N)==1
        hs=h;hc=1
        for p in (3,11):
            if t%p:
                while hs%p==0:hs//=p;hc*=p
        c=pow(2,pow(v*hc,-1,t),N)
        self.N=N;self.hs=hs;self.hc=hc;self.c=c;self.D=hs*phi(hc)
        self.powers=[pow(c,k,N) for k in range(K//hs)]
    def nonzero(self,terms):
        ans=[0]*self.D
        for coeff,e in terms:
            k,r=divmod(e%self.K,self.hs)
            z=coeff*self.powers[k]%self.N
            for j,a in enumerate(rem_monomial(self.hc,k%self.hc)):
                ans[r*phi(self.hc)+j]=(ans[r*phi(self.hc)+j]+z*a)%self.N
        return any(ans)

def check(w,a,s,R):
    L=(1089-w)//2;center=(363-w)//2;b=L-a
    assert w%2 and 0<a<L and center>w
    # Source A, short sink B, middle C, long sink D, using original exponents.
    if s==0:E=(a-M,w+M,b,center+M)
    else:E=(b-M,center+M,a,w+M)
    assert sum(E)==1815
    A,B,C,D=E
    terms=[(1,0),(-1,-(2*A+B+C)),(-1,-(2*A+B+C+D)),
           (-1,-(2*A+B+2*C+D)),(1,-(3*A+B+2*C+D)),(1,-(3*A+2*B+2*C+D))]
    return R.nonzero(terms)

def main():
    count=0;bad=[]
    for w in range(73,121,2):
        R=Fiber(4356-w)
        for a in range(1,(1089-w)//2):
            for s in (0,1):
                count+=1
                if not check(w,a,s,R):bad.append((w,a,s))
    print('EXACT',count,'one-leaf exterior mass/orientation cases;',len(bad),'survivors',bad)

if __name__=='__main__':main()
