#!/usr/bin/env python3
"""Independent exact boundary-matrix replay of Agent72's Celoria pair.

No imports from the author checker. Enumerates all binary colorings and obtains
horizontal ranks by Gaussian elimination over F_2, directly from graph edges.
Also compares every matrix result with the independently stated counting formula.
"""
import collections
import hashlib
import itertools
import json
import pathlib
import platform
import time

N = 13
TREES = [
    [(0,1),(0,8),(1,2),(1,6),(2,3),(2,5),(3,4),(6,7),(8,9),(8,12),(9,10),(10,11)],
    [(0,1),(0,6),(0,12),(1,2),(2,3),(2,5),(3,4),(6,7),(6,10),(7,8),(8,9),(10,11)],
]
DEGREES = [(0,0),(1,0),(0,1),(1,1),(1,2)]

def require(condition, message):
    if not condition:
        raise RuntimeError(message)

def adjacency(edges):
    a = [set() for _ in range(N)]
    for v,w in edges:
        a[v].add(w)
        a[w].add(v)
    return a

def distances(a, start):
    d = {start: 0}
    queue = collections.deque([start])
    while queue:
        v = queue.popleft()
        for w in a[v]:
            if w not in d:
                d[w] = d[v] + 1
                queue.append(w)
    return d

def components(a, vertices):
    remaining = set(vertices)
    c = 0
    while remaining:
        c += 1
        stack = [remaining.pop()]
        while stack:
            neighbors = a[stack.pop()] & remaining
            remaining.difference_update(neighbors)
            stack.extend(neighbors)
    return c

def matrix_rank_f2(columns):
    # Each integer is one column, with one bit for each of the 13 vertices.
    basis = {}
    for column in columns:
        while column:
            pivot = column.bit_length() - 1
            if pivot not in basis:
                basis[pivot] = column
                break
            column ^= basis[pivot]
    return len(basis)

def profile(edges):
    a = adjacency(edges)
    joint = collections.Counter()
    marginal = collections.Counter()
    by_j = collections.Counter()
    for black in itertools.product((False, True), repeat=N):
        j = sum(black)
        white = [not b for b in black]
        vertex_dimensions = [j, N-j, 0]
        columns = [[], [], []]
        for v,w in edges:
            weight = int(white[v]) + int(white[w])
            column = 0
            # Keep exactly those endpoint faces with the edge's white weight.
            if int(white[v]) == weight:
                column ^= 1 << v
            if int(white[w]) == weight:
                column ^= 1 << w
            columns[weight].append(column)
        ranks = [matrix_rank_f2(cs) for cs in columns]
        h0 = [vertex_dimensions[k] - ranks[k] for k in range(3)]
        h1 = [len(columns[k]) - ranks[k] for k in range(3)]
        require(h0[2] == 0, 'unexpected H0 of weight two')
        values = (h0[0],h1[0],h0[1],h1[1],h1[2])
        S = {v for v in range(N) if black[v]}
        W = set(range(N)) - S
        c = components(a, S)
        e = sum(v in S and w in S for v,w in edges)
        f = sum(v in W and w in W for v,w in edges)
        x = len(edges)-e-f
        u = sum(not (a[w] & S) for w in W)
        require(values == (c,e-j+c,u,x-len(W)+u,f), 'matrix/formula mismatch')
        joint[(j,)+values] += 1
        for degree,value in zip(DEGREES,values):
            marginal[(j,)+degree+(value,)] += 1
        by_j[j] += 1
    require(sum(joint.values()) == 2**N, 'missing coloring')
    return joint,marginal,by_j

def main():
    started = time.monotonic()
    profiles = []
    graphs = []
    for tree in TREES:
        require(len(tree) == N-1 and len(set(tree)) == N-1, 'tree edge count')
        require(all(0 <= v < w < N for v,w in tree), 'invalid edge')
        ta = adjacency(tree)
        ds = [distances(ta,v) for v in range(N)]
        require(all(len(d) == N for d in ds), 'tree disconnected')
        ecc = [max(d.values()) for d in ds]
        centers = [v for v in range(N) if ecc[v] == min(ecc)]
        require(centers == [0] and max(ecc) == 8, 'tree center/diameter')
        edges = [e for e in itertools.combinations(range(N),2) if e not in set(tree)]
        a = adjacency(edges)
        require(len(edges) == 66 and min(map(len,a)) == 9, 'complement counts')
        require(len(distances(a,0)) == N, 'complement disconnected')
        require(max(map(len,a)) < N-1, 'unexpected universal vertex')
        graphs.append({'vertices':N,'edges':len(edges),'minimum_degree':min(map(len,a)),
                       'tree_diameter':max(ecc),'tree_center':centers,
                       'tree_center_degree':len(ta[0])})
        profiles.append(profile(edges))
    require(graphs[0]['tree_center_degree'] == 2 and graphs[1]['tree_center_degree'] == 3,
            'nonisomorphism certificate failed')
    require(profiles[0] == profiles[1], 'full histogram mismatch')
    joint,marginal,by_j = profiles[0]
    require((len(joint),len(marginal),sum(k[-1]>0 for k in marginal)) == (258,249,225),
            'unexpected bin counts')
    hist = json.dumps([[list(k),v] for k,v in sorted(joint.items())],separators=(',',':'))
    receipt = {'verdict':'PASS','python':platform.python_version(),
        'method':'all colorings; direct horizontal boundary columns; exact F2 elimination',
        'colorings_per_graph':2**N,'matrix_formula_comparisons':2*2**N,
        'graphs':graphs,'joint_bins':len(joint),'marginal_bins':len(marginal),
        'positive_marginal_bins':sum(k[-1]>0 for k in marginal),
        'joint_count':sum(joint.values()),'marginal_count':sum(marginal.values()),
        'coloring_counts_by_j':dict(sorted(by_j.items())),
        'joint_histogram_sha256':hashlib.sha256(hist.encode()).hexdigest(),
        'elapsed_seconds':round(time.monotonic()-started,4)}
    root = pathlib.Path(__file__).resolve().parent
    (root/'independent-boundary-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))

if __name__ == '__main__':
    main()
