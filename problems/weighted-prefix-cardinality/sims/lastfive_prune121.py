#!/usr/bin/env python3
"""Rank-seven last-five multiplicity theorem; exact pruned automaton."""
import time
from collections import Counter
from functools import lru_cache
import rank_five_pareto121 as b

D=7
b.D=D
b.M=D-2
b.nonnegative=lru_cache(maxsize=200000)(b.nonnegative.__wrapped__)

@lru_cache(maxsize=None)
def rows(w,j):
    c=1 if j<=D-5 else 2
    if j==D:return ((w,),) if w<=c else ()
    u=1<<(D-j)
    return tuple((n,)+v for n in range(min(c,w//u)+1)
                 for v in rows(w-n*u,j+1))

b.rows=rows
Q=[b.ROOT]
seen={b.ROOT}
cnt=Counter()
t0=time.time()

for s in Q:
    for typ,t,v in b.successors(s):
        cnt[typ]+=1
        assert typ=='step',(typ,s,t,v)
        g,h=t
        # Safe terminal: max rank d-2, >=2 smallest residual coins,
        # signed degree <=d-2. Next demand has rank <=d-1 by the
        # leading-coefficient test, hence is payable. The next residual
        # is empty or reaches rank d-1: the two smallest coins cannot
        # both be paid while a larger coin survives (contiguous
        # inventory, descending greedy). All later demands are then
        # payable. This pruning does not assume literal UD.
        if len(g)==D-1 and g[-1]>=2 and len(h)<=D-1:
            cnt['prune']+=1
            continue
        if t not in seen:
            seen.add(t)
            Q.append(t)
            assert len(Q)<=58926

assert len(Q)==58926
assert cnt=={'step':8000187,'prune':7866106}
print('PASS rank7',len(Q),cnt,'seconds',time.time()-t0)
