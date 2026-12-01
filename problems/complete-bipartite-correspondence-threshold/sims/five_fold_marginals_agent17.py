#!/usr/bin/env python3
from itertools import permutations,combinations
from collections import defaultdict,Counter
P=list(permutations(range(5)));I=tuple(range(5))
def mul(a,b):return tuple(a[i] for i in b)
def typ(p):
    seen=set();c=[]
    for i in range(5):
        if i in seen:continue
        j=i;n=0
        while j not in seen:
            seen.add(j);n+=1;j=p[j]
        c.append(n)
    return tuple(sorted(c))
D={p for p in P if typ(p) in [(1,1,3),(2,3)]}
assert len(D)==40
ix={p:i for i,p in enumerate(P)}
masks={g:sum(1<<ix[mul(d,g)] for d in D) for g in P}
base=masks[I];rows=defaultdict(set)
for g in P:rows[typ(g)].add((base&masks[g]).bit_count())
expected={(1,1,1,1,1):{40},(1,1,1,2):{4},(1,1,3):{14},(2,3):{14},(5,):{10},(1,2,2):{16},(1,4):{16}}
assert dict(rows)==expected
assert Counter((base&m).bit_count() for m in masks.values())=={40:1,4:10,14:40,10:24,16:45}
other=[m for g,m in masks.items() if g!=I]
full=(1<<120)-1
assert all(base|a|b|c!=full for a,b,c in combinations(other,3))
sol=[(a,b,c,d) for a in range(6) for b in range(6) for c in range(6) for d in range(6) if a+b+c+d==5 and 6*b+10*c+12*d==20]
assert sol==[(3,0,2,0)]
for A in combinations(range(5),3):
    H=[g for g in P if all(g[i]==i for i in range(5) if i not in A)]
    assert len(H)==6 and all(sum((masks[g]>>i)&1 for g in H)==2 for i in range(120))
print('PASS: overlap table, all normalized four-center marginal exclusions, double-cover classification arithmetic and 10 subgroups')
