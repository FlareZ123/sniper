#!/usr/bin/env python3
"""Exact scalar/profile and Fermat incidence checks; not a geometry verifier."""
from functools import lru_cache
from itertools import product, permutations, combinations


def weight(v):
    positive = [x for x in v if x]
    if len(positive) == 1:
        return 3 if positive[0] >= 3 else 0
    return max(positive)


def root_profiles():
    V = [v for v in product(range(5), repeat=4) if any(v) and min(v) == 0]

    @lru_cache(None)
    def best(rem):
        if not any(rem):
            return 0
        return max(weight(v) + best(tuple(x-y for x, y in zip(rem, v)))
                   for v in V if all(x >= y for x, y in zip(rem, v)))

    for e in range(5):
        b = best((e,)*4)
        print(f'e={e}: maximal effective bad weight {b}, margin={24+e-2*b}')
        assert b <= 4*e
        if e < 4:
            assert 24+e > 2*b
        else:
            assert b == 14
    W = [v for v in V if sum(v)-weight(v) <= 2]
    perms = list(permutations(range(4)))
    orbits = set()
    count = 0

    def dfs(rem, start, path, loss):
        nonlocal count
        if not any(rem):
            assert loss == 2
            count += 1
            can = min(tuple(sorted(tuple(v[i] for i in p) for v in path))
                      for p in perms)
            orbits.add(can)
            return
        for j in range(start, len(W)):
            v = W[j]
            c = sum(v)-weight(v)
            if loss+c <= 2 and all(x >= y for x, y in zip(rem, v)):
                dfs(tuple(x-y for x, y in zip(rem, v)), j, path+[v], loss+c)

    dfs((4,)*4, 0, [], 0)
    assert count == 27 and len(orbits) == 3
    for profile in sorted(orbits):
        singles = sum(sorted(v) == [0, 0, 0, 3] for v in profile)
        shared1 = sum(sorted(v) == [0, 0, 1, 1] for v in profile)
        shared4 = sum(sorted(v) == [0, 0, 1, 4] for v in profile)
        assert (singles, shared1, shared4) in [(4,2,0), (3,1,1), (2,0,2)]
        assert singles+shared1+shared4 == len(profile)
        assert (3*singles+shared1+4*shared4)*6 == 84
        # Residual roots pair indices, and each pair contains a singleton triple.
        residual = [tuple(i for i, x in enumerate(v) if x % 3)
                    for v in profile if any(x % 3 for x in v)]
        assert len(residual) == 2 and all(len(g) == 2 for g in residual)
        assert set(residual[0]).isdisjoint(residual[1])
        singleton_indices = {v.index(3) for v in profile if sorted(v) == [0,0,0,3]}
        assert all(singleton_indices.intersection(g) for g in residual)
        print(f'equality orbit {profile}')
    print(f'PASS root profile DP {best.cache_info().currsize} states, {count} labeled equality multisets, {len(orbits)} orbits')


PARTITIONS = (((0,1),(2,3)), ((0,2),(1,3)), ((0,3),(1,2)))
LINES = [(p,a,b) for p in range(3) for a,b in product(range(3),repeat=2)]


def edges(line):
    p,a,b = line
    return [(i,j,3+2*k) for (i,j),k in zip(PARTITIONS[p], (a,b))]


def meet(L, T):
    # Relations x_i = exp(pi*i*r/3) x_j. Each consistent connected
    # component permits a nonzero coordinate. Inconsistent ones are zero.
    G = [[] for _ in range(4)]
    for i,j,r in edges(L)+edges(T):
        G[j].append((i,r % 6))
        G[i].append((j,(-r) % 6))
    seen = {}
    for i in range(4):
        if i in seen:
            continue
        seen[i] = 0
        stack = [i]
        ok = True
        while stack:
            a = stack.pop()
            for b,r in G[a]:
                v = (seen[a]+r) % 6
                if b in seen:
                    ok &= seen[b] == v
                else:
                    seen[b] = v
                    stack.append(b)
        if ok:
            return True
    return False


def incidences():
    counts = []
    for L in LINES:
        c = [sum(T != L and meet(L,T) for T in LINES if T[0] == p)
             for p in range(3)]
        assert c[L[0]] == 4 and sum(c) == 10
        assert all(c[p] == 3 for p in range(3) if p != L[0])
        counts.append(sum(c))
    for p,a,b in product(range(3),repeat=3):
        row = {(p,a,x) for x in range(3)}
        col = {(p,x,b) for x in range(3)}
        assert row & col == {(p,a,b)}
        assert all(meet(L,T) for L,T in combinations(row,2))
        assert all(meet(L,T) for L,T in combinations(col,2))
    # A cross-group pairing has both pairs across groups. Scaling one
    # group cycles the surviving pair ratio; the 3 stars exhaust 9 lines.
    for p in (1,2):
        for fixed_pair in (1,2):
            stars = [{L for L in LINES if L[0] == p and L[fixed_pair] == r}
                     for r in range(3)]
            assert len(set.union(*stars)) == 9
            assert all(len(s) == 3 for s in stars)
    assert 192-84 == 108 and 108//3 == 36 > 33
    print('PASS 27 Fermat line incidence counts, all 3x3 stars, conic degree 33 vs >=36')


if __name__ == '__main__':
    root_profiles()
    incidences()
