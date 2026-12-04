#!/usr/bin/env python3
"""Literal 8x8 height-30 box-free certificate."""
from itertools import combinations
BASE=[3251285370242369355,15195458703467182260,
      5155346916483083805,13291397157226467810]
EXTRA=[5124380392795398840,12891601825797590295]
P=list(combinations(range(8),2))
def g(x): return ((x<<1)^(11 if x&4 else 0))&7
def tr(x):
    return sum(((x>>(8*j+i))&1)<<(8*g(j)+g(i))
               for i in range(8) for j in range(8))
def slots(x):
    return {(i,h,j,k,c) for i,h in P for j,k in P for c in (0,1)
            if all((x>>(8*v+u)&1)==c for u in (i,h) for v in (j,k))}
def main():
    layers=[]
    for base in BASE:
        x=base
        for _ in range(7):
            layers.append(x);x=tr(x)
        assert x==base
    layers.extend(EXTRA)
    assert len(layers)==len(set(layers))==30
    used=set()
    for i,x in enumerate(layers):
        assert 0<=x<1<<64
        f=slots(x)
        assert len(f)==(40 if i<28 else 48)
        assert not used&f
        used|=f
    assert len(used)==1216
    print("PASS: 30 distinct layers, 1216 distinct colored footprints")
if __name__=="__main__":main()
