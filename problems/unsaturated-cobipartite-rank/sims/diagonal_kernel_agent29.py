#!/usr/bin/env python3
"""Exact finite checks of the diagonal-kernel theorem and F2 rank-spread examples."""
from collections import deque
from itertools import product
from random import Random


def rank2(rows):
    basis = {}
    for x in rows:
        while x:
            k = x.bit_length() - 1
            if k in basis:
                x ^= basis[k]
            else:
                basis[k] = x
                break
    return len(basis)


def principal(B, I):
    return [sum(((B[i] >> j) & 1) << k for k, j in enumerate(I)) for i in I]


def transpose2(B):
    return [sum(((B[i] >> j) & 1) << i for i in range(len(B)))
            for j in range(len(B))]


def optimum2(B):
    n = len(B)
    best = (rank2(B), 0)
    opts = [0]
    for s in range(1, 1 << n):
        val = (rank2([x ^ (((s >> i) & 1) << i) for i, x in enumerate(B)]),
               s.bit_count())
        if val < best:
            best, opts = val, [s]
        elif val == best:
            opts.append(s)
    return best, opts


def matroid_union(n, independent):
    """Shortest augmenting paths for two matroids on the same ground set."""
    sets = [set(), set()]
    while True:
        free = set(range(n)) - sets[0] - sets[1]
        q = deque(sorted(free))
        pred = {i: None for i in free}
        terminal = None
        while q and terminal is None:
            x = q.popleft()
            for j in range(2):
                T = sets[j]
                if x in T:
                    continue
                if independent(j, T | {x}):
                    terminal = (x, j)
                    break
                for y in sorted(T):
                    if y not in pred and independent(j, (T - {y}) | {x}):
                        pred[y] = (x, j)
                        q.append(y)
        if terminal is None:
            return sorted(sets[0] | sets[1])
        x, j = terminal
        sets[j].add(x)
        while pred[x] is not None:
            y, j = pred[x]
            sets[j].remove(x)
            sets[j].add(y)
            x = y
        assert not sets[0] & sets[1]
        assert all(independent(j, sets[j]) for j in range(2))


def core2(B):
    V = [B, transpose2(B)]
    return matroid_union(len(B), lambda j, S: rank2([V[j][i] for i in S]) == len(S))


def brute_union_size(B):
    V = [B, transpose2(B)]
    n = len(B)
    inds = [[s for s in range(1 << n)
             if rank2([v[i] for i in range(n) if (s >> i) & 1]) == s.bit_count()]
            for v in V]
    return max((a | b).bit_count() for a in inds[0] for b in inds[1] if not a & b)


def check2(B):
    I = core2(B)
    assert len(I) == brute_union_size(B)
    assert rank2(principal(B, I)) == rank2(B)
    assert len(I) <= 2 * rank2(B)
    opt, opts = optimum2(B)
    subopt, subopts = optimum2(principal(B, I))
    assert opt == subopt
    mask = sum(1 << i for i in I)
    assert all(not (s & ~mask) for s in opts)
    assert {sum(((s >> j) & 1) << i for j, i in enumerate(I)) for s in subopts} == set(opts)
    return len(I) < len(B)


def rsym(n, rng):
    B = [0] * n
    for i in range(n):
        for j in range(i, n):
            if rng.randrange(2):
                B[i] |= 1 << j
                B[j] |= 1 << i
    return B


def rankq(A, q):
    A = [list(a) for a in A]
    if not A:
        return 0
    m, n = len(A), len(A[0])
    r = 0
    for j in range(n):
        p = next((i for i in range(r, m) if A[i][j] % q), None)
        if p is None:
            continue
        A[p], A[r] = A[r], A[p]
        k = pow(A[r][j] % q, -1, q)
        A[r] = [(x * k) % q for x in A[r]]
        for i in range(r + 1, m):
            if A[i][j] % q:
                c = A[i][j]
                A[i] = [(x - c * y) % q for x, y in zip(A[i], A[r])]
        r += 1
        if r == m:
            break
    return r


def optq(B, q, allowed):
    n = len(B)
    best = (n + 1, n + 1)
    opts = []
    for ds in product(*allowed):
        M = [list(r) for r in B]
        for i, d in enumerate(ds):
            M[i][i] = (M[i][i] + d) % q
        val = (rankq(M, q), sum(d != 0 for d in ds))
        if val < best:
            best, opts = val, [ds]
        elif val == best:
            opts.append(ds)
    return best, opts


