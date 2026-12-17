"""Exact row-major isoperimetric profile, independent Ferrers oracle.

The weights are positive integers (a,b), largest part and remainder.
A=majority/tie factors; B=strict minority factors. This script uses no
external packages and avoids floating-point comparisons entirely.
"""
from bisect import bisect_left
from fractions import Fraction
from itertools import product, combinations_with_replacement
from math import prod
from random import Random


def atoms(pairs):
    out = [1]
    for a, b in pairs:
        out = [a*x for x in out] + [b*x for x in out]
    return out


def prefix(seq):
    out = [0]
    for x in seq:
        out.append(out[-1] + x)
    return out


def prepare(pairs):
    assert all(a > 0 and b >= 0 for a, b in pairs)
    if any(b == 0 for a, b in pairs):
        return None
    A = [(a, b) for a, b in pairs if a >= b]
    B = sorted(((a, b) for a, b in pairs if a < b),
               key=lambda ab: Fraction(ab[1], ab[0]), reverse=True)
    ax = atoms(A)
    ay = ax[::-1]
    order = sorted(range(len(ax)), key=lambda s: (-ax[s], s))
    return prefix(ax[s] for s in order), prefix(ay[s] for s in order), B


def query_b(B, t):
    """Return shortest binary prefix length, source weight, boundary weight."""
    totals = [1]
    for a, b in B:
        totals.append(totals[-1] * (a + b))
    assert 0 <= t <= totals[-1]

    def descend(n, r):
        if r == 0:
            return 0, 0, 0
        if n == 0:
            return 1, 1, 1
        a, b = B[n - 1]
        v = totals[n - 1]
        if r <= a * v:
            k, p, q = descend(n - 1, (r + a - 1) // a)
            return k, a * p, b * q
        k, p, q = descend(n - 1, (r - a * v + b - 1) // b)
        return (1 << (n - 1)) + k, a * v + b * p, b * v + a * q

    return descend(len(B), t)


def profile(pairs, m, prep=None):
    """Minimum unnormalized open-neighborhood size for mass at least m."""
    N = prod(a + b for a, b in pairs)
    assert 0 <= m <= N
    if not m or any(b == 0 for a, b in pairs):
        return 0
    if prep is None:
        prep = prepare(pairs)
    X, Y, B = prep
    W = prod(a + b for a, b in B)
    j = bisect_left(X, (m + W - 1) // W)
    x, y = X[j] - X[j - 1], Y[j] - Y[j - 1]
    _, p, q = query_b(B, (m - X[j - 1] * W + x - 1) // x)
    assert X[j - 1] * W + x * p >= m
    return Y[j - 1] * W + y * q


def ferrers_vectors(rows, cols):
    for ascending in combinations_with_replacement(range(cols + 1), rows):
        yield ascending[::-1]


def check_ferrers(pairs):
    X, Y, B = prepare(pairs)
    P, Q = prefix(atoms(B)), prefix(atoms(B)[::-1])
    R, C = len(X) - 1, len(P) - 1
    packed = []
    for k in range(R * C + 1):
        h = [min(C, max(0, k - i * C)) for i in range(R)]
        packed.append((sum((X[i+1]-X[i])*P[h[i]] for i in range(R)),
                       sum((Y[i+1]-Y[i])*Q[h[i]] for i in range(R))))
    n = 0
    for h in ferrers_vectors(R, C):
        p = sum((X[i+1]-X[i])*P[h[i]] for i in range(R))
        q = sum((Y[i+1]-Y[i])*Q[h[i]] for i in range(R))
        pp, qq = packed[sum(h)]
        assert pp >= p and qq <= q, (pairs, h, p, q, pp, qq)
        n += 1
    # Every breakpoint and either side tests the fast query against literal
    # row-major prefix enumeration, rather than against its own recursion.
    masses = [p for p, q in packed]
    for p in masses:
        for t in (p, min(masses[-1], p + 1), max(0, p - 1)):
            assert profile(pairs, t, (X, Y, B)) == packed[bisect_left(masses, t)][1]
    return n


def direct_cell_check(parts):
    # A saturated nonempty clone cell contributes its full size to mass
    # without changing its open neighborhood. Exhaust *all* cell families,
    # not merely downward families or Ferrers diagrams.
    cells = list(product(*(range(len(p)) for p in parts)))
    weights = [prod(parts[i][v] for i, v in enumerate(c)) for c in cells]
    m = len(cells)
    adj = [sum(1 << j for j, v in enumerate(cells)
               if all(x != y for x, y in zip(c, v))) for c in cells]
    W, U = [0] * (1 << m), [0] * (1 << m)
    N = sum(weights)
    best = [N + 1] * (N + 1)
    best[0] = 0
    for mask in range(1, 1 << m):
        bit = mask & -mask
        W[mask] = W[mask ^ bit] + weights[bit.bit_length() - 1]
    for mask in range(1, 1 << m):
        bit = mask & -mask
        i = bit.bit_length() - 1
        rest = mask ^ bit
        U[mask] = U[rest] | adj[i]
        best[W[mask]] = min(best[W[mask]], W[U[mask]])
    for t in range(N - 1, -1, -1):
        best[t] = min(best[t], best[t + 1])
    pairs = [(max(p), sum(p)-max(p)) for p in parts]
    prep = prepare(pairs)
    assert all(profile(pairs, t, prep) == best[t] for t in range(N + 1)), parts
    return N + 1


def main():
    rng = Random(8601)
    n = 0
    # All choices of small factor pairs through d=4, including every bias
    # pattern and ties. Then larger exact Ferrers cases, with random weights.
    pool = [(1, 1), (2, 1), (3, 1), (1, 2), (1, 3), (2, 3)]
    cases = 0
    for d in range(5):
        for pairs in product(pool, repeat=d):
            n += check_ferrers(pairs)
            cases += 1
    for _ in range(80):
        d = rng.randint(5, 6)
        a_count = rng.choice([0, 1, 2, d-2, d-1, d])
        pairs = []
        for j in range(d):
            a = rng.randint(1, 5)
            b = rng.randint(1, a) if j < a_count else rng.randint(a+1, 8)
            pairs.append((a, b))
        rng.shuffle(pairs)
        n += check_ferrers(pairs)
        cases += 1
    print(f"Ferrers dominance: {n} exact row vectors across {cases} cases")
    # Small arbitrary multipartite cell graphs, including ties and edgeless.
    options = [(1,), (2, 1), (3, 1), (1, 1), (1, 1, 1), (2, 2, 1), (1, 2, 3)]
    g = 0
    t = 0
    for d in range(1, 4):
        for parts in product(options, repeat=d):
            if prod(map(len, parts)) <= 12:
                t += direct_cell_check(parts)
                g += 1
    print(f"Direct graph oracle: {g} cell graphs, {t} exact thresholds")
    print("PASS")


if __name__ == '__main__':
    main()
