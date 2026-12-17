#!/usr/bin/env python3
"""Exact recurrence jump and a sparse primitive Fourier projection.
No sampling assumption: finite monic recurrence and exact polynomial jumps.
"""
from math import comb,isqrt,prod
from itertools import product
import time
import numpy as np
import sympy as sp
import check_level2145_agent40 as L

LEVEL=1861
R=761838257287
C=193707721
G=3
P=2*R*C
START=12

class Jump:
    def __init__(self,level):
        L.PRIMES=(level,)
        s=L.Symbols(level);H=s.matrix;n=H.shape[0];d=2*n
        assert s.cusps==2 and n==309 and s.genus==154
        print('constructed exact relative Hecke matrix',n,flush=True)
        raw=sp.Matrix(H.toarray()).charpoly().all_coeffs()
        assert all(a.is_Integer for a in raw)
        cp=list(map(int,raw));c=np.zeros(d+1,dtype=np.int64)
        for j,a in enumerate(cp):
            for k in range(min(2,n-j)+1):
                c[j+2*k]=(int(c[j+2*k])+a*comb(n-j,k)*2**k)%8
        assert c[0]==1 and 100*d<2**63
        S=np.zeros(d+1,dtype=np.int64);S[0]=d%8
        for t in range(1,d+1):
            S[t]=(-np.dot(c[1:t],S[t-1:0:-1])-t*c[t])%8
        # First d+1 terms independently cross-checked from the full matrix.
        x=2*np.eye(n,dtype=np.int64)%8;y=H.toarray()%8
        for t in range(d+1):
            assert S[t]==int(x.trace())%8,(t,S[t],int(x.trace())%8)
            x,y=y,(H@y-2*x)%8
        self.n=n;self.d=d;self.S=S[:d];self.c=c[1:][::-1].copy()
        self.one=np.zeros(d,dtype=np.int64);self.one[0]=1
        X=np.zeros(d,dtype=np.int64);X[1]=1;self.powers=[X]
        print('exact charpoly + Newton/direct trace agreement',d+1,flush=True)
    def mul(self,a,b):
        d=self.d;z=np.convolve(a,b)
        for j in range(len(z)-1,d-1,-1):
            v=int(z[j])%8
            if v:z[j-d:j]-=v*self.c
        return z[:d]%8
    def timesX(self,a):
        z=np.empty(self.d,dtype=np.int64);z[0]=0;z[1:]=a[:-1]
        return (z-int(a[-1])*self.c)%8
    def power(self,t):
        assert t>=0
        while len(self.powers)<t.bit_length():
            self.powers.append(self.mul(self.powers[-1],self.powers[-1]))
        a=self.one.copy();j=0
        while t:
            if t&1:a=self.mul(a,self.powers[j])
            j+=1;t>>=1
        return a
    def trace(self,t):
        z=int(np.dot(self.power(t),self.S))%8
        v=(z-(1+pow(2,t,8)))%8
        assert v%2==0
        return v//2
    def period(self,p):
        # Difference sequence from X^START (X^p-1) mod charpoly.
        z=(self.power(START+p)-self.power(START))%8
        for j in range(self.d):
            if int(np.dot(z,self.S))%8:return False,j
            z=self.timesX(z)
        return True,self.d


def main():
    start=time.time();r=R;c=C;m=(r-1)//2;n=r-1
    qs=(3,29,67,2551,8539)
    assert m==3**2*29*67*2551*8539 and all(q>1 and all(q%d for d in range(2,isqrt(q)+1)) for q in qs)
    assert r%4==3 and all(r%d for d in range(2,isqrt(r)+1))
    assert c%2 and all(c%d for d in range(2,isqrt(c)+1)) and c<r
    assert LEVEL%8 in (3,5) and all(LEVEL%d for d in range(2,isqrt(LEVEL)+1))
    assert pow(G,n,r)==1 and all(pow(G,n//q,r)!=1 for q in (2,)+qs)
    J=Jump(LEVEL)
    print('checking period',P,flush=True)
    ok,k=J.period(P);print('period check',ok,k,'seconds',time.time()-start,flush=True)
    assert ok
    const=(-2+J.trace(1)+2*int(pow(-7%LEVEL,(LEVEL-1)//2,LEVEL)==1))%4
    # For each coefficient y, evaluate W(y) by 2^(1+omega(m)) terms.
    # W=(1+X^m)F product_{q|m}(1+X^(2m/q)).
    shifts=[m]+[2*m//q for q in qs]
    ys=[pow(G,-sum(k*b for k,b in zip(shifts,bits)),r) for bits in product((0,1),repeat=len(shifts))]
    assert len(set(ys))==len(ys)
    inv=pow(c,-1,r)
    def f(y):
        a=(y*inv)%r;t=c*a
        if t%2==0:t+=c*r
        if t<13:t+=P
        assert t%2 and t%c==0 and t%r==y and t>=13
        v=(const-J.trace(t))%4;assert v%2==0
        return v//2
    for y in range(1,17):
        bits=[f(y*a%r) for a in ys]
        z=sum(bits)%2
        print('primitive projection coefficient',y,'weight',sum(bits),'parity',z,'seconds',time.time()-start,flush=True)
        if z:
            print('PASS: exact recurrence jump, period, primitive sign projection nonzero at y=',y,flush=True)
            break
    else:raise AssertionError('no nonzero coefficient at tested positions')

if __name__=='__main__':main()
