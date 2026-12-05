#!/usr/bin/env python3
"""Independent exact finite diagnostics for split-kernel UR and the factor lemma.

The quantified arguments are algebraic; finite enumeration is not their proof.
All tests are explicit exceptions, including under python -O.
"""
from itertools import product
import json


def require(ok, label):
    if not ok:
        raise ValueError(label)


def ap(m, v):
    out = 0
    for i, x in enumerate(m):
        if (v >> i) & 1:
            out ^= x
    return out


def compose(m, n):
    return tuple(ap(m, x) for x in n)


def rank2(cols):
    piv = {}
    for v in cols:
        while v:
            p = v.bit_length() - 1
            if p not in piv:
                piv[p] = v
                break
            v ^= piv[p]
    return len(piv)


def span(cols):
    vals = {0}
    for v in cols:
        vals |= {x ^ v for x in vals}
    return frozenset(vals)


def subspaces(n):
    seen = {frozenset({0})}
    for _ in range(n):
        seen |= {frozenset(set(w) | {x ^ v for x in w})
                 for w in tuple(seen) for v in range(1, 1 << n)}
    return seen


def quotient(n, w):
    base = []
    for v in sorted(w):
        if v not in span(base):
            base.append(v)
    k = len(base)
    for i in range(n):
        if (1 << i) not in span(base):
            base.append(1 << i)
    require(len(base) == n, 'basis extension')
    coords = {ap(base, v): v for v in range(1 << n)}
    q = tuple(coords[1 << i] >> k for i in range(n))
    return q, tuple(base[k:])


def kernel(m, n):
    return frozenset(v for v in range(1 << n) if ap(m, v) == 0)


def quotient_tests(n):
    mats = list(product(range(1 << n), repeat=n))
    subs = [(w, *quotient(n, w)) for w in subspaces(n)]
    kernel_of = {x: kernel(x, n) for x in mats}
    xors = lambda x, y: tuple(a ^ b for a, b in zip(x, y))
    all_j = {r: [j for j in product(range(1 << n), repeat=r) if rank2(j) == r]
             for r in range(n + 1)}
    pairs = positive = 0
    for a in mats:
        direct = {kernel_of[x] for x in mats
                  if compose(a, x) == compose(x, a) and rank2(xors(a, x)) == n}
        predicted = set()
        for w, q, comp in subs:
            if not all(ap(a, v) in w for v in w):
                continue
            pairs += 1
            if any(v != 0 and ap(a, v) == 0 for v in w):
                continue
            b = compose(q, compose(a, comp))
            r = len(comp)
            if any(compose(a, j) == compose(j, b)
                   and rank2(xors(b, compose(q, j))) == r for j in all_j[r]):
                predicted.add(w)
        require(direct == predicted, ('kernel profile mismatch', n, a, direct, predicted))
        positive += len(predicted)
    return {'dimension': n, 'matrices': len(mats), 'invariant_kernel_pairs': pairs,
            'positive_kernel_pairs': positive}


def rankp(a, p, d):
    rows = [list(a[i*d:(i+1)*d]) for i in range(d)]
    r = 0
    for j in range(d):
        k = next((k for k in range(r, d) if rows[k][j] % p), None)
        if k is None:
            continue
        rows[r], rows[k] = rows[k], rows[r]
        u = pow(rows[r][j], -1, p)
        rows[r] = [u*x % p for x in rows[r]]
        for k in range(r+1, d):
            u = rows[k][j]
            rows[k] = [(x-u*y) % p for x,y in zip(rows[k], rows[r])]
        r += 1
    return r


def mulp(a, b, p, d):
    return tuple(sum(a[i*d+k]*b[k*d+j] for k in range(d)) % p
                 for i in range(d) for j in range(d))


def factor_tests(p, d):
    mats = list(product(range(p), repeat=d*d))
    ranks = {t:rankp(t,p,d) for t in mats}
    gl = [t for t in mats if ranks[t] == d]
    accepted = 0
    for alpha in range(p):
        for t in mats:
            def good(g):
                gt = mulp(g,t,p,d)
                u = tuple((alpha*int(i==j)-gt[i*d+j])%p
                          for i in range(d) for j in range(d))
                return ranks[u] == d
            actual = any(good(g) for g in gl)
            predicted = (ranks[t] == d if alpha == 0 else
                         not (p == 2 and d == 1 and ranks[t] == 1))
            require(actual == predicted, ('factor mismatch',p,d,alpha,t))
            accepted += actual
    return {'prime': p, 'dimension': d, 'cases': p*len(mats), 'accepted': accepted}


def main():
    print(json.dumps({'status':'PASS',
        'quotient': [quotient_tests(n) for n in (1,2,3)],
        'factors': [factor_tests(p,d) for p,d in ((2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(5,2))]},
        indent=2))


if __name__ == '__main__':
    main()
