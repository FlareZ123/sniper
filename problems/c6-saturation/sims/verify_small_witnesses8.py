#!/usr/bin/env python3
"""Literal independent six-vertex-tuple check of four upper witnesses."""
from itertools import permutations, combinations

H=[(0,1),(1,2),(2,4),(0,3),(3,4),(3,5),(3,6),(5,6),(6,7),(4,7),(6,8),(4,8)]
W=[(0,1),(0,2),(0,5),(1,3),(2,3),(2,4),(2,9),(3,5),(4,6),(5,7),(5,10),(6,8),(7,9),(8,10)]
for n,E in [(9,H),(10,H+[(8,9)]),(11,W),(12,H+[(3,9),(9,10),(10,11),(4,11)])]:
    e={tuple(sorted(x)) for x in E}
    pairs={tuple(sorted((p[0],p[-1]))) for p in permutations(range(n),6)
           if p[0]<p[-1] and all(tuple(sorted((a,b))) in e for a,b in zip(p,p[1:]))}
    missing=set(combinations(range(n),2))-e
    print(n,len(e),len(pairs),len(pairs&e),len(missing-pairs),pairs==missing)
    assert pairs==missing
