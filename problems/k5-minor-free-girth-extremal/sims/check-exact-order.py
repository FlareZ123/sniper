"""Check explicit finite-order witnesses for the parity-sensitive theorem.

No external packages needed. Enumerates all simple cycles of the 8-vertex
Wagner graph; checks integer residuals and full lengths for k=2..100.
The proof of all k is analytic in the manuscript.
"""
from itertools import combinations
from math import ceil

EDGES = [(i, (i+1)%8) for i in range(8)] + [(i, i+4) for i in range(4)]
ADJ = [[] for _ in range(8)]
for j, (a,b) in enumerate(EDGES):
    ADJ[a].append((b,j))
    ADJ[b].append((a,j))

def cycles():
    out = set()
    for start in range(8):
        def dfs(v, vertices, edges):
            for u, j in ADJ[v]:
                if u == start and len(vertices) >= 3:
                    out.add(tuple(sorted(edges+[j])))
                elif u > start and u not in vertices:
                    dfs(u, vertices+[u], edges+[j])
        dfs(start,[start],[])
    return sorted(out)

CYCLES = cycles()
assert len(CYCLES) == 29

def lengths(k):
    h,s = divmod(k,3)
    residual = [
        [0]*12,
        [1,0,1,1,1,1,0,1,1,1,2,1],
        [1,1,1,2,1,1,1,2,3,3,3,3],
    ][s]
    return [2*h+x for x in residual[:8]]+[4*h+y for y in residual[8:]]

def m(k,r):
    if r==1: return 4*k
    if r==5: return (32*k+2)//3
    if r%2==0: return 3*k*(r+2)//2
    return k*(3*r+7)//2

for k in range(2,101):
    w=lengths(k)
    assert min(w)>0
    assert sum(w)==m(k,5)
    assert min(sum(w[j] for j in c) for c in CYCLES)==4*k
    ns=[1]+[m(k,r)-r+1 for r in range(1,101)]
    assert all(a<b for a,b in zip(ns,ns[1:]))
print("29 Wagner cycles; exact witnesses and increasing thresholds checked for k=2..100.")
