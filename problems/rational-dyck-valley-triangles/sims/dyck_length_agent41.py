#!/usr/bin/env python3
"""Exact length-scaled rational Dyck exponential recurrence and tensor interpolation samples."""
from math import comb,factorial,gcd,prod,lcm
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from collections import defaultdict
import time,os,sys,argparse,json

@lru_cache(None)
def fac(k):return factorial(k)
def C(u,p):
    if u==0:return int(p==0)
    return comb(u-1,p-1) if 1<=p<=u else 0

def length_packed(m,n,a,c):
    # E_l = l! [y^l] exp(sum_{r,j,k} W[r,j,k]/j x^r y^j z^k)
    # derivative in y yields integer recurrence, truncated x at n.
    st=m+1; W=[[] for _ in range(m+1)]; sums=[0]*(m+1)
    for j in range(1,m+1):
        for r in range(1,n+1):
            U=r*(a+c)-j; V=r*a-j
            if V<0:continue
            for k in range(1,min(j,U+V)+1):
                v=comb(j,k)*sum(comb(k,p)*C(U,p)*C(V,k-p) for p in range(k+1))
                if v:W[j].append((r*st+k,v));sums[j]+=v
    weights=[[]]+[[fac(l-1)//fac(l-j) for j in range(1,l+1)] for l in range(1,m+1)]
    T=[1]
    for l in range(1,m+1):T.append(sum(b*sums[j]*T[l-j] for j,b in enumerate(weights[l],1)))
    bits=(max(T).bit_length()+8)//8*8; mask=(1<<(bits*st*(n+1)))-1
    WP=[sum(v<<(bits*i) for i,v in row) for row in W]
    E=[1]
    for l in range(1,m+1):E.append(sum(b*WP[j]*E[l-j] for j,b in enumerate(weights[l],1))&mask)
    step=bits//8;raw=E[m].to_bytes(step*st*(n+1),'little')
    return [[int.from_bytes(raw[(r*st+k)*step:(r*st+k+1)*step],'little') for k in range(m+1)] for r in range(n+1)]

def diff_axis(A,axis,L):
    dims=range(len(next(iter(A))));out={}
    for k in set(tuple(t[i] for i in dims if i!=axis) for t in A):
        def key(j):return k[:axis]+(j,)+k[axis:]
        v=[A[key(j)] for j in range(L)]
        for j in range(L):out[key(j)]=v[0];v=[y-x for x,y in zip(v,v[1:])]
    return out

def values(m,af,nf,A0,N0,C0):
    L=m-1
    ar=[af] if af else range(A0,A0+L)
    nr=[nf] if nf else range(N0,N0+L)
    cr=range(C0,C0+L)
    V=[{} for _ in range(m-1)]
    for i,a in enumerate(ar):
        for j,c in enumerate(cr):
            E=length_packed(m,max(nr),a,c)
            for k,n in enumerate(nr):
                assert E[n][0]==E[n][1]==0
                for h in range(m-1):V[h][(i,j,k)]=E[n][h+2]
    return V,(len(ar),len(cr),len(nr))

