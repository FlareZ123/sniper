#!/usr/bin/env python3
"""Exhaustive certificate for the three-column pattern-cover criterion."""
from itertools import combinations

P = 37
V = [
    (1,0,0), (0,1,0), (0,0,1),
    (1,1,0), (1,0,1), (0,1,1), (1,1,1),
]
EXPECTED = {
    frozenset((0,1,3)),
    frozenset((0,2,4)),
    frozenset((1,2,5)),
    frozenset((0,5,6)),
    frozenset((1,4,6)),
    frozenset((2,3,6)),
}

def rank_mod(rows):
    a=[[x % P for x in row] for row in rows]
    m=len(a); n=3; r=0
    for j in range(n):
        pivot=next((i for i in range(r,m) if a[i][j]),None)
        if pivot is None:
            continue
        a[r],a[pivot]=a[pivot],a[r]
        inv=pow(a[r][j],-1,P)
        a[r]=[(x*inv)%P for x in a[r]]
        for i in range(m):
            if i!=r and a[i][j]:
                q=a[i][j]
                a[i]=[(x-q*y)%P for x,y in zip(a[i],a[r])]
        r+=1
        if r==m:
            break
    return r

lines=set()
for ids in combinations(range(7),3):
    if rank_mod([V[i] for i in ids]) <= 2:
        lines.add(frozenset(ids))
assert lines == EXPECTED, (lines,EXPECTED)
assert all(rank_mod([V[i] for i in ids]) == 3
           for ids in combinations(range(7),4))
assert all(len(a & b)==1 for a,b in combinations(lines,2))

def two_plane_cover(mask):
    ids=[i for i in range(7) if mask>>i&1]
    for sub in range(1<<len(ids)):
        a=[ids[j] for j in range(len(ids)) if sub>>j&1]
        b=[ids[j] for j in range(len(ids)) if not(sub>>j&1)]
        if rank_mod([V[i] for i in a])<=2 and rank_mod([V[i] for i in b])<=2:
            return True
    return False

for mask in range(1<<7):
    size=mask.bit_count()
    assert two_plane_cover(mask) == (size<=5), (mask,size)

print("CUBE PLANES: exactly six dependent triples; all pairwise intersect, PASS")
print("TWO-PLANE COVER: subset of nonzero cube patterns coverable iff size <= 5, PASS")
