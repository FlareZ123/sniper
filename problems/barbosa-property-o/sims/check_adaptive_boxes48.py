from itertools import permutations, combinations
from collections import Counter
from math import comb
from fractions import Fraction

# Exact conditional overlap count: prescribed old order is 0,...,h-1.
# For each deleted d-set, enumerate all extensions by d labelled new anchors
# and count each induced second order.  The bound is attained for contiguous
# deletions, with all new vertices in that same gap.
checks=0
for h in range(1,8):
    for d in range(1,min(h,9-h)+1):
        n=h+d
        ext=[p for p in permutations(range(n)) if tuple(x for x in p if x<h)==tuple(range(h))]
        for deleted in combinations(range(h),d):
            ds=set(deleted)
            counts=Counter(tuple(x for x in p if x not in ds) for p in ext)
            assert max(counts.values())<=comb(2*d,d)
            if deleted==tuple(range(d)):
                assert max(counts.values())==comb(2*d,d)
            checks+=len(counts)
print('conditional-overlap cells', checks)

# Integer- and rational-arithmetic checks of the local penalized drift.
drift=0
for r in range(1,17):
    for q in range(2,129):
        for banned in range(q//(2*r)+1):
            eta=Fraction(banned,q)
            assert r-Fraction(r-1,1)/(1-eta)>=Fraction(1,2)
            drift+=1
print('drift cells',drift)
