#!/usr/bin/env python3
"""Verify the strict multiple-excess counterexample using only XOR enumeration."""
from collections import Counter
from itertools import combinations

groups = [
    [(1,2,4,8),(1,2,4,16)],
    [(24,32,64,128),(24,32,70,134)],
    [(25,49,66,132),(25,54,69,131)],
    [(26,36,67,150),(26,36,71,150)],
    [(27,53,65,146),(27,48,68,146)],
    [(28,38,87,133),(28,38,87,135)],
    [(29,55,85,129),(29,52,85,130)],
    [(30,34,84,147),(30,34,82,149),(30,37,82,149),(30,33,81,149)],
    [(31,51,86,151),(31,50,86,151)],
]
def span(basis):
    out={0}
    for b in basis:
        out |= {x ^ b for x in out}
    assert len(out)==16
    return frozenset(out)

family=[(i,span(b)) for i,g in enumerate(groups) for b in g]
assert len(family)==20 and len({S for _,S in family})==20
hist=Counter()
for (i,S),(j,T) in combinations(family,2):
    sz=len(S & T)
    assert sz & (sz-1)==0
    assert (sz>1)==(i==j)
    hist[sz.bit_length()-1]+=1
assert hist=={0:176,2:3,3:11},hist
assert len(set.union(*(set(S) for _,S in family)))-1==223
assert sum(hist[a] for a in (1,2,3))==14
print("20 distinct four-spaces; 190 pair checks; histogram",dict(sorted(hist.items())))
print("14 intersecting pairs; 223 covered nonzero vectors")
