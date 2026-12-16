#!/usr/bin/env python3
"""Independent exact tests of the Wronskian coefficient and Newton-edge formula.
Uses only the Python standard library. All partitions through a chosen size.
"""
from functools import lru_cache
from fractions import Fraction
from math import factorial, comb, prod
import sys

@lru_cache(None)
def partitions(n, top=None):
    if n == 0: return ((),)
    if top is None: top=n
    return tuple((j,)+p for j in range(1,min(top,n)+1) for p in partitions(n-j,j))

def corners(lam):
    for i,a in enumerate(lam):
        if i+1==len(lam) or a>lam[i+1]:
            yield tuple(x for x in lam[:i]+(a-1,)+lam[i+1:] if x)

@lru_cache(None)
def tableaux(lam,nu=()):
    if len(nu)>len(lam) or any(a>b for a,b in zip(nu,lam)): return 0
    if lam==nu: return 1
    return sum(tableaux(mu,nu) for mu in corners(lam))

def degree_vector(lam):
    return [a+len(lam)-i-1 for i,a in enumerate(lam)]

def subshapes(lam):
    if not lam: return [()]
    result=[]
    for j in range(sum(lam)+1):
        result.extend(p for p in partitions(j) if len(p)<=len(lam) and all(a<=b for a,b in zip(p,lam)))
    return result

def box_set(lam):
    return {(i,j) for i,a in enumerate(lam,1) for j in range(1,a+1)}

def choose(a,b):
    if b<0:return 0
    return prod(a-k for k in range(b))//factorial(b)

def det_int(A):
    A=[row[:] for row in A]; d=1; sign=1
    for k in range(len(A)-1):
        if not A[k][k]:
            s=next((i for i in range(k+1,len(A)) if A[i][k]),None)
            if s is None:return 0
            A[k],A[s]=A[s],A[k];sign=-sign
        p=A[k][k]
        for i in range(k+1,len(A)):
            for j in range(k+1,len(A)):
                v=p*A[i][j]-A[i][k]*A[k][j]
                q,r=divmod(v,d);assert r==0;A[i][j]=q
        for i in range(k+1,len(A)):A[i][k]=0
        d=p
    return sign*A[-1][-1]

def wronskian_scaled(lam,alpha,z):
    h=degree_vector(lam); L=len(lam)
    # Row h is scaled by h!, so every entry is integral.
    return det_int([[(-1)**d*sum(choose(k+alpha,k-d-t)*(-z)**t*(factorial(k)//factorial(t))
                        for t in range(k-d+1)) if k>=d else 0 for d in range(L)] for k in h])

def direct_formula(lam,alpha,z,shapes):
    N=sum(lam);L=len(lam);boxes=box_set(lam);f=tableaux(lam)
    co=[0]*(N+1)
    for nu in shapes:
        q=sum(nu)
        co[q]+=(-1)**(N-q)*comb(N,q)*tableaux(nu)*tableaux(lam,nu)*prod(alpha+L+j-i for i,j in boxes-box_set(nu))
    # Wronskian normalization: (-1)^N f/N! times normalized polynomial.
    return Fraction((-1)**N*prod(factorial(k) for k in degree_vector(lam)),factorial(N))*sum(c*z**q for q,c in enumerate(co))

def edge_test(lam,b):
    N=sum(lam);L=len(lam); boxes=box_set(lam);diag=sorted((i,j) for i,j in boxes if i-j==b);p=len(diag)
    if not p:return 0
    # Compute coefficient polynomials in delta by multiplication of linear factors,
    # summing independently over subshapes, with an overall common positive denominator.
    cs=[[0]*(N+1) for _ in range(N+1)]
    for nu in subshapes(lam):
        q=sum(nu); a=[(-1)**(N-q)*comb(N,q)*tableaux(nu)*tableaux(lam,nu)]
        for i,j in boxes-box_set(nu):
            v=b+j-i;c=[0]*(len(a)+1)
            for k,x in enumerate(a):c[k]+=v*x;c[k+1]+=x
            a=c
        for k,x in enumerate(a):cs[q][k]+=x
    # Lower Newton polygon vertices and signs are tested against the prediction.
    Q=[0]+[i*j for i,j in diag]
    for t,q in enumerate(Q):
        assert all(cs[q][k]==0 for k in range(p-t))
        assert cs[q][p-t]!=0
        if t:
            r,c=diag[t-1];prev=Q[t-1];h=q-prev
            assert h==r+c-1
            assert (-1 if cs[prev][p-t+1]*cs[q][p-t]>0 else 1)==(-1)**(r+1)
            for k in range(prev+1,q):assert all(cs[k][j]==0 for j in range(p-t+1))
    return p

def hook_test(lam):
    L=len(lam);h=degree_vector(lam);gaps=set(range(L))-set(h)
    a=sorted(k for i in range(L) for k in range(L+1,h[i]+1))
    a+=sorted(L-i+k for i in range(L) for k in gaps if k<=i)
    assert sorted(a)==sorted(L+j-i for i,j in box_set(lam))
    assert sum(min(k,L) for k in h)-L*(L-1)//2==sum(L-k for k in gaps)

if __name__=='__main__':
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 10
    pts=edges=shapes=0
    for N in range(1,limit+1):
        for lam in partitions(N):
            shapes+=1;subs=subshapes(lam);hook_test(lam)
            for alpha in (-len(lam)-1,-len(lam),-1,0,1,3):
                for z in range(N+1):
                    assert wronskian_scaled(lam,alpha,z)==direct_formula(lam,alpha,z,subs),(lam,alpha,z)
                    pts+=1
            for b in sorted({i-j for i,j in box_set(lam)}):edges+=edge_test(lam,b)
        print('through',N,'partitions',shapes,'exact polynomial evaluation points',pts,'Newton edges',edges,flush=True)
