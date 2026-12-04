#!/usr/bin/env python3
"""Integer-only girth-six high-hub overlap-budget test.
Reuse Agent40's exhaustive graph generator; enumerate ALL high subsets.
Run from sims/: python girth6_overlap_agent13.py [max_k=12].
"""
from girth6_allhubs import rooted, connected, all_hubs, bits


def profile_data(A):
    k = len(A)
    V = (1 << k) - 1
    B2, B3 = [], []
    for i in range(k):
        b2 = (1 << i) | A[i]
        for j in bits(A[i]):
            b2 |= A[j]
        b3 = b2
        for j in bits(b2):
            b3 |= A[j]
        B2.append(b2)
        B3.append(b3)
    alpha = [0] * (1 << k)
    for M in range(1, 1 << k):
        i = (M & -M).bit_length() - 1
        r = M ^ (1 << i)
        alpha[M] = max(alpha[r], 1 + alpha[r & ~A[i]])
    c = [min(alpha[V], 1 + alpha[V ^ b]) for b in B2]
    E = [V ^ b for b in B3]
    D, m, cap = ([0] * (1 << k) for _ in range(3))
    for M in range(1, 1 << k):
        i = (M & -M).bit_length() - 1
        r = M ^ (1 << i)
        D[M] = D[r] + k - A[i].bit_count()
        m[M] = m[r] + (E[i] & r).bit_count()
        cap[M] = max(cap[r], c[i])
    return B2, B3, E, D, m, cap


def old_survives(H, D, m, cap):
    t = H.bit_count()
    T = H
    while T:
        if D[T] - m[T] > (t - 1) * cap[T]:
            return False
        T = (T - 1) & H
    return True


def overlap_survives(A, H, data):
    B2, B3, E, D, m, cap = data
    k = len(A)
    t = H.bit_count()
    ids = list(bits(H))
    beta = cap[H]
    s = beta * (t - 1) - D[H] + m[H]
    if s < 0:
        return []
    w = {i: (H & (B3[i] ^ B2[i])).bit_count() for i in ids}
    e = {i: (H & E[i]).bit_count() for i in ids}
    Z = max(w[i] + e[i] for i in ids)
    masks = []
    T = H
    while True:
        masks.append(T)
        if not T:
            break
        T = (T - 1) & H
    masks.sort(key=int.bit_count, reverse=True)
    possible = []
    for q in range(min(s, m[H]) + 1):
        lower = 0
        for z in range(Z):
            eligible = sum(1 << i for i in ids if w[i] <= z)
            forced = sum(1 << i for i in ids if w[i] + min(e[i], q) <= z)
            L = min(beta, k - t + z + 2)
            budget = s - q
            capacity = (t - 1) * L
            for d in range(L + 1, beta + 1):
                r = d - (k - t + z)
                cost = (r - 1) * (r - 2) // 2
                count = min(t - 1, budget // cost)
                capacity += count
                budget -= count * cost
                if count < t - 1:
                    break
            best = None
            for T in masks:
                if T & ~eligible or forced & ~T:
                    continue
                if D[T] - m[T] + max(0, q - (m[H] - m[T])) <= capacity:
                    best = T.bit_count()
                    break
            if best is None:
                lower = 2 * q + 1
                break
            lower += eligible.bit_count() - best
        if lower <= 2 * q:
            possible.append((q, lower))
    return possible


def main(limit=12):
    expected_graphs = [1, 1, 3, 4, 11, 19, 48, 104, 281, 746, 2316]
    expected_old = [0] * 8 + [10, 37, 200]
    R, C = {}, {}
    for k in range(1, limit + 1):
        R[k] = rooted(k, R)
        if k == 1:
            continue
        C[k] = connected(k, R)
        count = old = 0
        survivors = []
        for A in all_hubs(k, C):
            count += 1
            data = profile_data(A)
            _, _, _, D, m, cap = data
            for H in range(1, 1 << k):
                if not old_survives(H, D, m, cap):
                    continue
                old += 1
                good = overlap_survives(A, H, data)
                if good:
                    survivors.append((A, H, good))
        print(k, 'hub graphs', count, 'old profiles', old,
              'refined survivors', len(survivors), flush=True)
        if k <= 12:
            assert count == expected_graphs[k-2]
            assert old == expected_old[k-2]
            assert not survivors
        else:
            for row in survivors[:5]:
                print(' ', row, flush=True)


if __name__ == '__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 12)
