"""Exact diagnostics for the heavy odd-block multigraph construction.
Run with Python 3; no dependencies. The general proof is analytic.
"""
from itertools import combinations
from math import isqrt

PAIRS = tuple(combinations(range(5), 2))
# Extra simple edges inside each five-block, indexed by target residual 0..6.
EXTRA = (
    (),
    ((0, 1), (0, 2), (0, 3)),
    ((0, 1), (0, 2), (0, 3), (0, 4)),
    ((0, 2), (0, 3), (0, 4), (1, 2), (1, 3)),
    ((0, 2), (0, 3), (0, 4), (1, 2), (1, 3), (1, 4)),
    ((0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3), (1, 4), (2, 3)),
    ((0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3), (1, 4), (2, 3), (2, 4)),
)


def parameters(D):
    assert D >= 700
    # N = ceil(sqrt(D/7)), computed without floating point.
    N = isqrt(D // 7)
    if 7 * N * N < D:
        N += 1
    m, r = divmod(D - 10 * (N - 1) + 1, 7)
    assert N >= 2 and m >= 7
    return N, m, r


def weighted_graph(s, N, m, extra=()):
    extra = set(extra)
    n = s * N
    edges = []
    degrees = [0] * n
    capacity = [0] * N
    for a, b in combinations(range(n), 2):
        A, i = divmod(a, s)
        B, j = divmod(b, s)
        w = m + ((i, j) in extra) if A == B else 1
        edges.append((a, b, w))
        degrees[a] += w
        degrees[b] += w
        capacity[A] += w
        if A != B:
            capacity[B] += w
    D = min(degrees[a] + degrees[b] - w - 1 for a, b, w in edges)
    U = sum(capacity) // (N * ((s + 1) // 2) - 1)
    return min(degrees), D, U, capacity


def main():
    for r, extra in enumerate(EXTRA):
        d = [sum(v in e for e in extra) for v in range(5)]
        assert min(d[a] + d[b] - ((a, b) in extra) for a, b in PAIRS) == r
    # Exhaust every touched-vertex pattern in small complete odd-block cores.
    patterns = 0
    for s, N in ((3, 2), (3, 3), (3, 4), (5, 2), (5, 3), (7, 2)):
        n = s * N
        for mask in range(1 << n):
            touched = mask.bit_count()
            dominates = all((mask >> a & 1) or (mask >> b & 1)
                            for a, b in combinations(range(n), 2))
            assert dominates == (touched >= n - 1)
            if dominates:
                cost = sum((((mask >> (s * i)) & ((1 << s) - 1)).bit_count() + 1) // 2
                           for i in range(N))
                assert cost >= N * ((s + 1) // 2) - 1
            patterns += 1
    # Formula checks for each target degree in a contiguous range and larger samples.
    targets = list(range(700, 1600)) + [2000, 10000, 25000, 100000]
    for D in targets:
        N, m, r = parameters(D)
        d, actual, U, cap = weighted_graph(5, N, m, EXTRA[r])
        assert actual == D
        assert cap == [10 * m + len(EXTRA[r]) + 25 * (N - 1)] * N
        assert U == N * cap[0] // (3 * N - 1)
    d, D, U, _ = weighted_graph(3, 3, 25)
    assert (d, D, U) == (56, 86, 55)
    # Verify a concrete counterexample to the simple line-degree coefficient.
    N, m, r = parameters(100000)
    d, D, U, _ = weighted_graph(5, N, m, EXTRA[r])
    assert D == 100000 and U < (D + 1) // 2 + 1
    print('PASS:', len(EXTRA), 'residual patterns;', patterns, 'touched sets;',
          len(targets), 'weighted exact-degree graphs; root and line-degree witnesses.')
    print('D=100000:', N, m, r, 'upper=', U)


if __name__ == '__main__':
    main()
