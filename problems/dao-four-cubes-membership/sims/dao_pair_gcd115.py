#!/usr/bin/env python3
"""Exact degree budgets and all local valuation envelopes in small mixed lanes.

The geometric exclusion of two A-positive reduced weighted coordinates is a
proved hypothesis, not a finite-search conclusion. Equal-weight cancellations
are checked at the maximum possible overlap; no upper valuation bound assumed.
"""
from itertools import combinations, product


def degree_budgets(q, d, h):
    ds = (q-d, q-d, q, q)
    es = (q-3-h, q-3-h, q-3-3*d-h, q-3-3*d-h)
    assert min(es) >= 0
    n = 4*q-3-3*d-h
    assert all(3*a+e == n for a, e in zip(ds, es))
    E = sum(es)
    assert 3*min(ds) > max(es)
    assert 2*n > 3*E
    assert n+3 > 2*E
    assert 4*sum(ds)-3*n+6 > 2*E
    return ds, es, (2*n-3*E, n+3-2*E, 4*sum(ds)-3*n+6-2*E)


def local_envelopes(ds, es):
    count = 0
    min_slack = None
    A = [(0,)*4]
    for size in (1, 2):
        for inds in combinations(range(4), size):
            for vals in product(*(range(1, ds[i]+1) for i in inds)):
                x = [0]*4
                for i, v in zip(inds, vals):
                    x[i] = v
                A.append(tuple(x))
    L = [l for l in product(*(range(e+1) for e in es)) if min(l) == 0]
    for a in A:
        for l in L:
            if not any(a) and not any(l):
                continue  # external prime, simple occurrences proved absent
            k = min(3*x+y for x, y in zip(a, l))
            w = tuple(3*x+y-k for x, y in zip(a, l))
            inds = [i for i in range(4) if w[i] > 0]
            if len(inds) > 2:
                continue  # four weighted terms sum to zero
            if len(inds) == 2 and all(a[i] for i in inds):
                continue  # disjoint-common-divisor argument on prime curve
            V = sum(max(2*x-k, 0) for x in a if x)
            if not inds:
                assert V == 0 and k >= 3
                cost = k+3
            elif len(inds) == 1:
                cost = k
            else:
                i, j = inds
                p0 = min(w[i], w[j])
                if w[i] == w[j]:
                    # No bound on extra cancellation: p >= p0. Overlap is
                    # capped by V. If p0=1 include the simple occurrence.
                    poss = [p0, max(p0, 2, V+1)]
                else:
                    poss = [p0]
                cost = max(k+int(p == 1)+2*min(V, p-1) for p in poss)
            slack = 2*sum(l)-cost
            assert slack >= 0, (a, l, k, w, V, cost)
            min_slack = slack if min_slack is None else min(min_slack, slack)
            count += 1
    return count, min_slack


def main():
    lanes = []
    for q in range(7, 61):
        for d in range(1, q):
            if 3*d > q-3 or 9*d <= 4*q-24:
                continue
            for h in range(q-3-3*d+1):
                ds, es, margins = degree_budgets(q, d, h)
                lanes.append((q, d, h, ds, es, margins))
    assert {(q,d) for q,d,_,_,_,_ in lanes} == {(7,1),(8,1),(9,2),(10,2),(12,3)}
    total = 0
    for q,d,h,ds,es,margins in lanes:
        count, slack = local_envelopes(ds, es)
        total += count
        print(f'q={q} d={d} h={h} margins={margins} local_states={count} min_slack={slack}')
    print(f'PASS lanes={len(lanes)} local_states={total}')


if __name__ == '__main__':
    main()
