"""All-field certificates for two k-cliques, k=3,...,7.

Every cross graph with a perfect matching and at most two components contains
its diagonal matching plus a directed spanning forest with exactly two
components. Enumerate all such forests up to simultaneous relabelling of both
cliques; all orientations are included. Only integer unit pivots are accepted.
The analytic balanced-cut obstruction handles three or more components.
Python 3 standard library only.
"""
from functools import lru_cache
from itertools import combinations, product
from math import comb
import heapq
import sys


def prufer_tree(n, word):
    degree = [1] * n
    for v in word:
        degree[v] += 1
    leaves = [v for v in range(n) if degree[v] == 1]
    heapq.heapify(leaves)
    edges = []
    for v in word:
        u = heapq.heappop(leaves)
        edges.append((u, v))
        degree[v] -= 1
        if degree[v] == 1:
            heapq.heappush(leaves, v)
    edges.append(tuple(leaves))
    return tuple(edges)


def tree_code(n, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges:
        adj[u].append(v)
        adj[v].append(u)

    def rooted(v, parent):
        return '(' + ''.join(sorted(rooted(u, v) for u in adj[v] if u != parent)) + ')'

    return min(rooted(v, -1) for v in range(n))


@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    representatives = {}
    for word in product(range(n), repeat=n - 2):
        edges = prufer_tree(n, word)
        representatives.setdefault(tree_code(n, edges), edges)
    return tuple(representatives.values())


def forests(k):
    for p in range(1, k // 2 + 1):
        q = k - p
        for T in trees(p):
            for U in trees(q):
                edges = list(T) + [(a + p, b + p) for a, b in U]
                for bits in product((0, 1), repeat=k - 2):
                    yield tuple((b, a) if bit else (a, b) for (a, b), bit in zip(edges, bits))


@lru_cache(None)
def coords(k):
    masks = [sum(1 << i for i in S) for S in combinations(range(2 * k), k)
             if all(v <= 2 * i for i, v in enumerate(S))]
    assert len(masks) == comb(2 * k, k) // (k + 1)
    return {m: i for i, m in enumerate(masks)}


@lru_cache(maxsize=20000)
def vector(k, matching):
    terms = [(0, 1)]
    for a, b in matching:
        terms = [(m | (1 << a), s) for m, s in terms] + [(m | (1 << b), -s) for m, s in terms]
    ix = coords(k)
    return {ix[m]: s for m, s in terms if m in ix}


def matchings(k, arcs):
    cross = set(arcs) | {(i, i) for i in range(k)}

    def visit(rem):
        if rem == 0:
            yield ()
            return
        a = (rem & -rem).bit_length() - 1
        rem ^= 1 << a
        bits = rem
        while bits:
            b = (bits & -bits).bit_length() - 1
            bits ^= 1 << b
            if a < k <= b and (a, b - k) not in cross:
                continue
            for tail in visit(rem ^ (1 << b)):
                yield ((a, b),) + tail

    yield from visit((1 << (2 * k)) - 1)


def certificate(k, arcs):
    basis = {}
    skipped = 0
    d = len(coords(k))
    for matching in matchings(k, arcs):
        x = vector(k, matching).copy()
        while x:
            i = min(x)
            p = x[i]
            if i not in basis:
                if abs(p) == 1:
                    basis[i] = {j: p * v for j, v in x.items()}
                else:
                    skipped += 1
                break
            for j, v in basis[i].items():
                z = x.get(j, 0) - p * v
                if z:
                    x[j] = z
                else:
                    x.pop(j, None)
        if len(basis) == d:
            return d, skipped
    return len(basis), skipped


def main(orders):
    for k in orders:
        count = skips = 0
        for arcs in forests(k):
            r, s = certificate(k, arcs)
            assert r == len(coords(k)), (k, arcs, r)
            count += 1
            skips += s
        print(f'k={k} forest orientations={count} rank={len(coords(k))} nonunit_skips={skips}', flush=True)


if __name__ == '__main__':
    main(list(map(int, sys.argv[1:])) or list(range(3, 8)))
