#!/usr/bin/env python3
"""Independent descending-rank exact DP, C5 length 13."""
from functools import lru_cache

U = '2430124100133'
V = '4312304100224'
ARCS = [(i, (i+e)%5) for i in range(5) for e in (1,-1)]
EXPECTED = [(1,-4),(-6,3),(-5,-2),(0,-2),(-2,-2),(-2,-2),(-1,0),(-1,-2),(-2,-3),(-2,-9)]

def defect(word, observer, target):
    n = len(word)
    own = sum(1<<t for t,w in enumerate(word) if int(w)==observer)
    other = sum(1<<t for t,w in enumerate(word) if int(w)==target)
    full = (1<<n)-1
    assert other
    pred = [own & ((1<<t)-1) for t in range(n)]
    @lru_cache(None)
    def go(used):
        if used == full:
            return 0
        rank = n-used.bit_count()
        best = -10**9
        for t in range(n):
            b = 1<<t
            if used & b or pred[t] & ~used:
                continue
            if b & own:
                delta = -rank
            elif b & other and other & ~(used|b):
                delta = rank
            else:
                delta = 0
            best = max(best, delta+go(used|b))
        return best
    return go(0), go.cache_info().currsize

def main():
    states = 0
    for a,b in ARCS:
        u,s = defect(U,a,b); v,t = defect(V,a,b)
        states += s+t
        assert (u,v) == EXPECTED[ARCS.index((a,b))]
        print(f'{a}->{b}: {u:3} {v:3}')
    print('descending-rank exact DP states:',states)
    print('PASS: all 20 exact maxima')

if __name__ == '__main__':
    main()
