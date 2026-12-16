#!/usr/bin/env python3
"""Exact diagnostics for A35 commutative renewal barrier (stdlib only).

The infinite coefficient inequalities and marker extension are proved in the
manuscript, not inferred from this finite checker. Every rejected literal
candidate in the depth-five search has a directly checked collision witness.
"""
from collections import Counter, deque
from itertools import combinations, product
from math import comb


def f(d):
    return (1, 1, 0, -1, -1, 0)[d % 6]


def g(b):
    return 1 + f(b - 2) - f(b - 1) if b >= 2 else 0


def profile(K):
    C = Counter()
    for t in range(1, K // 2 + 1):
        C[t, t] += 1
    for b in range(2, K):
        C[1, b] += g(b)
        C[b, 1] += g(b)
    return +C


def coefficient_check(K=120):
    C = profile(K)
    terms = list(C.items())
    R = {(0, 0): 1}
    U = {(0, 0): 1}
    X, Y = {}, {}
    max_ratio = 0
    for k in range(1, K + 1):
        for a in range(k + 1):
            b = k - a
            r = R.get((a - 1, b), 0) + R.get((a, b - 1), 0) - C[a, b]
            assert r == (f(abs(a - b)) if a and b else 1)
            R[a, b] = r
            X[a, b] = X.get((a - 1, b), 0) + C[a, b]
            Y[a, b] = Y.get((a, b - 1), 0) + C[a, b]
            u = sum(c * U.get((a - i, b - j), 0) for (i, j), c in terms
                    if i <= a and j <= b)
            U[a, b] = u
            if a and b:
                assert r + X[a, b] + Y[a, b] - 3 * C[a, b] >= 0
                assert 2 * u <= comb(k, a)
                max_ratio = max(max_ratio, u / comb(k, a))
            else:
                assert u == 0
    print(f'PASS signed stock, certificate, exact renewal counts through degree {K}; '
          f'max mixed ratio={max_ratio:.6f}')


def phase_check(M=100):
    C = profile(6 * M)
    W = Counter()
    for (a, b), c in C.items():
        W[a + b] += c * 2**a
    r = 1
    for k in range(1, 6 * M + 1):
        r = 3*r - W[k]
        if k % 6 == 0:
            m = k // 6
            numerator = 4*2**(6*m) + 2*2**(3*m) + 1
            assert 7*r == numerator
            assert r.bit_count() == 3*m + 1
    print(f'PASS exact residual and binary-popcount formulas at {M} positive phases')


def collision(C):
    """Return two different factor lists with equal concatenation, or None.

    Residual BFS: states (left-longer?, nonempty unmatched suffix). Store a
    witness for each state. Extend only the shorter side by one dictionary word.
    Starting pairs have different first factors; extensions preserve that.
    """
    todo, seen = deque(), set()

    def enqueue(L, R):
        u, v = ''.join(L), ''.join(R)
        if u == v:
            assert L != R
            return L, R
        if u.startswith(v):
            state = (True, u[len(v):])
        elif v.startswith(u):
            state = (False, v[len(u):])
        else:
            return None
        if state not in seen:
            seen.add(state)
            todo.append((state, L, R))
        return None

    for u, v in combinations(C, 2):
        result = enqueue((u,), (v,))
        if result is not None:
            return result
    while todo:
        (left_longer, _), L, R = todo.popleft()
        for w in C:
            result = enqueue(L, R + (w,)) if left_longer else enqueue(L + (w,), R)
            if result is not None:
                return result
    return None


def words(k, a):
    return [''.join(w) for w in product('ab', repeat=k) if w.count('a') == a]


def literal_exclusion():
    groups = [(3, 1, 1), (3, 2, 1), (4, 1, 2), (4, 2, 1), (4, 3, 2)]
    S = [('ab',)]  # reversal covers the unique balanced word ba
    sizes, rejects = [], 0

    def admissible(C):
        nonlocal rejects
        result = collision(C)
        if result is None:
            return True
        L, R = result
        assert L != R and ''.join(L) == ''.join(R)
        assert set(L + R) <= set(C)
        rejects += 1
        return False

    for k, a, n in groups:
        S = [C + Z for C in S for Z in combinations(words(k, a), n)
             if admissible(C + Z)]
        sizes.append(len(S))
    assert sizes == [3, 8, 11, 19, 18]
    for C in S:
        possible = [w for w in words(5, 1) if admissible(C + (w,))]
        assert len(possible) <= 1
    print(f'PASS exhaustive literal obstruction; group sizes {sizes}, '
          f'{rejects} rejected candidates with checked literal collisions')


if __name__ == '__main__':
    coefficient_check()
    phase_check()
    literal_exclusion()
