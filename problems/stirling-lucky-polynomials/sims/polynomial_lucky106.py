#!/usr/bin/env python3
"""Polynomial-time exact full lucky-polynomial enumeration (Agent106).
Uses nonnegative coefficient packing, so integer multiplication performs convolution.
"""
from functools import lru_cache
from math import comb, prod
import time

class Solver:
    def __init__(self,N):
        self.N=N;self.bits=5*(N+1)*(2*N+2).bit_length()+16
        self.q=1<<self.bits;self.mask=self.q-1
        self.d=(N-1)//2
        self.W=[[1]*(b//2+1) for b in range(N+1)]
        for b in range(N+1):
            for t in range(1,len(self.W[b])):self.W[b][t]=self.W[b][t-1]*(b-2*t+1)
    def decode(self,p):
        a=[]
        while p:a.append(p&self.mask);p>>=self.bits
        return tuple(a) or (0,)
    @lru_cache(None)
    def prefix(self,A,k):
        if A<2*k:return 0
        return self.K(A,1,k)+self.prefix(A-1,k)
    @lru_cache(None)
    def S(self,a,b,r):
        assert a>=2*r>=0 and b>=0 and a+b+1<=self.N
        ans=self.K(a,b+1,r)
        for t in range(b//2+1):
            w=self.W[b][t]
            for e in range(r+1):
                k=t+e
                if 2*k>a+b-1:break
                B=self.K(a-2*e,b-2*t,r-e)
                if B:ans+=w*comb(k,e)*B*self.prefix(a+b-1,k)
        return ans
    @lru_cache(None)
    def K(self,a,c,r):
        assert a>=2*r>=0 and c>=0 and a+c<=self.N,(a,c,r,self.N)
        if not c:return int(r==0)
        ans=self.K(a,c-1,r)<<self.bits
        if c>=2:ans+=(c-1)*self.S(a,c-2,r)
        if r:ans+=self.S(a-2,c,r-1)
        return ans
    @lru_cache(None)
    def T(self,a,c):
        d=self.d;T=[]
        for s in range(d+1):
            row={}
            for j in range(min(s,c//2)+1):
                t=s-j;b=c-2*j;w=comb(s,j)*self.W[c][j]
                if b==0:row[t]=row.get(t,0)+w;continue
                ap=a-2*t
                if ap<0:continue
                for r in range(ap//2+1):
                    k=t+r;assert k<=d
                    v=w*self.K(ap,b,r)
                    if v:row[k]=row.get(k,0)+v
            T.append(tuple(row.items()))
        return tuple(T)
    def aggregate(self,progress=False):
        N=self.N;d=self.d;L=[[[0]*(d+1) for _ in range(max(n,1))] for n in range(N+1)]
        L[0][0][0]=1;out=[];t0=time.time()
        for n in range(N+1):
            out.append(self.decode(sum(V[0] for V in L[n])))
            if progress:print('n',n,'elapsed',round(time.time()-t0,2),'K',self.K.cache_info().currsize,'T',self.T.cache_info().currsize,flush=True)
            if n==N:break
            suf=[0]*(d+1)
            # combine previous ending slacks >=a, then append group with first slack a
            for a in range(len(L[n])-1,-1,-1):
                for k,v in enumerate(L[n][a]):suf[k]+=v
                if not any(suf):continue
                for c in range(1,N-n+1):
                    r=a+c-1;V=L[n+c][r]
                    for s,row in enumerate(self.T(a,c)):
                        if 2*s>n+c:break
                        V[s]+=sum(p*suf[k] for k,p in row if suf[k])
        return out

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=32);p.add_argument('--check-k',type=int,default=10);a=p.parse_args()
    S=Solver(a.n)
    if a.check_k:
        from bounded_height106 import K as brute
        n=min(a.n,a.check_k);ct=0
        for x in range(n):
            for c in range(1,n-x+1):
                for r in range(x//2+1):
                    assert S.decode(S.K(x,c,r))==brute(x,c,r),(x,c,r,S.decode(S.K(x,c,r)),brute(x,c,r));ct+=1
        print('kernel cross-check',ct,'PASS',flush=True)
    rows=S.aggregate(True)
    total=1
    for n,p in enumerate(rows):
        if n:total*=2*n-1
        assert sum(p)==total,(n,sum(p),total)
        if n:assert len(p)==n+1 and p[0]==0
        print('ROW',n,*p,flush=True)
    print('PASS all row totals')

if __name__=='__main__':main()
