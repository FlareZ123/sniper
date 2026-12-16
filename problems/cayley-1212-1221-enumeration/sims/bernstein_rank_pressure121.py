#!/usr/bin/env python3
"""Exact Perron bounds at any fixed cap from positive conditional rank coefficients."""
from collections import defaultdict
from fractions import Fraction as F
from math import factorial
from functools import lru_cache
from fast_rank_transfer121 import transfer_fast
import argparse

@lru_cache(maxsize=256)
def compositions(n,d):
    if d==1:return ((n,),)
    return tuple((j,)+h for j in range(n+1) for h in compositions(n-j,d-1))

def reflect(w):return tuple(3*(x//3)+2-x%3 for x in reversed(w))

def elevate(C,d,n):
    D=defaultdict(F)
    for g,v in C.items():
        for j in range(d+1):
            h=g[:j]+(g[j]+1,)+g[j+1:]
            D[h]+=v*F(h[j],n+1)
    return dict(D)

def all_degrees(blocks,d,D):
    C={}
    for n in range(D+1):
        if n:C=elevate(C,d,n-1)
        for g,v in blocks.get(n,{}).items():C[g]=C.get(g,F(0))+v
    return C

def rank_coeffs(p,S,prof,cur,u,t,Q):
    k=p-1;D=(Q+1)*k;lookup={w:i for i,w in enumerate(S)}
    blocks=[defaultdict(dict) for _ in S]
    for (i,n),rows in cur.items():
        d=prof[i][0];E0=prof[i][-1];j=lookup[reflect(S[i])];m=n-d
        if m>D:raise AssertionError((p,n,d,D))
        w=u**(m-k)/factorial(m)
        for x,P in rows.items():
            g=(x[0],)+tuple(x[j+1]-x[j]-1 for j in range(d-1))+(n-1-x[-1],)
            v=w*sum(F(c)*t**(E-E0) for E,c in P.items())
            assert g not in blocks[j][m]
            blocks[j][m][g]=v
    return D,[all_degrees(blocks[i],prof[i][0],D) for i in range(len(S))]

def ratio(old,new,prof,degree=None):
    n,A=old;m,B=new;degree=max(n,m) if degree is None else degree;assert degree>=max(n,m)
    lo,hi=None,None
    for i,(d,*_) in enumerate(prof):
        a,b=A[i],B[i]
        for q in range(n,degree):a=elevate(a,d,q)
        for q in range(m,degree):b=elevate(b,d,q)
        for h in compositions(degree,d+1):
            den=a.get(h,F(0));num=b.get(h,F(0))
            assert den>0 and num>0,(i,h,den,num)
            r=num/den;lo=r if lo is None else min(lo,r);hi=r if hi is None else max(hi,r)
    return lo,hi

def pressure(Q,steps,u,t,verbose=True):
    assert Q>=1 and steps>=1 and u>0 and t>0
    old=None;bounds=[];lo,hi=F(0),None
    def callback(p,S,prof,cur):
        nonlocal old,lo,hi
        C=rank_coeffs(p,S,prof,cur,u,t,Q)
        if old is not None:
            l,h=ratio(old,C,prof);lo=max(lo,l);hi=h if hi is None else min(hi,h)
            assert lo<=hi;bounds.append((lo,hi))
            if verbose:print('step',p-2,'degree',C[0],'bounds',float(lo),float(hi),'width',float(hi-lo),flush=True)
        old=C
    transfer_fast(Q,steps+1,(Q+1)*(steps+1),state_callback=callback)
    return bounds

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--Q',type=int,default=1);ap.add_argument('--steps',type=int,default=5);ap.add_argument('--u',default='1');ap.add_argument('--t',default='1');a=ap.parse_args()
    r=pressure(a.Q,a.steps,F(a.u),F(a.t))[-1];print('exact',r)
if __name__=='__main__':main()
