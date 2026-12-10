#!/usr/bin/env python3
"""Exact signed-clique / two-star comparisons in the alpha window.

The floating root is used only to choose diagnostic windows. All cap and
monotonicity comparisons are integer comparisons. No effective global
cutoff is asserted by this program.
"""
from math import isqrt, floor
from functools import lru_cache
import argparse
from clique_gap64 import Template
from clique_gap_fast64 import anchored, block_words, u_values


def triangular(C):
    t=(1+isqrt(1+8*C))//2
    return t-1,C-t*(t-1)//2


def clique(C,M):
    """Explicit clique-side cap at its eventual maximal anchor."""
    h,m=triangular(C)
    q=h+1;b=M+2
    if m==0:
        return anchored(Template(b,q,()),0,q)
    if m==1:
        T=Template(b,q,((0,q),(1,q)),(q,q+1))
        return anchored(T,2,q)
    if m==h:
        q+=1;T=Template(b,q,(),(q,q+1))
        return anchored(T,0,q+2)
    w=m+1
    P=Template(b,q,tuple((i,q+i) for i in range(w)),(q+w,q+w+1))
    D=Template(b,q,tuple((q+2*i,q+2*i+1) for i in range(w)),(q+2*w,q+2*w+1))
    # Compare exact two anchors even outside a proven effective cutoff.
    return min(anchored(P,0,q+1),anchored(D,0,q))


def star(C,M):
    """Exact L_2 at the eventual maximizing safe center anchor."""
    K=M-C
    assert M>=4 and K>=4
    B=0
    for j in range(1,M-2):
        B=j*(1+B)
    Q3=1+B
    Q2=1+(M-2)*Q3
    Q1=1+(M-1)*Q2
    return (K-2)*Q1+6*((K-4)*(Q2-Q3)+Q2)


def values(C,M):
    out=star(C,M),clique(C,M)
    block_words.cache_clear();u_values.cache_clear()
    return out


def increasing(a,b):
    return b[0]*a[1]>a[0]*b[1]


def F(c,h,m):
    if m==0:return 0
    if m==1:return 1
    if m==h:return 1-2*c
    return min(2,1+4*c*m/h)


def threshold(C):
    """Asymptotic location at fixed C, for choosing diagnostic windows."""
    alpha=0.7968121300200199
    u=1-alpha;s=2*alpha-1
    h,m=triangular(C)
    S0=6-2/u
    return C/alpha-u*h/alpha+3+u/(alpha*s)*(2*alpha-2*alpha**2/3+F(alpha,h,m)-S0)


def test():
    alpha=0.7968121300200199
    fixed=total=roll=windows=0
    # Verify a strict switch and adjacent-ratio monotonicity at fixed C.
    for h in range(8,21):
        for m in sorted(set((0,1,2,h//2,h-1,h))):
            C=h*(h+1)//2+m
            mid=floor(threshold(C))-3
            # Window starts two integers below the approximant.
            vals=[values(C,M) for M in range(mid-2,mid+4)]
            assert all(increasing(a,b) for a,b in zip(vals,vals[1:])),(C,mid)
            assert vals[0][0]<vals[0][1] and vals[-1][0]>vals[-1][1],(C,mid)
            fixed+=len(vals)-1;windows+=1
    # Fixed total deletions r (C+M constant): check the two jumps near
    # triangular rollover and a few generic adjacent budgets.
    for h in range(8,26):
        for m in sorted(set((0,1,2,h//2,h-1,h))):
            C=h*(h+1)//2+m
            M=round(C/alpha)
            a,b=values(C,M),values(C-1,M+1)
            assert increasing(a,b),(h,m,C,M)
            total+=1
            roll+=m in (0,h)
    print(f'PASS {fixed} fixed-C adjacent comparisons in {windows} switch windows; {total} fixed-r comparisons incl {roll} rollovers')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('C',nargs='?',type=int)
    ap.add_argument('M',nargs='?',type=int)
    ap.add_argument('--test',action='store_true')
    a=ap.parse_args()
    if a.test:test();return
    if a.C is None or a.M is None:ap.error('supply C M or --test')
    S,Q=values(a.C,a.M)
    print('winner:', 'two-star' if S<Q else 'signed-clique' if S>Q else 'tie')
    print('two-star cap:',S,'clique cap:',Q)

if __name__=='__main__':main()
