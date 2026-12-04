#!/usr/bin/env python3
"""Exact normalized joint-box transport; no coefficient arrays or dependencies."""
from collections import deque
from fractions import Fraction
from itertools import product, permutations
from math import gcd, prod


def matching(rows, n):
    """Hopcroft-Karp, with an explicit post-check of the perfect matching."""
    left = [-1] * len(rows)
    right = [-1] * n
    while True:
        dist = [-1] * len(rows)
        q = deque()
        for u, v in enumerate(left):
            if v < 0:
                dist[u] = 0
                q.append(u)
        end = False
        while q:
            u = q.popleft()
            for v in rows[u]:
                w = right[v]
                if w < 0:
                    end = True
                elif dist[w] < 0:
                    dist[w] = dist[u] + 1
                    q.append(w)
        if not end:
            break

        def visit(u):
            for v in rows[u]:
                w = right[v]
                if w < 0 or (dist[w] == dist[u] + 1 and visit(w)):
                    left[u], right[v] = v, u
                    return True
            dist[u] = -1
            return False

        for u, v in enumerate(left):
            if v < 0:
                visit(u)
    if -1 in left:
        return None
    assert len(set(left)) == len(left) and all(v in rows[u] for u, v in enumerate(left))
    return left


def certificate(n, xs, ms):
    """Strict cutoff certificate, base denominators pairwise coprime."""
    assert len(xs) == 3 and len(ms) >= 1
    assert all(gcd(xs[i], xs[j]) == 1 for i in range(3) for j in range(i))
    T = prod(xs)
    assert T % n == 0
    C = T + T // n
    assert all(C % m == 0 and m >= 3 for m in ms)
    a, b, c = (T // x for x in xs)
    vs = tuple(C // m for m in ms)
    N0 = C - vs[0]
    assert N0 % gcd(b, c) == 0
    boxes = tuple(product(*(range(m - 1) for m in ms)))
    L = tuple(sum(i * v for i, v in zip(box, vs)) for box in boxes)
    inv = tuple(pow(T // x, -1, x) for x in xs)
    cache = {}

    def rep_A(A):
        if A not in cache:
            r = tuple((A * invj) % x for invj, x in zip(inv, xs))
            k, rem = divmod(A - sum(rj * w for rj, w in zip(r, (a, b, c))), T)
            assert rem == 0
            alpha = k * xs[0] + r[0] - 1
            D = r[1] * b + r[2] * c
            cache[A] = (alpha, D)
        return cache[A]

    def edge(i, j):
        alpha, D = rep_A(C + L[i] - L[j])
        margin2 = 2 * ((1 + (boxes[j][0] == 0)) * N0 + sum(vs) + L[i] - D) - len(vs) * C
        return alpha >= 0 and margin2 > 0, margin2

    rows = [[j for j in range(len(boxes)) if edge(i, j)[0]] for i in range(len(boxes))]
    mat = matching(rows, len(boxes))
    assert mat is not None, (n, xs, ms, len(boxes))
    margins = []
    for i, j in enumerate(mat):
        ok, margin2 = edge(i, j)
        assert ok
        margins.append(margin2)
    print('PASS n=%d x=%s m=%s: %d box labels, %d admissible edges, minimum normalized margin=%s' %
          (n, xs, ms, len(boxes), sum(map(len, rows)), Fraction(min(margins), 2*T)))
    return mat


def pair_rep(N, u, v):
    g = gcd(u, v)
    if N < 0 or N % g:
        return False
    p, q = u // g, v // g
    i = (N // g * pow(p, -1, q)) % q if q > 1 else 0
    return i*u <= N


def previous_two_rotation_criterion(n, xs, ms):
    """Agent33's exact sufficient condition, all six orientations, at a base."""
    T = prod(xs); C = T + T // n
    W = tuple(T // x for x in xs); V = tuple(C // m for m in ms)
    for i,j,k in permutations(range(3)):
        a,b,c = W[i],W[j],W[k]; v0,v1,v2 = V[i],V[j],V[k]
        N0,N1,N2 = C-v0,C-v1,C-v2
        m0,m1 = N0//v0,N1//v1
        Q0s = [T+2*N0-b-c] + ([T+N0-b-c] if m0>1 else [])
        for r in range(m1):
            Q1s = [C-a+r*v1] + ([C-a+(r-m1)*v1] if r else [])
            if not all(pair_rep(Q,a,c) for Q in Q1s):
                continue

            def extra(Q):
                return any(pair_rep(Q-t*v2,a,b) for t in range(Q//v2+1))

            if all(pair_rep(Q0,a,b) or pair_rep(Q1,a,b) or
                   (pair_rep(N2,a,b) and (extra(Q0) or extra(Q1)))
                   for Q0 in Q0s for Q1 in Q1s):
                return True
    return False


def main():
    n,xs,ms = 238,(16,63,17),(3,8,18)
    assert not previous_two_rotation_criterion(n,xs,ms)
    certificate(n,xs,ms)
    # Separate direct transport of the previously coefficient-certified family.
    certificate(910,(100,539,39),(11,15,14))


if __name__ == '__main__':
    main()
