#!/usr/bin/env python3
"""Exact arithmetic for the abstract one-corner obstruction."""
from fractions import Fraction
A=(57,49,38,27,16,3)
B=(57,49,33,27,16,5)
rows=(6,4,3,2,1,1)
L={(i,j):min(A[i],B[j],14 if i and j else 60)
   for i,n in enumerate(rows) for j in range(n)}
assert len(L)==17
assert max(11*(i+j)+l for (i,j),l in L.items())==60
V=sum(L.values())
M2=sum(l*(22*(i+j)+l) for (i,j),l in L.items())
assert (V,M2)==(404,32464)
assert Fraction(M2,120*V)==Fraction(2029,3030)>Fraction(2,3)
assert sum(l*(240-66*(i+j)-3*l) for (i,j),l in L.items())==-432
for q,r,s,expected in [(2,1,0,(269,135)),(2,0,1,(267,137)),(2,1,1,(216,188)),(4,1,0,(203,94,66,41)),(4,0,1,(206,96,61,41)),(4,1,1,(131,106,85,82)),(4,1,2,(136,80,133,55)),(4,2,1,(141,82,126,55)),(4,1,3,(117,93,99,95))]:
    mass=tuple(sum(l for (i,j),l in L.items() if (r*i+s*j)%q==k) for k in range(q))
    assert mass==expected
    assert len(set(mass))>1
distinct=origin=passes=0
for u in range(404):
    v=(390-u)%404
    starts=sorted(((i*u+j*v)%404,i,j) for i,j in L)
    if len({t for t,i,j in starts})!=17:
        continue
    distinct+=1
    gaps=[(starts[(k+1)%17][0]-t)%404 for k,(t,i,j) in enumerate(starts)]
    if gaps[0]!=57:
        continue
    origin+=1
    if all(L[i,j]==g for (_,i,j),g in zip(starts,gaps)):
        passes+=1
assert (distinct,origin,passes)==(368,2,0)
print("abstract obstruction exact; no circle realization")
