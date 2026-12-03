#!/usr/bin/env python3
"""Exact all-routing certificate for the width-six, rank-two phase model.

Uses the interval/Fourier theorem in the companion manuscript. No floating
point, solver, external packages, or enumeration of phase routing maps.
Run: python3 phase_width6_agent16.py --max-N 25
"""
import argparse
import collections
import functools
import itertools
import math


def add(*ps):
    out = [0] * max(map(len, ps), default=0)
    for p in ps:
        for i, x in enumerate(p):
            out[i] += x
    while out and out[-1] == 0:
        out.pop()
    return tuple(out)


def scale(p, k):
    return tuple(k * x for x in p) if k else ()


def mul(*ps):
    out = (1,)
    for p in ps:
        if not p or not out:
            return ()
        q = [0] * (len(out) + len(p) - 1)
        for i, x in enumerate(out):
            if x:
                for j, y in enumerate(p):
                    if y:
                        q[i + j] += x * y
        out = tuple(q)
    return add(out)


def mon(d):
    return (0,) * d + (1,)


def accum(p):
    return tuple(itertools.accumulate(p))


def at(p, j):
    return p[j] if 0 <= j < len(p) else 0


def cum_at(p, j):
    return 0 if j < 0 or not p else p[min(j, len(p) - 1)]


T2 = (1, -2, 1)


def kernels(N):
    Z = mon(N)
    U = [add(mon(a), scale(Z, -1)) for a in range(N)]
    V = [add(mon(N - a), scale(Z, -1)) for a in range(N)]
    Q = [add(Z, U[a], V[a]) for a in range(N)]
    D = [add(U[a], V[a]) for a in range(N)]
    S = add(*Q)

    @functools.lru_cache(None)
    def K(a, b):
        a, b = sorted((a, b))
        if not a:
            return ()
        return (0,) * (N + b - a) + mul((1,) * a, (1,) * (N - b))

    @functools.lru_cache(None)
    def triple(a, b, c):
        x, y, z = sorted((a, b, c))
        return mul(K(x, z), D[y])

    @functools.lru_cache(None)
    def w(y, z):
        return add(mul(D[y], D[z]), scale(mul(V[y], U[z]), 2))

    # W(a,b) = sum_{c,d} K(min,max) * w(inner1,inner2).
    # Iterate unordered multisets and count the 1 or 2 orders of the two
    # unconditioned phases after removing the fixed a,b occurrences.
    W = collections.defaultdict(lambda: [0] * (4 * N + 1))
    for xs in itertools.combinations_with_replacement(range(1, N), 4):
        p = mul(K(xs[0], xs[3]), w(xs[1], xs[2]))
        counts = collections.Counter(xs)
        for a, b in set(itertools.combinations(xs, 2)):
            remaining = list(xs)
            remaining.remove(a)
            remaining.remove(b)
            weight = 1 if remaining[0] == remaining[1] else 2
            dst = W[a, b]
            for i, v in enumerate(p):
                dst[i] += weight * v

    Ktot = add(*(K(a, b) for a in range(1, N) for b in range(1, N)))
    base = add(scale(mul(S, S), 4), scale(mul(T2, Ktot), -2))
    A = {}
    for a in range(1, N):
        for b in range(a, N):
            T = add(*(triple(a, b, c) for c in range(N)))
            A[a, b] = accum(add(mul(K(a, b), base), scale(mul(S, T), -4), tuple(W[a, b])))

    def aval(a, b, R):
        return cum_at(A.get((a, b), ()), R)

    for a in range(1, N):
        for b in range(a, N):
            C = tuple(aval(a, b, R) - aval(a - 1, b, R)
                      - aval(a, b + 1, R) + aval(a - 1, b + 1, R)
                      for R in range(4 * N + 1))
            yield a, b, C


def positive_interval(N, b, c):
    d, e = min(b, N - b), min(c, N - c)
    g, h = abs(N - 2 * b), abs(N - 2 * c)
    if not g or not h:
        return None
    if (2 * b < N) == (2 * c < N):
        return d + e, d + e + min(g, h) - 1
    return d + e + max(g, h), d + e + g + h - 1


def support_counts(N, a, b):
    l = b - a + 1
    # Range-add the multiplicities of each sorted multiset to all degrees
    # where the signed four-way coefficient is +1.
    W = [0] * (2 * N + 1)
    D = [[0] * (2 * N + 1) for _ in range(l)]
    for xs in itertools.combinations_with_replacement(range(a, b + 1), 4):
        interval = positive_interval(N, xs[1], xs[2])
        if interval is None:
            continue
        lo, hi = interval
        counts = collections.Counter(xs)
        weight = 24 // math.prod(math.factorial(k) for k in counts.values())
        W[lo] += weight
        W[hi + 1] -= weight
        for x, k in counts.items():
            assert weight * k % 4 == 0
            n = weight * k // 4
            D[x - a][lo] += n
            D[x - a][hi + 1] -= n
    W = accum(W)
    D = [accum(d) for d in D]
    return W, tuple(max(d[j] for d in D) for j in range(len(W)))


def certify(N):
    n_coeff = n_support = 0
    for a, b, C in kernels(N):
        l = b - a + 1
        assert C[-1] == 4 * N * N, (N, a, b, 'tail', C[-1])
        assert min(C) >= 0, (N, a, b, 'interval sign', min(C))
        n_coeff += len(C)
        W, M = support_counts(N, a, b)
        for j, (w, m) in enumerate(zip(W, M)):
            c = C[N + l - 1 + j]
            assert 0 <= m <= w <= m * l
            assert c * (2 * m * l - w) >= 2 * m * m, (N, a, b, j, c, w, m)
            n_support += 1
    return n_coeff, n_support


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--min-N', type=int, default=2)
    parser.add_argument('--max-N', type=int, default=25)
    args = parser.parse_args()
    nc = ns = 0
    for N in range(args.min_N, args.max_N + 1):
        a, b = certify(N)
        nc += a
        ns += b
        print(f'N={N}: PASS {a} interval coefficients; {b} parity-charge inequalities', flush=True)
    print(f'PASS total {nc} interval coefficients; {ns} parity-charge inequalities')
