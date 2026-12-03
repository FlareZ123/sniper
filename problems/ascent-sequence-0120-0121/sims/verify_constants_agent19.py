#!/usr/bin/env python3
"""Finite diagnostics for the run-pool inequalities (not proof premises)."""
from itertools import combinations
import argparse


def words(P,n):
    rows=[(0,)]
    for _ in range(2,n+1):
        out=[]
        for w in rows:
            bad=set()
            for a,b,c in combinations(w,3):
                if a<b<c:
                    if P!='0121':bad.add(a)
                    if P!='0120':bad.add(b)
            B=1+sum(a<b for a,b in zip(w,w[1:]))
            out.extend(w+(q,) for q in range(B+1) if q not in bad)
        rows=out
    return rows


def singleton_check(P,w):
    seen={0}; U=1; asc=0; A=Df=Dr=r=W=0
    W=1
    for p,q in zip(w,w[1:]):
        fresh=q not in seen
        if p>q:
            W+=U
            if fresh:Df+=1
            else:Dr+=1
        elif p<q and not fresh:A+=1
        if not fresh:r+=1
        asc+=p<q;seen.add(q)
        U=asc+2-len(seen)
        assert U==1+A-Df
        if P=='0120':
            assert A+Dr<=2*(Df+Dr),(w,A,Df,Dr)
            assert 2*U<=2+r,(w,U,r)
        else:
            assert U<=1+Dr and U<=1+A,(w,U,A,Dr)
        # Sum of arithmetic progression upper bound, plus telescoping losses.
        assert 4*W<=r*r+10*r+12,(w,W,r)


def pair_check(w):
    cut=next((i for i,q in enumerate(w) if q>=2),len(w))
    if cut==len(w):return
    k=sum(a<b for a,b in zip(w[:cut],w[1:cut]));U=k;W=k
    seen=set(w[:cut]);R=D=0;prev=w[cut-1]
    for q in w[cut:]:
        fresh=q not in seen
        if q<prev:
            assert fresh
            W+=U;D+=1;U-=1
        elif q>prev and not fresh:U+=1
        if not fresh:R+=1
        seen.add(q);prev=q
        assert U<=k
        assert 2*W<=2*k*R+k*(k+1)+2*k

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=11);a=ap.parse_args()
    for P in ('0120','0121','pair'):
        count=0
        for w in words(P,a.n):
            (pair_check(w) if P=='pair' else singleton_check(P,w));count+=1
        print(P,count,'words, all prefix inequalities PASS')
