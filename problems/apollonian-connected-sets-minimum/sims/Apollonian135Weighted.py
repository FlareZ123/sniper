#!/usr/bin/env python3
"""Exact polynomial certificate for all-order 3-tree coefficientwise minimum.

See coefficientwise.md for the transfer and mixed-basis recurrence proof.
All coefficient arithmetic is exact over Z[X]; no bounded graph enumeration.
"""
from itertools import product
from functools import lru_cache
from Apollonian135 import MASKS, PM, UP, RET
Z=(0,);ONE=(1,)
def trim(a):
    n=len(a)
    while n>1 and not a[n-1]:n-=1
    return tuple(a[:n])
def add(a,b):
    n=max(len(a),len(b));c=[0]*n
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def sub(a,b):return add(a,tuple(-x for x in b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def shift(a,k=1):return trim((0,)*k+a)
def psum(xs):
    a=Z
    for x in xs:a=add(a,x)
    return a
def pprod(xs):
    a=ONE
    for x in xs:a=mul(a,x)
    return a
@lru_cache(None)
def abc(n):
    if n==0:return ONE,ONE,ONE
    a,b,c=abc(n-1);xc=shift(c)
    return add(ONE,xc),add(a,xc),add(b,xc)
@lru_cache(None)
def path(n,p):
    a=abc(n)
    return (ONE,)+tuple(a[PM[p][s].bit_length()-1] for s in MASKS)
def tri(A):
    return (ONE,)+tuple(add(pprod(A[d][RET[d][s]] for d in range(3)),shift(pprod(A[d][RET[d][s]|4] for d in range(3)))) for s in MASKS)
def par(A):return tuple(pprod(a[s] for a in A) for s in range(8))
def grid(bs,op,types):
 axes=[i for i,b in enumerate(bs) if b>=0];pts=list(product(range(4),repeat=len(axes)));gaps={}
 for t in pts:
  m=[0]*len(bs)
  for i,j in zip(axes,t):m[i]=j+1
  S=op(tuple(path(k,max(0,b)) for k,b in zip(m,bs)));n=sum(m)+(op is tri)
  gaps[t]=tuple(tuple(shift(sub(S[s],path(n,p)[s]),s.bit_count()) for s in MASKS) for p in range(6))
 for d,typ in enumerate(types):
  prev=gaps;gaps={}
  for t in pts:
   if typ==0:
    if t[d]==0:gaps[t]=prev[t];continue
    t0=t[:d]+(t[d]-1,)+t[d+1:]
    gaps[t]=tuple(tuple(sub(x,y) for x,y in zip(a,b)) for a,b in zip(prev[t],prev[t0]))
   else:
    if t[d]<3:gaps[t]=prev[t];continue
    vs=[prev[t[:d]+(i,)+t[d+1:]] for i in range(3)]
    gaps[t]=tuple(tuple(sub(prev[t][p][s],shift(psum(v[p][s] for v in vs))) for s in range(7)) for p in range(6))
 return gaps

def check():
    for k,op in [(2,par),(3,tri)]:
        total=coefficients=0; ncases=0; witnesses=[]
        for bs in product(range(-1,6),repeat=k):
            d=sum(b>=0 for b in bs)
            # Delta basis in every active axis, except the last axis of a
            # fully active tetrahedron, where the affine-residual basis is used.
            types=(0,0,1) if k==3 and d==3 else (0,)*d
            g=grid(bs,op,types)
            valid=[p for p in range(6) if all(min(psum(v[p][s-1] for s in U))>=0 for v in g.values() for U in UP)]
            assert valid,(k,bs,types)
            p=valid[0];witnesses.append(p)
            for v in g.values():
                for U in UP:
                    f=psum(v[p][s-1] for s in U)
                    assert min(f)>=0
                    coefficients+=len(f)
            total+=len(g)*len(UP); ncases+=1
        print(f"{'parallel' if k==2 else 'tetra'}: {ncases} oriented cases, {total} mixed corner polynomials, {coefficients} stored coefficients all nonnegative")
        if __import__('sys').argv[1:]==['--witnesses']:
            print('witness table:',','.join(map(str,witnesses)))
if __name__=='__main__':check()
