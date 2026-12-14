#!/usr/bin/env python3
"""Exact certificate generator/verifier for the rank-nine periodic reduction.
Generator requires scipy; verifier uses only the Python standard library.
All coverage impossibility decisions are exact integer inequalities.
Run: python RankNine93.py --generate rank9-certs.json.gz
     python RankNine93.py --verify rank9-certs.json.gz
"""
import argparse
import collections
import gzip
import hashlib
import itertools
import json
from math import isqrt

N = 256
FULL = (1 << N) - 1


def require(c, message="certificate check failed"):
    if not c:
        raise ValueError(message)


def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for tail in compositions(n - i, k - 1):
                yield (i,) + tail


def linear_actions(r):
    """All invertible linear maps on F2^r, as permutations of integers."""
    ans = []
    for images in itertools.product(range(1, 1 << r), repeat=r):
        p = [0] * (1 << r)
        for x in range(1, 1 << r):
            low = x & -x
            p[x] = p[x ^ low] ^ images[low.bit_length() - 1]
        if len(set(p)) == len(p):
            ans.append(p)
    return ans


def relation_classes(a):
    """Affine classes of a distinct spanning points in F2^8."""
    r = a - 9
    p = linear_actions(r)
    good = set()
    for m in compositions(a, 1 << r):
        weights = [sum(m[j] for j in range(1 << r)
                       if (j & v).bit_count() & 1)
                   for v in range(1, 1 << r)]
        if all(w >= 4 and w % 2 == 0 for w in weights):
            good.add(m)
    count = len(good)
    reps = []
    while good:
        m = min(good)
        reps.append(m)
        for q in p:
            good.discard(tuple(m[i] for i in q))
    return count, reps, p


def quotient_points(m):
    r = len(m).bit_length() - 1
    cols = [i for i in range(len(m)) for _ in range(m[i])]
    basis = {}
    for j in range(r):
        v = sum(1 << i for i, c in enumerate(cols) if c & (1 << j))
        for p in sorted(basis, reverse=True):
            if v >> p & 1:
                v ^= basis[p]
        require(v != 0)
        basis[v.bit_length() - 1] = v
    free = [i for i in range(len(cols)) if i not in basis]
    require(len(free) == 9)

    def red(v):
        for p in sorted(basis, reverse=True):
            if v >> p & 1:
                v ^= basis[p]
        return sum(((v >> p) & 1) << j for j, p in enumerate(free))

    raw = [red((1 << i) ^ 1) for i in range(len(cols))]
    require(all(v.bit_count() % 2 == 0 for v in raw))
    pts = [v >> 1 for v in raw]
    require(len(set(pts)) == len(pts) and 0 in pts)
    # The free-coordinate even hyperplane is 8-dimensional; dropping its
    # first bit is an isomorphism because parity determines that bit.
    return cols, pts


def automorphisms(m, cols, pts, p):
    """Verified linear parts of a generating collection of affine maps."""
    idx = [[i for i, c in enumerate(cols) if c == k]
           for k in range(len(m))]
    perms = []
    for li in idx:
        for u, v in zip(li, li[1:]):
            q = list(range(len(cols)))
            q[u], q[v] = q[v], q[u]
            perms.append(q)
    for q in p:
        if q == list(range(len(m))) or any(m[i] != m[q[i]] for i in range(len(m))):
            continue
        s = [0] * len(cols)
        for i in range(len(m)):
            for u, v in zip(idx[i], idx[q[i]]):
                s[u] = v
        perms.append(s)
    maps = []
    for q in perms:
        bas = {}
        for i in range(1, len(cols)):
            x, y = pts[i], pts[q[i]] ^ pts[q[0]]
            for k in sorted(bas, reverse=True):
                if x >> k & 1:
                    x ^= bas[k][0]
                    y ^= bas[k][1]
            if x:
                bas[x.bit_length() - 1] = (x, y)
            else:
                require(y == 0)
        require(len(bas) == 8)
        mp = []
        for x in range(N):
            y = 0
            for k in sorted(bas, reverse=True):
                if x >> k & 1:
                    x ^= bas[k][0]
                    y ^= bas[k][1]
            require(x == 0)
            mp.append(y)
        require(sorted(mp) == list(range(N)))
        require(sorted(mp[x] ^ pts[q[0]] for x in pts) == sorted(pts))
        maps.append(mp)
    return maps


def triples(m, p):
    cols, pts = quotient_points(m)
    A = sorted(pts)
    diff = {a ^ b for a in A for b in A} - {0}
    tiles = [sum(1 << (x ^ a) for a in A) for x in range(N)]
    conflict = [sum(1 << (x ^ d) for d in diff) for x in range(N)]
    cand = set()
    for x, y in itertools.combinations([x for x in range(1, N) if x not in diff], 2):
        if x ^ y in diff or x ^ y < y:
            continue
        allowed = FULL ^ (conflict[0] | conflict[x] | conflict[y])
        # If some point cannot be covered even with ALL allowed centers,
        # this isolated triple cannot occur in a cover.
        if all(tile & allowed for tile in tiles):
            cand.add((x, y))
    raw_count = len(cand)
    maps = automorphisms(m, cols, pts, p)
    reps = []
    while cand:
        v = min(cand)
        reps.append(v)
        todo = [v]
        cand.remove(v)
        for x, y in todo:
            for mp in maps:
                uv = tuple(sorted((mp[x], mp[y], mp[x ^ y]))[:2])
                if uv in cand:
                    cand.remove(uv)
                    todo.append(uv)
    return A, diff, raw_count, reps


