from fractions import Fraction
from itertools import combinations

triangles = [tuple(map(int, s)) for s in """123 125 128 134 137 146 158 167
235 246 248 267 278 345 367 368 378 457 478 567 568""".split()]
vertices = range(1, 9)
edges = list(combinations(vertices, 2))
incidence = {e: sum(set(e) <= set(t) for t in triangles) for e in edges}
assert sorted(incidence.values()).count(2) == 22
assert sorted(incidence.values()).count(3) == 5
assert sorted(incidence.values()).count(4) == 1
assert all(incidence[e] >= 2 for e in edges)
missing = [f for f in combinations(vertices, 3) if f not in triangles]
assert len(missing) == 35
assert all(any(f not in triangles for f in combinations(q, 3))
           for q in combinations(vertices, 4))

rows = list(combinations(range(2, 9), 2))
cols = triangles[:]
M = [[sum((1 if i % 2 == 0 else -1)
          for i in range(3) if t[:i] + t[i+1:] == e)
      for t in cols] for e in rows]

def determinant_fraction(A):
    A = [[Fraction(x) for x in row] for row in A]
    n = len(A)
    sign = 1
    det = Fraction(1)
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c]), None)
        if p is None:
            return Fraction(0)
        if p != c:
            A[c], A[p] = A[p], A[c]
            sign = -sign
        pivot = A[c][c]
        det *= pivot
        for r in range(c + 1, n):
            factor = A[r][c] / pivot
            for j in range(c + 1, n):
                A[r][j] -= factor * A[c][j]
            A[r][c] = 0
    return sign * det

assert len(M) == 21 and all(len(row) == 21 for row in M)
assert determinant_fraction(M) == -1

# Independently replay the unit-pivot elimination.
for tri in cols[:]:
    if tri[0] == 1:
        edge = tuple(tri[1:])
        ri = rows.index(edge)
        ci = cols.index(tri)
        assert M[ri][ci] == 1
        assert sum(M[r][ci] != 0 for r in range(len(rows))) == 1
        rows.pop(ri)
        cols.pop(ci)
        M.pop(ri)
        for row in M:
            row.pop(ci)
for edge, tri in [((3,5),(2,3,5)), ((4,5),(3,4,5)), ((3,6),(3,6,7))]:
    ri, ci = rows.index(edge), cols.index(tri)
    assert M[ri][ci] == 1
    assert sum(v != 0 for v in M[ri]) == 1 or sum(M[r][ci] != 0 for r in range(len(rows))) == 1
    rows.pop(ri)
    cols.pop(ci)
    M.pop(ri)
    for row in M:
        row.pop(ci)
expected = [
[1,1,0,0,0,0,0,0,0,0],[-1,0,1,0,0,0,0,0,0,0],
[0,0,-1,1,0,0,0,0,0,0],[0,0,0,0,-1,-1,0,0,0,0],
[0,0,0,0,0,0,-1,1,0,0],[0,1,0,0,0,0,0,-1,0,0],
[0,0,0,0,0,0,0,0,1,1],[0,0,0,0,0,0,1,0,-1,0],
[0,0,0,0,1,0,0,0,0,1],[0,0,0,1,0,1,0,1,0,0]]
assert M == expected
assert rows == [(2,4),(2,6),(2,7),(3,8),(4,7),(4,8),(5,6),(5,7),(6,8),(7,8)]
assert cols == [(2,4,6),(2,4,8),(2,6,7),(2,7,8),(3,6,8),(3,7,8),(4,5,7),(4,7,8),(5,6,7),(5,6,8)]
assert determinant_fraction(M) == -1
print("independent exact seed audit PASS: incidence, 35 minimal nonfaces, no tetrahedra, 21x21 det=-1, 11 unit pivots, final 10x10 det=-1")
