#!/usr/bin/env python3
"""Exact signed Euclidean certificate for A268434 adjacent quotient rows.
Positive leading coefficients and strict degree descent in g,f,-rem(g,f),...
are equivalent to strict directed interlacing of consecutive-degree monic rows.
Integer pseudo-remainders preserve the sign because divisors have positive LC.
"""
from math import gcd
from functools import reduce
import sys

def primitive(a):
    g=reduce(gcd,a,0)
    return [v//g for v in a] if g>1 else a

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def neg_prem(a,b):
    # scaled -remainder, all scales positive; primitive after each elimination
    a=a[:]; lc=b[-1]; assert lc>0
    while len(a)>=len(b):
        u=a[-1]; shift=len(a)-len(b)
        z=gcd(lc,u); h=lc//z; v=u//z
        a=[h*x for x in a]
        for i,x in enumerate(b): a[shift+i]-=v*x
        a=primitive(trim(a))
    return [-x for x in a]

def next_row(q,n):
    return [(n*n+(k+1)**2)*(q[k] if k<len(q) else 0)+(q[k-1] if k else 0) for k in range(n+1)]

def certify(f,g):
    a,b=primitive(g),primitive(f)
    if len(a)!=len(b)+1 or a[-1]<=0 or b[-1]<=0: return False
    while len(b)>1:
        c=neg_prem(a,b)
        if len(c)!=len(b)-1 or c[-1]<=0:return False
        a,b=b,c
    return b[0]>0

if __name__=='__main__':
    max_n=int(sys.argv[1]) if len(sys.argv)>1 else 100
    q=[1]
    for n in range(1,max_n+1):
        r=next_row(q,n)
        assert certify(q,r), n
        q=r
        if n%10==0 or n==max_n:print('PASS Q_%d vs Q_%d'%(n-1,n),flush=True)
    print('All %d adjacent quotient pairs certified; positive coefficients imply all zeros are negative.'%max_n)
