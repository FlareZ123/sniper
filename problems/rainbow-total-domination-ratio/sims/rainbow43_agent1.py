#!/usr/bin/env python3
"""Exact domination check of the 43-vertex rainbow counterexample.
Run: python3 rainbow43.py. No external dependencies.
"""
from functools import lru_cache

ROWS = (8330,16522,8458,16650,32914,65682,33042,65810,
        131620,132132,264228,266276,131652,132164,264260,266308,
        16705,262433,65729,262305,8513,32961,131361,131233)
N = 19 + len(ROWS)
FULL = (1 << N) - 1
COLORS = (range(0,3),range(3,7),range(7,13),range(13,19))
assert N == 43 and len(set(ROWS)) == 24
adj = [0] * N

def edge(v,w):
    assert v != w and not (adj[v] >> w & 1)
    adj[v] |= 1 << w
    adj[w] |= 1 << v

edge(0,1); edge(0,2)
for v in range(3,19,2):
    edge(v,v+1)
for j,r in enumerate(ROWS,19):
    assert r.bit_count() == 4 and r < 1<<19
    for color in COLORS:
        assert sum(r >> v & 1 for v in color) == 1
    for v in range(19):
        if r >> v & 1:
            edge(j,v)
assert sum(a.bit_count() for a in adj) == 212
for color in COLORS:
    mask = sum(1<<v for v in color)
    assert all(adj[v] & mask for v in color)
closed = tuple(a | 1<<v for v,a in enumerate(adj))

def indices(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b

seen = 1
while True:
    new = seen
    for v in indices(seen):
        new |= adj[v]
    if new == seen:
        break
    seen = new
assert seen == FULL

# All three star vertices and one endpoint per matching pair.
upper = (0,1,2,*range(3,19,2))
union = 0
for v in upper:
    union |= closed[v]
assert len(upper) == 11 and union == FULL

# Independent full-graph branching. A dominating extension must select a
# vertex in the closed neighborhood of any still-uncovered vertex. Every
# selected vertex covers the branch vertex, so the state decreases strictly.
# Safe lower bound: vertices with pairwise disjoint closed neighborhoods
# require distinct chosen dominators; greedy selection is sufficient.
packing_prunes = 0
@lru_cache(None)
def feasible(uncovered,budget):
    global packing_prunes
    if not uncovered:
        return True
    if budget <= 0:
        return False
    vertices = sorted(indices(uncovered), key=lambda v:closed[v].bit_count())
    used = 0
    count = 0
    for v in vertices:
        if not (closed[v] & used):
            used |= closed[v]
            count += 1
            if count > budget:
                packing_prunes += 1
                return False
    # Branch on the vertex with fewest undominated-neighborhood options.
    v = min(vertices,key=lambda v:len({closed[w] & uncovered for w in indices(closed[v])}))
    options = sorted({closed[w] & uncovered for w in indices(closed[v])},key=int.bit_count,reverse=True)
    # Subset options can be discarded: they never cover more vertices.
    maximal=[]
    for c in options:
        if any(c & ~d == 0 for d in maximal):
            continue
        maximal.append(c)
    return any(feasible(uncovered & ~c,budget-1) for c in maximal)

assert not feasible(FULL,10)
print('PASS: n=43, m=106, gamma=11, gamma_4rt<=19')
print('states:',feasible.cache_info().misses,'hits:',feasible.cache_info().hits,'packing prunes:',packing_prunes)
