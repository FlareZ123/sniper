"""Exact exploratory diagnostics for finite Schur-content boundary positivity.

These checks are NOT a stability proof. The integer finite-shift coefficients
are normalized by the constant term. Python standard library only.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial as f, prod
import argparse

def poly(m,n,alpha=None):
    if alpha is None: alpha=m-1
    d=m+alpha
    denom=prod(f(i) for i in range(m))
    const=prod(f(d-i-1) for i in range(m))*prod(f(n+i) for i in range(m))
    a=[Q(0)]*(m*n+1)
    for ls in combinations(range(m+n),m):
        k=sum(ls)-m*(m-1)//2
        v=prod(ls[j]-ls[i] for j in range(m) for i in range(j))
        a[k]+=Q(v*v*const,denom*prod(f(l)*f(l+alpha)*f(m+n-1-l) for l in ls))
    assert a[0]==1
    return a

def boundary(a,r):
    return sum((-1)**(j+r)*a[j]*a[2*r-j] for j in range(max(0,2*r-len(a)+1),min(len(a)-1,2*r)+1))

def partitions(k,l,hi):
    if l==0:
        if k==0: yield ()
        return
    for j in range(min(k,hi),-1,-1):
        if k-j<=j*(l-1):
            for t in partitions(k-j,l-1,j): yield (j,)+t

def content_data(m,d,K):
    alpha=d-m
    denom=prod(f(i) for i in range(m))
    const=prod(f(d-i-1) for i in range(m))
    a=[]
    for k in range(K+1):
        terms=[]
        for la in partitions(k,m,k):
            ls=[la[i]+m-i-1 for i in range(m)]
            v=prod(ls[i]-ls[j] for j in range(m) for i in range(j))
            weight=Q(v*v*const,denom*prod(f(l)*f(l+alpha) for l in ls))
            offsets=tuple(i-j for i in range(m) for j in range(la[i]))
            terms.append((weight,offsets))
        a.append(terms)
    return a

def eval_content(data,n):
    return [sum(weight*prod(n+x for x in offsets) for weight,offsets in terms) for terms in data]

def newton(m,d,R):
    # Values at n=0,...,2R determine each b_r polynomial (degree <=2r).
    data=content_data(m,d,2*R)
    a=[eval_content(data,n) for n in range(2*R+1)]
    for r in range(1,R+1):
        v=[boundary(a[n],r) for n in range(2*r+1)]
        row=[]
        while v:
            row.append(v[0]); v=[v[i+1]-v[i] for i in range(len(v)-1)]
        assert all(x>=0 for x in row),(m,d,r,row)
    return True

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--finite',type=int,default=10)
    p.add_argument('--orders',type=int,default=8)
    p.add_argument('--rmax',type=int,default=8)
    args=p.parse_args()
    for m in range(1,args.finite+1):
        for n in range(1,args.finite+1):
            a=poly(m,n)
            assert all(boundary(a,r)>0 for r in range(len(a))), (m,n)
        print('finite',m,'PASS',flush=True)
    for m in range(1,args.orders+1):
        assert newton(m,2*m-1,args.rmax)
        print('Newton',m,args.rmax,'PASS',flush=True)

if __name__=='__main__': main()
