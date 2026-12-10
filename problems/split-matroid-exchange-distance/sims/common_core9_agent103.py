#!/usr/bin/env python3
"""Nine-repeat common-core hard residuals; exact deterministic certificate.

Run: python3 common_core9_agent103.py
Only the two known row nonbases, their global stability, known endpoint
masks, and adjacency to a forced nonbasis are used. A search cap is a
failure, never a proof. No guessed basis status is accepted.
"""
from itertools import combinations
from functools import lru_cache

def masks(n, k):
    for xs in combinations(range(n), k):
        yield sum(1 << i for i in xs)

def rol(x, t, n):
    return ((x << t) | (x >> (n-t))) & ((1 << n)-1)

def h_masks(n, h):
    for H in masks(n, h):
        if H != min(rol(H, i, n) for i in range(n)):
            continue
        def pair(p, a, b):
            return (1 << ((p+a) % n)) | (1 << ((p+b) % n))
        if all((H & pair(p, 1, 2)) == pair(p, 1, 2) or
               (H & pair(p, -2, -3)) == pair(p, -2, -3)
               for p in range(n)):
            yield H

def options(n, H, q, p):
    b = lambda x: 1 << (x % n)
    out = []
    for sg in (0, 1):
        ps = (p+1, p+2) if sg else (p-2, p-3)
        ns = (p-2, p-3) if sg else (p+1, p+2)
        P, N, A, Z = b(ps[0]) | b(ps[1]), b(ns[0]) | b(ns[1]), b(p), b(p-1)
        if P & H != P or P & N:
            continue
        O = H & ~(P | N | A | Z)
        for t in combinations([1 << i for i in range(n) if O >> i & 1], q-3):
            C = P | sum(t)
            out.append((C | A, C | Z, C | b(ns[0]), (C ^ b(ps[0])) | A | Z))
    return out

def profiles(n, h, q):
    for H in h_masks(n, h):
        opts = [options(n, H, q, p) for p in range(n)]
        def gen(i, F, K, rows):
            if i == n:
                yield tuple(rows)
                return
            for x, y, f, g in opts[i]:
                if x in F or y in F or f in K or g in K:
                    continue
                if any((f ^ z).bit_count() == 2 or (g ^ z).bit_count() == 2 for z in F):
                    continue
                yield from gen(i+1, F | {f, g}, K | {x, y}, rows+[(x,y,f,g)])
        yield from gen(0, set(), set(), [])

def route_profile(P, cap=3000):
    n = len(P)
    S, T = tuple(r[0] for r in P), tuple(r[1] for r in P)
    F = {r[k] for r in P for k in (2,3)}
    allowed = {*S,*T}
    for f in F:
        for i in range(n):
            if f >> i & 1:
                for j in range(n):
                    if not f >> j & 1:
                        allowed.add(f ^ (1 << i) ^ (1 << j))
    allowed -= F
    W = lambda x: sum((b & ~t).bit_count() for b,t in zip(x,T))
    seen = {}
    visits = 0
    def search(x,w,r):
        nonlocal visits
        if w == 0:
            return ()
        if 2*r < w or r == 0 or seen.get(x,-1) >= r:
            return None
        visits += 1
        if visits > cap:
            return None
        seen[x] = r
        moves = []
        for i,j in combinations(range(n),2):
            A,B = x[i],x[j]
            if A == T[i] and B == T[j]:
                continue
            u,v = A & ~B, B & ~A
            while u:
                a = u & -u
                u -= a
                vv = v
                while vv:
                    b = vv & -vv
                    vv -= b
                    a2,b2 = A ^ a ^ b, B ^ a ^ b
                    if a2 not in allowed or b2 not in allowed:
                        continue
                    delta = ((A & ~T[i]).bit_count() + (B & ~T[j]).bit_count()
                             - (a2 & ~T[i]).bit_count() - (b2 & ~T[j]).bit_count())
                    if delta < 0 or w-delta > 2*(r-1):
                        continue
                    fix = (a2 == T[i]) + (b2 == T[j]) - (A == T[i]) - (B == T[j])
                    moves.append((delta,fix,i,j,a,b,a2,b2))
        moves.sort(reverse=True)
        for delta,fix,i,j,a,b,a2,b2 in moves:
            if visits > cap:
                return None
            y = list(x)
            y[i],y[j] = a2,b2
            res = search(tuple(y),w-delta,r-1)
            if res is not None:
                return ((i,j,a.bit_length()-1,b.bit_length()-1),)+res
        return None
    return search(S,W(S),n),visits

def check_route(P, path):
    n = len(P)
    X,Y = [r[0] for r in P], [r[1] for r in P]
    K,F = set(X+Y), {r[k] for r in P for k in (2,3)}
    assert len(path) <= n
    assert not K & F
    assert all((f ^ g).bit_count() != 2 for f,g in combinations(F,2))
    def legal(m):
        return m not in F and (m in K or any((m ^ f).bit_count() == 2 for f in F))
    for i,j,a,b in path:
        assert 0 <= i < j < n and 0 <= a < n and 0 <= b < n and a != b
        a,b = 1 << a,1 << b
        assert X[i] & a and not X[j] & a and X[j] & b and not X[i] & b
        X[i] ^= a | b
        X[j] ^= a | b
        assert legal(X[i]) and legal(X[j])
    assert X == Y

def main():
    h = 9
    counts,vis = {},0
    for n in range(h,8*h//5+1):
        for q in range(3,n-2):
            count = 0
            for P in profiles(n,h,q):
                path,v = route_profile(P)
                assert path is not None, (n,q,count,"unresolved")
                check_route(P,path)
                count += 1
                vis += v
            if count:
                counts[n,q] = count
                print(n,q,count)
    assert counts == {(10,5):32,(11,5):10,(12,5):1479},counts
    assert vis == 80002,vis
    print("PASS",sum(counts.values()),"profiles;",vis,"search states")

if __name__ == "__main__":
    main()
