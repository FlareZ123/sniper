"""Exact diagnostics for the greedy-gap/bilinear rectangular rank theorem."""
import itertools
import math
import random
from fractions import Fraction


def multiply_lin(poly, v, p):
    result = {}
    for mask, c in poly.items():
        for j, a in enumerate(v):
            if a and not (mask >> j & 1):
                u = mask | (1 << j)
                result[u] = (result.get(u, 0) + c * a) % p
    return {m: c for m, c in result.items() if c}


def product_lin(rows, p):
    f = {0: 1}
    for v in rows:
        f = multiply_lin(f, v, p)
    return f


def greedy(rows, p):
    f, D, gaps = {0: 1}, [], [0]
    for v in rows:
        g = multiply_lin(f, v, p)
        if g:
            f = g
            D.append(v)
            gaps.append(0)
        else:
            gaps[-1] += 1
    return f, D, gaps


def dot(a, b, p):
    return sum(x * y for x, y in zip(a, b)) % p


def minor_B(D, i, p):
    k = len(D) + 1
    full = (1 << k) - 1
    f = product_lin(D[:i] + D[i + 1:], p)
    return [[0 if x == y else f.get(full ^ (1 << x) ^ (1 << y), 0)
             for y in range(k)] for x in range(k)]


def bilinear(M, x, y, p):
    return sum(a * dot(row, y, p) for a, row in zip(x, M)) % p


def null_basis(a, p):
    k = len(a)
    pivot = next(i for i, v in enumerate(a) if v)
    ans = []
    for j in range(k):
        if j != pivot:
            v = [0] * k
            v[j] = 1
            v[pivot] = -a[j] * pow(a[pivot], -1, p) % p
            ans.append(tuple(v))
    return ans


def check_D(D, p):
    k = len(D) + 1
    f = product_lin(D, p)
    if not f:
        return 0
    a = [f.get(((1 << k) - 1) ^ (1 << j), 0) for j in range(k)]
    U = null_basis(a, p)
    B = [minor_B(D, i, p) for i in range(len(D))]
    for i, M in enumerate(B):
        assert [dot(row, D[i], p) for row in M] == a
    nonzero = any(bilinear(M, u, v, p) for M in B for u in U for v in U)
    eligible = sum(bool(x) for x in a) >= 2 or any(dot(a, d, p) for d in D)
    assert nonzero or not eligible, (D, a, p)
    return 1


def no_full(rows, p, k):
    return not any(product_lin(list(D), p) for D in itertools.combinations(rows, k))


def exact_small(p, n, k, w):
    V = list(itertools.product(range(p), repeat=k))
    wV = [math.prod(w[x] for x in v) for v in V]
    tot = bad = unexpl = zc = 0
    greedybad = {}
    for inds in itertools.product(range(len(V)), repeat=n):
        mass = math.prod(wV[i] for i in inds)
        if not mass:
            continue
        rows = [V[i] for i in inds]
        tot += mass
        zero = any(all(v[j] == 0 for v in rows) for j in range(k))
        if zero:
            zc += mass
        bad0 = no_full(rows, p, k)
        if bad0:
            bad += mass
        if bad0 and not zero:
            unexpl += mass
        f, D, gaps = greedy(rows, p)
        if len(D) < k:
            greedybad[len(D)] = greedybad.get(len(D), 0) + mass
        assert not bad0 or len(D) < k
        assert not zero or bad0
    rho = Fraction(max(w), sum(w))
    # A finite product suffices in the proof and is smaller than C_rho.
    C = math.prod(1 / (1 - rho ** i) for i in range(1, k + 1))
    m = n - k + 1
    bound = C * (rho ** (2 * (m + 1)) / (1 - rho)
                 + Fraction((m + 1) * (m + 2), 2) * rho ** (2 * m - 1))
    assert Fraction(unexpl, tot) <= bound
    assert zc == tot - (sum(w) ** n - w[0] ** n) ** k
    for r, value in greedybad.items():
        assert Fraction(value, tot) <= C * rho ** ((k - r) * (n - r))
    if k == 2 and len(set(w)) == 1:
        assert Fraction(unexpl, tot) == Fraction(n * (p - 1) ** 2
            + math.comb(n, 2) * (p - 1) ** 3, p ** (2 * n))
    return p, n, k, w, bad, zc, unexpl, tot


def main():
    rng = random.Random(17)
    counts = []
    for p, k in [(3, 2), (3, 3), (5, 2), (5, 3), (7, 2)]:
        V = list(itertools.product(range(p), repeat=k))
        count = sum(check_D(list(D), p) for D in itertools.product(V, repeat=k-1))
        counts.append((p, k, count))
    for p in (3, 5, 7, 11):
        for k in range(4, 8):
            count = 0
            for _ in range(100):
                D = [tuple(rng.randrange(p) for _ in range(k)) for _ in range(k-1)]
                count += check_D(D, p)
            counts.append((p, k, count))
    print("Nonzero boundary cases:", counts, "total", sum(c for p, k, c in counts))
    for case in [(3, 2, 2, (1, 1, 1)), (3, 3, 2, (1, 1, 1)),
                 (3, 4, 2, (1, 1, 1)), (3, 3, 3, (1, 1, 1)),
                 (3, 3, 3, (2, 1, 0)), (5, 2, 2, (1, 1, 1, 1, 1)),
                 (3, 4, 2, (3, 1, 2)), (3, 3, 2, (0, 1, 1))]:
        print("Exact (p,n,k,w,bad,zero-column,excess,total):", exact_small(*case))
    print("PASS")


if __name__ == "__main__":
    main()
