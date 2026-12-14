#!/usr/bin/env python3
"""Literal pattern checks and walk-contact diagnostics; not proof premises."""
from collections import Counter
from itertools import permutations
import sys

def avoid(p, plane):
    n=len(p)
    for i in range(n-1):
        a,b=p[i:i+2]
        if a>=b: continue
        if plane:
            if any(a<u<v<b for u in p[:i] for v in p[i+2:]): return False
        else:
            if any(a<p[j]<p[k]<b for j in range(i+2,n) for k in range(j+1,n)): return False
    return True

def min_mass(p, plane):
    if plane:
        return sum(not any(u<v<b for u in p[:i] for v in p[i+1:]) for i,b in enumerate(p))
    return sum(not any(p[j]<p[k]<b for j in range(i+1,len(p)) for k in range(j+1,len(p))) for i,b in enumerate(p))

def record(p, right):
    return sum(all(b>v for v in (p[i+1:] if right else p[:i])) for i,b in enumerate(p))

def gaps(p,plane):
    n=len(p); forbidden=set()
    for i,(a,b) in enumerate(zip(p,p[1:])):
        for u in (p[:i] if plane else p[i+2:]):
            if a<u<b: forbidden.update(range(u,b))
    return tuple(m for m in range(1,n) if m not in forbidden)

def literal(nmax):
    for n in range(nmax+1):
        hist=[Counter(),Counter()]; gap=[Counter(),Counter()]; actual=0
        for p in permutations(range(1,n+1)):
            for k in (0,1):
                if avoid(p,k):
                    r=record(p,not k); s=min_mass(p,k)
                    hist[k][s,r]+=1; gap[k][gaps(p,k),r]+=1
                    if k==1: actual+=1
        assert hist[0]==hist[1],(n,'mass and records')
        assert gap[0]==gap[1],(n,'full gap set and records')
        print('literal',n,actual,len(hist[0]),len(gap[0]),flush=True)

def contacts(nmax):
    layer=Counter({(0,0,(),0,0):1})
    for n in range(1,nmax+1):
        nxt=Counter()
        for (x,y,c,r,b),v in layer.items():
            for m in range(x+1):
                X,Y=x-m,y+1
                nxt[X,Y,c+((c[-1] if c else 0)+m,),r+(X==0),b+(Y==1)]+=v
            for m in range(1,y+1):
                X,Y=x+m,y+1-m
                nxt[X,Y,c+(c[-1] if c else 0,),r+(X==0),b+(Y==1)]+=v
        layer=nxt; hist=Counter()
        for (x,y,c,r,b),v in layer.items(): hist[c,r,b]+=v
        assert all(hist[c,r,b]==hist[c,b,r] for c,r,b in hist),n
        print('contact',n,sum(layer.values()),len({c for c,r,b in hist}),flush=True)

if __name__=='__main__':
    literal(int(sys.argv[1]) if len(sys.argv)>1 else 8)
    contacts(int(sys.argv[2]) if len(sys.argv)>2 else 10)
