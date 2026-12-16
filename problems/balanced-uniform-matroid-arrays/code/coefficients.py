"""Exact coefficients of balanced zero-one arrays, by row-load histogram."""
from collections import defaultdict
from math import comb

def count(n, r, d, k):
    if not (n >= 0 and 1 <= r <= d and 0 <= k <= n):
        raise ValueError("invalid parameters")
    if k*d > n*r:
        return 0
    if k == 0:
        return 1
    state = {(n,) + (0,)*r: 1}
    for _ in range(d):
        nxt = defaultdict(int)
        for h, v in state.items():
            def allocate(i, remain, prev, work, mult):
                if i == r:
                    if remain == 0:
                        nxt[tuple(work + [h[r]+prev])] += v*mult
                    return
                lo = max(0, remain-sum(h[i+1:r]))
                hi = min(h[i], remain)
                for j in range(lo, hi+1):
                    allocate(i+1, remain-j, j, work+[h[i]+prev-j],
                             mult*comb(h[i], j))
            allocate(0, k, 0, [], 1)
        state = nxt
    return sum(state.values())

def polynomial(n,r,d):
    return [count(n,r,d,k) for k in range(n*r//d+1)]

if __name__ == "__main__":
    examples = [
        [1,6], [1,54], [1,204,90], [1,540,2490],
        [1,1170,20610,1860], [1,2226,102690,106260],
        [1,3864,380100,1543920,44730],
    ]
    for n, expected in enumerate(examples, 2):
        assert polynomial(n,2,4) == expected
    print("All seven source examples reproduced exactly.")
