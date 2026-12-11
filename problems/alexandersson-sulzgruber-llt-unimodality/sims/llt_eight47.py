from itertools import combinations
from collections import Counter
from math import comb
E=[(0,1),(0,5),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,3),(2,5),(3,6),(4,5),(4,6),(4,7),(5,7)]
n=8
full=(1<<n)-1
P=[0]*n
for u,v in E:P[v]|=1<<u
# Direct independently enumerate all selected arcs, compute block-respecting and unique sources.
count=Counter(); terms=Counter(); parts=[]
for b in combinations(range(n),3):
    B=sum(1<<v for v in b); C=full^B
    internal=[sum(1 for u,v in E if v==i and ((B>>u)&1)==((B>>v)&1)) for i in range(n)]
    roots=[i for i,d in enumerate(internal) if d==0]
    if len(roots)!=2 or sum((B>>v)&1 for v in roots)!=1: continue
    cross=sum(1 for u,v in E if (B>>u)&1 and not (B>>v)&1)
    h=tuple(sorted(d for d in internal if d>0))
    terms[cross,h]+=1;parts.append((b,cross,h))
for s in range(1<<len(E)):
    inc=[0]*n
    for j,(u,v) in enumerate(E):
        if s>>j&1:inc[v]|=1<<u
    for b in combinations(range(n),3):
        B=sum(1<<v for v in b); C=full^B
        if any(inc[v]&C for v in b):continue
        if sum(not (inc[v]&B) for v in b)!=1:continue
        if sum(not (inc[v]&C) for v in range(n) if C>>v&1)!=1:continue
        count[s.bit_count()]+=1
print('edges',len(E),'valid partitions',len(parts));print('partitions',parts);print('terms',terms);print('literal poly',sorted(count.items()))
