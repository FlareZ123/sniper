#!/usr/bin/env python3
"""Exhaustive diagnostic of the local classification in common-image-rank3-agent18.md."""
from itertools import product, combinations

def dot(a,b):
    return (a&b).bit_count()%2

# A=(a,b), the two columns; X=(u,v), the two rows.
def admissible(A,X):
    a,b=A; u,v=X
    return ((1^dot(u,a))*(1^dot(v,b))) ^ (dot(u,b)*dot(v,a))

def kernel(A):
    a,b=A
    return {w for w in (1,2,3) if ((a if w&1 else 0)^(b if w&2 else 0))==0}

X=(1,2)
all_A=list(product(range(8),repeat=2))
allowed=[A for A in all_A if admissible(A,X)]
assert len(all_A)==64 and len(allowed)==24
compatible=0
for A,B in combinations(allowed,2):
    # ell outside row span of X = {4,5,6,7}; v in W nonzero.
    if all(any(admissible(A,(1^(ell if v&1 else 0),2^(ell if v&2 else 0))) and
                   admissible(B,(1^(ell if v&1 else 0),2^(ell if v&2 else 0)))
                   for v in (1,2,3)) for ell in (4,5,6,7)):
        compatible+=1
        assert A==(0,0) or B==(0,0) or kernel(A)&kernel(B)
assert compatible==32
print("PASS: 64 restrictions, 24 admissible, 276 pairs, 32 compatible; local classification")
