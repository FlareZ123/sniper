#!/usr/bin/env python3
"""Exact diagnostics for the projection-difference Schur product identity.
Finite checks are corroboration, not the proof. Python standard library only.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod

@lru_cache(None)
def parts(k,m,cap=None):
    if k==0:return ((),)
    if m==0:return ()
    if cap is None:cap=k
    return tuple((j,)+p for j in range(min(k,cap),1-1,-1) for p in parts(k-j,m-1,j))

def transpose(p):return tuple(sum(j<=x for x in p) for j in range(1,(p[0] if p else 0)+1))
def hook(p,i,j):return p[i]-j+sum(x>=j for x in p[i+1:])
def cells(p):return ((i,j) for i,x in enumerate(p) for j in range(1,x+1))
@lru_cache(None)
def dim(p,a):return prod((F(a+j-i-1,hook(p,i,j)+1) for i,j in cells(p)),start=F(1))
# hook(p,i,j)+1 is (arm + leg + 1)
@lru_cache(None)
def poch(p,b):return prod((b+j-i-1 for i,j in cells(p)),start=1)

def det(A):
    A=[[F(x) for x in r] for r in A];d=F(1);n=len(A)
    for i in range(n):
        pivot=next((j for j in range(i,n) if A[j][i]),None)
        if pivot is None:return F(0)
        if pivot!=i:A[i],A[pivot]=A[pivot],A[i];d=-d
        q=A[i][i];d*=q
        for j in range(i+1,n):
            c=A[j][i]/q
            for k in range(i+1,n):A[j][k]-=c*A[i][k]
    return d
@lru_cache(None)
def complete(h,k):
    if k<0:return 0
    a=[1]+[0]*k
    for x in h:
        for j in range(1,k+1):a[j]+=x*a[j-1]
    return a[k]
@lru_cache(None)
def schur(p,h):return det([[complete(h,p[i]-i+j) for j in range(len(p))]for i in range(len(p))])
@lru_cache(None)
def quot(p,m):
    M=m+(m%2);a=M//2
    beta=[(p[i] if i<len(p)else 0)+M-1-i for i in range(M)]
    even=[v//2 for v in beta if v%2==0];odd=[v//2 for v in beta if v%2]
    if len(even)!=a:return None
    u=tuple(v-a+1+j for j,v in enumerate(even)if v-a+1+j)
    v=tuple(v-a+1+j for j,v in enumerate(odd)if v-a+1+j)
    inv=sum(x%2==1 and y%2==0 for i,x in enumerate(beta)for y in beta[i+1:])
    return (-1)**((inv-a*(a+1)//2)%2),u,v
@lru_cache(None)
def lr(mu,nu,k):
    if sum(mu)+sum(nu)!=sum(k) or any(x>(k[i]if i<len(k)else 0)for i,x in enumerate(mu)):return 0
    if not nu:return int(mu==k)
    if not mu:return int(nu==k)
    pos=[(i,j)for i,x in enumerate(k)for j in range(x-1,(mu[i] if i<len(mu)else 0)-1,-1)]
    used=[0]*len(nu);tab={}
    def go(t):
        if t==len(pos):return 1
        i,j=pos[t];lo=tab.get((i-1,j),-1)+1;hi=tab.get((i,j+1),len(nu)-1);s=0
        for a in range(lo,hi+1):
            if used[a]>=nu[a] or(a and used[a]>=used[a-1]):continue
            used[a]+=1;tab[i,j]=a;s+=go(t+1);used[a]-=1;del tab[i,j]
        return s
    return go(0)
@lru_cache(None)
def cs(k,h,b):
    m=len(h);r=sum(k);s=F(0)
    for p in parts(2*r,m):
        q=quot(p,m)
        if q:
            sign,u,v=q;coef=lr(u,v,k)
            if coef:s+=F(sign*coef)*schur(p,h)/poch(p,b)
    return s

def poly(h,b,n):
    m=len(h)
    return [sum((schur(p,h)*dim(transpose(p),n)/poch(p,b) for p in parts(k,m,n)),F(0)) for k in range(m*n+1)]

def verify(h,b,n):
    m=len(h);a=poly(h,b,n);D=m*n
    for r in range(D+1):
        lhs=sum(((-1)**(r+j)*a[j]*a[2*r-j] for j in range(max(0,2*r-D),min(D,2*r)+1)),F(0))
        rhs=F(0)
        for k in parts(r,m):
            c=cs(k,h,b);assert c>=0,(h,b,k,c)
            if len(k)==m:
                kk=tuple(x-1 for x in k if x>1)
                assert c==F(prod(h)**2,prod((b-i)*(b-i+1)for i in range(m)))*cs(kk,h,b+2),(h,b,k,c)
            rhs+=c*dim(transpose(k),n)*F(poch(k,b+n),poch(k,b))
        assert lhs==rhs,(h,b,n,r,lhs,rhs)
        assert lhs>=0,(h,b,n,r,lhs)
    print('PASS',h,b,n,D+1,'coefficients',flush=True)
if __name__=='__main__':
    for h in [(2,),(-2,3),(1,-2,3),(-3,-1,2,4)]:
        m=len(h)
        for b in [2*m-1,2*m]:
            for n in range(1,4):verify(h,b,n)
