#!/usr/bin/env python3
"""Independent exact bin-cover enumeration; no use of the kernel or criteria in DP."""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def partitions(total, cap, slots):
    if total == 0:
        return ((),)
    if slots == 0 or total > cap * slots:
        return ()
    out = []
    for w in range(min(total, cap), max(1, (total + slots - 1) // slots) - 1, -1):
        out.extend((w,) + tail for tail in partitions(total-w, w, slots-1))
    return tuple(out)

@lru_cache(None)
def min_bins(weights, k, f):
    full = weights.count(k)
    if full:
        return full*f + min_bins(weights[full:], k, f)
    if not weights:
        return 0
    n = len(weights)
    by_pivot = [[] for _ in weights]
    for mask in range(1, 1 << n):
        p = tuple(i for i in range(n) if mask >> i & 1)
        z = sum(weights[i] for i in p)
        if z <= k:
            for i in p:
                by_pivot[i].append((z, p))
    for row in by_pivot:
        row.sort(reverse=True)
    equal_blocks = []
    lo = 0
    while lo < n:
        hi = lo + 1
        while hi < n and weights[hi] == weights[lo]:
            hi += 1
        equal_blocks.append((lo, hi))
        lo = hi
    def canonical(v):
        return tuple(a for lo,hi in equal_blocks for a in sorted(v[lo:hi], reverse=True))
    @lru_cache(None)
    def dp(v):
        if not any(v):
            return 0
        lower = max(max(v), (sum(x*y for x,y in zip(v, weights)) + k-1)//k)
        best = sum(v)
        i = next(i for i in range(n) if v[i])
        for _, p in by_pivot[i]:
            if all(v[j] for j in p):
                u = list(v)
                for j in p:
                    u[j] -= 1
                best = min(best, 1+dp(canonical(u)))
                if best == lower:
                    break
        return best
    return dp((f,)*n)

@lru_cache(None)
def optimum(b, k, h, f):
    return min((min_bins(w,k,f) for w in partitions(b,k,h)), default=10**100)

def formula(q,r,k,f,s,t):
    if t <= 1:
        return False
    if 2*r <= k and 2*s >= f:
        return True
    if t == 2:
        return False
    assert t == 3
    return ((3*r <= k and 3*s >= f) or
            (3*r <= 2*k and 3*s >= 2*f) or
            (q >= 2 and 4*r <= k and 4*s >= f))

def check():
    cases = 0
    for q,k,f in product(range(1,5), range(2,10), range(2,7)):
        for r in range(1,k):
            for t in (1,2,3):
                exact = optimum(q*k+r,k,q+t,f)
                for s in range(f):
                    predicted = formula(q,r,k,f,s,t)
                    assert (exact <= q*f+s) == predicted, (q,r,k,f,s,t,exact,predicted)
                    cases += 1
    print('Exact surplus 1/2/3 tests PASS:', cases, flush=True)
    peeled = 0
    for t,k,f in product(range(2,5), range(2,5), range(2,5)):
        for q in range(t+1,t+4):
            for r in range(1,k):
                q1 = min(q,t-(2*r>=k))
                orig = optimum(q*k+r,k,q+t,f)
                reduced = optimum(q1*k+r,k,q1+t,f)
                for s in range(f):
                    assert (orig <= q*f+s) == (reduced <= q1*f+s), (t,k,f,q,r,s,orig,reduced)
                    peeled += 1
    print('Independent kernel comparisons PASS:', peeled, flush=True)
    print('Optimum cache:', optimum.cache_info(), flush=True)

if __name__ == '__main__':
    check()
