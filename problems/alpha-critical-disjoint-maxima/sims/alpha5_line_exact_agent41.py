#!/usr/bin/env python3
"""Independent exact branch-and-propagate for the five union topologies.
No external solver. Exhausts all simple base graphs extending the fixed union.
"""
from itertools import combinations
from collections import defaultdict
import time
V=tuple(range(11)); E=tuple(combinations(V,2)); I={x:i for i,x in enumerate(E)}
ALL=(1<<len(E))-1
def bit(a,b):return 1<<I[tuple(sorted((a,b)))]
def mask(es):return sum(bit(a,b) for a,b in es)
def es(m):return [E[i] for i in range(len(E)) if m>>i&1]
def perfect(v):
    if not v:yield ();return
    x,*rest=v
    for y in rest:
        for p in perfect([z for z in rest if z!=y]):yield ((x,y),)+p
MS=[(mask(p),w) for w in V for p in perfect([v for v in V if v!=w])]
def topology(path,cycles):
    m=[(0,1)];n=[(0,1)]; start=2
    for i in range(path-1): (m if i%2==0 else n).append((start+i,start+i+1))
    start+=path
    for c in cycles:
        for i in range(c): (m if i%2==0 else n).append((start+i,start+(i+1)%c))
        start+=c
    assert start==11 and len(m)==len(n)==5
    return mask(m),mask(n)
T=[(9,[]),(5,[4]),(3,[6]),(1,[8]),(1,[4,4])]
incident=[sum(bit(a,b) for b in V if b!=a) for a in V]
paths=[];by=defaultdict(list)
for i,j,k in combinations(V,3):
    for a,b,c in [(i,j,k),(j,i,k),(i,k,j)]:
        paths.append((bit(a,b)|bit(b,c),(bit(a,b),c)))
for m,w in MS:
    for a,b in es(m):by[(bit(a,b),w)].append(m)

def search(M,N):
    seen=set();counts=defaultdict(int);start=time.monotonic()
    def dfs(P,F):
        if P&F:return False
        key=(P,F)
        if key in seen:return False
        seen.add(key);counts['nodes']+=1
        while True:
            # All maximum matchings in every completion must meet every forced matching.
            present=[m for m,w in MS if m&P==m]
            if any(not m&n for i,m in enumerate(present) for n in present[i+1:]):counts['pair']+=1;return False
            pp,ff=P,F
            possible=set()
            for m,w in MS:
                if m&F:continue
                if any(not m&n for n in present):
                    missing=m&~P
                    if not missing:counts['pair']+=1;return False
                    if missing&(missing-1)==0:ff|=missing
                else:possible.add(m)
            if pp&ff:counts['forced']+=1;return False
            # Every base vertex must have degree at least two.
            for q in incident:
                if (q&~ff).bit_count()<2:counts['degree']+=1;return False
                if (q&~ff).bit_count()==2:pp|=q&~ff
            if pp&ff:counts['degree']+=1;return False
            # Every possible 2-edge path requires a compatible matching witness.
            branch=[]
            for q,k in paths:
                if q&ff:continue
                opts=[m for m in by[k] if m in possible and not m&ff]
                if not opts:
                    missing=q&~pp
                    if not missing:counts['path']+=1;return False
                    if missing&(missing-1)==0:ff|=missing
                elif q&pp==q:
                    common=opts[0]
                    for m in opts[1:]:common&=m
                    pp|=common
                    if not any(m&pp==m for m in opts):branch.append(opts)
                if pp&ff:counts['forced']+=1;return False
            if (P,F)==(pp,ff):break
            P,F=pp,ff;counts['prop']+=1
        if (P|F)==ALL:
            print('SAT',es(P));return True
        # All edges not yet fixed: branch on a shortest unsatisfied witness list,
        # choosing a missing edge of maximum frequency, otherwise arbitrary.
        if branch:
            opts=min(branch,key=len);freq=defaultdict(int)
            for m in opts:
                for i in range(len(E)):
                    b=1<<i
                    if m&b and not P&b:freq[b]+=1
            b=max(freq,key=lambda x:(freq[x],-x))
        else:
            b=(ALL&~(P|F))&-(ALL&~(P|F))
        counts['branch']+=1
        return dfs(P|b,F) or dfs(P,F|b)
    sat=dfs(M|N,0)
    return sat,dict(counts),time.monotonic()-start
if __name__=='__main__':
    import sys
    for t in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(len(T))):
        print(t,T[t],search(*topology(*T[t])),flush=True)