def checkq(B, q, allowed):
    V = [B, list(zip(*B))]
    I = matroid_union(len(B), lambda j, S: rankq([V[j][i] for i in S], q) == len(S))
    sub = [[B[i][j] for j in I] for i in I]
    opt, opts = optq(B, q, allowed)
    subopt, subopts = optq(sub, q, [allowed[i] for i in I])
    assert opt == subopt
    assert rankq(sub, q) == rankq(B, q)
    assert len(I) <= 2 * rankq(B, q)
    assert all(all(x == 0 for i, x in enumerate(ds) if i not in I) for ds in opts)
    assert {tuple(ds[i] for i in I) for ds in opts} == set(subopts)
    return len(I) < len(B)


def cobipartite(rows, extra_left=0, extra_right=0, toggle_left=False, toggle_right=False):
    m0, n0 = len(rows), len(rows[0])
    m, n = m0 + extra_left, n0 + extra_right
    B = [0 if toggle_left else (1 << m) - 1] * m
    B += [0 if toggle_right else ((1 << n) - 1) << m] * n
    for i, row in enumerate(rows):
        for j, x in enumerate(row):
            if x == "1":
                B[i] |= 1 << (m + j)
                B[m + j] |= 1 << i
    return B


def mr2(B):
    return optimum2(B)[0][0]


def check_spreads():
    cases1 = [
        (["111", "100"], 3, 2, 0),
        (["1"], 1, 1, 1),
        (["01", "10"], 2, 3, 2),
    ]
    cases2 = [
        (["01100", "11101", "00111", "10011", "11001"], 8, 6, 0),
        (["001", "010", "100"], 4, 3, 1),
        (["01", "10"], 2, 2, 2),
        (["11", "10"], 2, 3, 3),
        (["101", "110"], 2, 4, 4),
    ]
    for e, cases in ((1, cases1), (2, cases2)):
        for rows, h, hp, inc in cases:
            assert all("1" in row for row in rows)
            assert all("1" in col for col in zip(*rows))
            assert mr2(cobipartite(rows)) == h
            assert mr2(cobipartite(rows, toggle_left=True, toggle_right=(e == 2))) == hp
            assert e + hp - h == inc
            assert mr2(cobipartite(rows, extra_left=2, extra_right=2 if e == 2 else 0)) == h + inc
    return len(cases1) + len(cases2)


def check_cobipartite_sharp():
    for t in range(2, 42, 2):
        X = [1 << i for i in range(t)] + [(1 << t) - 1]
        rows = ["".join(str((u & v).bit_count() % 2) for v in X) for u in X]
        Q = cobipartite(rows)
        d = len(Q)
        assert d == 2 * t + 2 and rank2(Q) == d
        assert rank2([sum(int(x) << j for j, x in enumerate(row)) for row in rows]) == t
        for j in range(d):
            assert rank2([x ^ ((1 << j) if i == j else 0) for i, x in enumerate(Q)]) == d - 1
        # The duplicate construction has fixed disjoint row/column representatives Q.
        # Direct full diagonal enumeration is cheap for the first member.
        if t == 2:
            dup = [sum(((Q[i] >> j) & 1) * (3 << (2 * j)) for j in range(d))
                   for i in range(d) for _ in range(2)]
            assert mr2(dup) == d
            for i in range(2 * d):
                assert mr2(principal(dup, [j for j in range(2 * d) if j != i])) < d
    return 20


def main():
    cnt = red = 0
    for n in range(1, 4):
        for B in product(range(1 << n), repeat=n):
            red += check2(B)
            cnt += 1
    rng = Random(30129)
    for n in range(1, 9):
        for _ in range(100):
            red += check2([rng.randrange(1 << n) for i in range(n)])
            cnt += 1
    rng = Random(729)
    for n in range(1, 9):
        for _ in range(100):
            red += check2(rsym(n, rng))
            cnt += 1
    print(f"PASS {cnt} binary matrices, {red} strict reductions")
    rng = Random(30129)
    cnt = red = 0
    for q in (3, 5):
        for n in range(1, 6):
            for _ in range(40):
                B = [[rng.randrange(q) for j in range(n)] for i in range(n)]
                A = [tuple([0] + [v for v in range(1, q) if rng.random() < .5])
                     for i in range(n)]
                red += checkq(B, q, A)
                cnt += 1
    print(f"PASS {cnt} restricted-change F3/F5 matrices, {red} strict reductions")
    for d in range(1, 5):
        B = [3 << (2 * j) for j in range(d) for _ in range(2)]
        assert rank2(B) == mr2(B) == d
        assert len(core2(B)) == 2 * d
        for i in range(2 * d):
            assert mr2(principal(B, [j for j in range(2 * d) if j != i])) == d - 1
    print("PASS 4 sharp kernel families")
    print(f"PASS {check_spreads()} sharp binary spread examples")
    print(f"PASS {check_cobipartite_sharp()} sharp cobipartite kernel families")


if __name__ == "__main__":
    main()
