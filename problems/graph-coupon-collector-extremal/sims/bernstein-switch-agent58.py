#!/usr/bin/env python3
"""Exact greedy Bernstein-coefficient certificate for four-class switches.

For a chosen integer capacity cap D, constructs state polynomials and checks
all local sufficient inequalities from the analytic binomial-ratio criterion.
No floating point, no horizon cutoff, no sampling of p. Failure is a certificate
failure, not a stochastic counterexample. Python standard library only.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
import argparse

ZERO=F(0);ONE=F(1);HALF=F(1,2)

def caps(z):
    x,y,a,b=z
    return ((x+a,y+b),(x+b,y+a))

def group(c,i):
    return (0,1,0,1)[c] if i==0 else (0,1,1,0)[c]

def aff(a,u,v):
    """Multiply Bernstein coefficients of degree n-1 by u*p+v*(1-p)."""
    n=len(a)
    return [v*a[0]]+[ (u*j*a[j-1]+v*(n-j)*a[j])/n for j in range(1,n) ]+[u*a[-1]]

def plus(*args):return [sum(ts,ZERO) for ts in zip(*args)]
def sub(a,b):return [x-y for x,y in zip(a,b)]
def scale(a,c):return [c*v for v in a]
def comp(a):return [ONE-v for v in a]
def pvar(n):return [F(j,n) for j in range(n+1)] if n else [ZERO]

def canon(z):
    x,y,a,b=z;flip=False
    if x<y:x,y=y,x;flip=not flip
    if a<b:a,b=b,a;flip=not flip
    if (x,y)<(a,b):x,y,a,b=a,b,x,y
    return (x,y,a,b),flip

def run(D,verbose=False):
    states=[]
    for x in range(D+1):
        for a in range(min(x,D-x)+1):
            for y in range(x+1):
                for b in range(a+1):
                    if (x,y)>=(a,b):states.append((x,y,a,b))
    states.sort(key=lambda z:(sum(z),z));W={};stats={};last=-1;corrections=0
    def get(z):
        zz,flip=canon(z);w=W[zz]
        return comp(w[::-1]) if flip else w
    def check(name,a,z):
        stats[name]=stats.get(name,0)+len(a)
        for j,c in enumerate(a):
            assert c>=0,(name,z,j,c)
    for z in states:
        x,y,a,b=z;m=sum(z);cap=caps(z)
        if m==0:W[z]=[ZERO];continue
        if verbose and m!=last:
            last=m
            print(f'm={m} states={len(W)}',flush=True)
        rs=[[F(z[c],cap[i][group(c,i)]) if z[c] else ZERO for c in range(4)] for i in [0,1]]
        ch=[tuple(v-(j==c) for j,v in enumerate(z)) if z[c] else None for c in range(4)]
        ws=[get(ch[c]) if z[c] else None for c in range(4)]
        tie=x==y or a==b
        v=y+b
        cs=[comb(m,cap[i][0]) for i in [0,1]]
        # Degree m polynomial for h! coefficient of forcing at h=m-1.
        terms=[]
        for c in range(4):
            if not z[c]:continue
            cs2=[comb(m-1,caps(ch[c])[i][0]) for i in [0,1]]
            u=plus(scale(ws[c],cs2[0]),scale(comp(ws[c]),cs2[1]))
            terms.append(aff(u,rs[0][c],rs[1][c]))
        force=plus(*terms)
        if tie:
            W[z]=pvar(m)
        else:
            assert cs[1]>cs[0]
            req=[(cs[1]-f)/(cs[1]-cs[0]) for f in force]
            if v>0:
                avg=scale(plus(*[aff(ws[c],rs[0][c],rs[1][c]) for c in range(4) if z[c]]),HALF)
                hi=plus(*[aff(ws[c],rs[0][c],rs[1][c]) for c in [0,2] if z[c]])
                w=[max(ZERO,a,b) for a,b in zip(req,avg)]
                corrections+=sum(q>aa for q,aa in zip(w,avg))
                check('A',sub(hi,w),z);check('F',scale(sub(w,avg),2),z)
            else:
                low=[pvar(m),req]
                for g in range(2):
                    terms=[aff(comp(ws[c]),rs[0][c],rs[1][c]) for c in range(4) if z[c] and group(c,1)==g]
                    low.append(comp(plus(*terms)))
                w=[max(ZERO,*ts) for ts in zip(*low)]
                check('delta',sub(w,low[0]),z)
                for lo in low[2:]:check('boundary',sub(w,lo),z)
            W[z]=w
        w=W[z];check('weight',w,z);check('complement',comp(w),z)
        cur=plus(scale(w,cs[0]),scale(comp(w),cs[1]))
        lead=sub(force,cur);check('lead',lead,z)
    print(f'PASS maximum capacity={D}; canonical states={len(W)}; exact Bernstein coefficients={sum(stats.values())}; corrections={corrections}; categories={stats}',flush=True)
    return W,stats

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('capacity',type=int);p.add_argument('--verbose',action='store_true');args=p.parse_args()
    run(args.capacity,args.verbose)
