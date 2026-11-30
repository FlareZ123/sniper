from math import comb


def costs(n):
    """Table of exact minimum cuts for connected ground graphs."""
    cap = n - 2
    Q = [[0]]
    for m in range(1, n):
        row = []
        prev = Q[-1]
        for e in range(min(cap, comb(m, 2)) + 1):
            a = prev[e] if e < len(prev) else -1
            f = e - (m - 1)
            b = m * (m - 1) + 4 * f + prev[f] if 0 <= f < len(prev) else -1
            row.append(max(a, b))
        Q.append(row)
    return [
        [
            (e, 2 * (n - 1) * e - (m * (m - 1) + 4 * (e - m + 1)
                                    + Q[m - 1][e - m + 1]))
            for e in range(m - 1, min(cap, comb(m, 2)) + 1)
        ] if m >= 2 else [(0, 0)]
        for m in range(n)
    ]


def packing(n, r, table):
    """Maximum egg-free cardinality, and one support-size/edge-count packing."""
    opts = [(1, 0)]
    for m in range(2, n):
        v = max((e for e, b in table[m] if b < r), default=-1)
        if v >= 0:
            opts.append((m, v))
    F = [0] * (n + 1)
    parent = [1] * (n + 1)
    for i in range(1, n + 1):
        F[i], parent[i] = max((F[i - m] + e, m) for m, e in opts if m <= i)
    parts = []
    i = n
    while i:
        m = parent[i]
        parts.append((m, F[i] - F[i - m]))
        i -= m
    return F[n], parts


def solve(n):
    assert n >= 3
    N = comb(n, 2)
    d = 2 * (n - 2)
    table = costs(n)
    lo, hi = d, N + 1
    while lo + 1 < hi:
        r = (lo + hi) // 2
        if packing(n, r, table)[0] + r <= N:
            lo = r
        else:
            hi = r
    p = packing(n, lo, table)
    q = packing(n, lo + 1, table) if lo < N else None
    assert p[0] + lo <= N
    assert q is None or q[0] + lo + 1 > N
    return lo, p, q


def brute(n):
    """Independent exhaustive small-n enumeration using actual cut supersets."""
    from itertools import combinations
    edges = list(combinations(range(n), 2))
    N = len(edges)
    full = (1 << N) - 1
    adj = [
        sum(1 << j for j, f in enumerate(edges) if i != j and set(e) & set(f))
        for i, e in enumerate(edges)
    ]
    d = 2 * (n - 2)
    cut = [0] * (full + 1)
    for S in range(1, full + 1):
        low = S & -S
        i = low.bit_length() - 1
        T = S ^ low
        cut[S] = cut[T] + d - 2 * (adj[i] & T).bit_count()
    inf = N * d + 1
    mc = [cut[S] if S.bit_count() <= N // 2 else inf for S in range(full + 1)]
    for i in range(N):
        b = 1 << i
        for S in range(full + 1):
            if not S & b:
                mc[S] = min(mc[S], mc[S | b])
    max_f = [0] * (N + 1)
    for F in range(1, full + 1):
        rest = F
        largest = 0
        while rest:
            todo = rest & -rest
            C = 0
            while todo:
                b = todo & -todo
                todo ^= b
                if C & b:
                    continue
                C |= b
                todo |= adj[b.bit_length() - 1] & rest & ~C
            rest ^= C
            largest = max(largest, mc[C])
        if largest < N:
            max_f[largest + 1] = max(max_f[largest + 1], F.bit_count())
    for r in range(1, N + 1):
        max_f[r] = max(max_f[r], max_f[r - 1])
    return max(r for r in range(d, N + 1) if r + max_f[r] <= N), max_f


if __name__ == "__main__":
    for n in range(3, 61):
        r, (p, parts), q = solve(n)
        print(n, r, comb(n, 2) - r, p, parts)
    for n in range(3, 7):
        exact, profile = brute(n)
        tab = costs(n)
        for r in range(2 * (n - 2), comb(n, 2) + 1):
            assert profile[r] == packing(n, r, tab)[0], (n, r)
        assert exact == solve(n)[0]
        print("Independent exhaustive check:", n, exact)
