#!/usr/bin/env python3
"""Exact certificate for the positive-only rank-four observation threshold."""
from collections import Counter
from functools import lru_cache


def forest_pack(rows, q, threshold):
    ds = tuple(r.bit_count() for r in rows)
    suffix = [0] * (len(rows) + 1)
    for i in range(len(rows)-1, -1, -1):
        suffix[i] = suffix[i+1] + ds[i]
    def go(i, parent, weight):
        if weight >= threshold:
            return True
        for j in range(i, len(rows)):
            if weight + suffix[j] < threshold:
                break
            pa = parent[:]
            def root(k):
                while pa[k] != k:
                    k = pa[k]
                return k
            roots = [root(k) for k in range(q) if rows[j] >> k & 1]
            if len(set(roots)) != len(roots):
                continue
            for k in roots[1:]:
                pa[k] = roots[0]
            if go(j+1, pa, weight+len(roots)):
                return True
        return False
    return go(0, list(range(q)), 0)


forest_pack = lru_cache(maxsize=200000)(forest_pack)


def columns(rows, q):
    return tuple(sum(1 << i for i, r in enumerate(rows) if r >> j & 1)
                 for j in range(q))


def connected(rows, cols):
    rs, cs = 1, 0
    while True:
        nr, nc = rs, cs
        for i, r in enumerate(rows):
            if rs >> i & 1:
                nc |= r
        for j, c in enumerate(cols):
            if nc >> j & 1:
                nr |= c
        if (nr, nc) == (rs, cs):
            return rs.bit_count() == len(rows) and cs.bit_count() == len(cols)
        rs, cs = nr, nc


def forest_cover(rows, q, rank):
    """All nonempty induced forest rectangles, encoded by observed edge sets."""
    p = len(rows)
    full = sum(r << (q*i) for i, r in enumerate(rows))
    masks = set()
    for s in range(1, 1 << p):
        ii = tuple(i for i in range(p) if s >> i & 1)
        for t in range(1, 1 << q):
            rr = tuple(rows[i] & t for i in ii)
            if forest_pack(rr, q, sum(r.bit_count() for r in rr)):
                v = sum(r << (q*i) for r, i in zip(rr, ii))
                if v:
                    masks.add(v)
    maximal = []
    for v in sorted(masks, key=lambda x: (-x.bit_count(), x)):
        if not any(v & w == v for w in maximal):
            maximal.append(v)
    @lru_cache(None)
    def go(rem, k):
        if not rem:
            return True
        if k == 0:
            return False
        e = rem & -rem
        return any(go(rem & ~v, k-1) for v in maximal if v & e)
    return go(full, rank)


def certificate(m, previous=12, rank=4):
    threshold = m-previous
    D = threshold-1
    counts = Counter()
    bad = []
    for p in range(rank+1, (m+1)//2+1):
        for q in range(p, m+2-p):
            if m > p*D or m > q*D:
                continue
            def rec(rows, groups, left, cap):
                i = len(rows)
                if i == p:
                    if left:
                        return
                    cols = columns(rows, q)
                    if not all(cols):
                        return
                    counts['complete'] += 1
                    if forest_pack(cols, p, threshold):
                        counts['colpack'] += 1
                        return
                    if not connected(rows, cols):
                        counts['disconn'] += 1
                        return
                    counts['residual'] += 1
                    if forest_cover(rows, q, rank):
                        counts['covered'] += 1
                    else:
                        bad.append((p, q, *rows))
                    return
                rem = p-i-1
                lo = (left+p-i-1)//(p-i)
                hi = min(cap, left-rem, q, D)
                def choose(k, need, mask, ng, empty):
                    if k == len(groups):
                        if need or empty > left-deg:
                            return
                        if rows and rows[-1].bit_count() == deg and mask < rows[-1]:
                            return
                        nr = rows + (mask,)
                        if forest_pack(nr, q, threshold):
                            counts['rowpack'] += 1
                            return
                        rec(nr, ng, left-deg, deg)
                        return
                    st, n, d = groups[k]
                    for x in range(min(n if d < D else 0, need)+1):
                        nng = ng + ([(st,n-x,d)] if n>x else []) + ([(st+n-x,x,d+1)] if x else [])
                        choose(k+1, need-x, mask | (((1<<x)-1) << (q-st-n) if x else 0),
                               nng, empty+(n-x if d==0 else 0))
                for deg in range(hi, max(1,lo)-1, -1):
                    choose(0, deg, 0, [], 0)
            rec((), [(0,q,0)], m, D)
    return counts, bad


if __name__ == '__main__':
    expected = [0, 0, 0, 0, 1, 51]
    for m, n in zip(range(13, 19), expected):
        c, bad = certificate(m)
        assert c['residual'] == c['covered'] == n and not bad, (m, c, bad)
        print(m, dict(c), 'PASS')
    print('PASS: all positive patterns with at most 18 observations admit rank <= 4')
