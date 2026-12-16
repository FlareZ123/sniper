#!/usr/bin/env python3
"""Finite numerical corroboration for the poset window beta convex-order bound.
Requires NumPy and SciPy. This is corroboration only, not a proof.
"""
from fractions import Fraction
from itertools import permutations
import numpy as np
from scipy.special import betainc

def natural_posets(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    for mask in range(1<<len(pairs)):
        rel={pairs[k] for k in range(len(pairs)) if (mask>>k)&1}
        if all((i,k) in rel for i,j in rel for j2,k in rel if j==j2):
            yield rel

def linear_extensions(n,rel):
    V=tuple(range(n))
    return [p for p in permutations(V)
            if all(p.index(i)<p.index(j) for i,j in rel)]

def beta_call(a,b,t):
    sf0=1-betainc(a,b,t); sf1=1-betainc(a+1,b,t)
    return a/(a+b)*sf1-t*sf0

def check(n,rel,grid):
    exts=linear_extensions(n,rel); total=len(exts); worst=(0.0,None)
    for x in range(n):
        D={y for y in range(n) if (y,x) in rel}
        U={y for y in range(n) if (x,y) in rel}
        gaps=[0]*(n+2)
        for ext in exts:
            L=max((ext.index(y)+1 for y in D),default=0)
            R=min((ext.index(y)+1 for y in U),default=n+1)
            gaps[R-L]+=1
        W=Fraction(sum(q*c for q,c in enumerate(gaps)),total*(n+1))
        s=2/float(W); mix=np.zeros_like(grid)
        for q,c in enumerate(gaps):
            if not c or q==0: continue
            term=(1-grid) if q==n+1 else beta_call(q,n+1-q,grid)
            mix+=(c/total)*term
        comp=(1-grid) if s<=2+1e-12 else beta_call(2,s-2,grid)
        excess=float(np.max(mix-comp))
        if excess>worst[0]: worst=(excess,(x,W,s,gaps))
        if excess>1e-8: raise AssertionError((n,rel,excess,worst[1]))
    return worst

def main():
    grid=np.linspace(0,1,201); cases=0; maximum=0.0; witness=None; counts=[]
    for n in range(1,7):
        pc=0
        for rel in natural_posets(n):
            pc+=1; excess,data=check(n,rel,grid); cases+=n
            if excess>maximum: maximum,witness=excess,(n,rel,data)
        counts.append(pc); print(f"n={n}: natural_posets={pc}")
    print(f"PASS: {cases} vertex cases; max grid excess={maximum:.3e}")
    print(f"poset counts: {counts}")
    if witness is not None: print(f"roundoff witness: {witness}")

if __name__=="__main__": main()
