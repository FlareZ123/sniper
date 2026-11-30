"""Exact finite corroboration of the affine-plane degree-three construction."""
from itertools import combinations, product
from math import comb

points = tuple(product(range(3), repeat=2))
# Direction d is represented by a nonzero normal vector. Its parallel
# lines are the level sets of the linear functional n dot p mod 3.
normals = ((1,0),(0,1),(1,1),(1,2))
vertices = {frozenset(c) for c in combinations(points,4)}
assert len(vertices) == comb(9,4)
for signs in product((1,2), repeat=4):
    Y = set()
    for (a,b),s in zip(normals,signs):
        lines = [{p for p in points if (a*p[0]+b*p[1])%3==j}
                 for j in range(3)]
        for j,L in enumerate(lines):
            for p in lines[(j+s)%3]:
                Y.add(frozenset(L|{p}))
    X = vertices-Y
    assert len(Y)==36 and len(X)==90
    for v in vertices:
        degree = sum(not (v&w) for w in Y)
        assert degree == (0 if v in Y else 2), (signs,v,degree)
        assert sum(not(v&w) for w in X)==(5 if v in Y else 3)
print("PASS: 16 affine direction orientations, 2016 vertexwise degree checks")
