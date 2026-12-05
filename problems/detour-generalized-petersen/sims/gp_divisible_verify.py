#!/usr/bin/env python3
"""Combine fixed-step positive certificates with universal rail insertion.
Prove exact DDD classification for every GP(r*k,k), r>=3.
"""
from pathlib import Path
from functools import lru_cache
import gp_construct_verify as fixed

# Direct finite representative lists are supplied by the prior generator.
@lru_cache(None)
def keys(k):
    if k==6:return None
    K,_=fixed.parse(k,f'gp{k}construct.out',2*k,2*k+1)
    return K

def red(z,Q,L):return z if z<L else L+(z-L)%Q

@lru_cache(None)
def base_has(k,r,a,b,d):
    n=k*r
    if a==b and d==0:return False
    if k==6:
        return not (r==3 and a==b==0 and d%2==0)
    K=keys(k);Q=2*k;L=2*k+1
    if d==0:return (0,1,-1,red(n-1,Q,L)) in K
    x,y=red(d-1,Q,L),red(n-d-1,Q,L)
    if a>b:a,b=b,a;x,y=y,x
    if a==b and x>y:x,y=y,x
    return (a,b,x,y) in K

@lru_cache(None)
def railred(k,d):
    if d==0:return 1+red(k-1,4,5),0
    x=red(d-1,4,5);y=red(k-d-1,4,5)
    return x+y+2,x+1

def has(k,r,a,b,J):
    t,d=divmod(J,k);k0,d0=railred(k,d)
    assert 6<=k0<=18
    return base_has(k0,r,a,b,t*k0+d0)

@lru_cache(None)
def degrees(k,r):
    n=k*r
    return tuple(sum(has(k,r,a,b,J) for b in range(2) for J in range(n)) for a in range(2))

def margins(k,r):
    n=k*r;D=2*n+2 if n%2==0 and k%2 else 4*n-1
    return tuple(3*d-D for d in degrees(k,r))

def prove():
    fail=[]
    for k in range(20,24):
        for r in range(3,10):
            v=margins(k,r);i=margins(k+4,r);j=margins(k,r+2);ij=margins(k+4,r+2)
            if r<8:
                coeff=[(v[a],i[a]-v[a]) for a in range(2)]
            else:
                coeff=[(v[a],i[a]-v[a],j[a]-v[a],ij[a]-i[a]-j[a]+v[a]) for a in range(2)]
            if any(min(c)<0 for c in coeff):fail.append((k,r,coeff))
            print('COEFF',k,r,coeff)
    print('FAIL',len(fail),fail)

if __name__=='__main__':prove()
