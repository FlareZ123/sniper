#!/usr/bin/env python3
"""Exact FKM three-shift normal forms, zigzag bounds, and small-height diagnostics."""
from itertools import product
from math import comb, factorial
from fractions import Fraction
import sys

def interp_normalized(values): # y_j for j=0..n; return n! times ordinary coefficients
    n=len(values)-1
    d=list(values); p=[1]; a=[0]*(n+1)
    for k in range(n+1):
        m=d[0]*(factorial(n)//factorial(k))
        for i,c in enumerate(p):
            a[i]+=m*c
        d=[d[i+1]-d[i] for i in range(len(d)-1)]
        q=[0]*(len(p)+1)
        for i,c in enumerate(p):
            q[i]-=k*c; q[i+1]+=c
        p=q
    return a

def zigzag_count(n,t):
    v=[1]*t
    for i in range(1,n):
        if i%2:
            q=0
            for j in range(t):
                q+=v[j]; v[j]=q
        else:
            q=0
            for j in range(t-1,-1,-1):
                q+=v[j]; v[j]=q
    return sum(v)

def bern(f,A):
    n=len(f)-1
    return [sum(f[j]*A**j*(-1)**(k-j)*comb(n-j,k-j) for j in range(k+1)) for k in range(n+1)]

def c1(n): 
    a=(n-1)//2;b=n-1-a
    return Fraction(factorial(a)*factorial(b),factorial(n))

def lower(n):
    x=c1(n); y=sum(c1(k)*c1(n-k) for k in range(1,n))/2
    return Fraction(n-1)*x/y

def comp(n,h):
    if h==1:
        if n>0: yield (n,)
    else:
        for i in range(1,n-h+2):
            for t in comp(n-i,h-1): yield (i,)+t

def height_shape(lam,mu):
    # chain length ending at cell: path via row and column predecessor.
    prev={};ans=0
    for i,(l,m) in enumerate(zip(lam,mu)):
        row={}
        for j in range(m,l):
            row[j]=1+max(row.get(j-1,0),prev.get(j,0))
            ans=max(ans,row[j])
        prev=row
    return ans

def shapes(n, H=None):
    for h in range(1,n+1):
        for w in comp(n,h):
            if H is not None and max(w)>H: continue
            for d in product(*(range(max(0,w[i+1]-w[i]),w[i+1]) for i in range(h-1))):
                mu=[0]*h
                for i in range(h-2,-1,-1):mu[i]=mu[i+1]+d[i]
                lam=tuple(x+y for x,y in zip(mu,w))
                if lam[0]>=h and (H is None or height_shape(lam,mu)<=H):
                    yield lam,tuple(mu)

def det_int(A):
    A=[list(a) for a in A]
    n=len(A)
    if n==0: return 1
    sign=1; prev=1
    for k in range(n-1):
        if not A[k][k]:
            idx=next((i for i in range(k+1,n) if A[i][k]),None)
            if idx is None:return 0
            A[k],A[idx]=A[idx],A[k];sign=-sign
        piv=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=A[i][j]*piv-A[i][k]*A[k][j]
                assert num%prev==0
                A[i][j]=num//prev
            A[i][k]=0
        prev=piv
    return sign*A[-1][-1]

def skew_poly(lam,mu):
    n=sum(l-m for l,m in zip(lam,mu));h=len(lam)
    inds=[[(lam[i]-mu[j],lam[i]-mu[j]-i+j) for j in range(h)] for i in range(h)]
    vals=[0]
    for t in range(1,n+1):
        vals.append(det_int([[comb(t-1+x,k) if 0<=k<=t-1+x else 0 for x,k in row] for row in inds]))
    return interp_normalized(vals)

def normal_form(f,A=2):
    if A<2: raise ValueError("A must be at least 2")
    n=len(f)-1
    w={(i,n-i):v for i,v in enumerate(bern(f,1))}
    for b in range(n,0,-1):
        for a in range(n-b+1):
            q,r=divmod(w.get((a,b),0),A)
            w[a,b]=r
            w[a,b-1]=w.get((a,b-1),0)+q
            w[a+1,b-1]=w.get((a+1,b-1),0)+(A-1)*q
    return w

def member(f,A=2):
    return all(v>=0 for (a,b),v in normal_form(f,A).items() if b==0)

def main(maxn=14):
    f=interp_normalized([zigzag_count(4,t) for t in range(5)])
    assert f==[0,2,7,10,5]
    assert bern(f,1)==[0,2,1,2,0]
    f=interp_normalized([zigzag_count(8,t) for t in range(9)])
    assert f==[0,144,988,3500,7665,10976,10122,5540,1385]
    assert bern(f,1)==[0,144,-20,596,-55,596,-20,144,0]
    assert bern([2,2,1],2)==[2,0,2] and not member([2,2,1])
    for n in range(2,31):
        f=interp_normalized([zigzag_count(n,t) for t in range(n+1)])
        assert Fraction(f[1],factorial(n))==c1(n)
        assert Fraction((n-1)*f[1],f[2])==lower(n)
    print("Zigzag identities passed, n=2..30")
    for n in range(2,maxn+1):
        tot=real=integer=0
        for lam,mu in shapes(n,3):
            f=skew_poly(lam,mu)
            r=all(c>=0 for c in bern(f,2))
            m=member(f,2)
            assert not m or r
            tot+=1;real+=r;integer+=m
        print(n,tot,real,integer)
if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 14)
