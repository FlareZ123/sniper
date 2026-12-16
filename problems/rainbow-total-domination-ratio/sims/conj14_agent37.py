#!/usr/bin/env python3
"""Independent exact dominating-set search on the literal 55-vertex graph.
Agent37, 2026-12-04. No dependencies or source-support partition used.
"""
from functools import lru_cache
from collections import Counter

# Transcribed from the author's displayed 36-row table, rather than replay code.
rows = (
 (0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
 (0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
 (0,5,8,17),(0,5,8,18),(0,6,8,14),
 (1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
 (1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
 (1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
 (1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
 (2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
 (2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),
 (2,6,8,13),
)
base = ((0,1),(0,2),(3,4),(5,6),(7,8),(9,10),(11,12),
        (13,14),(15,16),(17,18))

def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b

def graph(rows=rows, base=base, n_support=19):
    n=n_support+len(rows)
    closed=[1<<i for i in range(n)]
    edges=set()
    def add(u,v):
        assert u!=v and 0<=u<n and 0<=v<n
        e=tuple(sorted((u,v)))
        assert e not in edges
        edges.add(e)
        closed[u]|=1<<v
        closed[v]|=1<<u
    for u,v in base:add(u,v)
    for i, row in enumerate(rows,n_support):
        for v in row:add(i,v)
    return closed,edges

# Independent generic set-cover recurrence on residual vertices. No
# enumeration of support subsets; leaf/support vertices treated uniformly.
def solve(closed, budget):
    n=len(closed);full=(1<<n)-1
    order=sorted(range(n),key=lambda v:(closed[v].bit_count(),v))
    stats=Counter()
    @lru_cache(None)
    def rec(R,k):
        stats['states']+=1
        if not R:return True
        if k<=0:return False
        # Any pairwise disjoint family of closed neighborhoods requires
        # distinct selected dominators. Greedy packing is a sound lower bound.
        union=0; packing=0
        for v in order:
            if R>>v&1 and not (union&closed[v]):
                union|=closed[v];packing+=1
                if packing>k:
                    stats['packing']+=1
                    return False
        # Branch on an uncovered vertex with a minimal candidate list,
        # retaining only inclusion-maximal residual cover sets.
        best=None
        for v in order:
            if not R>>v&1:continue
            masks=sorted(set(closed[d]&R for d in bits(closed[v])),
                         key=lambda m:(-m.bit_count(),m))
            maximal=[]
            for m in masks:
                if not any(m&~q==0 for q in maximal):maximal.append(m)
            if best is None or len(maximal)<len(best):
                best=maximal
                if len(best)==1:break
        assert best
        # No branching exclusion depends on graph-specific structure.
        return any(rec(R&~m,k-1) for m in best)
    val=rec(full,budget)
    return val,stats,rec.cache_info()

def main():
    closed,edges=graph()
    assert len(closed)==55 and len(edges)==154 and len(set(rows))==36
    labels=[1]*3+[2]*4+[4]*6+[8]*6+[0]*36
    for i,x in enumerate(labels):
        neighbor_colors=0
        for j in bits(closed[i]^(1<<i)):neighbor_colors|=labels[j]
        if x==0:assert neighbor_colors==15
        else:assert neighbor_colors&x
    assert sum(x.bit_count() for x in labels)==19
    reachable=1
    while True:
        R=reachable
        for i in bits(reachable):R|=closed[i]
        if R==reachable:break
        reachable=R
    assert reachable==(1<<55)-1
    D=(0,1,2,3,5,7,9,11,13,15,17)
    covered=0
    for d in D:covered|=closed[d]
    assert len(D)==11 and covered==reachable
    val,stats,cache=solve(closed,10)
    print('dominating set of size <=10 exists?',val, 'states',stats,'cache',cache)
    assert not val
    print('PASS n=55, e=154, connected, gamma=11, 4RTDF weight=19, 76<77')

if __name__=='__main__':main()
