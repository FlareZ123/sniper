#!/usr/bin/env python3
"""Exact supplementary checks for the Critic's two analytic threshold-link lemmas."""
from itertools import combinations
from random import Random


def pairs(vs):
    return list(combinations(sorted(vs), 2))


def threshold(vs, edges):
    vs = set(vs)
    while vs:
        d = {v: sum(tuple(sorted((v, w))) in edges for w in vs - {v})
             for v in vs}
        eligible = [v for v in vs if d[v] in (0, len(vs) - 1)]
        if not eligible:
            return False
        vs.remove(eligible[0])
    return True


def shifted_lift(r, edges):
    # Vertex l_i = i, h_i = r+i; compare sorted index pairs lexicographically.
    def bit(q):
        hi = tuple(v-r for v in q if v >= r)
        lo = tuple(v for v in q if v < r)
        if len(hi) != 2:
            return len(hi) > 2
        return hi > lo or (hi == lo and hi in edges)
    for i, j in pairs(range(r)):
        assert bit((i, j, r+i, r+j)) == ((i, j) in edges)
    count = 0
    for a in pairs(range(2*r)):
        free = set(range(2*r)) - set(a)
        link = {p for p in pairs(free) if bit(tuple(sorted(a+p)))}
        assert threshold(free, link), (r, edges, a)
        count += 1
    return count


def all_threshold_graphs(n):
    # Construct every labeled threshold graph via an isolated/universal last vertex.
    # Bitmasks use a fixed n-vertex edge universe; smaller vertex sets are cached.
    p = pairs(range(n))
    idx = {e: 1 << i for i, e in enumerate(p)}
    cache = {0: {0}}
    def generate(S):
        if S in cache:
            return cache[S]
        res = set()
        for v in range(n):
            if not (S >> v & 1):
                continue
            T = S ^ (1 << v)
            star = sum(idx[tuple(sorted((v, w)))] for w in range(n) if T >> w & 1)
            for g in generate(T):
                res.add(g)
                res.add(g | star)
        cache[S] = res
        return res
    return p, generate((1 << n)-1)


def hole_checks(n):
    p, fs = all_threshold_graphs(n)
    hi = [i for i, (x, y) in enumerate(p) if y-x in (1, n-1)]
    lo = [i for i in range(len(p)) if i not in hi]
    inc = lambda i, j: bool(set(p[i]) & set(p[j]))
    high_star = {i: sum(1 << j for j in hi if inc(i, j)) for i in hi}
    low_star = {i: sum(1 << j for j in lo if inc(i, j)) for i in lo}
    compatible = 0
    for g in fs:
        if any((g >> l & 1) and not (g >> h & 1)
               for l in lo for h in hi if inc(l, h)):
            continue
        compatible += 1
        for i in hi:
            if g & high_star[i] == high_star[i]:
                for j in lo:
                    assert g & low_star[j], (n, g, p[i], p[j])
    return len(fs), compatible


def hypergraph_p4_example():
    E = {(0,1,4), (1,2,4), (1,2,5), (1,4,5), (2,3,5), (2,4,5)}
    for v in range(6):
        U = set(range(6)) - {v}
        link = {e for e in pairs(U) if tuple(sorted((v, *e))) in E}
        assert threshold(U, link)
    agg = {e for e in pairs(range(4))
           if any(tuple(sorted((*e,z))) in E for z in (4,5))}
    assert agg == {(0,1), (1,2), (2,3)} and not threshold(range(4), agg)


def main():
    lift_cases = lift_links = 0
    for r in range(2, 6):
        p = pairs(range(r))
        for b in range(1 << len(p)):
            lift_cases += 1
            lift_links += shifted_lift(r, {e for i, e in enumerate(p) if b >> i & 1})
    rng = Random(20261203)
    for r in range(6, 10):
        for _ in range(100):
            lift_cases += 1
            lift_links += shifted_lift(r, {e for e in pairs(range(r)) if rng.randrange(2)})
    print('shifted quotient cases, links:', lift_cases, lift_links)
    for n in range(5, 9):
        print('hole order, all threshold graphs, compatible:', n, *hole_checks(n))
    hypergraph_p4_example()
    print('PASS: actual 3-graph P4 aggregate; unbounded proofs are analytic')


if __name__ == '__main__':
    main()
