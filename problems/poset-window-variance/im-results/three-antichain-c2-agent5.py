#!/usr/bin/env python3
"""Exact C2 regression for pointed posets whose incomparable set is an antichain of size 3.

Uses integer linear-extension DP and the exact rank/slot-pair decompositions.
The generator permits arbitrary internal orders on D and U.
"""
from functools import lru_cache
from itertools import combinations, product
import math
import random


def transitive_closure(pred):
    pred = pred[:]
    changed = True
    while changed:
        changed = False
        for v in range(len(pred)):
            p = pred[v]
            bits = p
            while bits:
                bit = bits & -bits
                u = bit.bit_length() - 1
                p |= pred[u]
                bits ^= bit
            if p != pred[v]:
                pred[v] = p
                changed = True
    return pred


def count_extensions(pred):
    n = len(pred)
    full = (1 << n) - 1

    @lru_cache(None)
    def dp(mask):
        if mask == full:
            return 1
        total = 0
        for v in range(n):
            bit = 1 << v
            if not (mask & bit) and (pred[v] & ~mask) == 0:
                total += dp(mask | bit)
        return total

    return dp(0)


def count_induced(vertices, pred):
    vertices = tuple(vertices)
    local = {v: i for i, v in enumerate(vertices)}
    pp = []
    for v in vertices:
        mask = 0
        for u in vertices:
            if pred[v] >> u & 1:
                mask |= 1 << local[u]
        pp.append(mask)
    return count_extensions(pp)


def build_poset(d, u, m, rng):
    # D=[0,d), x=d, I=[d+1,d+1+m), U follows.
    n = d + 1 + m + u
    x = d
    I = list(range(d + 1, d + 1 + m))
    U = list(range(d + 1 + m, n))
    pred = [0] * n

    # Random internal DAGs respecting the displayed topological order.
    for block in (list(range(d)), U):
        for ii, v in enumerate(block):
            for w in block[ii + 1:]:
                if rng.random() < 0.35:
                    pred[w] |= 1 << v

    # D < x < U, hence all D < U.
    for v in range(d):
        pred[x] |= 1 << v
    for v in U:
        pred[v] |= 1 << x
        for w in range(d):
            pred[v] |= 1 << w

    # Arbitrary D-I and I-U incidence; closure handles inherited constraints.
    for i in I:
        for v in range(d):
            if rng.random() < 0.45:
                pred[i] |= 1 << v
        for v in U:
            if rng.random() < 0.45:
                pred[v] |= 1 << i

    pred = transitive_closure(pred)

    # Ensure I remains an antichain and x remains incomparable with I.
    for i in I:
        assert not (pred[i] >> x & 1)
        assert not (pred[x] >> i & 1)
        for j in I:
            if i != j:
                assert not (pred[i] >> j & 1)
    return n, I, U, pred


def check(d, u, m, pred, I, U):
    D = list(range(d))

    # N_k is the exact number of extensions with k incomparable elements before x.
    N = [0] * (m + 1)
    for k in range(m + 1):
        for Jt in combinations(I, k):
            J = set(Jt)
            K = [v for v in I if v not in J]
            N[k] += count_induced(D + list(J), pred) * count_induced(U + K, pred)

    # W is the exact sum of legal-slot pairs over extensions of P-x.
    W = 0
    for q in range(1, m + 1):
        for Tt in combinations(I, q):
            T = set(Tt)
            rest = [v for v in I if v not in T]
            for j in range(len(rest) + 1):
                for Jt in combinations(rest, j):
                    J = set(Jt)
                    K = [v for v in rest if v not in J]
                    W += (
                        math.factorial(q)
                        * count_induced(D + list(J), pred)
                        * count_induced(U + K, pred)
                    )

    # Cross-check the rank decomposition against a separate full-poset DP.
    n = d + u + m + 1
    assert sum(N) == count_induced(list(range(n)), pred)

    # Clear all denominators in C2 by multiplying by e(D)^2 e(U)^2.
    E = sum(N)
    S = n + 1
    mean_numerator = sum((d + 1 + k) * N[k] for k in range(m + 1))
    A = []
    for threshold in range(n + 2):
        tail_mass = sum(
            N[k] for k in range(m + 1) if d + 1 + k > threshold
        )
        tail_rank = sum(
            (d + 1 + k) * N[k]
            for k in range(m + 1)
            if d + 1 + k > threshold
        )
        A.append(E * tail_rank - mean_numerator * tail_mass)

    for k in range(m + 1):
        j = d + 1 + k
        lhs = (S - j) * A[j] + j * A[j - 1]
        rhs = W * N[k] * j * (S - j)
        if lhs > rhs:
            return False, (j, lhs, rhs), N, W
    return True, None, N, W




