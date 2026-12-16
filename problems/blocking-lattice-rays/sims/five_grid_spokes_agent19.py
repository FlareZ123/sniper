#!/usr/bin/env python3
"""Exact constructor/checker for the embedded five-grid compression family."""
from math import gcd
from collections import Counter
from sys import argv
from extra_spokes_agent19 import construct, primitive, sub, neg

# Agent 22's exact five-grid directed witness, translated to center (0,0).
WITNESS = [((-2,-2),(-2,2)),((-1,2),(2,2)),((-1,-2),(2,1)),
           ((2,1),(2,-1)),((-2,2),(2,-2)),((2,-2),(-1,-2)),
           ((2,-1),(-1,2)),((1,1),(-2,-2)),((-1,0),(1,1)),
           ((2,2),(-1,0))]
RAYS = [(a,b) for a in range(-2,3) for b in range(-2,3)
        if (a>0 or a==0 and b>0) and gcd(a,b)==1]

def check(n,arcs):
    h=n//2; lo=1-h if n%2==0 else -h
    grid={(x,y) for x in range(lo,h+1) for y in range(lo,h+1)}
    sources=Counter(a for a,b in arcs); targets=Counter(b for a,b in arcs)
    assert sources==targets and set(sources.values())=={1}
    lights=set(sources); assert lights<=grid
    seen=set(); covered=set()
    for a,b in arcs:
        d=sub(b,a); g=gcd(*d); assert g>0
        u=primitive(d); assert u not in seen; seen.add(u)
        for i in range(1,g):
            p=(a[0]+i*u[0],a[1]+i*u[1]); assert p in grid and p not in lights
            covered.add(p)
        covered.add(b)
    assert covered==grid
    return len(lights)

def parameters(n):
    h=n//2; H=h-1 if n%2==0 else h
    for x in range(h//3+1,H//2+1):
        for y in range(x-H//2,H//2-x+1):
            t=abs(y)
            if 3*x-2*t<=h or 2*(x+t)>H: continue
            if gcd(x,y)!=1 or gcd(x*x+y*y,130)!=1: continue
            # Only the small-coordinate d-role of the earlier shear gadgets
            # can intersect, and only in this unsafe polygon.
            if 5*x+20*t>3*H and 7*x+t<=3*H and (x-2*t)%3==0: continue
            yield x,y

def improve(n):
    arcs,diamonds,shears=construct(n)
    baseline=len(arcs); remaining=set(arcs); new=[]; used=set(); count=0
    for x,y in parameters(n):
        def M(v):
            a,b=v; return a*x-b*y,a*y+b*x
        for u in RAYS:
            v=M(u); assert gcd(*v)==1
            canon=min(v,neg(v)); assert canon not in used; used.add(canon)
            k=2//max(map(abs,u)); a=tuple(k*w for w in v); b=neg(a)
            assert (a,b) in remaining and (b,a) in remaining,(n,x,y,u)
            remaining.remove((a,b)); remaining.remove((b,a))
        new.extend((M(a),M(b)) for a,b in WITNESS)
        count+=1
    final=sorted(remaining)+new
    assert len(final)==baseline-6*count
    assert check(n,final)==len(final)
    return baseline,len(final),count

if __name__=='__main__':
    assert check(5,WITNESS)==10
    for n in range(3,int(argv[1])+1):
        old,new,count=improve(n)
        if n<12 or n%20==0: print(n,old,new,count,flush=True)
    print('PASS every n from 3 to',argv[1],flush=True)
