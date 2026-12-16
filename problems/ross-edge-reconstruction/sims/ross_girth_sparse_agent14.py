#!/usr/bin/env python3
"""Exact girth-independent support certificate for cubic edge reconstruction.

The only uncovered support for maximum edge multiplicity <=3 is uniform
wedge multiplicity one, handled by the accompanying analytic proof.
No bound on graph order or girth.  All computations use exact integers.
"""
import itertools as it
from collections import Counter

PAIRS = tuple(it.combinations(range(4), 2))


def sig(c, q, r):
    return (c, min(q, r), max(q, r))


def supports(M):
    V = [v for v in it.combinations_with_replacement(range(M+1), 3)
         if v[1]+v[2] <= M]
    for size in range(1, len(V)+1):
        for vs in it.combinations(V, size):
            if max(v[1]+v[2] for v in vs) != M:
                continue
            half = {(sum(v)-q, q) for v in vs for q in v}
            # Enumerate exactly the support sets with a common residual value.
            for q in range(M+1):
                pool = sorted({sig(c,q,r) for c,r in half if (c,q) in half})
                for mask in range(1, 1 << len(pool)):
                    es = tuple(e for j,e in enumerate(pool) if mask >> j & 1)
                    if {(e[0],r) for e in es for r in e[1:]} != half:
                        continue
                    if q != min(set.intersection(*(set(e[1:]) for e in es))):
                        continue
                    lower = dict.fromkeys(es, 1)
                    comp = {h: [e for e in es if e[0] == h[0] and h[1] in e[1:]]
                            for h in half}
                    for v in vs:
                        forced = Counter(comp[(sum(v)-r,r)][0] for r in v
                                         if len(comp[(sum(v)-r,r)]) == 1)
                        for e,k in forced.items():
                            lower[e] = max(lower[e], k)
                    yield vs, es, lower


def matrices(M):
    # m[i][j] counts g-cycles at the surplus with incident pair i,j.
    for pat in it.product(range(M+1), repeat=6):
        m = [[0]*4 for _ in range(4)]
        for (i,j),x in zip(PAIRS,pat):
            m[i][j] = m[j][i] = x
        zv = [tuple(sorted(m[j][k] for j,k in PAIRS if i not in (j,k)))
              for i in range(3)]
        if any(v[1]+v[2] > M for v in zv):
            continue
        yield m, zv, [sum(row) for row in m]


def allowed_triples(M, vs, es, mat):
    V, E = set(vs), set(es)
    ans = set()
    for m,zv,d in mat:
        if not set(zv) <= V:
            continue
        rs = []
        for j in range(3):
            idx = [k for k in range(4) if k != j]
            other_good = [i for i in range(3) if i != j]
            rset = set()
            for r in range(M+1):
                ok = True
                for i in other_good:
                    k,l = [w for w in range(4) if w not in (i,j)]
                    if sig(d[j]-m[i][j], r, m[k][l]) not in E:
                        ok = False
                        break
                if not ok:
                    continue
                # Split the path count for each other group between the two
                # non-surplus edges of t_j.  The same split is used in both
                # retained completions.  Different j's are relaxed independently.
                for a in it.product(*(range(m[j][k]+1) for k in idx)):
                    if all(tuple(sorted((r,
                            sum(x for k,x in zip(idx,a) if k != i),
                            sum(m[j][k]-x for k,x in zip(idx,a) if k != i)))) in V
                           for i in other_good):
                        rset.add(r)
                        break
            rs.append(rset)
        if not all(rs):
            continue
        # All integer offsets allowed, including negative values.
        for delta in range(max(d[:3])-M, min(d[:3])+1):
            cs = [x-delta for x in d[:3]]
            # This q need not be common to the entire edge support.
            for q in range(M+1):
                for rr in it.product(*rs):
                    s = tuple(sorted(sig(c,q,r) for c,r in zip(cs,rr)))
                    if all(e in E for e in s):
                        ans.add(s)
    return ans


def main():
    expected = {1:(14,{2:1,3:1},0),
                2:(104,{2:3,3:62},1),
                3:(448,{2:2,3:774},0)}
    for M in (1,2,3):
        mat = list(matrices(M))
        counts = Counter()
        fail = []
        for vs,es,lower in supports(M):
            ans = allowed_triples(M,vs,es,mat)
            available = [s for s in it.combinations_with_replacement(es,3)
                         if all(k <= lower[e] for e,k in Counter(s).items())]
            good = [s for s in available if s not in ans]
            if good:
                counts[max(len(set(s)) for s in good)] += 1
            else:
                fail.append((vs,es,lower))
        assert (len(mat),dict(counts),len(fail)) == expected[M]
        if M == 2:
            assert fail == [(((1,1,1),),((2,1,1),),{(2,1,1):3})]
        print('M',M,'matrices',len(mat),'supports',sum(counts.values())+len(fail),
              'covered',dict(sorted(counts.items())),'analytic residuals',fail)
    print('PASS: all nonuniform supports, sole uniform residual handled analytically')


if __name__ == '__main__':
    main()
