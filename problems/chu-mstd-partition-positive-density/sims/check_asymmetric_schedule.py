#!/usr/bin/env python3
"""Finite regressions for the asymmetric schedule; not the universal proof."""
from itertools import product
A = {0, 2, 5}
P = {0, 1, 2, 5}
assert [sum((q-a)%10 in A for a in A) for q in range(10)] == [2,0,2,0,1,2,0,2,0,0]
def first(x,left):
    return x in ({0,1,6} if left else {0,1,5,7}) if x < 8 else (x-8)%8 in P
checks = 0
for M in (128,136,160,192):
    period=10*M
    S={a*M+b for a in A for b in range(M)}
    for r in range(period):
        fav={x for x in S if (r-x)%period not in S}
        assert len(fav)>=M
        for left,c in product((False,True),repeat=2):
            assert sum(first(x,left)==c for x in fav)>=M//4
        for left in (True,False):
            seed=({0,1,2,4} if left else {0,1,3}) | set(range(7,M))
            assert len(fav & (seed | (S-set(range(M)))))>=M//4
        checks+=7
    for left in (True,False):
        seed=({0,1,2,4} if left else {0,1,3}) | set(range(7,M))
        fixed=seed | (S-set(range(M)))
        sums={x+y for x in fixed for y in fixed}
        assert set(range(7,7*M-1))-{2*M-1,4*M-1} <= sums
        assert all(M<=2*M-1-x<2*M for x in range(7,M))
        assert all(M<=4*M-1-x<2*M for x in range(2*M,3*M))
        for c in (True,False):
            old={x for x in range(period) if first(x,left)==c}
            assert set(range(32,2*period-15)) <= {x+y for x in old for y in old}
        checks+=5
    for s in range(100*M,120*M+1,19):
        for a in (6*M,10*M):
            good=sum(x%period not in S and (s-x)%period not in S for x in range(a,(s+1)//2))
            assert 10*good>=s
            checks+=1
print(f'PASS: {checks} exact asymmetric-schedule regression checks')
