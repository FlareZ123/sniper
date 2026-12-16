#!/usr/bin/env python3
"""Independent exact checks of the local double-copy theorem and global weighted formula.

No third-party packages. Edges are forward arcs (u,v,strict); they need not be
Hasse covers, so the tests include arbitrary marked comparisons.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
from random import Random


def arcs(n, values):
    return tuple((u, v, t == 2) for (u, v), t in zip(combinations(range(n), 2), values) if t)


def inflate(edges, weights, r):
    starts = [sum(r[:i]) for i in range(len(r))]
    ends = [s + m - 1 for s, m in zip(starts, r)]
    e = [(ends[u], starts[v], strict) for u, v, strict in edges]
    for s, z in zip(starts, ends):
        e.extend((i, i + 1, True) for i in range(s, z))
    return tuple(e), tuple(w for w, m in zip(weights, r) for _ in range(m))


def one_part(edges, weights):
    """Direct inverse functional: signed strict-compatible ordered color blocks.

    This is not the reverse-edge reachability algorithm used in the proof.
    Recursion removes the first nonempty color class, an order ideal of the
    remaining induced forward DAG with no internal marked pair.
    """
    n = len(weights)
    pred = [0] * n
    strict = []
    for u, v, mark in edges:
        pred[v] |= 1 << u
        if mark:
            strict.append((1 << u) | (1 << v))
    whole = (1 << n) - 1
    weight = [0] * (1 << n)
    needs = [0] * (1 << n)
    legal = [True] * (1 << n)
    for b in range(1, whole + 1):
        x = b & -b
        v = x.bit_length() - 1
        weight[b] = weight[b ^ x] + weights[v]
        needs[b] = needs[b ^ x] | pred[v]
        legal[b] = not any(b & pair == pair for pair in strict)

    @lru_cache(None)
    def go(rem):
        value = 0
        block = rem
        while block:
            tail = rem ^ block
            if legal[block] and not (needs[block] & tail):
                value += weight[block] if not tail else -go(tail)
            block = (block - 1) & rem
        return value

    return go(whole)


def coarsen(beta):
    """Exact inverse type-I monomial coefficient, no rational matrix inversion."""
    k = len(beta)
    for mask in range(1 << (k - 1)):
        a, s, factor = [], 0, 1
        for i, b in enumerate(beta):
            s += b
            if i == k - 1 or mask >> i & 1:
                a.append(s)
                factor *= b
                s = 0
        yield tuple(a), factor * (-1 if (k - len(a)) % 2 else 1)


def direct_all(edges, weights, r):
    """Enumerate actual nonempty sets of colors, then use the inverse basis."""
    out = defaultdict(int)
    N = sum(r)
    for k in range(1, N + 1):
        choices = [tuple(combinations(range(k), m)) for m in r]
        for sets in product(*choices):
            if any(sets[u][-1] > sets[v][0] or
                   (strict and sets[u][-1] == sets[v][0])
                   for u, v, strict in edges):
                continue
            beta = [0] * k
            for w, ss in zip(weights, sets):
                for j in ss:
                    beta[j] += w
            if 0 in beta:
                continue
            for alpha, factor in coarsen(tuple(beta)):
                out[alpha] += factor
    return {a: c for a, c in out.items() if c}


@lru_cache(None)
def weak_comps(total, k):
    if k == 1:
        return ((total,),)
    return tuple((m,) + tail for m in range(total + 1)
                 for tail in weak_comps(total - m, k - 1))


def compressed_all(edges, weights, r):
    """The new formula: weak column supports and doubled-fiber local weights."""
    out = defaultdict(int)
    n, N = len(r), sum(r)

    @lru_cache(None)
    def local(B, R):
        rename = {v: i for i, v in enumerate(B)}
        ee = tuple((rename[u], rename[v], mark) for u, v, mark in edges
                   if u in rename and v in rename)
        ww = tuple(weights[v] for v in B)
        rr = tuple(2 if v in R else 1 for v in B)
        return one_part(*inflate(ee, ww, rr))

    for k in range(1, N + 1):
        for mat in product(*(weak_comps(m, k) for m in r)):
            supports = [tuple(i for i, a in enumerate(row) if a) for row in mat]
            if any(supports[u][-1] > supports[v][0] for u, v, _ in edges):
                continue
            a, coeff = [], 1
            for i in range(k):
                B = tuple(v for v in range(n) if mat[v][i])
                if not B:
                    coeff = 0
                    break
                R = tuple(v for v in B if mat[v][i] > 1)
                alpha = sum(weights[v] * mat[v][i] for v in B)
                a.append(alpha)
                sign = (-1 if sum(mat[v][i] - 2 for v in R) % 2 else 1)
                coeff *= sign * local(B, R)
                if not coeff:
                    break
            if coeff:
                out[tuple(a)] += coeff
    return {a: c for a, c in out.items() if c}


def main():
    rng = Random(310033)
    local_count = global_count = coeff_count = 0
    for n in range(1, 4):
        for ecode in product(range(3), repeat=n * (n - 1) // 2):
            E = arcs(n, ecode)
            for weights in [tuple([1] * n), tuple(range(1, n + 1))]:
                for r in product(range(1, 4), repeat=n):
                    actual = one_part(*inflate(E, weights, r))
                    doubled = tuple(min(2, m) for m in r)
                    sign = (-1 if sum(m - min(m, 2) for m in r) % 2 else 1)
                    expected = sign * one_part(*inflate(E, weights, doubled))
                    assert actual == expected, (E, weights, r, actual, expected)
                    local_count += 1
                for r in product(range(1, 3), repeat=n):
                    actual = direct_all(E, weights, r)
                    expected = compressed_all(E, weights, r)
                    assert actual == expected, (E, weights, r, actual, expected)
                    global_count += 1
                    coeff_count += len(actual.keys() | expected.keys())
    for _ in range(120):
        n = 4
        E = arcs(n, [rng.randrange(3) for _ in range(6)])
        weights = tuple(rng.randrange(1, 5) for _ in range(n))
        r = tuple(rng.randrange(1, 4) for _ in range(n))
        actual = one_part(*inflate(E, weights, r))
        doubled = tuple(min(2, m) for m in r)
        sign = (-1 if sum(m - min(m, 2) for m in r) % 2 else 1)
        assert actual == sign * one_part(*inflate(E, weights, doubled))
        local_count += 1
    # Long repeats with small base size, a genuine unbounded-length stress test.
    for _ in range(24):
        E = arcs(2, [rng.randrange(3)])
        weights = (rng.randrange(1, 5), rng.randrange(1, 5))
        r = (rng.randrange(3, 7), rng.randrange(3, 7))
        actual = one_part(*inflate(E, weights, r))
        sign = (-1 if sum(r) % 2 else 1)
        assert actual == sign * one_part(*inflate(E, weights, (2, 2)))
        local_count += 1
    print(f"PASS: {local_count} local doubled-fiber comparisons; {global_count} full weighted multidegree expansions; {coeff_count} nonzero coefficient comparisons")


if __name__ == '__main__':
    main()
