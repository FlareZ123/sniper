#!/usr/bin/env python3
"""Exact independent regressions for the asymmetric Tutte-axis region.
No external dependencies. Rank tables come from GF(2) elimination;
Tutte evaluations are rank sums, not the proof's class recurrence.
"""
from fractions import Fraction as F
from math import comb
from random import Random
from collections import Counter

def allowed(a,b):
    if min(a,b)<=1: return False
    u,v=a-1,b-1
    for a,b,u,v in [(a,b,u,v),(b,a,v,u)]:
        h=1
        while True:
            D=a*b**h-u-h*h*v
            if D<0 or D*D<4*h*h*u*v: return False
            if b*h*h>(h+1)**2: break
            h+=1
    return True

def ranks(cols):
    n=len(cols); R=[0]*(1<<n)
    for s in range(1,1<<n):
        B={}; x=s
        while x:
            j=(x&-x).bit_length()-1; x&=x-1; v=cols[j]
            while v:
                i=v.bit_length()-1
                if i in B: v^=B[i]
                else: B[i]=v;break
        R[s]=len(B)
    return R

def dual(R):
    U=len(R)-1;r=R[U]
    return [s.bit_count()-r+R[U^s] for s in range(U+1)]

def connected(R):
    U=len(R)-1; r=R[U]
    return all(R[s]+R[U^s]>r for s in range(1,U) if s&1)

def clean(R):
    U=len(R)-1;r=R[U];n=U.bit_length()
    return all(R[1<<i] and R[U^(1<<i)]==r for i in range(n))

def classes(R):
    U=len(R)-1;n=U.bit_length(); seen=0; ans=[]
    for i in range(n):
        e=1<<i
        if seen&e:continue
        C=sum(1<<j for j in range(n) if R[e|(1<<j)]==1)
        seen|=C;ans.append(C)
    return ans

def good(R):
    U=len(R)-1;r=R[U];n=U.bit_length()
    for C in classes(R):
        D=U^C
        if not D or R[D]!=r: continue
        if all(R[D^(1<<i)]==r for i in range(n) if D&(1<<i)):return True
    return False

def exceptional(R):
    U=len(R)-1;r=R[U]; C=classes(R)
    return r==1 or (r==len(C)-1 and sum(c.bit_count()>1 for c in C)<=1)

def hist(R):
    r=R[-1]
    return Counter((r-k,s.bit_count()-k) for s,k in enumerate(R))

def tut(H,x,y):
    return sum(c*(x-1)**i*(y-1)**j for (i,j),c in H.items())

def uniform_axis(m,r,h,a,b):
    u=a-1;v=b-1
    X=a*sum(comb(m-1,j)*u**(r-1-j) for j in range(r))
    S=sum(b**i for i in range(h))
    Y=sum(comb(m,s)*S**s*((-1)**(r-s) if s<r else v**(s-r)) for s in range(m+1))
    return X,Y,h**r*comb(m,r)

def main():
    pairs=[(F(2),F(25,9)),(F(25,9),F(2)),(F(9,4),F(9,4)),(F(3),F(2)),(F(3,2),F(6)),(F(6),F(3,2)),(F(6,5),F(20)),(F(20),F(6,5))]
    pairs=[(a,b) for a,b in pairs if allowed(a,b)]
    print('admissible rational pairs:',pairs)
    rng=Random(10);N=goodN=exceptionN=0;minratio={p:None for p in pairs}
    for trial in range(1800):
        n=rng.randrange(2,11);r=rng.randrange(1,min(n,6))
        cols=[1<<i for i in range(r)]+[rng.randrange(1,1<<r) for _ in range(n-r)]
        rng.shuffle(cols)
        R=ranks(cols)
        if rng.randrange(2):R=dual(R)
        if not clean(R):continue
        N+=1
        if connected(R):
            if good(R) or good(dual(R)):goodN+=1
            else:
                assert exceptional(R),(cols,R)
                exceptionN+=1
        H=hist(R);bases=H[(0,0)]
        for a,b in pairs:
            ratio=tut(H,a,F(0))*tut(H,F(0),b)/(bases*bases)
            assert ratio>=1,(cols,a,b,ratio)
            if minratio[(a,b)] is None or ratio<minratio[(a,b)]:minratio[(a,b)]=ratio
    print('clean rank tables:',N,'connected reducible:',goodN,'connected exceptional:',exceptionN)
    print('exact minima:',minratio)
    a,b=F(5,2),F(2);found=None
    for m in range(3,161):
        for r in range(max(1, int(m*.6)-3),min(m,int(m*.66)+4)):
            X,Y,B=uniform_axis(m,r,2,a,b)
            if X*Y<B*B:found=(m,r,X*Y/(B*B));break
        if found:break
    assert found
    m,r,ratio=found
    print('a=2,b=5/2 counterexample: dual 2-thick U_{%d,%d}, %d elements, ratio %.12g'%(r,m,2*m,float(ratio)))
    print('PASS')

if __name__=='__main__':main()
