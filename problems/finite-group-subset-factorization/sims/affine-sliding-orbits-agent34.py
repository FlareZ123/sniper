#!/usr/bin/env python3
"""All 93 row-space orbits for the alpha=X contiguous window over F_128."""
from itertools import combinations
s=7
Q=127
poly=131
V=[1]
for _ in range(1,Q):
    a=V[-1]<<1
    if a>>s:
        a^=poly
    V.append(a)
assert len(set(V))==Q
seen=set()
count=0
for piv in combinations(range(s),3):
    free=[(i,j) for i in range(3) for j in range(piv[i]+1,s)
          if j not in piv]
    for bits in range(1<<len(free)):
        rows=[1<<x for x in piv]
        for k,(i,j) in enumerate(free):
            if bits>>k&1:
                rows[i]|=1<<j
        span=frozenset([0,*rows,rows[0]^rows[1],rows[0]^rows[2],
                        rows[1]^rows[2],rows[0]^rows[1]^rows[2]])
        if span in seen:
            continue
        count+=1
        L=[sum(((r&v).bit_count()%2)<<i for i,r in enumerate(rows))
           for v in V]
        print(*rows,*L)
        orbit=set()
        for h in range(Q):
            S=frozenset(sum(((r&V[(h+i)%Q]).bit_count()%2)<<i
                            for i in range(s)) for r in span)
            orbit.add(S)
        assert len(orbit)==127 and not (seen&orbit)
        seen.update(orbit)
assert count==93 and len(seen)==11811
