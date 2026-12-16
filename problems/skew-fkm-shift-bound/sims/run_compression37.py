#!/usr/bin/env python3
"""Exact terminal-run rank transfer certificates, Agent 37."""
from math import comb, factorial
from itertools import product
from functools import lru_cache
from random import Random
import argparse


def add(a,b):
    n=max(len(a),len(b));out=[0]*n
    for p in (a,b):
        for i,x in enumerate(p):out[i]+=x
    return tuple(out)


def linear(a,c):
    out=[0]*(len(a)+1)
    for i,x in enumerate(a):out[i]+=c*x;out[i+1]+=x
    return tuple(out)


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return tuple(out)


@lru_cache(None)
def rising(a,L):
    out=(1,)
    for i in range(a,a+L):out=linear(out,i)
    return out


def formula(r,L,h):
    if h==0:return rising(r,L)
    out=(0,)*(L+1)
    for ell in range(1,min(h,L)+1):
        p=mul(rising(0,ell),rising(r+ell,L-ell))
        c=comb(h-1,ell-1)*comb(L,ell)
        out=add(out,tuple(c*x for x in p))
    return out


def recurrence(r,L,H):
    g=[(1,)]+[(0,)]*H
    for n in range(1,L+1):
        prefix=(0,)*n;out=[]
        for h,p in enumerate(g):
            prefix=add(prefix,p)
            q=tuple([0]+list(prefix))
            out.append(add(q,tuple((r+n-1+h)*x for x in p)))
        g=out
    return g


def rank_step(g,sgn):
    if sgn=='-':g=g[::-1]
    L=len(g[0]);prefix=(0,)*L;out=[(0,)*(L+1)]
    for i,p in enumerate(g,1):
        prefix=add(prefix,p)
        out.append(add((0,)+prefix,tuple(i*x for x in p)))
    return out[::-1] if sgn=='-' else out


def run_step(g,sgn,L):
    if sgn=='-':g=g[::-1]
    K=len(g)-1
    out=[(0,)*(len(g[0])+L) for _ in range(K+L+1)]
    for i,p in enumerate(g):
        if not any(p):continue
        for h in range(K-i+1):
            out[i+L+h]=add(out[i+L+h],mul(p,formula(i+1,L,h)))
    return out[::-1] if sgn=='-' else out


def check_word(w):
    g=[(1,)];h=[(1,)];last='';L=0
    for s in w+'!':
        if s!=last and L:
            h=run_step(h,last,L);L=0
        if s=='!':break
        g=rank_step(g,s);last=s;L+=1
    assert h==g,(w,h,g)


def moments_obstruction():
    # +--- has an obligatory first shift 1; the remaining three variables
    # have four words, given by a jump at 1,2,3 or no jump.
    a=[(0,3,4),(1,0,4),(1,2,0),(1,2,3)]
    # Correct first jump path: subsequent shifts j+1; j=2,3 -> 3,4.
    from math import prod
    z=[sum(prod(row[i] for i in range(3) if S>>i&1) for row in a)
       for S in range(8)]
    assert z==[4,3,7,4,11,7,18,6],z
    # At cap3 the z-shifts must be 3,3,3,2. On the unique 2-word,
    # x=3*sum(x)-sum(xz)=2, y=3*sum(y)-sum(yz)=3, impossible xy sum=4.
    assert (3*z[1]-z[5])*(3*z[2]-z[6])>z[3]
    # At equal variables the simple bounded expression is ((m+1)t+1)(t+1)_m.
    for m in range(1,21):
        g=[(1,)]
        for s in '+'+'-'*m:g=rank_step(g,s)
        v=(0,)*(m+2)
        for p in g:v=add(v,p)
        assert v==mul((1,m+1),rising(1,m))


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max',type=int,default=10)
    ap.add_argument('--words',type=int,default=10);a=ap.parse_args()
    count=0
    for r in range(1,a.max+1):
        for L in range(1,a.max+1):
            for h,p in enumerate(recurrence(r,L,a.max)):
                assert p==formula(r,L,h),(r,L,h,p,formula(r,L,h))
                count+=1
    print('PASS conditional run entries',count)
    count=0
    for L in range(1,a.words+1):
        for w in map(''.join,product('+-',repeat=L)):
            check_word(w);count+=1
    print('PASS full word transfers',count)
    moments_obstruction();print('PASS multiaffine obstruction and equal-variable hook identities')
