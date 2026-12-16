"""Witness for the R-empty forced-positive three-vertex class.
Run python3 triangle-r0-witness.py; pure integer checks.
"""
from itertools import combinations
C = [
(6,6,6),(6,5,4),(6,3,2),(5,4,6),(5,3,1),
(4,6,5),(4,4,4),(4,3,0),(3,2,6),(3,1,5),(3,0,4),
(2,6,3),(2,2,2),(2,1,0),(1,5,3),(1,0,2),
(0,4,3),(0,2,1),(0,0,0)]
assert len(set(C)) == 19
assert all(len(x)==3 and all(0<=a<7 for a in x) for x in C)
for x,y in combinations(C,2):
    p=sum(a>b for a,b in zip(x,y))
    m=sum(a<b for a,b in zip(x,y))
    assert p+m>=2
    assert not (p==m==1)
assert 19**2 > 7**3
print("19 admissible words; log_7(19)>3/2")
