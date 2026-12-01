#!/usr/bin/env python3
"""Exact standard-library certificate for a girth-six packing obstruction."""
from collections import Counter, deque
from itertools import chain

# Oriented facial boundaries of the dodecahedral graph.
FACES = (
    (0,19,3,2,1), (0,10,11,18,19), (0,1,8,9,10),
    (1,2,6,7,8), (2,3,4,5,6), (3,19,18,17,4),
    (4,17,16,15,5), (5,15,14,7,6), (7,14,13,9,8),
    (9,13,12,11,10), (11,12,16,17,18), (12,13,14,15,16),
)
SPLIT = {(0,1), (3,4), (6,7), (10,11), (13,14), (16,17)}
N = 20

def require(condition, detail):
    if not condition:
        raise AssertionError(detail)

def edge(u,v):
    return min(u,v), max(u,v)

def adjacency(n, edges):
    a = [set() for _ in range(n)]
    for u,v in edges:
        require(0 <= u < n and 0 <= v < n and u != v, 'bad edge')
        a[u].add(v)
        a[v].add(u)
    return a

def distance(a, start, end, forbidden=None):
    d = {start: 0}
    q = deque([start])
    while q:
        u = q.popleft()
        if u == end:
            return d[u]
        for v in a[u]:
            if v not in d and edge(u,v) != forbidden:
                d[v] = d[u]+1
                q.append(v)
    return 10**9

def check_geometry():
    directed = Counter((u,f[(i+1)%len(f)]) for f in FACES for i,u in enumerate(f))
    require(all(v==1 and directed[y,x]==1 for (x,y),v in directed.items()), 'face orientation')
    edges = {edge(u,v) for u,v in directed}
    a = adjacency(N,edges)
    require(len(edges)==30 and all(len(row)==3 for row in a), 'cubic')
    require(all(distance(a,0,u)<10**9 for u in range(N)), 'connected')
    require(all(len(f)==5 and len(set(f))==5 for f in FACES), 'face cycles')
    # The successor of an incoming neighbor at each vertex must form a single
    # cycle on its neighbors. This checks that the face gluing is a surface,
    # rather than a collection of sheets with singular vertices.
    succ = [{} for _ in range(N)]
    for f in FACES:
        for i,v in enumerate(f):
            x,y=f[i-1],f[(i+1)%len(f)]
            require(x not in succ[v], 'repeated incoming dart')
            succ[v][x]=y
    for v,row in enumerate(a):
        require(set(succ[v])==row and set(succ[v].values())==row, 'rotation domain')
        x=next(iter(row)); y=x; seen=set()
        while y not in seen:
            seen.add(y); y=succ[v][y]
        require(y==x and seen==row, 'vertex link')
    require(N-len(edges)+len(FACES)==2, 'Euler characteristic')
    require(SPLIT <= edges and len(set(chain.from_iterable(SPLIT)))==2*len(SPLIT), 'split matching')
    h = edges-SPLIT
    for w,(u,v) in enumerate(sorted(SPLIT),N):
        h.add(edge(u,w));h.add(edge(v,w))
    # In a simple graph, shortest path between the ends of a deleted edge,
    # plus that edge, gives the shortest cycle containing the edge.
    ah = adjacency(N+len(SPLIT),h)
    g = min(1+distance(ah,u,v,edge(u,v)) for u,v in h)
    require(g==6, ('girth',g))
    print('geometry: connected cubic plane core, 20 vertices, 30 edges, 12 faces; subdivision girth',g)
    return edges

def check_labels(edges):
    # For direct edges the endpoint labels determine monochromatic incidence.
    # Since the split edges form a matching, each endpoint has only one
    # remaining incident edge (the first edge on its own subdivided path).
    a = adjacency(N,edges-SPLIT)
    touched = set(chain.from_iterable(SPLIT))
    untouched = set(range(N))-touched
    # All labels are equivalent under global complement; fix vertex 0 to 0.
    counts = [0]*4
    for z in range(0,1<<N,2):
        c = [(z>>v)&1 for v in range(N)]
        counts[0] += 1
        # First reject untouched vertices without exactly one same-label edge.
        if any(sum(c[u]==c[v] for u in a[v])!=1 for v in untouched):
            continue
        counts[1] += 1
        d = {v:sum(c[u]==c[v] for u in a[v]) for v in touched}
        if any(x>1 for x in d.values()):
            continue
        counts[2] += 1
        # Equal labels on the endpoints of a two-edge path permit neither
        # endpoint to select it; different labels require exactly one.
        if any(d[u]+d[v]!=2-(c[u]^c[v]) for u,v in SPLIT):
            continue
        counts[3] += 1
    require(counts==[524288,285,24,0], ('label census',counts))
    print('label counts:',counts)
    print('PASS: no admissible labeling; cubic tree augmentation gives a 44-vertex girth-six obstruction')

if __name__=='__main__':
    check_labels(check_geometry())
