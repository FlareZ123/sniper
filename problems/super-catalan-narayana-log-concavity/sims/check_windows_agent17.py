"""Exact regression for the two coefficient windows, and finite conjecture checks.

Requires numpy (object convolution uses arbitrary precision Python integers).
Run python3 check_windows_agent17.py [max_n] (default 20).
"""
import sys
import numpy as np
from functools import lru_cache

@lru_cache(None)
def N(n,m,k):
    a,b=k,n-m-k
    factors=[(2*m,1),(m,-1),(n-m,1),(n,1),(a,-1),(b,-1),(m+a,-1),(m+b,-1)]
    degree=m*m+2*a*b
    p=[0]*(degree+1)
    p[0]=1
    for i in range(1,max(r for r,s in factors)+1):
        e=sum(s for r,s in factors if r>=i)
        for _ in range(max(e,0)):
            for j in range(degree,i-1,-1): p[j]-=p[j-i]
        for _ in range(max(-e,0)):
            for j in range(i,degree+1): p[j]+=p[j-i]
    assert min(p)>=0 and p==p[::-1] and p[-1]==1, (n,m,k)
    return p

def main(limit):
    polys=defects=0
    for n in range(1,limit+1):
        for m in range(n+1):
            d=n-m
            row=[N(n,m,k) for k in range(min(d+1,d//2+2))]
            for k,p in enumerate(row):
                assert all(p[i]<=p[i+1] for i in range(len(p)//2)), ("unimodality",n,m,k)
                polys+=1
            for a in range(1,min(d//2+1,d)):
                b=d-a
                D=m*m+2*a*b
                L=min(b,m+a)
                f=np.convolve(np.array(row[a],dtype=object),np.array(row[a],dtype=object))
                h=np.convolve(np.array(row[a-1],dtype=object),np.array(row[a+1],dtype=object))
                delta=list(f)
                for i,v in enumerate(h): delta[i]-=v
                assert len(delta)==2*D+1
                assert not any(delta[:a])
                assert delta[a]==[a,b,m+a,m+b].count(a)
                assert min(delta[a:a+L+1])>0
                assert min(delta[2*D-L:])>0
                assert min(delta)>=0, ("log-concavity",n,m,a)
                defects+=1
    print("PASS",polys,"polynomials,",defects,"defects; n <=",limit)

if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 20)
