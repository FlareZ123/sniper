#!/usr/bin/env python3
"""Finite arithmetic for the degree-seven, quartic-coefficient geometry."""
from itertools import product
# n=3a <= 16 by Bezout. Only nonmultiples of three branch.
chains = early = last = 0
for a in range(1,6):
    n=3*a
    chains+=1
    for j in range(1,n):
        if j%3==0: continue
        if j<=n-2:
            assert 3*min(j,a)-j>=2
            early+=1
        else:
            # If a simple strict factor meets E_(n-1), its valuation > a.
            assert 3*(a+1)-j==4
            last+=1
assert (chains,early,last)==(5,25,5)

# First-center count >=3 gives a nonnegative correction at every later
# center where >=2 coefficient strict transforms are still present.
profiles=0
for length in range(1,17):
    for first in (3,4):
        # The number of strict curves through successive free centers
        # is nonincreasing, so encode the drop times of the extra curves.
        for extra in product(range(1,length+1),repeat=first-2):
            counts=[2+sum(k>=j for k in extra) for j in range(1,length+1)]
            excess=0
            for j,m in enumerate(counts,1):
                excess+=m-2
                # Either exceptional branch status is a safe relaxation.
                assert excess-1>=0
            profiles+=1

lifts={(e,c) for e,c in product((1,3),range(1,4)) if e*c<=3 and c!=2}
assert lifts=={(3,1),(1,1),(1,3)}
assert all((d1,d2)==(2,2) for d1,d2 in product(range(3),repeat=2) if d1+d2>=4)
assert all((d1,d2)==(4,4) for d1,d2 in product(range(5),repeat=2) if 2*(d1+d2)>=15)
print(f'PASS chains={chains} early={early} last={last} multi-point profiles={profiles} lift types={len(lifts)}')
