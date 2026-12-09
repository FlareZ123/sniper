#!/usr/bin/env python3
"""Exact rational branch strips and Euclidean lattice-point counts."""
from fractions import Fraction as Q
from math import prod,lcm
import sys

def mul(p,q):
    r=[Q(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return r
def shift(p,A):
    q=[]
    for c in reversed(p):
        r=[Q(0)]*(len(q)+1)
        for i,v in enumerate(q):r[i]+=A*v;r[i+1]+=v
        r[0]+=c;q=r
    return q
def Fline(g,h,alpha,beta):
    left=[Q(1)];right=[Q(1)]
    for i in range(g+h):left=mul(left,[Q(i),Q(1)])
    for j in range(h):right=mul(right,[beta-j,alpha])
    for i in range(1,g+1):right=mul(right,[beta+i,alpha+1])
    return [a-b for a,b in zip(left,right)]
def slope(g,h,A):
    L=Q(0);U=Q(1);tol=Q(1,64*A*A)
    while U-L>tol:
        t=(L+U)/2
        if t**h*(1+t)**g<1:L=t
        else:U=t
    return L,U
def beta_bounds(g,h,L,U):
    n=g+h
    l=n*(n-1)*L*(1+L)+h*(h-1)*(1+L)-g*(g+1)*U
    u=n*(n-1)*U*(1+U)+h*(h-1)*(1+U)-g*(g+1)*L
    denl=2*(h+n*L);denu=2*(h+n*U)
    vals=[l/denl,l/denu,u/denl,u/denu]
    return min(vals),max(vals)
def bounds(g,h,A):
    L,U=slope(g,h,A);bl,bu=beta_bounds(g,h,L,U)
    C=1
    while C<=A*A:
        lo=bl-Q(C,A);hi=bu+Q(C,A)
        if L*A+lo>h-1:
            p=shift(Fline(g,h,L,lo),A);q=shift(Fline(g,h,U,hi),A)
            if min(p)>0 and max(q)<0:return (L,lo),(U,hi),C
        C*=2
    return None
def floor_sum(n,m,a,b):
    assert n>=0 and m>0
    qa,a=divmod(a,m);qb,b=divmod(b,m);ans=qa*n*(n-1)//2+qb*n
    while True:
        if a>=m:ans+=(n-1)*n*(a//m)//2;a%=m
        if b>=m:ans+=n*(b//m);b%=m
        y=a*n+b
        if y<m:return ans
        n,b=divmod(y,m);m,a=a,m
def affine_floor_sum(lo,hi,line,neg=False):
    a,b=line
    if neg:a,b=-a,-b
    m=lcm(a.denominator,b.denominator)
    ai=int(a*m);bi=int(b*m)
    return floor_sum(hi-lo,m,ai,ai*lo+bi)
def count(lo,hi,L,U):
    return hi-lo+affine_floor_sum(lo,hi,U)+affine_floor_sum(lo,hi,L,True)
def ceil(x):return -((-x.numerator)//x.denominator)
def candidates(lo,hi,L,U):
    n=count(lo,hi,L,U);assert n>=0
    if not n:return
    if hi-lo==1:
        l=ceil(L[0]*lo+L[1]);u=(U[0]*lo+U[1]).__floor__()
        assert u-l+1==n
        for r in range(l,u+1):yield lo,r
        return
    mid=(lo+hi)//2
    yield from candidates(lo,mid,L,U);yield from candidates(mid,hi,L,U)
def exact(g,h,a,r):
    return r>=h and prod(range(a,a+g+h))==prod(r-j for j in range(h))*prod(a+r+i for i in range(1,g+1))
def direct(g,h,lo,hi):
    hits=[]
    for a in range(lo,hi):
        target=prod(range(a,a+g+h));l=h-1;u=a+g+h
        def rhs(r):return prod(r-j for j in range(h))*prod(a+r+i for i in range(1,g+1))
        assert rhs(l)==0 and rhs(u)>target
        while u-l>1:
            r=(u+l)//2
            if rhs(r)<target:l=r
            else:u=r
        if rhs(u)==target:hits.append((a,u))
    return hits
def scan(g,h,limit):
    A=1;checks=0;hits=[];maxC=0
    while A<limit:
        hi=min(2*A,limit);bd=bounds(g,h,A)
        if bd is None:
            assert A<1000000,('unresolved block',A)
            q=direct(g,h,A,hi);hits.extend(q);checks+=hi-A
            print('direct',A,hi,len(q),flush=True)
        else:
            L,U,C=bd;maxC=max(maxC,C);n=count(A,hi,L,U)
            for a,r in candidates(A,hi,L,U):
                if exact(g,h,a,r):hits.append((a,r))
            checks+=n
            print('strip',A,hi,'C',C,'points',n,'hits',len(hits),flush=True)
        A*=2
    print('FINAL',g,h,'limit',limit,'checks',checks,'maxC',maxC,'hits',hits,flush=True)
    return hits
if __name__=='__main__':scan(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]))
