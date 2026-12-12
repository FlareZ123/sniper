"""Exact incidence/rank certificate for the weighted Wu obstruction.
The link-homology certificate is wu_interior_certificate90.py.
"""
from itertools import combinations
from fractions import Fraction

V = frozenset(range(12))
REPS = ((0,1,2,3,4,7),(0,1,2,3,4,8),(0,1,2,3,6,8),
        (0,1,2,4,5,8),(0,1,2,4,7,9),(0,2,5,7,8,9))
L = {frozenset((a*i+b)%13 for i in rep)
     for rep in REPS for a in (1,3,9) for b in range(13)}
F = {V-f for f in L if 12 not in f}
E = {frozenset(e) for e in combinations(V,4)
     if not any(set(e)<=f for f in L)}
T = {frozenset(t) for t in combinations(V,3)
     if not any(set(t)|{12}<=f for f in L)}
assert (len(L),len(F),len(E),len(T)) == (156,84,126,56)
for H,sz,deg in ((F,6,42),(E,4,42),(T,3,14)):
    assert all(len(e)==sz for e in H)
    assert all(sum(i in e for e in H)==deg for i in V)
assert all(any(e<=set(u) for e in E) for u in combinations(V,7))

def det(a):
    a = [list(map(Fraction,row)) for row in a]
    out = Fraction(1)
    for i in range(len(a)):
        j = next((j for j in range(i,len(a)) if a[j][i]),None)
        if j is None: return 0
        if i!=j:
            a[i],a[j]=a[j],a[i]
            out=-out
        p=a[i][i];out*=p
        for j in range(i+1,len(a)):
            w=a[j][i]/p
            for k in range(i,len(a)):
                a[j][k]-=w*a[i][k]
    return out

def gram(H):
    return [[sum(i in e and j in e for e in H) for j in range(12)]
            for i in range(12)]
assert det(gram(F)) == 82615457662746624
assert det(gram(T)) == 6723263156148
# Direct finite integer sanity check; Lean file verifies all arithmetic symbolically.
for s in range(12,24):
    assert 25*(13+2*((s-1)//2)) < 37*(s+7-(s-1)//4)
print('PASS: all family counts/degrees, 792 seven-set covers, two exact Gram determinants, 12 middle-budget cases')
