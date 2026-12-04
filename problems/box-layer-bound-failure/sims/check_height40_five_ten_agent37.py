#!/usr/bin/env python3
"""Literal 5x10 height-40 certificate and exact fixed-minimum quotient census."""
from itertools import combinations, product
from collections import Counter

FIXED = [
 411025905823939,481987474809222,268070872731973,215015067675062,
 643912432033401,857829043197773,1000817349503154,624941492263285,
 929855768301112,125082548252346,338999172198855,196044132699964,
 428931695851211,357970116229363,696968210991412,910884839167561,
 786900747425905,500958414579338,767929790613260,714873994078094]
FULL = [132166222437037,277745642023508,416394307035345,198541628546862]
R = list(combinations(range(5), 2))
C = list(combinations(range(10), 2))
def rc(j): return 5*(j//5)+(j+1)%5
def rotate(x):
    return sum(((x>>(5*j+i))&1) << (5*rc(j)+(i+1)%5)
               for i in range(5) for j in range(10))
def slots(x):
    return {(i,h,j,k,c) for i,h in R for j,k in C for c in (0,1)
            if all((x>>(5*v+u)&1)==c for u in (i,h) for v in (j,k))}
def rotate_slot(s):
    i,h,j,k,c = s
    return (*sorted(((i+1)%5,(h+1)%5)),*sorted((rc(j),rc(k))),c)
def orbit(s):
    out=[]
    for _ in range(5):
        out.append(s);s=rotate_slot(s)
    assert len(set(out))==5
    return min(out)
def main():
    layers=FIXED[:]
    assert all(rotate(x)==x for x in FIXED)
    for x in FULL:
        for _ in range(5):
            layers.append(x);x=rotate(x)
    assert len(layers)==len(set(layers))==40
    used=set()
    for x in layers:
        assert 0<=x<1<<50
        f=slots(x)
        assert len(f)==20 and not f&used
        used|=f
    assert len(used)==800
    # Direct independently enumerated fixed-layer quotient masks.
    allq={orbit((i,h,j,k,c)) for i,h in R for j,k in C for c in (0,1)}
    assert len(allq)==180
    freq=Counter(); n=0
    for a,b in product(range(32),repeat=2):
        x=0
        for j in range(5):
            x|=a<<(5*j);x|=b<<(5*(j+5))
            a=((a<<1)|(a>>4))&31
            b=((b<<1)|(b>>4))&31
        assert rotate(x)==x
        f=slots(x)
        if len(f)!=20: continue
        n+=1
        q={orbit(s) for s in f}
        assert len(q)==4
        assert sum(j//5==k//5 for i,h,j,k,c in q)==2
        freq.update(q)
    assert n==100
    assert Counter(freq.values())=={2:100,5:40}
    assert len(allq-freq.keys())==40
    assert all((j//5==k//5)==(n==5) for (i,h,j,k,c),n in freq.items())
    print("PASS: 40 distinct layers; 800 distinct colored rectangles; 100 fixed minimum layers, 40 internal and 100 cross quotient slots")
if __name__=="__main__": main()
