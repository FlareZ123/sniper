#!/usr/bin/env python3
"""Exact integer closed-box certificate for the ordinary-clique bound.
No sampling, floats, or external packages. Each rejection is a necessary
inequality for every point of the closed box. See accompanying proof.
"""
import argparse
from math import isqrt
from collections import Counter

D=1<<30

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

def dcap(cl,ch,R,E):
    # k=c-1. A strictly positive lower bound on k-jR guarantees
    # the unsaturated j-fold difference-support estimate.
    if R<0:return 0
    if R==0:return E
    k=cl-E
    if k<=R:return D
    J=min(2048,(k-1)//R)
    H=J*k-R*J*(J+1)//2
    if H<=0:return D
    return min(D,E+ceildiv(ch*ch,H))

def mcap(cl,ch,wl,wh,K,E):
    t=cl-K-2*E
    if t>wh:return 0
    if t<=0:return D
    # Each mixed shift has at least t actual normalized overlap.
    cap=min(D,ceildiv(wh*ch,t))
    if t>E:
        best=t-isqrt(max(0,(wh-t)*(ch-t)))
        for r in (t//4,t//2,3*t//4,best,best-E,best+E,t-E):
            if not (E<=r<t):continue
            cap=min(cap,ceildiv((wh-r+E)*(ch-r+E),t-r))
    r=wh-cl+2*K+4*E
    if r<0:return 0
    dc=dcap(cl,ch,r,E)
    if dc<D:cap=min(cap,ceildiv(dc+E,2))
    return cap

def solve(P,num,den,maxdepth):
    E=ceildiv(D,P)
    # Coordinates are real cardinalities scaled by D/p, endpoints integer.
    # b>=num*p/den, c>=2*num*p/den follows from the contender ratio.
    lo=(D*num//den,2*D*num//den,0,0)
    hi=(D//2+3*E,D//4+2*E,D,D//2+3*E)
    stack=[(lo,hi,0)];stats=Counter();deep=0
    while stack:
        lo,hi,dep=stack.pop();stats['nodes']+=1;deep=max(deep,dep)
        bl,cl,hl,wl=lo;bh,ch,hh,wh=hi
        # All interval shrinkage follows from linear inequalities listed
        # in the manuscript. Retain all original feasible points.
        for _ in range(5):
            # b+2c<=p/2+3; b+4c+h<=p+4
            bh=min(bh,D//2+3*E-2*cl,D+4*E-4*cl-hl)
            ch=min(ch,ceildiv(D//2+3*E-bl,2),ceildiv(D+4*E-bl-hl,4))
            hh=min(hh,D+4*E-bl-4*cl)
            # h>=b-c, w<=h, w<=b, b<=h+w+3.
            hl=max(hl,bl-ch,wl,bl-wh-3*E)
            wl=max(wl,bl-hh-3*E)
            wh=min(wh,bh,hh)
            bh=min(bh,hh+ch,hh+wh+3*E)
            cl=max(cl,bl-hh)
            # den*b*c >= num*D*(b+2c+h-E). Solve for h;
            # bilinear maximum over rectangle occurs at a corner.
            H=max(ceildiv(den*b*c,num*D)-b-2*c+E for b in (bl,bh) for c in (cl,ch))
            hh=min(hh,H)
            if min(bh-bl,ch-cl,hh-hl,wh-wl)<0:break
        if min(bh-bl,ch-cl,hh-hl,wh-wl)<0:
            stats['linear']+=1;continue
        # ratio upper at largest b,c and smallest h (monotone in b,c)
        if den*bh*ch < num*D*(bh+2*ch+hl-E):
            stats['ratio']+=1;continue
        # terminal pure/mixed decomposition. K actual <= h-w.
        K=hh-wl
        if K<0:stats['linear']+=1;continue
        need=bl-wh-E
        pure=dcap(cl,ch,K+E,E)
        if pure<need:
            mixed=mcap(cl,ch,wl,wh,K,E)
            if pure+mixed<need:
                stats['terminal']+=1;continue
        lo=(bl,cl,hl,wl);hi=(bh,ch,hh,wh)
        if dep>=maxdepth or max(h-l for l,h in zip(lo,hi))<=1:
            print('UNRESOLVED',dep,lo,hi,'terminal',need,pure,mcap(cl,ch,wl,wh,K,E))
            return False,stats,deep
        # Longest-side bisection; overlapping closed faces.
        j=max(range(4),key=lambda j:hi[j]-lo[j]);mid=(lo[j]+hi[j])//2
        a=list(hi);a[j]=mid
        b=list(lo);b[j]=mid
        stack.append((tuple(b),hi,dep+1));stack.append((lo,tuple(a),dep+1))
    return True,stats,deep

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--P',type=int,default=10000)
    p.add_argument('--num',type=int,default=99);p.add_argument('--den',type=int,default=2000)
    p.add_argument('--depth',type=int,default=80);a=p.parse_args()
    assert a.P>=100 and 0<a.num<a.den
    ok,s,d=solve(a.P,a.num,a.den,a.depth)
    print('P',a.P,'target',a.num,a.den,'pass',ok,'depth',d,'counts',dict(s))
    assert ok
