#!/usr/bin/env python3
"""Independent exact split-stability regression; no residual formula or solver."""
from itertools import combinations, combinations_with_replacement
import random

def split_graph(c, neigh):
    n = c + len(neigh)
    a = [0] * n
    core = (1 << c) - 1
    for v in range(c):
        a[v] = core ^ (1 << v)
    for i, mask in enumerate(neigh, c):
        a[i] = mask
        for v in range(c):
            if mask >> v & 1:
                a[v] |= 1 << i
    return a

def bits(mask):
    while mask:
        l = mask & -mask
        yield l.bit_length() - 1
        mask ^= l

def value(a, alive=None):
    if alive is None:
        alive = (1 << len(a)) - 1
    vs = tuple(bits(alive))
    for k in range(len(vs) + 1):
        for comb in combinations(vs, k):
            D = sum(1 << v for v in comb)
            O = alive ^ D
            if all((a[v] & O).bit_count() != 1 for v in comb) and all(a[v] & D for v in bits(O)):
                return k
    raise AssertionError('all vertices certify')

def tau(c, edges):
    if 0 in edges:
        return c + len(edges) + 1
    for k in range(1, c + 1):
        for comb in combinations(range(c), k):
            D = sum(1 << v for v in comb)
            if all(D & E for E in edges):
                return k
    raise AssertionError('whole clique hits nonempty edges')

def predicted(c, neigh):
    a = split_graph(c, neigh)
    n = len(a)
    if n <= 2:
        return (True, n == 0)
    if c < 3:
        full = (1 << c) - 1
        if full in neigh:
            j = neigh.index(full)
            return predicted(c + 1, neigh[:j] + neigh[j+1:])
        return False, False
    universal = sum(x.bit_count() == n - 1 for x in a)
    k = tau(c, neigh)
    if k == 1:
        return universal >= 3, n >= 4 and universal >= 2
    leaves = [i for i, E in enumerate(neigh) if E.bit_count() == 1]
    L = sum(1 << (c+i) for i in leaves)
    S = 0
    for i in leaves:
        S |= neigh[i]
    R = ((1 << n) - 1) ^ L ^ S
    core_ok = all((a[s] & L).bit_count() == 1 and (a[s] & R).bit_count() >= 2 for s in bits(S))
    E_stable = core_ok
    if E_stable:
        for j, H in enumerate(neigh):
            if H.bit_count() == 1:
                E_stable &= tau(c, neigh[:j] + neigh[j+1:]) == k - 1
            else:
                for u in bits(H):
                    E_stable &= tau(c, neigh[:j] + [H ^ (1 << u)] + neigh[j+1:]) == k
    V_stable = not leaves
    if V_stable:
        V_stable &= all(tau(c, neigh[:j] + neigh[j+1:]) == k for j in range(len(neigh)))
        V_stable &= all(any(all((sum(1 << x for x in D) & H) for H in neigh) for D in combinations([x for x in range(c) if x != v], k)) for v in range(c))
    return bool(E_stable), bool(V_stable)

def actual(c, neigh):
    a = split_graph(c, neigh)
    n = len(a)
    k = value(a)
    es = True
    vs = True
    for u in range(n):
        if vs and value(a, ((1 << n) - 1) ^ (1 << u)) != k:
            vs = False
        if es:
            for v in bits(a[u] & ~((1 << (u+1)) - 1)):
                a[u] ^= 1 << v
                a[v] ^= 1 << u
                x = value(a)
                a[u] ^= 1 << v
                a[v] ^= 1 << u
                if x != k:
                    es = False
                    break
    return es, vs

def main():
    total = es = vs = both = 0
    by = {}
    def test(c, N):
        nonlocal total, es, vs, both
        N = list(N)
        p = predicted(c, N)
        t = actual(c, N)
        assert p == t, (c, N, p, t)
        total += 1
        es += t[0]
        vs += t[1]
        both += all(t)
        by[c] = by.get(c, 0) + 1
    for c, mx in [(2, 6), (3, 5), (4, 4), (5, 3)]:
        for r in range(mx + 1):
            for N in combinations_with_replacement(range(1, 1 << c), r):
                test(c, N)
    rng = random.Random(3120261202)
    for _ in range(500):
        c = rng.randrange(3, 8)
        r = rng.randrange(0, 13-c)
        test(c, [rng.randrange(1, 1 << c) for j in range(r)])
    print('PASS', total, 'split instances;', es, 'E-stable;', vs, 'V-stable;', both, 'both;', by)

if __name__ == '__main__':
    main()
