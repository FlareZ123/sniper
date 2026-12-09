"""Exact characteristic-free rank certificate for L(K_3,3), Agent 78.
No external packages; unit pivots are invertible over every field."""
from itertools import combinations
from math import comb, prod

n, k = 9, 4
edges = [(i,j) for i in range(n) for j in range(i+1,n)
         if i//3 == j//3 or i%3 == j%3]
matchings = [M for M in combinations(edges,k)
             if len({v for e in M for v in e}) == 2*k]
cols = [set(S) for S in combinations(range(n),k)]
A = [[prod(int(a in S)-int(b in S) for a,b in M) for S in cols]
     for M in matchings]
assert (len(edges),len(matchings),len(cols)) == (18,72,126)
count = 0
while True:
    pivot = next(((i,j) for i,r in enumerate(A)
                  for j,a in enumerate(r) if abs(a)==1), None)
    if pivot is None:
        break
    i,j = pivot
    p = A.pop(i)
    s = p[j]
    assert s in (-1,1)
    A = [[a-s*r[j]*b for l,(a,b) in enumerate(zip(r,p)) if l!=j]
         for r in A]
    count += 1
assert all(a==0 for r in A for a in r)
assert count == 38
print("PASS: 72 rows, 126 columns, 38 unit pivots, zero residual")
print("Every-field rank =",count,"; defect =",comb(n,k)-comb(n,k-1)-count)
