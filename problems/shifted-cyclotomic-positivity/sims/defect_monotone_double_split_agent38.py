#!/usr/bin/env python3
"""Exact curated checks of defect-monotone compression and double-complement transfers.

These are selected witnesses, not an exhaustive census or a proof of the unbounded criteria.
"""
from itertools import combinations
from math import gcd


def subsets(n):
    for m in range(1, 1 << n):
        yield tuple(i for i in range(n) if m >> i & 1)


def reach(ws, N):
    z = [False] * (N + 1)
    z[0] = True
    for w in ws:
        for i in range(w, N + 1):
            z[i] |= z[i - w]
    return z


def members(ws, ns):
    z = reach(ws, max(ns))
    return {i for i, n in enumerate(ns) if z[n]}


def c2(ws, ns):
    for S in subsets(len(ws)):
        assert len(members([ws[i] for i in S], ns)) >= len(S), (ws, ns, S)


def coeff(ws, ns, cutoff):
    z = [0] * (cutoff + 1)
    z[0] = 1
    for w in ws:
        for i in range(w, cutoff + 1):
            z[i] += z[i - w]
    for n in ns:
        for i in range(cutoff, n - 1, -1):
            z[i] -= z[i - n]
    return z


def regular(C, ws):
    for t in range(1, max(ws) + 1):
        assert sum((C-w) % t == 0 for w in ws) >= sum(w % t == 0 for w in ws)


def original_checks(C, ws):
    regular(C, ws)
    ns = [C-w for w in ws]
    assert all(len(members([ws[i], ws[j]], ns)) >= 2
               for i, j in combinations(range(len(ws)), 2))
    assert all(2*w < C for w in ws)
    assert sum(C % w != 0 for w in ws) == 4


def split_certificates(C, ws):
    E, div = ws[:4], ws[4:]
    ns = [C-w for w in ws]
    D = [S for S in combinations(range(4), 3)
         if len(members([E[i] for i in S], ns)) < 3]
    assert D
    for w in E:
        assert all((C-x) % w for x in E)
        assert any((C-u) % w == 0 for u in div)
    result = []
    for u, v in (tuple(div), tuple(reversed(div))):
        T, U = C-u, C-v
        for I in combinations(range(4), 2):
            J = [i for i in range(4) if i not in I]
            p, q = (E[i] for i in I)
            if T % p or T % q:
                continue
            for r, s in (tuple(E[i] for i in J), tuple(E[i] for i in reversed(J))):
                K = T+C-p-q
                if any(not reach([E[i] for i in S], K)[K] for S in D):
                    continue
                full = reach(E, C)
                if not (full[C-r] or full[C-s]):
                    continue
                typ = None
                if U % r == 0 and U % s == 0 and (reach([r,s], T)[T] or C % gcd(r,s) == 0):
                    typ = "2+2"
                elif T % r == 0 and U % s == 0 and all(U % x != 0 for x in (p,q,r)):
                    good = True
                    for x, y in ((p,q), (q,p)):
                        z = reach([x,r], C)
                        if not any(z[t] for t in (U,C-r,C-p,C-q)):
                            if y % gcd(x,r) and not reach([v,x,r,s], K)[K] and not reach([v,x,r,s], C-r)[C-r]:
                                good = False
                    if good:
                        typ = "3+1"
                if not typ:
                    continue
                n0 = [T,U,C-r,C-s,K]
                n1 = [T,U,C-r,C-s,T-p,T-q]
                w0, w1 = [p,q,r,s,v], [p,q,r,s,u,v]
                c2(w0, n0)
                c2(w1, n1)
                degree = 6*C-2*sum(ws)
                a, b = coeff(w0, n0, degree), coeff(w1, n1, degree)
                assert min(a) >= 0 and min(b) >= 0
                expected = coeff(ws, ns, degree)
                assert expected == [a[i] + (b[i-u] if i >= u else 0) for i in range(degree+1)]
                result.append((typ, p,q,r,s,u,v,K,len(D)))
    return result


def compress(C, ws, p, d_index):
    original_checks(C, ws)
    assert C % p == 0 and ws[d_index] % p
    D, d = C//p, ws[d_index]
    assert d < D
    ys = [w if i == d_index else w//p for i,w in enumerate(ws)]
    assert all(i == d_index or w % p == 0 for i,w in enumerate(ws))
    ns, n2 = [C-w for w in ws], [D-y for y in ys]
    for S in subsets(len(ws)):
        assert members([ws[i] for i in S], ns) <= members([ys[i] for i in S], n2)
    regular(D, ys)
    original_checks(D, ys)
    core = [y for i,y in enumerate(ys) if i != d_index]
    regular(D, core)
    degree = 6*C-2*sum(ws)
    A = coeff(ys, n2, degree//p)
    B = coeff(core, [D-y for y in core], degree//p)
    result = [0]*(degree+1)
    for k in range(p):
        for i,a in enumerate(A):
            j = p*i+k*d
            if j <= degree:
                result[j] += a
    for k in range(p-1):
        for i,b in enumerate(B):
            j = p*i+p*(D-d)+k*d
            if j <= degree:
                result[j] += b
    assert result == coeff(ws,ns,degree)
    return D,ys


if __name__ == "__main__":
    examples = [
        (99, [49,8,22,14,11,1]),
        (224, [64,30,42,35,14,32]),
        (266, [114,24,44,33,2,38]),
        (273, [26,18,135,10,3,39]),
        (315, [77,24,26,28,3,7]),
        (397, [99,36,66,4,1,1]),
        (507, [52,42,72,117,3,39]),
        (975, [150,52,72,117,39,75]),
        (1155,[567,22,102,162,33,21]),
        (1251,[621,32,78,138,3,9]),
    ]
    ncert = 0
    for C,ws in examples:
        original_checks(C,ws)
        certs = split_certificates(C,ws)
        print(C, ws, "certificates", len(certs), certs[:1])
        ncert += len(certs)
    for C,ws,p,i in [(153,[75,18,48,10,9,3],3,3),
                     (357,[175,42,112,10,21,7],7,3)]:
        print("compression", C, ws, "->", compress(C,ws,p,i))
    assert ncert > 0
    print("PASS:",ncert,"double-split certificates, 126 subset compression inclusions")
