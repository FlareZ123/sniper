#!/usr/bin/env python3
from fractions import Fraction as F
from math import floor,ceil
from bisect import bisect_right
from collections import defaultdict
from itertools import pairwise
import argparse,json,time

def vertices(M,k,tk):
    loT=F(M,k+1);hiT=F(M,k-1)
    def band(t):return max(F(0),M-k*t),min(t,M-(k-1)*t)
    vs=set()
    for t in tk:
        if not loT<=t<=hiT:continue
        lo,hi=band(t);vs.add((t,lo));vs.add((t,hi))
        for j in range(k):
            for m in range(ceil(lo+j*t),floor(hi+j*t)+1):vs.add((t,m-j*t))
    # Lines U=m-j*T; j=-1 (U=T) uses m=0, j=k (next-hit boundary) uses m=M.
    for j in range(-1,k+1):
        for i in range(j+1,k+1):
            diff=i-j
            for r in range(ceil(loT*diff),floor(hiT*diff)+1):
                t=F(r,diff);lo,hi=band(t)
                ml,mh=ceil(lo+j*t),floor(hi+j*t)
                if j==-1:ml=max(ml,0);mh=min(mh,0)
                else:ml=max(ml,0);mh=min(mh,M)
                if i==k:ml=max(ml,M-r);mh=min(mh,M-r)
                else:ml=max(ml,-r);mh=min(mh,M-r)
                for m in range(ml,mh+1):vs.add((t,m-j*t))
    assert all(loT<=t<=hiT and band(t)[0]<=u<=band(t)[1] for t,u in vs)
    return sorted(vs)

def interpW(M,x):
    x=min(x,M-x);a=floor(x);v=x-a
    return [(a,1-v)]+([(a+1,v)] if v else [])

def interpF(tk,t):
    i=bisect_right(tk,t)-1
    assert i>=0
    if i==len(tk)-1:return [(i,F(1))]
    v=(t-tk[i])/(tk[i+1]-tk[i]);return [(i,1-v)]+([(i+1,v)] if v else [])

def weights(M,tk):
    w=[F(1,M)]+[F(2,M)]*(M//2-1)+[F(1,M)]
    f=[F(0)]*len(tk)
    for i,(l,r) in enumerate(pairwise(tk)):f[i]+=(r-l)/(2*M);f[i+1]+=(r-l)/(2*M)
    return w,f

def verify(cert):
    M=cert['M'];K=cert['K'];H=cert['H'];tk=list(map(F,cert['T']));W=cert['W'];Q=cert['F'];assert len(W)==M//2+1 and len(Q)==len(tk) and min(Q)>=0 and tk[0]==F(M,H+1) and tk[-1]==F(M,K-1) and all(t<r for t,r in pairwise(tk))
    max_ex=None;nv=0
    for k in range(K,H+1):
        vs=vertices(M,k,tk)
        for t,u in vs:
            lhs=sum(W[idx]*v for j in range(k) for idx,v in interpW(M,u+j*t));rhs=sum(Q[idx]*v for idx,v in interpF(tk,t));ex=lhs-rhs;assert ex<=0,(k,t,u,ex);max_ex=ex if max_ex is None else max(max_ex,ex)
        nv+=len(vs)
    wi,fi=weights(M,tk);IW=sum(x*v for x,v in zip(W,wi));IF=sum(x*v for x,v in zip(Q,fi));assert IF>0
    print('PASS',nv,'vertices, max excess',max_ex,'I_W',IW,'I_F',IF,flush=True)
    return IW/IF
if __name__=='__main__':
    import sys
    r=verify(json.load(open(sys.argv[1])))
    assert r==F(3294897587,3600000928) and r>F(915249,1000000)
    print('Exact critical-density lower bound:',r,float(r))
