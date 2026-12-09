#!/usr/bin/env python3
"""Finite diagnostics of the complete dense extremizer classification.
Uses exact temporal closure, including all seeds and full digraphs.
"""
from check_dense_cyclic8 import construction, literal_greedy, reachable
from itertools import combinations

def alternate(n):
    return [(u,v) for u in range(4,n) for v in range(n) if u!=v]+[(3,0),(3,1)]

def incomparable(n,R):
    return [(u,v) for u in range(R,n) for v in range(n) if u!=v and v!=R-1]

def test(n,R,edges):
    assert len(edges)==len(set(edges))==(n-R-1)*(n-1)+R*R//4
    assert all(literal_greedy(n,edges,s,R-1) is None for s in range(n))
    assert any(literal_greedy(n,edges,s,R)==R for s in range(n))

def scan(R):
    # Test every saturated candidate allowed by the equality constraints,
    # not just the parity graph.  The unbounded proof eliminates the odd alternative.
    candidates=[]
    for t in range(R):
        if (t+1)*(R-t-1)!=R*R//4: continue
        G=set(range(2,2*t+1,2)); K=set(range(2,R+1))-{g+1 for g in G}
        E=[(u,u-g) for g in G for u in range(g,R)]+[(R,R-g) for g in K]
        if reachable(R+1,E,R-1,R-1)&reachable(R+1,E,R,R-1): continue
        candidates.append(set(E))
    parity=set((u,v) for u in range(R+1) for v in range(u) if (u-v)%2==0)
    expected=[parity] if R!=3 else [parity,{(3,0),(3,1)}]
    assert len(candidates)==len(expected) and all(c in expected for c in candidates)

if __name__=='__main__':
    for R in range(2,101): scan(R)
    count=0
    for n in range(7,31):
        for R in [2,3]:
            test(n,R,construction(n,R)); test(n,R,incomparable(n,R)); count+=2
        test(n,3,alternate(n)); count+=1
    print('99 saturated internal classifications; '+str(count)+' full constructions: PASS')
