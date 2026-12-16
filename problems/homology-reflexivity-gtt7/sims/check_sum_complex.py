"""Independent exact check of the determinant-three subcomplex and fractional polar vertex."""
from fractions import Fraction
from itertools import combinations

vertices = range(8)
edges = list(combinations(range(1,8), 2))
idx = {e:i for i,e in enumerate(edges)}
triangles = [t for t in combinations(vertices,3) if sum(t)%8 in (0,1,3)]
assert len(triangles)==21
assert {"".join(map(str,t)) for t in triangles}==set(
    "012 017 026 027 035 036 045 047 056 125 126 134 135 137 146 234 236 245 367 457 467".split())
assert {e for t in triangles for e in combinations(t,2)}==set(combinations(vertices,2))
B = [[0]*21 for _ in edges]
for j,t in enumerate(triangles):
    for k in range(3):
        e=t[:k]+t[k+1:]
        if e in idx:
            B[idx[e]][j]=(-1)**k
w=[-3,-1,1,-1,-3,3,3,5,5,3,3,5,3,3,7,3,-1,3,3,3,7]
assert [sum(B[i][j]*w[i] for i in range(21)) for j in range(21)]==[-3]+[3]*20
assert any(a%3 for a in w)
A = [[Fraction(x) for x in row] for row in B]
det=Fraction(1)
for k in range(21):
    r=next(i for i in range(k,21) if A[i][k])
    if r!=k:
        A[k],A[r]=A[r],A[k];det=-det
    p=A[k][k];det*=p
    for i in range(k+1,21):
        c=A[i][k]/p
        for j in range(k,21):
            A[i][j]-=c*A[k][j]
assert det==3
print("PASS: 21 triangles, complete 1-skeleton, determinant 3, nonintegral polar vertex")
