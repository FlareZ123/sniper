"""Exact integer optimization of division-complement bounds; Python 3 standard library.
Run: python division_routes_agent92.py 300
"""
import heapq
import math
import sys

def routes(q):
    rev = [[] for _ in range(q // 2 + 1)]
    for x in range(1, len(rev)):
        for d in range(2, q // x + 1):
            y = min(d * x, q - d * x)
            rev[y].append((x, d))
    dist = [None] * len(rev)
    nxt = [None] * len(rev)
    dist[0] = 1
    heap = [(1, 0)]
    while heap:
        z, y = heapq.heappop(heap)
        if dist[y] != z:
            continue
        for x, d in rev[y]:
            zz = z * d
            if dist[x] is None or zz < dist[x]:
                dist[x] = zz
                nxt[x] = (d, y)
                heapq.heappush(heap, (zz, x))
    return dist, nxt

def gold(q, x, D):
    product = 1
    while x:
        g = math.gcd(q, x)
        den, a = q // g, x // g
        if D[den][a] == den:  # stop as soon as the ratio belongs to Q*
            return product * den
        d = q // x
        product *= d
        x = min(d * x, q - d * x)
    return product

def path(x, nxt):
    a = []
    while x:
        d, y = nxt[x]
        a.append((x, d, y))
        x = y
    return a

def prime(q):
    return q >= 2 and all(q % k for k in range(2, math.isqrt(q) + 1))

def main(limit=300):
    D, nexts = {}, {}
    for q in range(2, limit + 1):
        D[q], nexts[q] = routes(q)
    outside = improved = family = 0
    best = None
    for q in range(2, limit + 1):
        for p in range(1, q // 2 + 1):
            if math.gcd(p, q) != 1:
                continue
            d = D[q][p]
            assert d % q == 0
            assert math.prod(e[1] for e in path(p, nexts[q])) == d
            g = gold(q, p, D)
            assert d <= g
            if d != q:
                outside += 1
                if d < g:
                    improved += 1
                    if best is None or g * best[1] > best[0] * d:
                        best = (g, d, p, q)
        if q >= 11 and q % 6 == 5 and prime(q):
            assert D[q][3] == q * (q + 1) // 3
            assert gold(q, 3, D) == q * (q - 2) * (q - 1) // 6
            family += 1
    print("q_max =", limit, "outside_Qstar =", outside,
          "strict_improvements =", improved, "prime_family_checks =", family)
    if best:
        print("largest improvement (published, optimized, p, q):", best)
    if limit >= 11:
        print("3/11:", gold(11, 3, D), D[11][3], path(3, nexts[11]))

if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 300)
