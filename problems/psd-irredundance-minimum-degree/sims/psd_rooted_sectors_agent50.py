#!/usr/bin/env python3
"""Deterministic diagnostics for connected-partition PSD shields and high-connectivity cores.

Only Python's standard library is needed. The analytic proof does not depend on these samples.
"""
import itertools
import random


def closure(adj, blue):
    n = len(adj)
    all_vertices = (1 << n) - 1
    while True:
        todo = all_vertices ^ blue
        white = todo
        add = 0
        while todo:
            frontier = todo & -todo
            component = frontier
            while frontier:
                x = frontier & -frontier
                frontier ^= x
                y = adj[x.bit_length() - 1] & white & ~component
                component |= y
                frontier |= y
            todo &= ~component
            b = blue
            while b:
                x = b & -b
                b ^= x
                neighbors = adj[x.bit_length() - 1] & component
                if neighbors and not (neighbors & (neighbors - 1)):
                    add |= neighbors
        if not add:
            return blue
        blue |= add


def add_edge(adj, i, j):
    adj[i] |= 1 << j
    adj[j] |= 1 << i


def bitset(vertices):
    return sum(1 << x for x in vertices)


def random_shield(rng):
    p = rng.randint(1, 5)
    q = rng.randint(2, 5)
    h = p + q
    groups = [[i] for i in range(h)]
    n = h
    for group in groups:
        for _ in range(rng.randrange(3)):
            group.append(n)
            n += 1
    retained = [v for group in groups[p:] for v in group]
    removed = [v for group in groups[:p] for v in group]
    num_rows = p - 1 + rng.randint(1, 4)
    b = list(range(n, n + num_rows))
    # Add a second white component: each boundary vertex sees both its vertices or neither.
    extra = [n + num_rows, n + num_rows + 1]
    adj = [0] * (n + num_rows + 2)
    for group in groups:
        for i in range(1, len(group)):
            add_edge(adj, group[i], rng.choice(group[:i]))
    for i in range(p + 1, h):
        add_edge(adj, i, rng.randrange(p, i))
    for i in range(p):
        for j in rng.sample(range(p, h), 2):
            add_edge(adj, i, j)
    # Arbitrary inter-sector edges, unlike a block-cut partition.
    for i, j in itertools.combinations(range(n), 2):
        if rng.random() < 0.13:
            add_edge(adj, i, j)
    for i in range(1, p):
        j = rng.randrange(i)
        add_edge(adj, b[i - 1], rng.choice(groups[i]))
        add_edge(adj, b[i - 1], rng.choice(groups[j]))
    for v in b[p - 1:]:
        for j in rng.sample(retained, rng.randint(2, min(len(retained), 5))):
            add_edge(adj, v, j)
        for j in rng.sample(removed, rng.randint(0, min(len(removed), 3))):
            add_edge(adj, v, j)
    add_edge(adj, *extra)
    for i in b:
        if rng.random() < 0.5:
            for j in extra:
                add_edge(adj, i, j)
    for i, j in itertools.combinations(b, 2):
        if rng.random() < 0.35:
            add_edge(adj, i, j)
    return adj, b, p, bitset(removed), groups


def check_shields(rng, trials):
    count = cross = 0
    for _ in range(trials):
        adj, b, p, removed, groups = random_shield(rng)
        B = bitset(b)
        assert closure(adj, B) == B
        for i, j in itertools.combinations(range(len(groups)), 2):
            if any(adj[v] & bitset(groups[j]) for v in groups[i][1:]):
                cross += 1
                break
        for mask in range(1 << len(b)):
            T = bitset(b[i] for i in range(len(b)) if mask >> i & 1)
            A = closure(adj, T)
            for x in range(p):
                assert closure(adj, T | (1 << x)) & ~removed == A, (adj, T, x, removed)
                count += 1
    return count, cross


def check_cores(rng, trials):
    count = sat = 0
    for _ in range(trials):
        # Complete multipartite core with kappa=m-largest_part, arbitrary extra graph.
        parts = [rng.randint(1, 3) for _ in range(rng.randint(2, 4))]
        m = sum(parts)
        c = m - max(parts)
        k = rng.randrange(c)
        n = m + rng.randint(1, 6)
        adj = [0] * n
        labels = [i for i, a in enumerate(parts) for _ in range(a)]
        for i, j in itertools.combinations(range(n), 2):
            if (j < m and labels[i] != labels[j]) or (j >= m and rng.random() < 0.25):
                add_edge(adj, i, j)
        core = (1 << m) - 1
        S = bitset(rng.sample(range(n), k))
        B = closure(adj, S)
        assert (B & core).bit_count() <= k
        seeds = [i for i in range(n) if S >> i & 1]
        if any(closure(adj, S ^ (1 << s)) >> s & 1 for s in seeds):
            continue
        count += 1
        sat += (B & core).bit_count() == k
        assert any(not (B >> x & 1) and all(not (closure(adj, (S ^ (1 << s)) | (1 << x)) >> s & 1) for s in seeds) for x in range(m)), (adj, S, m, c)
    return count, sat


if __name__ == '__main__':
    rng = random.Random(50168920261202)
    checks, cross = check_shields(rng, 300)
    cores, saturated = check_cores(rng, 3000)
    print(f'PASS: {checks} exact arbitrary-sector closure equalities; {cross}/300 instances have nonroot cross-sector edges; {cores} irredundant core cases, {saturated} saturated.')
