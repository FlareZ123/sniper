#!/usr/bin/env python3
"""Exact diagnostics for sharp complementary-weight vertex-cover bound.
Every labelled bipartite graph on the indicated fixed side sizes, isolates allowed.
No external dependencies. The analytic proof does not depend on these tests.
"""
from collections import Counter


def profiles(rows):
    """Histogram by number of selected vertices in each part."""
    a = len(rows)
    p = Counter()
    for omit in range(1 << a):
        chosen = 0
        for i, row in enumerate(rows):
            if omit >> i & 1:
                chosen |= row
        # All forced B vertices have an omitted A witness. Each selected A
        # vertex must also have an omitted B witness; isolates cannot be selected.
        if any(not (rows[i] & ~chosen) for i in range(a) if not omit >> i & 1):
            continue
        p[(a - omit.bit_count(), chosen.bit_count())] += 1
    return p


def main():
    total = 0
    for a, b in [(3, 3), (3, 4), (4, 4)]:
        weights = [(i, 10) for i in range(1, 10)] + [(1, 100), (99, 100)]
        powers = {(i, d): ([i**k for k in range(a+1)],
                           [(d-i)**k for k in range(b+1)],
                           [d**k for k in range(a+b+1)]) for i, d in weights}
        count = 0
        for mask in range(1, 1 << (a*b)):
            rows = [(mask >> (i*b)) & ((1 << b)-1) for i in range(a)]
            p = profiles(rows)
            tau = min(k+l for k, l in p)
            delta = mask.bit_count()-tau
            for i, d in weights:
                px, py, pd = powers[i, d]
                num = sum(c*px[k]*py[l]*pd[a+b-k-l] for (k,l),c in p.items())
                den = pd[a+b]
                assert num*num*(1 << delta) >= den*den
                assert num*num*d**(2*delta) >= den*den*(i*i+(d-i)**2)**delta, (a,b,mask,i,d,p)
                count += 1
        total += count
        print(a, b, 'PASS complementary-weight profiles', count, flush=True)
    print('PASS total', total)


if __name__ == '__main__':
    main()
