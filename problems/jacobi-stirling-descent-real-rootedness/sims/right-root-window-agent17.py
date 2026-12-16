#!/usr/bin/env python3
"""Exact diagnostics for the weak-sum Lipschitz and right-root window."""
from fractions import Fraction as Q
from math import comb,isqrt

def add(a,b):
    p=[0]*max(len(a),len(b))
    for i,x in enumerate(a):p[i]+=x
    for i,x in enumerate(b):p[i]+=x
    return p

def U(p,m):
    q=[0]*(len(p)+1)
    for j,a in enumerate(p):q[j]+=(j+1)*a;q[j+1]+=(m-j)*a
    return q

def nextrow(row,k):
    out=[]
    for i in range(len(row)+1):
        keep=U(U(row[i],3*(k-1)-i),3*(k-1)-i+1) if i<len(row) else []
        delete=U(row[i-1],3*(k-1)-(i-1)) if i else []
        out.append(add(keep,delete))
    return out

def weak_sums(K,N):
    H=[[1]]+[[0]*(k+1) for k in range(1,K+1)]
    for n in range(1,N+1):
        for k in range(1,K+1):
            prev=H[k-1]
            for i,a in enumerate(prev):
                H[k][i]+=n*n*a;H[k][i+1]+=n*a
        yield n,[p[:] for p in H]

def weak_checks():
    K,N=20,16
    rows={1:[[1,1],[1]]}
    for k in range(2,K+1):rows[k]=nextrow(rows[k-1],k)
    prev=None; ratios=identities=0
    for n,H in weak_sums(K,N):
        cur={}
        for k in range(1,K+1):
            for i in range(k+1):
                p=H[k][i];a=rows[k][i];degree=3*k-i
                rhs=sum(v*comb(n+degree-j-1,degree) for j,v in enumerate(a) if j<n)
                assert p==rhs,(k,i,n,p,rhs)
                identities+=1
                R=Q(p,comb(k,i)*n**(2*k-i));cur[k,i]=R
                if prev:
                    assert 1<=R/prev[k,i]<=Q(n,n-1)**(2*n-3),(k,i,n,R/prev[k,i])
                    ratios+=1
        prev=cur
    print('PASS weak identities',identities,'Lipschitz comparisons',ratios,flush=True)

def full_dominance(a,rho,j):
    n,d=rho.numerator,rho.denominator;deg=len(a)-1
    power=1;total=a[-1]
    for x in a[-2::-1]:power*=d;total=x*power+n*total
    main=a[j]*n**j*d**(deg-j)
    return 2*main>total

def dominance_checks():
    row=[[1,1],[1]];checks=0
    for k in range(1,201):
        if k in (100,128,200):
            for i in [0,k//2,k]:
                i-=i%2;p=2*k-i
                for n in range(2,isqrt(k//10)+1):
                    rho=Q(n-1,n+1)**(p//2)
                    assert full_dominance(row[i],rho,n-1),(k,i,n)
                    checks+=1
            print('dominance passed through k=',k,flush=True)
        if k<200:row=nextrow(row,k+1)
    print('PASS whole-polynomial dominance comparisons',checks,flush=True)

if __name__=='__main__':
    weak_checks();dominance_checks()
