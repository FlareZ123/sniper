#!/usr/bin/env python3
"""Exact scalar checks for parity-root reservoir repairs; no graph sampling."""


def rank_bound(Q, L, rank):
    n = Q - 1
    if rank == 0:
        return n
    assert 1 <= L < Q
    F = (n // L) * n + n % L
    for z in range(2, rank + 1):
        F = n + (z * n // L) * (F - L)
    return F


def witness_test(k, p, j, Q, L):
    rank = p - j
    M = k * k - 2 * k - p - j
    if not (1 <= Q <= min(M, k + 1)):
        return None
    if rank and not (1 <= L < Q):
        return None
    if not rank and L != 0:
        return None
    if M <= rank_bound(Q, L, rank):
        return None
    cases = []
    for s in range(j, p + 1):
        h = k + s + 1
        t = s - j
        w = p - s  # upper bound on the actual kernel size
        safe = k - j - w - (k + s + 1) // 2
        hi = min(Q, safe)
        lo = max(s + 1, L + t if t else 1)
        if hi < lo:
            return None
        A = hi - lo + 1
        min_failure_sum = A * ((j + 1) * (lo + hi) + 2) // 2
        max_bad_sum = h + t * (A - 1)
        if min_failure_sum <= max_bad_sum:
            return None
        cases.append((s, lo, hi, min_failure_sum, max_bad_sum))
    return cases


def witness(k, p, j):
    M = k * k - 2 * k - p - j
    for Q in range(min(M, k // 2 + 2), 0, -1):
        for L in range(Q - 1, 0, -1) if j < p else [0]:
            c = witness_test(k, p, j, Q, L)
            if c is not None:
                return Q, L, c
    raise AssertionError((k, p, j))


def main():
    count = 0
    for p, first, old in ((3, 23, 39), (4, 38, 57), (5, 57, 98)):
        n = windows = 0
        for k in range(first, old):
            assert k >= max(2*p, 6*p-2, 9*p-11, p+2)
            assert 2*(k+p+1) < k*k+1
            for j in range(p+1):
                Q, L, c = witness(k, p, j)
                assert c == witness_test(k, p, j, Q, L)
                n += 1
                windows += len(c)
        count += n
        print(f'p={p}: k={first}..{old-1}, {n} parameter cases, {windows} shift windows PASS')
    print(f'Total {count} exact parameter cases PASS')


if __name__ == '__main__':
    main()
