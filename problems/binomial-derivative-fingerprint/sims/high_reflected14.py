#!/usr/bin/env python3
"""Finite high-orientation g=2 exclusion via the anchor-deletion cutoff.
Run from sims directory; argument range of reflected shifts m (inclusive).
"""
from gap_strip_gauss14 import run
from math import prod
import sys

def anchor(a,r,m):
    b=r-m+1;M=a-b
    if b<1 or M<m or M%2:return 'not-high-signed',None
    k=a+r;l=k+2;s=b-1;R=a-1
    assert R-s==M and k-1-R-s==m
    if M>1000000:raise RuntimeError('large magnitude candidate requires separate check',a,r,m,M)
    C=(k+1)*(k+2);A=k-1-R;B=l-1-s
    lo=B+1;hi=B+l+M*(B+R)//2+2
    def F(x):return prod(range(x-B,x-A))-C*prod(range(x+s+1,x+R+1))
    if F(lo)>0:raise RuntimeError('invalid lower bracket')
    if F(hi)<0:raise RuntimeError('invalid upper bracket')
    while lo<hi:
        t=(lo+hi)//2
        if F(t)<0:lo=t+1
        else:hi=t
    return ('anchor' if F(lo)==0 else 'no-anchor'),(k,R,l,s,lo)

def check(m):
    E=12*m+30+(4*m).bit_length()
    hits=run(2,m,E);candidates=[]
    for a,r in hits:
        status,t=anchor(a,r,m);candidates.append((a,r,status,t))
    print('HIGH',m,'power',E,'magnitude-hits',len(hits),'details',candidates,flush=True)
    assert all(c[2]!='anchor' for c in candidates)

if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:]);sys.set_int_max_str_digits(0)
    for m in range(lo,hi+1):check(m)
