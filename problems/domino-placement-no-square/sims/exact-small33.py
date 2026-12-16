#!/usr/bin/env python3
"""Independent all-start, unpruned exact square enumeration for k=4,6,8.
Forcing is checked on the infinite grid BEFORE the square filter.
"""
from dataclasses import dataclass
from collections import Counter
import sys

DIRS=((1,0),(-1,0),(0,1),(0,-1))
def nb(p):
    return [(p[0]+dr,p[1]+dc) for dr,dc in DIRS]
def block(p):
    r,c=p
    return [(r,c),(r+1,c),(r,c+1),(r+1,c+1)]
def positions(p):
    r,c=p
    return [(r,c),(r-1,c),(r,c-1),(r-1,c-1)]
def horizontal(m): return m[0][0]==m[1][0]
def newpositions(occ,m):
    S=set(occ); T=S|set(m)
    return tuple(p for x in m for p in positions(x) if all(q in T for q in block(p)) and not all(q in S for q in block(p)))
@dataclass(frozen=True)
class State:
    occ: tuple
    h: tuple
    last: tuple
    hor: bool

def initial(m): return State(tuple(m),m[1],newpositions((),m),horizontal(m))
def advance(s,m):
    return State(tuple(m)+s.occ,m[1],newpositions(s.occ,m) or s.last,horizontal(m))
def choices(s):
    S=set(s.occ); bs=[];cs=[]
    for x in nb(s.h):
        if x in S: continue
        for y in nb(x):
            if y in S: continue
            m=(x,y); C=newpositions(s.occ,m)
            if s.last and any(not any(r!=a and c!=b for a,b in s.last) for r,c in C): continue
            if not C and horizontal(m)==s.hor: continue
            bs.append(m)
            if C:cs.append(m)
    return cs or bs
def inBox(k,p): return all(0<=a<k for a in p)
def starts(k):
    return [(x,y) for x in ((r,c) for r in range(k) for c in range(k)) for y in nb(x) if inBox(k,y)]
def nexts(k,s): return [advance(s,m) for m in choices(s) if all(inBox(k,p) for p in m)]
def run(k):
    stats=Counter()
    def dfs(s,n):
        stats[len(s.occ)//2]+=1
        if n==0: raise RuntimeError(f'Exact {k} square witness: {s}')
        for t in nexts(k,s): dfs(t,n-1)
    roots=starts(k)
    for m in roots: dfs(initial(m),k*k//2-1)
    result=(len(roots),sum(stats.values()),max(stats))
    print(f'k={k} starts={result[0]} nodes={result[1]} max_turns={result[2]} depth_histogram={dict(sorted(stats.items()))}',flush=True)
    return result
if __name__=='__main__':
    expected={4:(48,232,5),6:(120,2360,11),8:(224,25808,23)}
    for k in map(int,sys.argv[1:] or ['4','6','8']):
        result=run(k)
        assert k not in expected or result==expected[k]
