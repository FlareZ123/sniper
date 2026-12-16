#!/usr/bin/env python3
"""Literal graph-distance and triple-median diagnostics for weighted cube hosts.

No third-party packages.  Exhausts all ordered weight vectors of length <= 3
from {1,2,3}, every admissible local profile for them, plus selected longer and
heavier profiles.  Every reported medico is checked against every unordered
pair of graph vertices; nonmedicos are rejected by an actual triple.
"""
from collections import deque
from itertools import product
from math import prod
import random
import argparse


def choices(w):
    if w == 1:
        return (0,)
    if w == 2:
        return (0, 1)
    return (0, 1, 2)


def costs(w, t):
    if w == 1:
        assert t == 0
        return 2, 0
    if w == 2:
        return 4 + t, 6 if t == 0 else 0
    return 2*w + t, 6-3*t


def rank_factor(w, t):
    """Hasse graph of the ladder with optional thick first/last diamonds."""
    vs = [(i,j) for i in range(w) for j in range(2)]
    es = [((i,0),(i,1)) for i in range(w)]
    es += [((i,j),(i+1,j)) for i in range(w-1) for j in range(2)]
    if t >= 1:
        vs.append(('b',0))
        es += [((0,0),('b',0)), (('b',0),(1,1))]
    if t >= 2:
        vs.append(('t',0))
        es += [((w-2,0),('t',0)), (('t',0),(w-1,1))]
    tags = []
    if w >= 2 and t == 0:
        tags.append(((0,0),(0,1),(1,1)))
    if w >= 3 and t < 2 or w == 2 and t == 0:
        tags.append(((w-2,0),(w-1,0),(w-1,1)))
    assert (len(vs),sum(map(len,tags))) == costs(w,t)
    return vs, es, tags


def host(ws, ts, rng):
    fs = [rank_factor(w,t) for w,t in zip(ws,ts)]
    H = list(product(*(v for v,_,_ in fs)))
    labels = [(p,0) for p in H]
    links = []
    for i,(_,es,_) in enumerate(fs):
        rest = [f[0] if j != i else (None,) for j,f in enumerate(fs)]
        for p in product(*rest):
            for a,b in es:
                x,y = list(p),list(p)
                x[i],y[i] = a,b
                links.append(((tuple(x),0),(tuple(y),0)))
    q = 0
    for i,(_,_,chains) in enumerate(fs):
        for chain in chains:
            q += 1
            fixed = [rng.choice(f[0]) for f in fs]
            pts = []
            for v in chain:
                fixed[i] = v
                pts.append(tuple(fixed))
            for p in pts:
                labels.append((p,q)); links.append(((p,0),(p,q)))
            for a,b in zip(pts,pts[1:]):
                links.append(((a,q),(b,q)))
    index = {x:i for i,x in enumerate(labels)}
    assert len(index) == len(labels)
    adj = [set() for _ in labels]
    for a,b in links:
        x,y = index[a],index[b]
        adj[x].add(y); adj[y].add(x)
    roots = set(index[(p,0)] for p in product(*(((0,0),(w-1,1)) for w in ws)))
    expected = prod(costs(w,t)[0] for w,t in zip(ws,ts)) + sum(costs(w,t)[1] for w,t in zip(ws,ts))
    assert len(adj) == expected
    return labels,adj,roots


def distances(adj):
    D = []
    for r in range(len(adj)):
        ds = [-1]*len(adj); ds[r] = 0
        todo = deque([r])
        while todo:
            x = todo.popleft()
            for y in adj[x]:
                if ds[y] < 0:
                    ds[y] = ds[x]+1; todo.append(y)
        assert min(ds) >= 0
        D.append(ds)
    return D


def actual_medicos(D):
    n = len(D)
    layers = []
    for ds in D:
        row = [0]*(max(ds)+1)
        for z,d in enumerate(ds):
            row[d] |= 1<<z
        layers.append(row)
    I = [[0]*n for _ in range(n)]
    for x in range(n):
        for y in range(x,n):
            d = D[x][y]
            m = 0
            for a in range(d+1):
                m |= layers[x][a] & layers[y][d-a]
            I[x][y] = I[y][x] = m
    return {r for r in range(n) if all((I[r][x]&I[r][y]&I[x][y]).bit_count()==1
                                        for x in range(n) for y in range(x+1,n))}


def formula(ws):
    g = sum(w>1 for w in ws)
    k = len(ws)
    if k <= 1:
        return 1 if k == 0 else (2 if ws[0]==1 else 5 if ws[0]==2 else 2*ws[0]+2)
    if k == 2 and g <= 1:
        return 2 * (2 if g==0 else formula((max(ws),)))
    if k == 2 and ws == (2,2):
        return 25
    if k == 3 and g == 1 and max(ws) == 2:
        return 20
    return prod(2*w for w in ws)+6*g


def check(ws,ts,rng):
    labels,adj,roots = host(ws,ts,rng)
    D = distances(adj)
    got = actual_medicos(D)
    assert got == roots, (ws,ts,len(adj),got,roots)
    for r in roots:
        for s in roots:
            p,q = labels[r][0],labels[s][0]
            assert D[r][s] == sum(w for w,x,y in zip(ws,p,q) if x!=y)
    return len(adj)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--shard", type=int, default=0)
    ap.add_argument("--shards", type=int, default=1)
    args = ap.parse_args()
    assert 0 <= args.shard < args.shards
    rng = random.Random(11020261209)
    vectors = [ws for k in range(4) for ws in product((1,2,3),repeat=k)]
    vectors += [(4,), (5,), (6,), (2,4), (3,5), (1,1,1,2), (2,2,2,2), (1,2,3,4)]
    vectors = vectors[args.shard::args.shards]
    count=vertices=0
    for ws in vectors:
        ts_all = list(product(*(choices(w) for w in ws)))
        opt = min(prod(costs(w,t)[0] for w,t in zip(ws,ts))+sum(costs(w,t)[1] for w,t in zip(ws,ts)) for ts in ts_all)
        assert opt == formula(ws), (ws,opt,formula(ws))
        if len(ws)>3:
            ts_all = [ts for ts in ts_all if prod(costs(w,t)[0] for w,t in zip(ws,ts))+sum(costs(w,t)[1] for w,t in zip(ws,ts))==opt]
        for ts in ts_all:
            vertices += check(ws,ts,rng); count += 1
    print(f'PASS shard={args.shard}/{args.shards} vectors={len(vectors)} hosts={count} vertices={vertices} literal triple medians and weighted root distances',flush=True)

if __name__ == '__main__':
    main()
