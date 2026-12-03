#!/usr/bin/env python3
"""Exact finite test of the four-part packed-triangle lift (l=5).

No external libraries. Every edge and every K5 is checked for m=7,d=2.
The analytical proof, not this finite test, establishes the limit.
"""
from collections import Counter
from itertools import combinations, product


def pair(a, b):
    return tuple(sorted((a, b)))


def skeleton():
    patterns = [((0, 1, 2), (0, 0, 0)),
                ((0, 1, 3), (0, 1, 0)),
                ((0, 2, 3), (0, 1, 1)),
                ((1, 2, 3), (0, 1, 0))]
    blocks = [tuple((i, b ^ t) for i, b in zip(parts, bits))
              for parts, bits in patterns for t in (0, 1)]
    vertices = list(product(range(4), range(2)))
    target = {pair(a, b) for a, b in combinations(vertices, 2) if a[0] != b[0]}
    coverage = Counter(pair(a, b) for block in blocks for a, b in combinations(block, 2))
    assert set(coverage) == target and set(coverage.values()) == {1}
    return vertices, blocks


def groups(m=7, g=2):
    assert m == 7 and pow(g, 3, m) == 1 and g != 1
    all_tuples = set()
    result = []
    for a in range(m):
        unseen = set(range(1, m))
        while unseen:
            b = min(unseen)
            orbit = [b * pow(g, i, m) % m for i in range(3)]
            unseen.difference_update(orbit)
            ts = [tuple((a + pow(g, i, m) * slope) % m for i in range(3))
                  for slope in orbit]
            for group in (ts[:2], ts[2:]):
                lists = tuple(tuple(sorted({t[i] for t in group})) for i in range(3))
                reconstructed = {x for x in product(*lists) if len(set(x)) == 3}
                assert reconstructed == set(group)
                assert not all_tuples.intersection(group)
                all_tuples.update(group)
                result.append(lists)
    for i, j in combinations(range(3), 2):
        assert Counter((t[i], t[j]) for t in all_tuples) == Counter(
            (a, b) for a in range(m) for b in range(m) if a != b)
    assert len(result) == 28 and len(all_tuples) == 42
    return result


def check():
    vertices, blocks = skeleton()
    lists = groups()
    m = 7
    M = m*m
    A = len(lists)
    # Vertex IDs: all bulk vertices, then disjoint pairs of auxiliary parts.
    vectors = list(product(range(m), repeat=2))
    ids = {(v, x): k*M+j for k, v in enumerate(vertices) for j, x in enumerate(vectors)}
    n = len(vertices)*M + len(blocks)*2*A
    edges = set()
    aux = {}
    for k, block in enumerate(blocks):
        for v, w in combinations(block, 2):
            for x, y in product(vectors, repeat=2):
                if x[0] != y[0] and x[1] != y[1]:
                    e = pair(ids[v,x], ids[w,y])
                    assert e not in edges
                    edges.add(e)
        off = len(vertices)*M + k*2*A
        U, V = range(off, off+A), range(off+A, off+2*A)
        for side, part in enumerate((U,V)):
            for a, u in enumerate(part):
                aux[u] = (k, side, a)
                for i, v in enumerate(block):
                    for x in vectors:
                        if x[side] in lists[a][i]:
                            edges.add(pair(u, ids[v,x]))
        edges.update(pair(u,v) for u,v in product(U,V))
    # No K5 can have zero auxiliaries (4-partite bulk), one (each sees 3
    # bulk parts), >=3 (aux graph triangle-free), or two from different
    # blocks (nonadjacent). Enumerate all remaining possibilities exactly.
    cover = Counter()
    cliques = set()
    for u,v in combinations(aux,2):
        if pair(u,v) not in edges:
            continue
        k,s,a = aux[u]
        k2,s2,b = aux[v]
        assert (k,s,s2)==(k2,0,1)
        block = blocks[k]
        choices = [[ids[w,x] for x in vectors if pair(u,ids[w,x]) in edges
                    and pair(v,ids[w,x]) in edges] for w in block]
        for bs in product(*choices):
            clique = tuple(sorted((u,v,*bs)))
            es = list(combinations(clique,2))
            if all(e in edges for e in es):
                assert clique not in cliques
                cliques.add(clique)
                cover.update(es)
    assert set(cover) == edges
    assert all(cover[e] == 1 for e in edges if e[0] < 8*M and e[1] < 8*M)
    P = m*(m-1)
    assert (n,len(edges),len(cliques)) == (8*M+16*A,8*(3*P**2+A**2+6*m*P),8*P**2)
    print('K_{2,2,2,2}: 8 triangles partition all 24 edges')
    print(f'm={m}, d=2, n={n}, e={len(edges)}, K5={len(cliques)}, antichain={n*(n-1)//2-len(edges)+len(cliques)}')
    print('PASS: all edges covered, each bulk edge covered exactly once, all K5 enumerated')


if __name__ == '__main__':
    check()
