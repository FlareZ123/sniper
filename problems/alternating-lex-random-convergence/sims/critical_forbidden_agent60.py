#!/usr/bin/env python3
"""Deterministic diagnostics for critical-forbidden-pattern-agent60.md."""
from itertools import product

def row_sort_step(support, order):
    columns = sorted(support, key=lambda x: tuple(x[i] for i in order))
    return tuple(sorted(order, key=lambda i: tuple(x[i] for x in columns)))

def trajectory(support, n):
    path = [tuple(range(n))]
    while True:
        nxt = row_sort_step(support, path[-1])
        if nxt == path[-1]:
            return path
        path.append(nxt)
        assert len(path) <= n

def support_maximal(k):
    a = [2] + list(range(k, 2, -1))
    n = k + 1
    support = set()
    for j, aj in enumerate(a):
        fixed = {0: 0} if j == 0 else {
            0: 1, **{x: 1 for x in a[:j-1]}, a[j-1]: 0}
        active = [i for i in range(n) if i not in fixed]
        for variant in (0, 1, 2):
            x = dict(fixed)
            x.update({i: int(variant == 2 or (variant == 1 and i != aj))
                      for i in active})
            support.add(tuple(x[i] for i in range(n)))
    fixed = {0: 1, **{x: 1 for x in a[:-1]}}
    for b, last in product((0, 1), repeat=2):
        x = {**fixed, 1: b, a[-1]: last}
        support.add(tuple(x[i] for i in range(n)))
    expected = [tuple(range(n))]
    for j in range(1, k):
        expected.append((0, *a[:j], 1, *reversed(a[j:])))
    assert len(support) == 3*k+1
    assert trajectory(support, n) == expected
    return support

def first_change(p,q):
    return next(i for i,(a,b) in enumerate(zip(p,q)) if a!=b)

def audit_small(n):
    patterns = list(product((0,1), repeat=n))
    mins = {}
    max_consecutive = 0
    for mask in range(1 << len(patterns)):
        s = [x for i,x in enumerate(patterns) if (mask>>i)&1]
        tr = trajectory(s,n)
        ell = len(tr)-1
        if not ell:
            continue
        idx = [first_change(p,q) for p,q in zip(tr,tr[1:])]
        assert all(x<y for x,y in zip(idx,idx[1:]))
        missing = (1<<n)-len(s)
        k=ell+1
        mins[k] = min(mins.get(k,missing),missing)
        assert missing >= (1<<k)-3*k+2
        if n-idx[0]==k:
            max_consecutive += 1
            assert missing >= (1<<(k+1))-3*k-1
    return mins,max_consecutive

if __name__ == '__main__':
    for k in range(2,81):
        support_maximal(k)
    print('maximal construction: k=2..80 PASS')
    for n in range(2,5):
        m,c=audit_small(n)
        print(f'n={n} exhaustive supports={1<<(1<<n)} minima={m} maximal-consecutive={c} PASS')
