#!/usr/bin/env python3
"""Deterministic deletion-certificate replay; no statistical asymptotic inference."""
from itertools import combinations
from random import Random


def keys(a, rows, cols, row):
    if row:
        return sorted(rows, key=lambda i: tuple(a[i][j] for j in cols))
    return sorted(cols, key=lambda j: tuple(a[i][j] for i in rows))


def trace(a, rows=None, cols=None, through=None):
    n = len(a)
    rows = list(range(n)) if rows is None else list(rows)
    cols = list(range(n)) if cols is None else list(cols)
    out = [(rows, cols)]
    stop = None
    t = 0
    while through is None or t < through:
        t += 1
        if t % 2:
            rows = keys(a, rows, cols, True)
        else:
            cols = keys(a, rows, cols, False)
        out.append((rows, cols))
        if stop is None and (keys(a, rows, cols, t % 2 == 0) ==
                             (rows if t % 2 == 0 else cols)):
            stop = t
            if through is None:
                break
        assert t <= 2 * n + 4
    assert stop is not None
    return out, stop


def distinct_nonzero(a, rows, cols, row):
    v = [tuple(a[i][j] for j in cols) for i in rows] if row else [
        tuple(a[i][j] for i in rows) for j in cols]
    return all(any(x) for x in v) and len(set(v)) == len(v)


def first_diff(a, i, j, cols):
    return next((h for h, c in enumerate(cols) if a[i][c] != a[j][c]), None)


def certificates(a, tr, k):
    """Return fallback and fast forbidden columns, with robust prefix witnesses."""
    n = len(a)
    P = list(range(k))
    J = list(range(k, n))
    pat = [tuple(a[i][j] for j in P) for i in range(n)]
    S = [i for i in range(n) if not any(pat[i])]
    if not S or len(S) == n or not distinct_nonzero(a, S, J, False):
        return None
    for i, j in combinations(P, 2):
        if sum(not any(a[x][:i+1]) and a[x][j] for x in range(n)) < 2:
            return None
    other = [(i, j) for i, j in combinations(range(n), 2)
             if i not in S and j not in S and pat[i] == pat[j]]
    # First L J-columns distinguish every outside-S same-group pair in each
    # column order used for a row sort. Pick the minimal such L for this replay.
    orders = [tr[t][1][k:] for t in range(0, len(tr)-1, 2)]
    assert all(tr[t][1][:k] == P for t in range(0, len(tr), 2))
    L = 1
    for order in orders:
        for i, j in other:
            h = first_diff(a, i, j, order)
            if h is None:
                return None
            L = max(L, h+1)
    fallback = set(P)
    for order in orders:
        fallback.update(order[:L])
        for i, j in combinations(S, 2):
            h = first_diff(a, i, j, order)
            if h is not None:
                fallback.add(order[h])
    fast = None
    # Choose any old prefix and I of its sorted zero group satisfying the
    # deterministic two-prefix hypotheses; probabilities are not tested here.
    for d in range(1, len(J)):
        H = J[:d]
        if len({tuple(a[i][j] for j in H) for i in S}) != len(S):
            continue
        ordered = keys(a, S, H, True)
        for r in range(1, len(S)):
            I = ordered[:r]
            V = ordered[r:]
            W = [j for j in J[d:] if not any(a[i][j] for i in I)]
            if not W or not distinct_nonzero(a, V, W, True):
                continue
            if any(sum(not any(a[I[z]][c] for z in range(x+1)) and a[I[y]][c]
                       for c in J[d:]) < 2 for x, y in combinations(range(r), 2)):
                continue
            for s in range(1, r+1):
                K = [c for c in J if not any(a[i][c] for i in I[:s])]
                if any(first_diff(a, i, j, K) is None for i, j in other):
                    continue
                C = set(P) | set(J[:max(L, d)]) | set(K)
                if fast is None or len(C) < len(fast):
                    fast = C
        # First distinguishing old prefix suffices for useful tests.
        break
    return S, fallback, fast


def verify(a, tr, T, S, forbidden, rng, all_pairs):
    n = len(a)
    rows = [i for i in range(n) if i not in S]
    cols = [j for j in range(n) if j not in forbidden]
    if not rows or not cols:
        return 0, 0
    pairs = [(i, j) for i in rows for j in cols] if all_pairs else [
        (rng.choice(rows), rng.choice(cols)) for _ in range(6)]
    changed = None
    if T > 1:
        orientation = 0 if T % 2 else 1
        old, new = tr[T-1][orientation], tr[T][orientation]
        pos = {v: i for i, v in enumerate(new)}
        changed = next((x, y) for x, y in combinations(old, 2) if pos[x] > pos[y])
    equal = 0
    for i, j in pairs:
        small, Ts = trace(a, [x for x in range(n) if x != i],
                          [y for y in range(n) if y != j], T)
        assert all((rr, cc) == ([x for x in R if x != i], [y for y in C if y != j])
                   for (rr, cc), (R, C) in zip(small, tr))
        if changed is None or (i if T % 2 else j) not in changed:
            assert Ts == T
        assert Ts <= T
        equal += Ts == T
    return len(pairs), equal


def main():
    rng = Random(27041204)
    counts = [0] * 6
    sums = []
    for n in range(1, 5):
        total = 0
        for mask in range(1 << (n*n)):
            a = [[(mask >> (i*n+j)) & 1 for j in range(n)] for i in range(n)]
            tr, T = trace(a)
            total += T
            for k in range(1, n):
                c = certificates(a, tr, k)
                if c is None:
                    continue
                S, fallback, fast = c
                counts[0] += 1
                checked, equal = verify(a, tr, T, S, fallback, rng, True)
                counts[1] += checked
                counts[2] += equal
                if fast is not None:
                    counts[3] += 1
                    checked, equal = verify(a, tr, T, S, fast, rng, True)
                    counts[4] += checked
                    counts[5] += equal
        sums.append(total)
    assert sums == [2, 21, 840, 125387]
    print('exhaustive n=1..4 stopping sums:', sums)
    print('exhaustive [fallback certs, deletes, equal, fast certs, deletes, equal]:', counts)
    counts = [0] * 6
    for n in (16, 24, 32, 48, 64, 96, 128):
        for trial in range(90):
            # Include biased binary entries (one-third and two-thirds ones).
            q = (0.5, 1/3, 2/3)[trial % 3]
            a = [[int(rng.random() < q) for _ in range(n)] for _ in range(n)]
            tr, T = trace(a)
            for k in range(1, min(5, n)):
                c = certificates(a, tr, k)
                if c is None:
                    continue
                S, fallback, fast = c
                counts[0] += 1
                checked, equal = verify(a, tr, T, S, fallback, rng, False)
                counts[1] += checked
                counts[2] += equal
                if fast is not None:
                    counts[3] += 1
                    checked, equal = verify(a, tr, T, S, fast, rng, False)
                    counts[4] += checked
                    counts[5] += equal
    print('seeded [fallback certs, deletes, equal, fast certs, deletes, equal]:', counts)
    print('PASS')


if __name__ == '__main__':
    main()
