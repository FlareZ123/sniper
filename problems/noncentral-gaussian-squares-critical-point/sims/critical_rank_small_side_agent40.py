#!/usr/bin/env python3
"""Exact finite Bernstein certificates for the rank-one K_(r,q) endpoint."""
from math import comb
from fractions import Fraction as F
from functools import lru_cache

def mul(p,q):
    c=[0]*(len(p)+len(q)-1)
    for i,u in enumerate(p):
        for j,v in enumerate(q): c[i+j]+=u*v
    return c

def add(p,q):
    c=[0]*max(len(p),len(q))
    for i,v in enumerate(p): c[i]+=v
    for i,v in enumerate(q): c[i]+=v
    return c

def scale(p,c): return [c*v for v in p]

def bern(p):
    d=len(p)-1
    return [sum(F(c*comb(i,j),comb(d,j)) for j,c in enumerate(p) if j<=i)
            for i in range(d+1)]

@lru_cache(None)
def partitions(n,r,maxi):
    if r==0: return ((),) if n==0 else ()
    return tuple((i,)+t for i in range(min(n,maxi),-1,-1)
                 for t in partitions(n-i,r-1,i))

@lru_cache(None)
def row(d,flag):
    # (weight, X, Y, X(X-1), XY, Y(Y-1)), X=ones count, Y=fraction count
    w=[comb(d+2,m+1)*comb(d,m) for m in range(d+1)]
    z=[0]*(d+1)
    if flag==0: return (w,z,z,z,z,z)
    wa=[v*(m+1) for m,v in enumerate(w)]
    wab=[v*m*(m+1) for m,v in enumerate(w)]
    if flag==1: return (w,wa,z,wab,z,z)
    return (w,z,wa,z,z,wab)

def convolve(rows):
    W=[1]; X=[0]; Y=[0]; XX=[0]; XY=[0]; YY=[0]
    for w,x,y,xx,xy,yy in rows:
        W,X,Y,XX,XY,YY=(
            mul(W,w),
            add(mul(X,w),mul(W,x)),
            add(mul(Y,w),mul(W,y)),
            add(add(mul(XX,w),mul(W,xx)),scale(mul(X,x),2)),
            add(add(add(mul(XY,w),mul(W,xy)),mul(X,y)),mul(Y,x)),
            add(add(mul(YY,w),mul(W,yy)),scale(mul(Y,y),2)))
    return W,XX,XY,YY

def cert(r,n):
    k=r+n; count=0
    for l in range(1,r):
        z=r-l-1
        for dfrac in range(2*n+1):
            for dones in range(2*n-dfrac+1):
                dz=2*n-dfrac-dones
                for ds in partitions(dones,l,dones):
                    for dzs in partitions(dz,z,dz):
                        W,XX,XY,YY=convolve(
                            [row(i,1) for i in ds]+[row(dfrac,2)]
                            +[row(i,0) for i in dzs])
                        w=W[n]
                        assert w>0
                        L=[XX[n+1],2*XY[n+1],YY[n+1]]
                        S2=[dones+2*l,dfrac+2]; A=[l,1]
                        p1=add(scale(A,n),[r]); p2=add(scale(A,n-1),[r])
                        lhs=scale(mul(mul(L,p1),p2),4*k)
                        rhs=add(mul(S2,p1),scale(A,-2*k))
                        p=add(lhs,scale(mul(rhs,rhs),-(k-1)*w))
                        diff=add(S2,scale(A,-2))
                        end=add(scale(L,4),scale(mul(diff,diff),-w))
                        for name,poly in [('kink',p),('end',end)]:
                            b=bern(poly)
                            if min(b)<0:
                                return False,count,(r,n,l,ds,dfrac,dzs,name,poly,b)
                        count+=1
    return True,count,None

if __name__=='__main__':
    import sys
    r=int(sys.argv[1]); mx=int(sys.argv[2])
    for n in range(1,mx+1):
        ok,count,bad=cert(r,n)
        print(r,n,'PASS' if ok else 'FAIL',count,bad or '',flush=True)
        if not ok: sys.exit(1)
