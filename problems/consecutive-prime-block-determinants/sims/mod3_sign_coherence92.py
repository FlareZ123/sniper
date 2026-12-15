#!/usr/bin/env python3
"""Finite exact regression for mod-3 signs after wheel-forest contraction.

This checks the graph construction on small prime windows. It is finite
validation only, not a proof of the universal prime-block conjecture.
"""
from math import gcd


def primes_upto(n):
    sieve = bytearray(b"\x01") * (n + 1)
    sieve[:2] = b"\x00\x00"
    for p in range(2, int(n**0.5) + 1):
        if sieve[p]:
            sieve[p*p:n+1:p] = b"\x00" * (((n-p*p)//p)+1)
    return [p for p in range(5, n + 1) if sieve[p]]


def order2(p):
    x, d = 2 % p, 1
    while x != 1:
        x = (2 * x) % p
        d += 1
        if d > p - 1:
            raise AssertionError((p, d))
    return d


def inspect_window(ps, hs):
    n = len(ps)
    width = ps[-1] - ps[0]
    arcs = [[False] * n for _ in range(n)]
    incoming = [[] for _ in range(n)]
    for j in range(n):
        h = hs[j]
        for i in range(n):
            if i != j and (ps[i] - ps[j]) % h == 0:
                arcs[i][j] = True
                incoming[j].append(i)

    forced = {j for j, h in enumerate(hs) if 3 * h > width and h % 3 != 0}
    for j in forced:
        assert len(incoming[j]) <= 1, (ps, hs, j, incoming[j])
        for i in incoming[j]:
            gap = abs(ps[i] - ps[j])
            assert gap // hs[j] in (1, 2)
            assert ps[i] % 3 != ps[j] % 3

    parent = {j: incoming[j][0] for j in forced if incoming[j]}
    color = {}
    cycles = []
    for start in forced:
        trail, pos = [], {}
        x = start
        while x in forced and x in parent and x not in color and x not in pos:
            pos[x] = len(trail)
            trail.append(x)
            x = parent[x]
        if x in pos:
            cyc = trail[pos[x]:]
            assert len(cyc) % 2 == 0, (ps, hs, cyc)
            cycles.append(cyc)
        for y in trail:
            color[y] = 1

    cycle_nodes = {z for cyc in cycles for z in cyc}
    memo = {}

    def ancestry(y, visiting=None):
        if y in memo:
            return memo[y]
        if visiting is None:
            visiting = set()
        if y in visiting or y in cycle_nodes:
            return (None, None)
        visiting.add(y)
        if y not in parent:
            ans = (None, None)
        else:
            q = parent[y]
            if q not in forced:
                ans = (q, 1)
            else:
                r, d = ancestry(q, visiting)
                ans = (r, None if d is None else d + 1)
        visiting.remove(y)
        memo[y] = ans
        return ans

    for y in forced - cycle_nodes:
        ancestry(y)

    core = [u for u in range(n) if u not in forced]
    d_targets = sorted(v for v in core if hs[v] % 3 == 0)
    d_pos = {v: i for i, v in enumerate(d_targets)}
    d_block = [[0] * len(d_targets) for _ in d_targets]
    checked = d_checked = 0
    for u in core:
        row_sign = 1 if ps[u] % 3 == 1 else -1
        for v in core:
            col_sign = 1 if ps[v] % 3 == 1 else -1
            direct = int(u == v or arcs[u][v])
            total = direct
            expected = 0
            if direct:
                gap = ps[u] - ps[v]
                expected += 1 if gap % 3 == 0 else -1
            for y in forced - cycle_nodes:
                root, depth = memo[y]
                if root == u and arcs[y][v]:
                    assert (1 if ps[u] % 3 == 1 else -1) * (1 if depth % 2 == 0 else -1) == (1 if ps[y] % 3 == 1 else -1), (ps, hs, u, y, depth)
                    total += 1 if depth % 2 == 0 else -1
                    gap = ps[y] - ps[v]
                    expected += 1 if gap % 3 == 0 else -1
            transformed = row_sign * total * col_sign
            assert transformed == expected, (ps, hs, u, v, transformed, expected)
            if u in d_pos and v in d_pos:
                d_block[d_pos[u]][d_pos[v]] = total
            if v in d_pos:
                assert transformed >= 0, (ps, hs, u, v, transformed)
                if u == v:
                    assert transformed >= 1, (ps, hs, u, transformed)
                d_checked += 1
            checked += 1
    return len(cycles), checked, d_checked, d_targets, d_block


def determinant_3x3(a):
    return (
        a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
        - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
        + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
    )


def negative_minor_witness():
    ps = [p for p in primes_upto(673) if 193 <= p <= 673]
    hs = []
    for p in ps:
        d = order2(p)
        hs.append(2 * d // gcd(2, d))
    _, _, _, d_targets, d_block = inspect_window(ps, hs)
    orders = dict(zip(ps, hs))
    assert {p: orders[p] for p in (193, 337, 673)} == {193: 96, 337: 42, 673: 48}
    selected = [d_targets.index(ps.index(p)) for p in (193, 337, 673)]
    minor = [[d_block[i][j] for j in selected] for i in selected]
    assert minor == [[1, 0, 1], [0, 1, 1], [1, 1, 1]], minor
    assert determinant_3x3(minor) == -1
    return minor


def main():
    ps = primes_upto(1200)
    hs = []
    for p in ps:
        d = order2(p)
        hs.append(2 * d // gcd(2, d))
    windows = cycle_count = entry_checks = column_checks = 0
    for length in range(3, 25):
        for start in range(0, len(ps) - length + 1):
            c, k, d, _, _ = inspect_window(ps[start:start+length], hs[start:start+length])
            windows += 1
            cycle_count += c
            entry_checks += k
            column_checks += d
    print(
        f"PASS: {windows} exact prime windows, {cycle_count} even forced cycles, "
        f"{entry_checks} general contracted-entry checks, {column_checks} contracted D-column checks"
    )


if __name__ == "__main__":
    main()
