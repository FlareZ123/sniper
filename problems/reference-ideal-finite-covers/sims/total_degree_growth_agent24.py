#!/usr/bin/env python3
"""Finite diagnostics for the independent-pair / total-degree growth theorem.
No external packages. The theorem is proved analytically, not by this search.
"""
from itertools import combinations
from random import Random


def closure(n, mask):
    up = [0] * n
    j = 0
    for a in range(n):
        for b in range(a + 1, n):
            if mask >> j & 1:
                up[a] |= 1 << b
            j += 1
    for a in range(n - 1, -1, -1):
        for b in range(a + 1, n):
            if up[a] >> b & 1:
                up[a] |= up[b]
    return tuple(up)


def check(up):
    n = len(up)
    down = [sum(1 << a for a in range(n) if up[a] >> b & 1)
            for b in range(n)]
    comparable = [up[i] | down[i] for i in range(n)]
    pairs = [(a, b) for a in range(n) for b in range(a + 1, n)
             if up[a] >> b & 1]
    m = 0

    def matching(start, forbidden, size):
        nonlocal m
        m = max(m, size)
        for j in range(start, len(pairs)):
            a, b = pairs[j]
            if forbidden & ((1 << a) | (1 << b)):
                continue
            matching(j + 1, forbidden | (1 << a) | (1 << b)
                     | comparable[a] | comparable[b], size + 1)
    matching(0, 0, 0)

    ideals, ants = [], []
    for mask in range(1 << n):
        sel = [a for a in range(n) if mask >> a & 1]
        if all(down[a] & ~mask == 0 for a in sel):
            ideals.append(mask)
        if all(comparable[a] & mask == 0 for a in sel):
            ants.append(tuple(sel))
    w = max(map(len, ants))
    assert len(ideals) == len(ants)
    S = set(ideals)
    D = max(sum((mask ^ (1 << a)) in S for a in range(n))
            for mask in ideals)
    assert w <= D <= 2 * w and 2 * m <= D
    if D == w:
        assert len(ideals) == 1 << w and n == w

    # Minimum chain decomposition (brute force, small n only).
    chains = []
    def partition(i):
        if i == n:
            return True
        for ch in chains:
            if up[ch[-1]] >> i & 1:
                ch.append(i)
                if partition(i + 1):
                    return True
                ch.pop()
        if len(chains) < w:
            chains.append([i])
            if partition(i + 1):
                return True
            chains.pop()
        return False
    assert partition(0) and len(chains) == w
    positions = {a: (i, j) for i, ch in enumerate(chains)
                 for j, a in enumerate(ch)}
    seen_codes = set()
    rootmax = 0
    for A in ants:
        coord = {positions[a][0]: positions[a][1] for a in A}
        status = tuple(0 if i not in coord else
                       (1 if coord[i] == len(chains[i])-1 else 2)
                       for i in range(w))
        active = [i for i in range(w) if status[i] == 2]
        x = {i: chains[i][coord[i]] for i in active}
        y = {i: chains[i][coord[i] + 1] for i in active}
        E = {i: {j for j in active if j != i and up[x[j]] >> y[i] & 1}
             for i in active}
        # Compute reachable sets; choose one root from each sink SCC.
        reach = {}
        for i in active:
            seen, queue = {i}, [i]
            for a in queue:
                for b in E[a] - seen:
                    seen.add(b)
                    queue.append(b)
            reach[i] = seen
        roots = [i for i in active if i == min(reach[i]) and
                 all(i in reach[j] for j in reach[i])]
        assert len(roots) <= m
        rootmax = max(rootmax, len(roots))
        # Reverse multi-source BFS builds a directed forest to roots.
        parent = {i: i for i in roots}
        queue = list(roots)
        for j in queue:
            for i in active:
                if j in E[i] and i not in parent:
                    parent[i] = j
                    queue.append(i)
        assert set(parent) == set(active)
        code = (status, tuple(sorted(parent.items())),
                tuple((i, coord[i]) for i in roots))
        assert code not in seen_codes
        seen_codes.add(code)
        # Decode the entire tuple only from the forest and root positions.
        dec = {i: coord[i] for i in roots}
        for i in queue:
            if i in dec:
                continue
            j = parent[i]
            a = chains[j][dec[j]]
            first = next(t for t, b in enumerate(chains[i]) if up[a] >> b & 1)
            dec[i] = first - 1
        assert all(dec[i] == coord[i] for i in active)
    return len(ants), rootmax


def main():
    count = antcount = maxroots = 0
    for n in range(7):
        posets = {closure(n, mask) for mask in range(1 << (n*(n-1)//2))}
        for p in posets:
            a, r = check(p)
            count += 1
            antcount += a
            maxroots = max(maxroots, r)
    rng = Random(20261202)
    for _ in range(1000):
        n = rng.randrange(7, 11)
        p = closure(n, rng.getrandbits(n*(n-1)//2))
        a, r = check(p)
        count += 1
        antcount += a
        maxroots = max(maxroots, r)
    print(dict(posets=count, antichains=antcount, maxroots=maxroots, status='PASS'))


if __name__ == '__main__':
    main()
