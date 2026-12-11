"""Independent residue-length compression check. No candidate code imported."""
from itertools import combinations
from heapq import heappush, heappop
from math import gcd
from functools import reduce


def apery(G, a):
    d = [None] * a
    d[0] = 0
    heap = [(0, 0)]
    while heap:
        w, r = heappop(heap)
        if d[r] != w:
            continue
        for b in G:
            s, u = (r+b) % a, w+b
            if d[s] is None or u < d[s]:
                d[s] = u
                heappush(heap, (u, s))
    return d


def vectors(G, W):
    if not G:
        if W == 0:
            yield ()
        return
    b, *K = G
    for n in range(W//b+1):
        for v in vectors(K, W-n*b):
            yield (n,) + v


def oracle(G, Y, x):
    m = G[0]
    w = apery(G, m)
    mem = lambda z: z >= 0 and z >= w[z % m]
    best, out = -1, set()
    for y in Y:
        for v in vectors(G, x+y):
            if any(n and mem(y-b) for b, n in zip(G, v)):
                continue
            L = sum(v)
            if L > best:
                best, out = L, set()
            if L == best:
                out.add(v)
    return best, out


def templates(G, ap):
    Y = sorted(set().union(*map(set, ap.values())))
    cache = {}
    for y in Y:
        J = tuple(b for b in G if y in ap[b])
        a, *K = J
        if J not in cache:
            h = reduce(gcd, J)
            dp = {0: (0, {tuple(0 for b in G)})}
            rows = [(0, dp)]
            for L in range(1, a//h):
                nxt = {}
                for r, (W, vs) in dp.items():
                    for b in K:
                        U, s = W+b, (r+b)%a
                        if s not in nxt or U < nxt[s][0]:
                            nxt[s] = (U, set())
                        if U == nxt[s][0]:
                            for v in vs:
                                u = list(v); u[G.index(b)] += 1
                                nxt[s][1].add(tuple(u))
                dp = nxt
                rows.append((L, dp))
            cache[J] = rows
        for L, row in cache[J]:
            for W, vs in row.values():
                yield y, a, W-y, y-W+a*L, vs


def compressed(G, rays, x):
    best, out = -1, set()
    for y, a, T, C, vs in rays:
        if x < T or (x-T)%a:
            continue
        L = (x+C)//a
        if L > best:
            best, out = L, set()
        if L == best:
            for v in vs:
                u = list(v); u[G.index(a)] += (x-T)//a
                out.add(tuple(u))
    return best, out


def main():
    total, cases, nontrivial = 0, 0, 0
    for k in range(2, 5):
        for G in combinations(range(2, 11), k):
            if reduce(gcd, G) != 1:
                continue
            if any(any(vectors(G[:i], b)) for i, b in enumerate(G)):
                continue
            ap = {a: apery(G, a) for a in G}
            Y = sorted(set().union(*map(set, ap.values())))
            rays = list(templates(G, ap))
            for x in range(0, 35):
                if x < ap[G[0]][x%G[0]]:
                    continue
                o, c = oracle(G, Y, x), compressed(G, rays, x)
                assert o == c, (G, x, o, c)
                cases += 1
                nontrivial += len(o[1]) > 1
            total += 1
    print(f'PASS {total} monoids, {cases} full maximum-vector comparisons, {nontrivial} tied maxima')

if __name__ == '__main__':
    main()
