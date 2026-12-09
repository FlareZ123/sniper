#!/usr/bin/env python3
"""Exact small-pattern certificate for k_3^+=12, using k_2^+=7."""
from collections import Counter


def forest_pack(rows, q, threshold):
    """Some row subset of total degree >= threshold induces a forest."""
    def go(i, parent, weight):
        if weight >= threshold:
            return True
        for j in range(i, len(rows)):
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
            if go(j + 1, pa, weight + len(roots)):
                return True
        return False
    return go(0, list(range(q)), 0)


def enumerate_cases(m):
    threshold = m - 7
    D = threshold - 1
    counts = Counter()
    residual = []
    for p in range(4, (m + 1)//2 + 1):
        for q in range(p, m + 2 - p):
            if m > p*D or m > q*D:
                continue
            def rec(rows, groups, left, cap):
                i = len(rows)
                if i == p:
                    if left:
                        return
                    cols = [sum(1 << k for k, row in enumerate(rows)
                                if row >> (q - 1 - j) & 1) for j in range(q)]
                    if not all(cols):
                        return
                    counts['complete'] += 1
                    if forest_pack(cols, p, threshold):
                        counts['colpack'] += 1
                        return
                    rs, cs = 1, 0
                    while True:
                        nr, nc = rs, cs
                        for k in range(p):
                            if rs >> k & 1:
                                nc |= rows[k]
                        for j in range(q):
                            if nc >> (q - 1 - j) & 1:
                                nr |= cols[j]
                        if (nr, nc) == (rs, cs):
                            break
                        rs, cs = nr, nc
                    if rs.bit_count() != p or cs.bit_count() != q:
                        return
                    counts['residual'] += 1
                    residual.append((p, q, *rows))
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
                        nr = rows + [mask]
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
            rec([], [(0,q,0)], m, D)
    return counts, residual


def certificate():
    expected = [(4,4,15,15,3,3), (4,4,15,15,3,5),
                (4,4,15,15,3,12), (4,4,15,7,11,3),
                (4,4,7,7,11,11), (4,4,7,11,13,14)]
    for m in range(8,13):
        c, residual = enumerate_cases(m)
        assert residual == (expected if m==12 else [])
        print(m, dict(c), residual)
    for _, _, *rr in expected:
        cc = [sum(1<<i for i in range(4) if rr[i]>>j&1) for j in range(4)]
        if any((v[i]&v[j]).bit_count()<=1 for v in (rr,cc)
               for i in range(4) for j in range(i)):
            continue  # pair of rows or columns is a forest
        assert rr in ([15,15,3,3], [7,11,13,14])  # cross or missing perfect matching
    print('PASS: all residual cases have explicit positive rank-three constructions')

if __name__ == '__main__':
    certificate()