def internal_types(size):
    if size == 1:
        return [[0]]
    if size == 2:
        return [[0, 0], [0, 1 << 0], [1 << 1, 0]]
    raise ValueError("this exhaustive generator is intended for sizes 1 and 2")


def ideals_of(pred):
    n = len(pred)
    return [
        mask for mask in range(1 << n)
        if all(not (mask >> v & 1) or (pred[v] & ~mask) == 0 for v in range(n))
    ]


def filters_of(pred):
    n = len(pred)
    succ = [0] * n
    for v in range(n):
        for w in range(n):
            if pred[w] >> v & 1:
                succ[v] |= 1 << w
    return [
        mask for mask in range(1 << n)
        if all(not (mask >> v & 1) or (succ[v] & ~mask) == 0 for v in range(n))
    ]


def exhaustive_small():
    checked = 0
    for d in (1, 2):
        for u in (1, 2):
            for dp in internal_types(d):
                for up in internal_types(u):
                    d_ideals = ideals_of(dp)
                    u_filters = filters_of(up)
                    for d_assign in product(d_ideals, repeat=3):
                        for u_assign in product(u_filters, repeat=3):
                            n = d + 1 + 3 + u
                            x = d
                            I = list(range(d + 1, d + 4))
                            U = list(range(d + 4, n))
                            pred = [0] * n
                            for v in range(d):
                                pred[x] |= 1 << v
                            for v in U:
                                pred[v] |= 1 << x
                                for w in range(d):
                                    pred[v] |= 1 << w
                            for v in range(d):
                                pred[v] |= dp[v]
                            for q, i in enumerate(I):
                                for v in range(d):
                                    if d_assign[q] >> v & 1:
                                        pred[i] |= 1 << v
                                for v in range(u):
                                    if u_assign[q] >> v & 1:
                                        pred[U[v]] |= 1 << i
                            for v in range(u):
                                pred[U[v]] |= sum(
                                    1 << U[w] for w in range(u)
                                    if up[v] >> w & 1
                                )
                            pred = transitive_closure(pred)
                            for i in I:
                                assert not (pred[i] >> x & 1)
                                assert not (pred[x] >> i & 1)
                                for j in I:
                                    if i != j:
                                        assert not (pred[i] >> j & 1)
                            ok, failure, N, W = check(d, u, 3, pred, I, U)
                            checked += 1
                            if not ok:
                                print("EXHAUSTIVE FAIL", d, u, dp, up,
                                      d_assign, u_assign, "N", N, "W", W,
                                      "failure", failure)
                                return checked, False
    return checked, True


def main():
    rng = random.Random(20261130)
    exhaustive_count, exhaustive_ok = exhaustive_small()
    if not exhaustive_ok:
        return 1
    checked = 0
    for z in range(5000):
        d = rng.randint(1, 5)
        u = rng.randint(1, 5)
        _, I, U, pred = build_poset(d, u, 3, rng)
        ok, failure, N, W = check(d, u, 3, pred, I, U)
        checked += 1
        if not ok:
            print("FAIL", z, "d,u", d, u, "pred", pred,
                  "N", N, "W", W, "failure", failure)
            return 1
    print(
        f"PASS: {exhaustive_count} exhaustive small labeled cases and {checked} seeded exact random posets; "
        "|I|=3 antichain; arbitrary generated D/U orders"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
