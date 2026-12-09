#!/usr/bin/env python3
"""Independent exact regression for the Critic profile-counting theorem.
Run with Python 3, no dependencies. Enumeration is supplemental to the proof.
"""
from collections import Counter, deque
from fractions import Fraction
from itertools import combinations
import random


def distances(adj):
    ds = []
    for i in range(len(adj)):
        d = {i: 0}
        todo = deque([i])
        while todo:
            v = todo.popleft()
            for w in adj[v]:
                if w not in d:
                    d[w] = d[v] + 1
                    todo.append(w)
        if len(d) != len(adj):
            return None
        ds.append(d)
    return ds


def line(ds, x, y):
    a = ds[x][y]
    return frozenset(z for z in range(len(ds))
                     if ds[x][z] + ds[y][z] == a
                     or abs(ds[x][z] - ds[y][z]) == a)


def is_cut(adj, v):
    start = next(x for x in range(len(adj)) if x != v)
    seen = {v, start}
    todo = [start]
    while todo:
        for w in adj[todo.pop()]:
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return len(seen) != len(adj)


def overlap(a, b):
    return bool(a & b) and not a <= b and not b <= a


def check(adj, ds, T):
    T = set(T)
    R = set(range(len(adj))) - T
    s = len(R)
    assert s and all(not (adj[t] & T) for t in T)
    profiles = Counter(frozenset(adj[t]) for t in T)
    M = [t for t in T if profiles[frozenset(adj[t])] >= 2]
    Q = [t for t in T if len(adj[t]) >= 2
         and profiles[frozenset(adj[t])] == 1 and not is_cut(adj, t)]
    q = len(Q)
    assert q >= len(T) - len(M) - 2*s + 1
    dup = [line(ds, x, y) for x, y in combinations(M, 2)]
    assert len(dup) == len(set(dup))
    overlap_pairs = [(x, y) for x, y in combinations(Q, 2)
                     if overlap(adj[x], adj[y])]
    ov = [line(ds, x, y) for x, y in overlap_pairs]
    assert len(ov) == len(set(ov))
    assert not (set(dup) & set(ov))
    if q:
        assert s >= 2
        assert Fraction(len(ov)) >= Fraction(q*q, 2*(s-1))-Fraction(q, 2)
    C = sum((Fraction(4, max(len(adj[x]), len(adj[y])))
             for x, y in combinations(Q, 2)
             if adj[x] < adj[y] or adj[y] < adj[x]), Fraction())
    assert Fraction(len(ov)) >= Fraction(2*q*q, s)-q-C
    owner = list(range(len(adj))) + sorted(R)
    g = [set() for _ in owner]
    for i, j in combinations(range(len(owner)), 2):
        if owner[i] == owner[j] or owner[i] in adj[owner[j]]:
            g[i].add(j); g[j].add(i)
    gd = distances(g)
    rich_vertices = [i for i, b in enumerate(owner) if b in R]
    rp = [line(gd, x, y) for x, y in combinations(rich_vertices, 2)]
    dp = [line(gd, x, y) for x, y in combinations(M, 2)]
    op = [line(gd, x, y) for x, y in overlap_pairs]
    assert len(set(rp + dp + op)) == len(rp) + len(dp) + len(op)
    return len(dup), len(ov)


def main():
    cases = dp = op = 0
    for n in range(2, 7):
        for a in range(1, n//2 + 1):
            edges = [(i, j) for i in range(a) for j in range(a, n)]
            for mask in range(1 << len(edges)):
                adj = [set() for _ in range(n)]
                for bit, (i, j) in enumerate(edges):
                    if mask >> bit & 1:
                        adj[i].add(j); adj[j].add(i)
                ds = distances(adj)
                if ds is None:
                    continue
                for tmask in range((1 << n)-1):
                    T = {v for v in range(n) if tmask >> v & 1}
                    if any(adj[t] & T for t in T):
                        continue
                    d, o = check(adj, ds, T)
                    cases += 1; dp += d; op += o
    rng = random.Random(20261201)
    random_cases = 0
    for _ in range(250):
        s = rng.randint(2, 10)
        ps = [set(range(s))]
        for _ in range(rng.randint(4, 22)):
            if rng.randrange(4) == 0:
                ps.append(set(rng.choice(ps)))
            else:
                ps.append(set(rng.sample(range(s), rng.randint(1, s))))
        adj = [set() for _ in range(s + len(ps))]
        for t, p in enumerate(ps, s):
            for r in p:
                adj[t].add(r); adj[r].add(t)
        d, o = check(adj, distances(adj), range(s, len(adj)))
        random_cases += 1; dp += d; op += o
    print(f"PASS: {cases} exhaustive independent-set cases, {random_cases} random incidence bases; {dp} duplicate-endpoint pairs, {op} incomparable pairs")


if __name__ == '__main__':
    main()
