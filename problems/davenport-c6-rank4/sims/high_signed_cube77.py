#!/usr/bin/env python3
"""Exact high-density Boolean-kernel closure for k=6, p=17 and 19."""
from itertools import product, combinations
from collections import Counter, deque

N = 5
H = 1 << N
LOW = (1 << H) - 1
FULL = (1 << (2 * H)) - 1

def domains(p):
    ds = set()
    for c in product((-1, 0, 1), repeat=N):
        vals = [sum(a * ((x >> i) & 1) for i, a in enumerate(c))
                for x in range(H)]
        out = sum(1 << x for x, v in enumerate(vals) if v % p in (0, 1))
        for a in range(p):
            ins = sum(1 << x for x, v in enumerate(vals)
                      if (a + v) % p in (0, 1))
            if ins.bit_count() >= p:
                ds.add(out | (ins << H))
    return sorted(ds)

def closures(p):
    ds = domains(p)
    assert len(ds) == 358
    print("domains", p, Counter((d >> H).bit_count() for d in ds), flush=True)
    seen = {FULL}
    q = deque([FULL])
    while q:
        m = q.popleft()
        for d in ds:
            z = m & d
            if (z >> H).bit_count() >= p and z not in seen:
                assert z & 1
                seen.add(z)
                q.append(z)
    odd = sorted(m for m in seen if (m >> H).bit_count() % 2)
    print("closures", p, len(seen), "odd", len(odd), flush=True)
    assert (len(seen), len(odd)) == {19: (52434, 0), 17: (349234, 49600)}[p]
    return odd

def nonzero_moment():
    assert not closures(19)
    odd = closures(17)
    branches = survivors = duf_failures = 0
    p = 17
    inv2 = pow(2, -1, p)
    for m in odd:
        inside = m >> H
        outside = (m & LOW) ^ 1
        xs = [x for x in range(1, H) if outside >> x & 1]
        ys = [x for x in range(H) if inside >> x & 1]
        n = len(xs)
        assert len(ys) == 17 and n <= 16
        c = [sum((x >> i) & 1 for x in ys) for i in range(N)]
        o = [sum((x >> i) & 1 for x in xs) for i in range(N)]
        for eps in (1, -1):
            for W in range(-n, n + 1, 2):
                if (W + 1) % p:
                    continue
                neg = (n - W) // 2
                req = []
                for i in range(N):
                    u = ((eps * c[i] + o[i]) * inv2) % p
                    if u > neg or u > o[i] or neg-u > n-o[i]:
                        break
                    req.append(u)
                if len(req) != N:
                    continue
                branches += 1
                for comb in combinations(xs, neg):
                    if any(sum((x >> i) & 1 for x in comb) != req[i]
                           for i in range(N)):
                        continue
                    survivors += 1
                    states = [x for x in range(1, 2 * H) if m >> x & 1]
                    violation = any((a & b) == 0 and m >> (a | b) & 1
                                    for a in states for b in states)
                    assert violation, (hex(m), eps, W, comb)
                    duf_failures += 1
    print("branches, sign survivors, DUF failures", branches, survivors, duf_failures)
    assert (branches, survivors, duf_failures) == (510, 510, 510)

if __name__ == "__main__":
    nonzero_moment()
