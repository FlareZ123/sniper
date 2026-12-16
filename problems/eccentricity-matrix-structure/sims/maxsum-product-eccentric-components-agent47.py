#!/usr/bin/env python3
"""Direct checks of the eccentricity-support component theorem for subset product metrics.
No reliance on the proof's construction of paths or maximizing bases.
Requires numpy, networkx. All comparisons are exact integer (p=1 or p=2 squared).
"""
import itertools as it
import random
import numpy as np
import networkx as nx


def rank_mod(columns, p):
    if not columns: return 0
    rows = [list(row) for row in zip(*columns)]
    n = len(columns)
    t = 0
    for j in range(n):
        a = next((i for i in range(t, len(rows)) if rows[i][j] % p), None)
        if a is None: continue
        rows[t], rows[a] = rows[a], rows[t]
        inv = pow(rows[t][j] % p, -1, p)
        rows[t] = [(x * inv) % p for x in rows[t]]
        for i in range(t + 1, len(rows)):
            if rows[i][j] % p:
                c = rows[i][j] % p
                rows[i] = [(x-c*y) % p for x,y in zip(rows[i], rows[t])]
        t += 1
    return t


def linear_matroid(m, p, rng):
    d = rng.randint(1, m)
    cols = []
    for i in range(m):
        while True:
            col = tuple(rng.randrange(p) for _ in range(d))
            if any(col): break
        cols.append(col)
    r = rank_mod(cols, p)
    return [b for b in it.combinations(range(m), r) if rank_mod([cols[j] for j in b], p) == r]


def uniform_matroid(m, k):
    return list(it.combinations(range(m), k))


def graph_metric(G, scale=1):
    n = len(G)
    L = list(G.nodes())
    dd = dict(nx.all_pairs_shortest_path_length(G))
    return scale * np.array([[dd[x][y] for y in L] for x in L], dtype=np.int64)


def random_metric(n, rng):
    # Positive integer edge lengths followed by exact shortest path closure.
    a = np.zeros((n,n), dtype=np.int64)
    for i in range(n):
        for j in range(i):
            a[i,j] = a[j,i] = rng.randrange(1, 21)
    for i in range(n):
        a = np.minimum(a, a[:,i,None] + a[i,None,:])
    return a


def support(A):
    e = A.max(axis=1)
    # Pair is an edge iff distance equals the smaller eccentricity.
    b = (A == np.minimum(e[:,None], e[None,:]))
    np.fill_diagonal(b, False)
    G = nx.from_numpy_array(b)
    return e, G


def labels(G):
    comps = [set(c) for c in nx.connected_components(G)]
    ids, cols = {}, {}
    types = []
    for j,c in enumerate(comps):
        C = G.subgraph(c)
        bip = nx.is_bipartite(C)
        types.append(bip)
        color = nx.bipartite.color(C) if bip else {}
        for v in c:
            ids[v] = j
            cols[v] = color.get(v, None)
    return ids, cols, types, comps


def mandatory(bases, r, D):
    # Independent maximization at extreme weights, NOT the circuit test.
    out = []
    for i in range(len(r)):
        w = [D[j] if j != i else r[i] for j in range(len(r))]
        # For matroids, closure at threshold is equivalent to existence of
        # some optimum omitting i at these weights. Verify with greedy rank.
        best = max(sum(w[j] for j in B) for B in bases)
        absent = any(i not in B and sum(w[j] for j in B) == best for B in bases)
        # Compute rank of the threshold set from bases, independently.
        H = {j for j in range(len(r)) if j!=i and D[j]>=r[i]}
        rank_H = max(len(H.intersection(B)) for B in bases)
        rank_Hi = max(len((H | {i}).intersection(B)) for B in bases)
        assert absent == (rank_Hi == rank_H)
        if not absent: out.append(i)
    return out


def general_mandatory(bases, r, D, p):
    # Favor a proposed maximizing subset by taking max on it, min off it.
    candidates = []
    for B in bases:
        w = [D[i]**p if i in B else r[i]**p for i in range(len(r))]
        if sum(w[i] for i in B) == max(sum(w[i] for i in C) for C in bases):
            candidates.append(set(B))
    return sorted(set.intersection(*candidates))


def arbitrary_family(m, rng):
    # All coordinates covered, but no matroid axiom imposed.
    bs = {frozenset(rng.sample(range(m), rng.randint(1,m))) for _ in range(rng.randint(2,7))}
    for i in range(m):
        if not any(i in B for B in bs): bs.add(frozenset([i]))
    return [tuple(sorted(B)) for B in bs if not any(B<C for C in bs)]


