#!/usr/bin/env python3
"""Exact singular pole orders of arbitrary profile mixed moments.
-1 means identically zero; 0 means nonzero and finite at s=sqrt(2)-1.
Positive q means a pole of order q in s0-F(x).
"""
from collections import Counter,defaultdict
from functools import lru_cache
from mesh_profile import profile
from itertools import product
import argparse

def pole_orders(P):
    m=len(P.intervals);zero=(0,)*m
    units=[tuple(int(i==j) for i in range(m)) for j in range(m)]
    add=lambda a,b:tuple(i+j for i,j in zip(a,b))
    terms=[[] for _ in (0,1)]
    for e in (0,1):
        for i,(l,r,pairs) in enumerate(P.operations[e]):
            v=[]
            if l:v.append((units[i],zero))
            if r:v.append((zero,units[i]))
            v.extend((units[j],units[h]) for j,h in pairs)
            terms[e].append(v)
    @lru_cache(None)
    def expansion(e,alpha):
        # For pole orders only, coefficients are irrelevant.
        c={(zero,zero)}
        for a,v in zip(alpha,terms[e]):
            for _ in range(a):c={(add(u,i),add(w,j)) for u,w in c for i,j in v}
        return c
    def leaf(alpha):return all(not a or b for a,b in zip(alpha,P.leaf))
    @lru_cache(None)
    def roots(alpha):
        if alpha==zero:return (0,0)
        q=[];l=[];r=[]
        for e in (0,1):
            c=expansion(e,alpha)
            l.append(int((alpha,zero) in c));r.append(int((zero,alpha) in c))
            v=0 if leaf(alpha) and (l[-1] or r[-1]) else -1
            for u,w in c:
                if (u,w) in ((alpha,zero),(zero,alpha)):continue
                a=max(roots(u)[1-e],0 if leaf(u) else -1)
                b=whole(w)
                if min(a,b)>=0:v=max(v,a+b)
            q.append(v)
        if all(l+r):
            v=max(q)
            return (v+1,v+1) if v>=0 else (-1,-1)
        # Noncritical inverse. Off-diagonal positive iff there is a path.
        return (max(q) if l[0] or r[0] else q[0],max(q) if l[1] or r[1] else q[1])
    def whole(alpha):return max(*roots(alpha),0 if leaf(alpha) else -1)
    def raw(r):return whole(tuple(r if j==P.root else 0 for j in range(m)))
    return raw,whole,roots

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--order',type=int,default=5);p.add_argument('--pattern',default='12');p.add_argument('--mask',type=int);a=p.parse_args()
 tau=tuple(int(v)-1 for v in a.pattern)
 if a.mask is not None:
  raw,_,_=pole_orders(profile(tau,a.mask));print(tuple(raw(r) for r in range(1,a.order+1)))
 else:
  classes=defaultdict(list)
  for mask in range(1<<((len(tau)+1)**2)):
   raw,_,_=pole_orders(profile(tau,mask));classes[tuple(raw(r) for r in range(1,a.order+1))].append(mask)
  for seq,ms in sorted(classes.items()):print(seq,len(ms),ms[:20])
