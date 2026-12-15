"""Exact finite checks for scalar and Newton steps in J18 high-line lemma.
Not a search over affine configurations or a substitute for the geometric proof.
"""
from itertools import combinations_with_replacement
from math import comb

for h in range(1,5):
    seen=set()
    for xs in combinations_with_replacement(range(17),h):
        key=tuple(sum(pow(x,j,17) for x in xs)%17 for j in range(1,h+1))
        assert key not in seen
        seen.add(key)
    assert len(seen)==comb(16+h,h)
    print("Newton injectivity",h,len(seen))

for d in range(4):
    for J in range(0,19,2):
        for S in range(0,100,2):
            lo=d*d+11*d+30+S-J
            hi=d*d+15*d
            if lo<=hi:
                assert (d,J,S,lo)==(3,18,0,hi)
for a in range(13,17):
    for r in range(3,13):
        if 17+r<=a+11:
            j=17+r-a
            assert r<j<=11 and j<5+r
print("J18 scalar and finite Newton regressions PASS")