def instance(A, diff, x, y):
    chosen = (0, x, y)
    used = {a ^ z for a in A for z in chosen}
    require(len(used) == 3 * len(A))
    holes = [h for h in range(N) if h not in used]
    ix = {h: i for i, h in enumerate(holes)}
    allow = [z for z in range(N) if z not in chosen
             and all(z ^ v not in diff for v in chosen)]
    tile_indices = [[ix[z ^ a] for a in A] for z in allow]
    return holes, tile_indices


def check_weights(weights, tile_indices, k):
    require(type(weights) is list and all(type(w) is int and w >= 0 for w in weights))
    C = max(sum(weights[i] for i in tile) for tile in tile_indices)
    require(sum(weights) > k * C, "non-strict or invalid dual weights")
    return sum(weights) - k * C, C


def gen_weights(nholes, tile_indices, k):
    # Floating optimization is ONLY a search oracle. The output is rounded
    # to integers; every claimed exclusion is checked by check_weights.
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import csc_matrix
    row, col = [], []
    for j, tile in enumerate(tile_indices):
        row.extend(tile)
        col.extend([j] * len(tile))
    M = csc_matrix((np.ones(len(row)), (row, col)),
                   shape=(nholes, len(tile_indices)))
    result = linprog(-np.ones(nholes), A_ub=M.T,
                     b_ub=np.ones(len(tile_indices)), bounds=(0, None), method="highs")
    require(result.success, "search oracle failed")
    for scale in (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 4096, 1000000):
        w = [max(0, round(float(x) * scale)) for x in result.x]
        C = max(sum(w[i] for i in tile) for tile in tile_indices)
        if sum(w) > k * C:
            check_weights(w, tile_indices, k)
            return w
    raise ValueError("could not find an exact separating certificate")


def forbidden(n, a, b):
    # n is the order, not the dimension. The even-mod-4 inequality is
    # 4*M*a-4*a*a+e*e <= M*min(e*e,h*L*e) for h=1 or 2, M=n/h.
    if a * b < n:
        return True
    e = a * b - n
    if (b % 2 and (b - 2) * e < n - a) or (a % 2 and (a - 2) * e < n - b):
        return True
    L = (isqrt(9 + 8 * e) - 3) // 2
    require(L * (L + 3) <= 2 * e < (L + 1) * (L + 4))
    for a0, b0 in ((a, b), (b, a)):
        if b0 % 4 == 2 and all(4 * M * a0 - 4 * a0 * a0 + e * e >
                              M * min(e * e, h * L * e)
                              for h, M in ((1, n), (2, n // 2))):
            return True
    return False


def proper_span_candidates(d, a, b):
    return [(s, a, t) for s in range(d) for t in range(1, b // (2 ** (d - s)) + 1)
            if a <= 2 ** s and t <= 2 ** s and not forbidden(2 ** s, a, t)]


def arithmetic():
    for a, b in ((20, 27), (27, 20), (21, 26), (26, 21), (22, 25), (25, 22), (23, 24), (24, 23)):
        expected = {(27, 20): [(8, 27, 10)], (23, 24): [(8, 23, 12)]}.get((a, b), [])
        require(proper_span_candidates(9, a, b) == expected)
    for a, b in ((10, 27), (12, 23)):
        require(proper_span_candidates(8, a, b) == [])
    require(forbidden(256, 11, 25) and forbidden(256, 13, 21))
    print("all proper-span and period arithmetic checks passed")


def run(certs=None):
    arithmetic()
    generated = {}
    seen = set()
    stats = []
    for a, b in ((10, 27), (12, 23)):
        count, classes, p = relation_classes(a)
        raw_total = orbit_total = 0
        margin_min = None
        for j, m in enumerate(classes):
            A, diff, raw, reps = triples(m, p)
            raw_total += raw
            orbit_total += len(reps)
            for x, y in reps:
                key = f"{a}:{j}:{x}:{y}"
                holes, tile_indices = instance(A, diff, x, y)
                if certs is None:
                    w = gen_weights(len(holes), tile_indices, b - 3)
                    generated[key] = w
                else:
                    require(key in certs, f"missing certificate {key}")
                    w = certs[key]
                require(len(w) == len(holes))
                margin, C = check_weights(w, tile_indices, b - 3)
                require(C > 0)
                margin_min = margin if margin_min is None else min(margin_min, margin)
                seen.add(key)
        stat = (a, b, count, len(classes), raw_total, orbit_total, margin_min)
        stats.append(stat)
        print("a,b,valid multiplicities,classes,triples,orbits,min integer margin =", stat, flush=True)
    if certs is not None:
        require(seen == set(certs), "extra or unrecognized certificate keys")
    require(stats[0][3:6] == (4, stats[0][4], 36))
    require(stats[1][2:6] == (2374, 45, 106850, 1079))
    print("PASS: all", len(seen), "exact integer obstructions")
    return generated


def main():
    p = argparse.ArgumentParser()
    g = p.add_mutually_exclusive_group(required=True)
    g.add_argument("--generate")
    g.add_argument("--verify")
    args = p.parse_args()
    if args.generate:
        certs = run()
        raw = json.dumps(certs, sort_keys=True, separators=(",", ":")).encode()
        with open(args.generate, "wb") as f:
            f.write(gzip.compress(raw, mtime=0))
        print("uncompressed certificate SHA256", hashlib.sha256(raw).hexdigest())
    else:
        with gzip.open(args.verify, "rb") as f:
            raw = f.read()
        print("uncompressed certificate SHA256", hashlib.sha256(raw).hexdigest())
        run(json.loads(raw))


if __name__ == "__main__":
    main()
