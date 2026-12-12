#!/usr/bin/env python3
"""Standard-library exact gamma-basis and Sturm certificates for B_n h*."""
from math import comb,gcd
from functools import reduce
import json,sys

def gamma(h):
    d=len(h)-1; r=h.copy(); g=[]
    for i in range(d//2+1):
        c=r[i];g.append(c)
        for j in range(d-2*i+1):r[i+j]-=c*comb(d-2*i,j)
    assert not any(r)
    return g

def trim(p):
    while p and not p[-1]:p.pop()
    return p

def prim(p):
    trim(p)
    if not p:return p
    g=reduce(gcd,p,0)
    return [c//g for c in p]

def negrem(a,b):
    """Negative polynomial remainder times a strictly positive rational."""
    a=a.copy();lb=b[-1];scale=abs(lb);sgn=1 if lb>0 else -1
    while len(a)>=len(b):
        k=len(a)-len(b);c=a[-1]*sgn
        a=[scale*v for v in a]
        for j,v in enumerate(b):a[k+j]-=c*v
        a=prim(a)
    return [-v for v in a]

def sturm(p):
    p=prim(p.copy())
    if len(p)==1:return [p]
    seq=[p,prim([i*p[i] for i in range(1,len(p))])]
    while True:
        q=negrem(seq[-2],seq[-1])
        if not q:break
        seq.append(q)
    return seq

def sign(x):return (x>0)-(x<0)
def changes(s):
    s=[v for v in s if v];return sum(a!=b for a,b in zip(s,s[1:]))

def main(path):
    h=json.load(open(path));g=gamma(h);seq=sturm(g)
    assert len(seq[-1])==1, 'repeated root'
    left=[sign(p[-1])*(-1)**(len(p)-1) for p in seq]
    right=[sign(p[0]) for p in seq]
    assert g[0]>0
    vl,vr=changes(left),changes(right)
    print(path, 'degree h*',len(h)-1,'degree gamma',len(g)-1,'V(-infty)',vl,'V(0)',vr)
    assert vl-vr==len(g)-1
    print('Exact certificate: all h* roots are real, simple and negative.')
    return g
if __name__=='__main__':
    for p in sys.argv[1:]:main(p)
