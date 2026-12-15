#!/usr/bin/env python3
"""High reflected orientation, fixed degree gap g and reflected displacement m.
The prime-deletion cutoff is proven in the accompanying manuscript.
"""
from gap_strip_gauss14 import run
from math import prod
import sys

def anchor(a,r,g,m):
    b=r-m+1;M=a-b
    if b<1 or M<m or (g+M)%2:return 'not-high-signed',None
    k=a+r;l=k+g;s=b-1;R=a-1
    assert R-s==M and k-1-R-s==m
    if M>1000000:raise RuntimeError('large magnitude candidate requires separate check',a,r,g,m,M)
    C=prod(range(k+1,l+1));A=k-1-R;B=l-1-s
    lo=B+1;hi=B+l+M*(B+R)//g+2
    def F(x):return prod(range(x-B,x-A))-C*prod(range(x+s+1,x+R+1))
    assert F(lo)<=0 and F(hi)>=0
    while lo<hi:
        t=(lo+hi)//2
        if F(t)<0:lo=t+1
        else:hi=t
    return ('anchor' if F(lo)==0 else 'no-anchor'),(k,R,l,s,lo)

def check(g,m):
    E=(48*m+g-1)//g+128+24*(g-1).bit_length()+(4*m+4).bit_length()
    hits=run(g,m,E);candidates=[]
    for a,r in hits:
        status,t=anchor(a,r,g,m);candidates.append((a,r,status,t))
    print('HIGH-GENERAL',g,m,'power',E,'magnitude-hits',len(hits),'details',candidates,flush=True)
    assert all(c[2]!='anchor' for c in candidates)

if __name__=='__main__':
    g,lo,hi=map(int,sys.argv[1:]);sys.set_int_max_str_digits(0)
    for m in range(lo,hi+1):check(g,m)
