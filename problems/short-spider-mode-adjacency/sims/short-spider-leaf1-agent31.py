#!/usr/bin/env python3
"""Exact certificates for the finite parts of short-spider length-one theorem."""
from fractions import Fraction as F
from math import comb

def mul(A,B):
    p=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): p[i+j]+=a*b
    return p

def at(p,i): return p[i] if 0<=i<len(p) else 0
def add(A,B): return [at(A,i)+at(B,i) for i in range(max(len(A),len(B)))]
def power(P,n):
    r=[1]
    for _ in range(n):r=mul(r,P)
    return r
def modes(P): return tuple(i for i,v in enumerate(P) if v==max(P))

def check():
    A=B=[1]
    small=mid=exceptional=0
    for c in range(256):
        if c<8:
            V=[0]+B
            for i in range(2*c+3):
                for t in range(i+2):
                    n=i-t
                    ft=sum(comb(t,r)*comb(t-r,s)*(
                        at(A,n+s)*at(A,n+r)-at(A,n+s+1)*at(A,n+r-1))
                        for r in range(t+1) for s in range(t-r+1))
                    lt=(2*at(A,n)*at(V,i)-at(A,n+1)*at(V,i-1)
                        -at(A,n-1)*at(V,i+1)+at(A,n-1)*at(V,i)
                        -at(A,n)*at(V,i-1))
                    dv=(at(V,i)**2-at(V,i-1)*at(V,i+1)) if t==0 else 0
                    assert ft+lt+dv>=0,(c,i,t)
                    small+=1
        else:
            for i in range(2,2*c+1):
                rp=F(A[i-1],A[i-2]); r=F(A[i],A[i-1]); rn=F(at(A,i+1),A[i])
                qp=F(B[i-2],A[i-2]); q=F(B[i-1],A[i-1]); qn=F(B[i],A[i])
                delta=qp-q
                L0=r+2*q-(r+1)*qp/rp
                K=q-r*qn-r*rn
                assert qp<=rp and delta>=0
                assert (r-rn)*rp>=delta*(rn+1),(c,i,'curvature')
                assert L0>=0 and L0+K/rp>=0,(c,i,'boundary')
                mid+=1
        A=mul(A,[1,3,2]); B=mul(B,[1,3,1])
    for a,dmax in [(2,5),(3,8)]:
        for d in range(dmax):
            S=mul(power([1,2],d+1),add(power([1,1],a),[0,1]))
            T=mul(power([1,2],d),add(power([1,1],a+1),[0,1]))
            assert min(abs(i-j) for i in modes(S) for j in modes(T))<=1
            exceptional+=1
    print('binomial determinant coefficients (c=0..7):',small)
    print('rational sufficient-condition rows (c=8..255):',mid)
    print('exceptional c=0 mode comparisons:',exceptional)

if __name__=='__main__': check()
