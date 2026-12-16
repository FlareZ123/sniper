"""Finite diagnostics for the common-rotation and reflection reductions."""
from itertools import combinations, permutations, product
from collections import Counter
from random import Random
import argparse


def admissible(order, labels):
    p = [i for i, x in enumerate(order) if x in labels]
    return bool(p) and all((b-a) % 2 for a, b in zip(p, p[1:]+[p[0]+len(order)]))


def check_partition(R, B, parts):
    assert len(parts) == 5 and all(parts)
    assert sum(map(len, parts)) == len(R) and set.union(*parts) == set(R)
    assert all(admissible(C, A) for C in (R, B) for A in parts)


def blue_cycle(k, delta):
    n = 3*k
    B, x = [], 0
    for _ in range(n):
        B.append(x)
        i, f = divmod(x, 3)
        v = (0, 0, 1)[f]+delta[f]
        x = 3*((i+v) % k)+(f+1) % 3
    assert x == 0 and len(set(B)) == n
    return B


EXCEPTION = {
    (1, 2, 3): [[0], [1], [2, 5, 10], [3, 6, 7, 8, 11], [4, 9, 12, 13, 14]],
    (1, 3, 2): [[0], [1], [2, 9, 12], [3, 8, 11], [4, 5, 6, 7, 10, 13, 14]],
    (1, 2, 4): [[0], [1], [2, 3, 8], [4, 5, 6, 9, 10, 11, 12, 13, 14], [7]],
    (1, 4, 2): [[0], [1], [2, 7, 8], [3, 6, 9, 10, 11, 12, 13], [4, 5, 14]],
}


def exception_check():
    R = list(range(15))
    for delta, parts in EXCEPTION.items():
        check_partition(R, blue_cycle(5, delta), list(map(set, parts)))
    for d in product(range(5), repeat=3):
        if (1+sum(d)) % 5 not in (2, 3) or 0 in d or len(set(d)) != 3:
            continue
        j = d.index(1)
        assert d[j:]+d[:j] in EXCEPTION
    print('four exceptional rotation witnesses PASS', flush=True)


def fixed_ok(C, F):
    n = 2*len(C)+1
    p = [0]+[i for i, x in enumerate(C, 1) if min(x, n-x) in F]
    return all((b-a) % 2 for a, b in zip(p, p[1:]))


def group(orders, G, require_forest=False):
    # The input half-orders use labels in Z/n, representatives 1,...,m.
    if len(G) % 2 != 1:
        return None
    n = 2*len(orders[0])+1
    adj = {x: [] for x in G}
    for C in orders:
        L = [(i, min(x, n-x), int(x > n//2)) for i, x in enumerate(C, 1)
             if min(x, n-x) in G]
        if any((L[i+1][0]-L[i][0]) % 2 == 0 for i in range(0, len(L)-1, 2)):
            return None
        for i in range(1, len(L)-1, 2):
            (p, x, a), (q, y, b) = L[i], L[i+1]
            c = 1 ^ ((q-p) % 2) ^ a ^ b
            adj[x].append((y, c)); adj[y].append((x, c))
    bits, components = {}, 0
    for x in G:
        if x in bits:
            continue
        components += 1
        bits[x] = 0
        todo = [x]
        while todo:
            v = todo.pop()
            for w, c in adj[v]:
                b = bits[v] ^ c
                if w not in bits:
                    bits[w] = b; todo.append(w)
                elif bits[w] != b:
                    return None
    if require_forest and components != 1:
        return None
    A = {x if bits[x] == 0 else n-x for x in G}
    return A, {n-x for x in A}, components


def solve(Rhalf, Bhalf, require_forest=False):
    m = len(Rhalf)
    n = 2*m+1
    X = set(range(1, m+1))
    orders = (Rhalf, Bhalf)
    for h in range(m % 2, m-1, 2):
        for f in combinations(sorted(X), h):
            F = set(f)
            if not all(fixed_ok(C, F) for C in orders):
                continue
            free = sorted(X-F)
            for k in range(1, len(free)//2+1, 2):
                for a in combinations(free, k):
                    U, V = set(a), set(free)-set(a)
                    u = group(orders, U, require_forest)
                    if u is None:
                        continue
                    v = group(orders, V, require_forest)
                    if v is None:
                        continue
                    S = {0} | F | {n-x for x in F}
                    parts = [S, u[0], u[1], v[0], v[1]]
                    full = lambda C: [0]+list(C)+[n-x for x in reversed(C)]
                    check_partition(full(Rhalf), full(Bhalf), parts)
                    return F, U, V
    return None


def unsigned_check(max_m):
    for m in range(2, max_m+1):
        R = list(range(1, m+1))
        ct = Counter()
        for B in permutations(R):
            w = solve(R, B, True)
            assert w is not None, (m, B)
            F, U, V = w
            ct[len(F), len(U)] += 1
        print(m, sum(ct.values()), sorted(ct.items()), flush=True)


def signed_check(max_m):
    for m in range(2, max_m+1):
        n = 2*m+1
        R = list(range(1, m+1))
        ct = Counter()
        for P in permutations(R):
            for bits in product((0, 1), repeat=m-1):
                B = [P[0]]+[x if z == 0 else n-x for x, z in zip(P[1:], bits)]
                w = solve(R, B)
                assert w is not None, (m, B)
                ct[len(w[0]), len(w[1])] += 1
        print('signed', m, sum(ct.values()), sorted(ct.items()), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--unsigned', type=int, default=8)
    p.add_argument('--signed', type=int, default=6)
    a = p.parse_args()
    exception_check()
    unsigned_check(a.unsigned)
    signed_check(a.signed)
