#!/usr/bin/env python3
"""Exhaustive invariant-triple capacity census; no solver dependency."""
from itertools import combinations, product
from collections import Counter
U=range(7)
triples=[sum(1<<x for x in t) for t in combinations(U,3)]
elts={t:tuple(x for x in U if t>>x&1) for t in triples}
families=set()
for f in product(*(tuple(y for y in U if y!=x) for x in U)):
    families.add(tuple(t for t in triples if all(t>>f[x]&1 for x in elts[t])))
assert len(families)==862, len(families)
def capacity(F,G):
    witnesses=[set() for _ in U]
    for s in F:
        for a in G:
            if not s&a:
                k=(127^s^a).bit_length()-1
                witnesses[k].add(s)
    return sum(1+any((127^(1<<k)^s) in w for s in w)
               for k,w in enumerate(witnesses) if w)
hist=Counter()
fams=sorted(families)
for i,F in enumerate(fams):
    for G in fams[i:]:
        hist[capacity(F,G)]+=1
print('families',len(fams),'pairs',sum(hist.values()),'histogram',sorted(hist.items()))
assert hist=={0:189603,1:100275,2:49210,3:31500,4:1365},hist
assert capacity((7,11,112),(7,11,112))==4
print('invariant-triple capacity <=4 verified')
