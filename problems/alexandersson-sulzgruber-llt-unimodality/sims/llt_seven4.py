#!/usr/bin/env python3
"""Literal selected-edge/ordered-partition certificate at order seven."""
from itertools import combinations
from collections import Counter, defaultdict

N=7
ARCS=((0,3),(1,6),(3,1),(3,4),(3,5),(3,6),(4,6),(5,0),(5,6),(6,2))
assert len(set(ARCS))==10
assert all(0<=u<N and 0<=v<N and u!=v and (v,u) not in ARCS for u,v in ARCS)

def acyclic(edges):
    alive=set(range(N))
    while alive:
        sources=alive-{v for u,v in edges if u in alive and v in alive}
        if not sources:return False
        alive-=sources
    return True

def valid(edges,B):
    """B is the first block; second is the complement."""
    if any(u not in B and v in B for u,v in edges):return False
    if not acyclic(edges):return False
    heads={v for u,v in edges if (u in B)==(v in B)}
    return len(B-heads)==1 and len((set(range(N))-B)-heads)==1

def main():
    result=Counter(); block_rows={}; tested=0
    for b in combinations(range(N),3):
        B=set(b);row=Counter()
        for mask in range(1<<len(ARCS)):
            edges=[e for i,e in enumerate(ARCS) if mask>>i&1]
            tested+=1
            if valid(edges,B):row[len(edges)]+=1;result[len(edges)]+=1
        if row:block_rows[b]=row
    print('Nonzero rows:')
    for B,row in block_rows.items():print(B,[row[j] for j in range(11)])
    coeff=[result[j] for j in range(11)]
    print('Tested',tested,'literal selected-edge/block pairs; coefficients:',coeff)
    assert coeff==[0,0,0,0,0,8,5,6,4,1,0]
    assert coeff[5]>coeff[6]<coeff[7]
    # Independent cycle check on the whole graph's 1024 edge subsets:
    # the only directed cycle is 0->3->5->0, i.e. edges at indices 0,4,7.
    for mask in range(1<<len(ARCS)):
        edges=[e for i,e in enumerate(ARCS) if mask>>i&1]
        cycle=all(mask>>i&1 for i in [0,4,7])
        assert acyclic(edges)==(not cycle)
    print('All 1024 cycle-predicate comparisons PASS.')

if __name__=='__main__':main()
