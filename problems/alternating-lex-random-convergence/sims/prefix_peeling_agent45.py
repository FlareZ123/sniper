#!/usr/bin/env python3
"""Exact small checks for prefix peeling. No probabilistic assertion is inferred."""
from itertools import product
import random
from collections import Counter

def transpose(a):
    return tuple(zip(*a))

def row_sort(a):
    return tuple(sorted(a))

def col_sort(a):
    return transpose(row_sort(transpose(a)))

def time_to_sort(a, rows_first=True):
    sort = row_sort if rows_first else col_sort
    other = col_sort if rows_first else row_sort
    for t in range(1, 2 * min(len(a), len(a[0])) + 3):
        a = sort(a)
        if other(a) == a:
            return t
        sort, other = other, sort
    raise AssertionError('deterministic bound failed')

def restrict(a, rows, cols):
    return tuple(tuple(a[i][j] for j in cols) for i in rows)

def lockable(a, k):
    """Rows sorted by first k columns; return zero group if all hypotheses hold."""
    m, n = len(a), len(a[0])
    assert 0 <= k < n
    assert list(x[:k] for x in a) == sorted(x[:k] for x in a)
    s = [i for i in range(m) if not any(a[i][:k])]
    if not s:
        return None
    for i in range(k):
        for j in range(i+1, k):
            if not any(not any(x[:i+1]) and x[j] for x in a):
                return None
    v = [tuple(a[i][j] for i in s) for j in range(k,n)]
    if not all(map(any,v)) or len(set(v)) != len(v):
        return None
    return s

def verify_nested(a, counts):
    m,n = len(a),len(a[0])
    t = time_to_sort(a)
    s0 = row_sort(a)
    for k in range(n):
        s = lockable(s0,k)
        if s is None:
            continue
        b = restrict(s0,s,range(k,n))
        tb = time_to_sort(b)
        assert tb <= t <= tb+1,(a,k,t,tb)
        counts[0] += 1
        for r in range(1,len(b)):
            bt = transpose(b)
            ordc = sorted(range(len(bt)),key=lambda j:bt[j][:r])
            bt_sorted = tuple(bt[j] for j in ordc)
            u0 = lockable(bt_sorted,r)
            if u0 is None:
                continue
            u = sorted(ordc[j] for j in u0)
            c = restrict(b,range(r,len(b)),u)
            tc = time_to_sort(c,False)
            assert (t == 1 and tc == 1) or t >= tc+1,(a,k,r,t,tc)
            assert t <= tc+3,(a,k,r,t,tc)
            counts[1] += 1
            for p in range(len(u)):
                if u[:p] != list(range(p)):
                    continue
                v = lockable(c,p)
                if v is None:
                    continue
                core = restrict(c,v,range(p,len(u)))
                tf = time_to_sort(core,False)
                assert (t == 1 and tf == 1) or t >= tf+1,(a,k,r,p,t,tf)
                assert t <= tf+4,(a,k,r,p,t,tf)
                counts[2] += 1
    return t

def main():
    counts = [0,0,0]
    for m,n in [(1,1),(2,2),(3,3),(3,4),(4,3),(4,4)]:
        total = 0
        hist = Counter()
        for x in product((0,1),repeat=m*n):
            a = tuple(tuple(x[i*n:(i+1)*n]) for i in range(m))
            t = verify_nested(a,counts)
            hist[t] += 1
            total += t
        print(m,n,total,2**(m*n),dict(sorted(hist.items())))
        if m==n and m in {1,2,3,4}:
            assert total == {1:2,2:21,3:840,4:125387}[m]
    rng = random.Random(451203)
    for _ in range(2000):
        m,n = rng.randint(2,20),rng.randint(2,25)
        a = tuple(tuple(rng.randrange(2) for _ in range(n)) for _ in range(m))
        verify_nested(a,counts)
    print('PASS: one/two/three reductions',counts)

if __name__ == '__main__':
    main()
