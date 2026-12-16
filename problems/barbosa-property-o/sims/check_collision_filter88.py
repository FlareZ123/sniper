"""Exact small arithmetic and strict autocorrelation-filter examples."""
from itertools import combinations
def check(H,n):
    A={s for s in range(1,1<<n) if sum((e&s)==s for e in H)%2}
    U={r for r in A if any(not(r&e) for e in H)}
    return [(r,len(A),len(A&{s^r for s in A})) for r in sorted(U)
            if len(A)-len(A&{s^r for s in A})>16]
E=[sum(1<<i for i in s) for s in combinations(range(8),4)]
H=[E[i] for i in [0,1,5,14,16,19,34,36,39,45,54,60,63,67]]
bad=check(H,8)
assert (1,40,12) in bad
print('strict second filter:',bad)
opts={(c,p,14-c-2*p) for c in range(1,7,2) for p in range(7-c)
      if c+2*p>=6 and 14-c-2*p in (1,3,5,9)}
assert opts=={(1,4,5),(1,5,3),(3,3,5)}
print('odd pair options:',sorted(opts))
