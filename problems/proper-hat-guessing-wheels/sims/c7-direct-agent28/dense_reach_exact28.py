#!/usr/bin/env python3
"""Exact labeled five-vertex disjointness graph continuation census."""
from itertools import combinations,product
from functools import lru_cache
Q=range(5); ALL=31; E=list(combinations(Q,2))
@lru_cache(None)
def bip(h):
 return any(all(not (h>>j&1) or ((s>>a)^(s>>b))&1 for j,(a,b) in enumerate(E)) for s in range(1,16))
@lru_cache(None)
def clique(h,S):
 return all(not ((S>>a&1) and (S>>b&1)) or h>>j&1 for j,(a,b) in enumerate(E))
@lru_cache(None)
def choices(h,c):
 V=ALL^(1<<c);L=[s for s in range(32) if s&~V==0 and clique(h,s)]
 return [V^s for s in L if not any(s!=t and s&~t==0 for t in L)]
def disj(R):
 return sum(1<<j for j,(a,b) in enumerate(E) if not R[a]&R[b])
@lru_cache(None)
def successors(h):
 return {disj(R) for R in product(*(choices(h,c) for c in Q))}
B={h for h in range(1024) if bip(h)}
assert len(B)==376
assert all(successors(h)<=B for h in B)
L={1};exact=[];target=[]
for t in range(5):
 D={g for g in B if any(g&~x==0 for x in L)}
 exact.append(len(L));target.append(len(D))
 if t==3:assert 15 not in D # K1,4 centered at color 0
 if t<4:L=set().union(*(successors(x) for x in L))
assert exact==[1,7,38,199,376] and target==[2,7,50,217,376]
assert L==B and set().union(*(successors(x) for x in L))==B
print('bipartite closure PASS, exact layers',exact,'target layers',target)
