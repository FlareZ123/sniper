#!/usr/bin/env python3
"""Exact standard-library certificates for girth-seven and girth-eight packing obstructions."""
from collections import Counter, deque
from itertools import chain, product

# Oriented facial boundaries of the dodecahedral graph.
FACES = (
    (0,19,3,2,1), (0,10,11,18,19), (0,1,8,9,10),
    (1,2,6,7,8), (2,3,4,5,6), (3,19,18,17,4),
    (4,17,16,15,5), (5,15,14,7,6), (7,14,13,9,8),
    (9,13,12,11,10), (11,12,16,17,18), (12,13,14,15,16),
)
WEIGHTS = {
 7:{(0,1):3,(2,6):2,(5,6):2,(6,7):2,(9,13):3,(11,18):2,(15,16):3,(17,18):2,(18,19):2},
 8:{(0,1):4,(2,6):2,(3,4):2,(5,6):2,(6,7):3,(9,13):4,(11,18):3,(15,16):4,(17,18):2,(18,19):2},
}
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
    return edges

def check_subdivision(edges, target, weights):
    require(weights.keys() <= edges, 'weighted edge set')
    h = edges-weights.keys()
    n=N
    for (u,v),L in sorted(weights.items()):
        require(2<=L<=4, 'path length')
        path=[u]+list(range(n,n+L-1))+[v]
        n+=L-1
        h.update(edge(x,y) for x,y in zip(path,path[1:]))
    # In a simple graph, shortest path between the ends of a deleted edge,
    # plus that edge, gives the shortest cycle containing the edge.
    ah = adjacency(n,h)
    g = min(1+distance(ah,u,v,edge(u,v)) for u,v in h)
    require(g==target, ('girth',g))
    print('geometry: girth',g,'subdivision order',n,'augmented order',N+4*(n-N))
    return edges


def check_labels(edges,target,weights):
    a=adjacency(N,edges-weights.keys())
    b=adjacency(N,weights)
    # Path indicator compatibility is computed directly from all labels on
    # internal vertices, independently of any selected-word/CSP solver.
    R={}
    for L,p,q in product(range(2,5),range(2),range(2)):
        out=set()
        for mid in product(range(2),repeat=L-1):
            c=(p,)+mid+(q,)
            if any(c[i-1]==c[i]==c[i+1] for i in range(1,L)):
                continue
            out.add((int(c[0]==c[1]),int(c[-1]==c[-2])))
        R[L,p,q]=out
    # Every nontrivial component of the long-edge graph is either a
    # single edge or a star. Orient each from a center toward its leaves.
    stars=[];remaining={u for u in range(N) if b[u]}
    while remaining:
        u=max(remaining,key=lambda v:len(b[v]));leaves=sorted(b[u])
        require(all(b[v]=={u} for v in leaves), 'not a star forest')
        require({u,*leaves}<=remaining,'overlap')
        remaining.difference_update([u,*leaves]);stars.append((u,leaves))
    untouched=[v for v in range(N) if not b[v]]
    touched=[v for v in range(N) if b[v]]
    counts=[0]*4; stages=[0]*(len(stars)+1)
    for z in range(0,1<<N,2):
        c=[(z>>v)&1 for v in range(N)]
        counts[0]+=1
        if any(sum(c[u]==c[v] for u in a[v])!=1 for v in untouched):continue
        counts[1]+=1
        d={v:sum(c[u]==c[v] for u in a[v]) for v in touched}
        if any(x>1 for x in d.values()):continue
        counts[2]+=1;stages[0]+=1
        for k,(u,leaves) in enumerate(stars):
            # At a leaf the sole long-port selection is forced to 1-d(v).
            # At the center choose exactly 1-d(u) selected long ports.
            if not any(sum(s)==1-d[u] and all((s[i],1-d[v]) in R[weights[edge(u,v)],c[u],c[v]]
                       for i,v in enumerate(leaves)) for s in product(range(2),repeat=len(leaves))):
                break
            stages[k+1]+=1
        else:
            counts[3]+=1
    require(counts[3]==0, ('found admissible labeling',target,counts))
    print('target',target,'stars',stars,'label counts',counts,'star stages',stages)
    print('PASS: no admissible labeling at girth',target)
    return counts

if __name__=='__main__':
    edges=check_geometry()
    for target,weights in WEIGHTS.items():
        check_subdivision(edges,target,weights)
        check_labels(edges,target,weights)
