#!/usr/bin/env python3
"""Finite regression for Agent49's exact maximal-connectivity construction.

Constructs every adjacency row, checks degree, symmetry, explicit ordinary/
total/double-Roman/OCD witnesses and the cut. For m=4 exhaustively checks the
binary label obstruction and same-label retained-layer capacity. The infinite
lower bound and k-connectivity proof are analytic, not inferred from tests.
"""
from itertools import combinations, product


def bil(x, y, m):
    z = 0
    for i in range(0, m, 2):
        z ^= ((x >> i) & (y >> (i + 1)) & 1)
        z ^= ((x >> (i + 1)) & (y >> i) & 1)
    return z


def offsets(k, g):
    ans = {s % k for j in range(1, g // 2 + 1) for s in (-j, j)}
    if g % 2:
        assert k % 2 == 0
        ans.add(k // 2)
    assert len(ans) == g and 0 not in ans
    return ans


def build(k, m):
    assert k >= 3 and m % 2 == 0 and m >= k
    r, h = 2 ** m, k // 2
    z = r - 1
    odd = k % 2
    d = k * r // 2 + k if odd else h * r + h - 1
    g = k - 1 if odd else h - 2
    t = r // 2 + h + 1 if odd else 0
    n = k + h * k * z + k * t
    assert n == k * d - k * (k - 2)
    J = offsets(k, g) if not odd else set(range(1, k))
    adj = [0] * n
    hard_start = k
    Cstart = k + h * k * z

    def v(c, i, x):
        return hard_start + (c * k + i) * z + x - 1

    def block(start, size):
        return ((1 << size) - 1) << start

    # The binary label adjacency is constructed from the literal pairing.
    labelrow = [0] * r
    for x in range(1, r):
        labelrow[x] = sum(1 << (y - 1) for y in range(1, r) if bil(x, y, m))
        assert labelrow[x].bit_count() == r // 2
    for c in range(h):
        for x in range(1, r):
            cross = 0
            for i in range(k):
                cross |= labelrow[x] << v(c, i, 1)
            for i in range(k):
                same = sum(1 << v(c, (i + j) % k, x) for j in J)
                adj[v(c, i, x)] = cross | same | (1 << i)
    for i in range(k):
        adj[i] = ((1 << k) - 1) ^ (1 << i)
        for c in range(h):
            adj[i] |= block(v(c, i, 1), z)
        if odd:
            adj[i] |= block(Cstart + i * t, t)
    if odd:
        N = k * t
        a = (d - 1) // 2
        assert N > d and N <= 2 * d and a >= k
        for x in range(N):
            adj[Cstart + x] = (1 << (x // t)) | sum(
                1 << (Cstart + (x + j) % N) for j in range(-a, a + 1) if j
            )

    T = 0
    labels = [1 << i for i in range(m) if not odd or i != 1]
    assert len(labels) >= k
    for c in range(h):
        for j, x in enumerate(labels):
            T |= 1 << v(c, j % k, x)
    if odd:
        # Two closed cyclic intervals of length d cover C.
        for lo, hi in [(0, d - 1), (d, k * t - 1)]:
            T |= 1 << (Cstart + (lo + hi) // 2)
    return adj, d, T, h * m if not odd else h * (m - 1) + 2


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def reach(adj, outside):
    if not outside:
        return 0
    frontier = outside & -outside
    seen = frontier
    while frontier:
        nxt = 0
        for v in vertices(frontier):
            nxt |= adj[v]
        frontier = nxt & outside & ~seen
        seen |= frontier
    return seen


def check(k, m):
    adj, d, T, oc = build(k, m)
    n = len(adj)
    U = (1 << n) - 1
    S = (1 << k) - 1
    for v, row in enumerate(adj):
        assert row.bit_count() == d and not (row & (1 << v)) and not (row & ~U)
        # Check each edge in both directions. No probabilistic sampling.
        bit = 1 << v
        for w in vertices(row):
            assert adj[w] & bit
    assert all(row & S for row in adj)  # total domination, hence DR witness
    assert all(T & (row | (1 << v)) for v, row in enumerate(adj))
    assert T.bit_count() == oc and not (T & S)
    assert reach(adj, U ^ T) == U ^ T
    assert reach(adj, U ^ S) != U ^ S  # exact size-k cut
    assert reach(adj, U) == U
    assert n > (k - 1) * (d + 1)
    assert 3 * n > (3 * k - 1) * (d + 1)
    assert min(len(adj), d) > k
    print(f"k={k} m={m}: n={n}, d={d}, TD={k}, DR={3*k}, OCD witness={oc}, cut={k}", flush=True)


def exhaustive_m4():
    m, r = 4, 16
    labels = list(range(1, r))
    possible = []
    for size in range(m):
        for T in combinations(labels, size):
            W = [x for x in labels if all(not bil(x, t, m) for t in T)]
            if set(W) <= set(T):
                assert size == m - 1 and W
                possible.append((T, W))
    assert possible
    for k in (4, 6, 8):
        J = offsets(k, k // 2 - 2)
        covers = [set((i + a) % k for a in J | {0}) for i in range(k)]
        max_layers = 0
        for T, W in possible:
            for copies in product(range(k), repeat=len(T)):
                R = set(range(k))
                for x in W:
                    R &= covers[copies[T.index(x)]]
                assert len(R) <= k // 2 - 1
                max_layers = max(max_layers, len(R))
        assert max_layers == k // 2 - 1
        print(f"m=4, k={k}: exhaustive label sets, {len(possible)} minimal sets; retained-layer cap={max_layers}", flush=True)


if __name__ == "__main__":
    exhaustive_m4()
    # Smaller admissible values are also checked when the explicit inequalities
    # used in the theorem hold; m>=k+4 is merely a sufficient uniform range.
    for k, m in [(3, 6), (4, 6), (5, 6), (6, 6), (3, 8), (4, 8), (7, 8), (8, 8)]:
        check(k, m)
