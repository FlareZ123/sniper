#!/usr/bin/env python3
"""Necessary rank-one signed-derivative support filter, not an orbit exclusion."""
from collections import Counter
from pathlib import Path
import sys
W=[sum(1<<j for j in range(12) if (w&(j+4)).bit_count()%2) for w in range(16)]
W=[w for w in W if w.bit_count()==6]
assert len(W)==12

def permitted(m,t):
 return m[t] in (1,2) and any((w>>t)&1 and
    all(m[g]<=1 for g in range(12) if g!=t and (w>>g)&1) and
    sum(m[g] for g in range(12) if (w>>g)&1) in ((6,) if m[t]==1 else (6,7))
    for w in W)

for name in sys.argv[1:]:
 c=Counter()
 for line in Path(name).read_text().splitlines():
  a,t=line.split();c[permitted(list(map(int,a)),int(t)-4)]+=1
 print(name,'rank1 impossible',c[False],'rank1 not excluded',c[True])