def two_pair_metric(rng):
    # Two support components, with possibly different eccentricities.
    c = rng.randint(3,10)
    a = np.full((4,4),c,dtype=np.int64)
    np.fill_diagonal(a,0)
    for i in (0,2):
        a[i,i+1]=a[i+1,i]=rng.randint(c+1,2*c)
    return a


def check(metrics, bases, p=1, rankweights=None, matroid=True):
    es, support_labels = [], []
    for A in metrics:
        e, G = support(A)
        es.append(e)
        support_labels.append(labels(G))
    r = [int(e.min()) for e in es]
    D = [int(e.max()) for e in es]
    M = general_mandatory(bases, r, D, p)
    if matroid: assert M == mandatory(bases, r, D)
    m = len(r)
    tuples = np.array(list(it.product(*(range(len(A)) for A in metrics))), dtype=np.int64)
    arr = [(A[tuples[:,i,None], tuples[None,:,i]])**p for i,A in enumerate(metrics)]
    n = len(tuples)
    dist = np.zeros((n,n), dtype=np.int64)
    for B in bases:
        if rankweights is None:
            candidate = sum(arr[j] for j in B)
        else:
            # Uniform matroid: nonincreasing positive rank weights.
            sorted_d = np.sort(np.stack([arr[j] for j in B], axis=0), axis=0)[::-1]
            candidate = sum(w*a for w,a in zip(rankweights,sorted_d))
        np.maximum(dist, candidate, out=dist)
    _, actual = support(dist)
    predicted = {}
    for j,x in enumerate(tuples):
        C = tuple(support_labels[i][0][int(x[i])] for i in M)
        colors = [support_labels[i][1][int(x[i])] for i in M]
        b = [v for v in colors if v is not None]
        parity = tuple(v ^ b[0] for v in b[1:])
        predicted.setdefault((C,parity), set()).add(j)
    actual_partition = {frozenset(c) for c in nx.connected_components(actual)}
    assert actual_partition == {frozenset(c) for c in predicted.values()}, (M, r, D, bases)
    for (C,_),vs in predicted.items():
        expected_bip = any(support_labels[i][2][c] for i,c in zip(M,C))
        assert nx.is_bipartite(actual.subgraph(vs)) == expected_bip
    prod1 = prod2 = 1
    for i in M:
        a = sum(not b for b in support_labels[i][2])
        b = sum(support_labels[i][2])
        prod1 *= a+2*b
        prod2 *= a
    assert len(predicted) == (prod1+prod2)//2
    assert sum(not nx.is_bipartite(actual.subgraph(c)) for c in actual_partition) == prod2
    return n, len(M), len(predicted)


def main():
    rng = random.Random(4712026)
    gs = [G for G in nx.graph_atlas_g() if 2 <= len(G) <= 5 and nx.is_connected(G)]
    small = [G for G in gs if len(G)<=4]
    counts = {}
    def run(name, metrics, B, p=1, rankweights=None, matroid=True):
        n, m, c = check(metrics,B,p,rankweights,matroid)
        row = counts.setdefault(name,[0,0,0,0,0,0])
        row[0] += 1; row[1] += n; row[2] += c
        row[3] += (m==0); row[4] += (m==len(metrics)); row[5] += (0<m<len(metrics))
    for g,h in it.combinations_with_replacement(gs,2):
        run('strong graph pairs', [graph_metric(g), graph_metric(h)], [(0,), (1,)])
    for m in (3,4,5):
        for _ in range(45):
            metrics = [graph_metric(rng.choice(small), rng.randint(1,5)) for i in range(m)]
            k = rng.randint(1,m)
            run('weighted top-k metric', metrics, uniform_matroid(m,k), rng.choice([1,2]), sorted([rng.randint(1,5) for i in range(k)],reverse=True))
        for p0 in (2,3):
            for _ in range(45):
                metrics = [random_metric(rng.randint(2,4),rng) for i in range(m)]
                run('GF(%d) representable matroid'%p0, metrics, linear_matroid(m,p0,rng), rng.choice([1,2]))
        for _ in range(40):
            metrics = [rng.choice([graph_metric(rng.choice(small),rng.randint(1,5)),random_metric(rng.randint(2,4),rng),two_pair_metric(rng)]) for i in range(m)]
            run('arbitrary subset families', metrics, arbitrary_family(m,rng), rng.choice([1,2]), matroid=False)
    for name,row in counts.items():
        print(name, dict(zip(['cases','vertices','support components','no mandatory','all mandatory','mixed mandatory'], row)),flush=True)
    print('All checks passed:',sum(row[0] for row in counts.values()),'products')

if __name__ == '__main__': main()
