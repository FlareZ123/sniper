# Candidate exclusion of 11 congruent spherical triangles

**Status: provisional computational theorem; independent reproduction requested. Do not promote to established results until the census and seam argument are independently checked.**

The odd-prime spherical convex tiling problem has a useful next case at (p=11). This investigation targets only the triangular prototile case (s=3); it says nothing yet about quadrilateral prototiles.

## Necessary angle equations

Write the three tile angles in units of (pi) as
\[
\alpha_1,\alpha_2,\alpha_3>2/11,\qquad
\alpha_1+\alpha_2+\alpha_3=15/11.
\]
At an ordinary vertex, a nonnegative integer row (c=(c_1,c_2,c_3)) satisfies
\[
c\cdot\alpha=2,\qquad 3\le c_1+c_2+c_3\le10.
\]
At a T-junction, one straight angle is present and the genuine tile angles satisfy
\[
c\cdot\alpha=1,\qquad 2\le c_1+c_2+c_3\le5.
\]
Each angle label occurs exactly 11 times over all vertices. If (T) is the number of T-junctions and (V) the total number of vertices, Euler's formula gives
\[
2V-T=15.
\]
Since (33+T=2E), (T) is odd. The census script enumerates all row patterns, all possible independent equation bases (retaining rank-deficient cases conservatively), and the exact multiplicity constraints.

A preliminary run suggested four full-rank candidate angle triples and no rank-deficient survivor. The candidate incidence patterns to check are:

| Angles (in units of (pi)) | T-junction row(s) | Ordinary rows |
|---|---|---|
| ((4,5,6)/11) | ((0,1,1)\times9) | ((3,2,0)\times1, (4,0,1)\times2) |
| ((5,11,14)/22) | ((0,2,0)\times3) | ((1,1,2)\times5, (6,0,1)\times1) |
| ((6,10,14)/22) | ((2,1,0)\times3) | ((0,3,1)\times1, (1,1,2)\times5) |
| ((5,6,19)/22) | ((2,2,0)\times3) | ((0,1,2)\times5, (5,0,1)\times1) |

The scripts are the authoritative check: `sims/p11_triangle_census.py` must be rerun and its rank distribution and witnesses inspected. In particular, any rank-deficient survivor invalidates the claimed four-case reduction.

## Seam obstruction conditional on the census

For each candidate, the three angles are distinct, so the spherical side lengths (a,b,c) are pairwise distinct. Since (T) is odd, at least one seam contains an odd number (j) of pass-through T-junctions.

For an open seam, the whole tile sides along its two sides form two chains with equal total length and (j+2) side occurrences in total. For a closed seam, the total number of side occurrences is (j), with each side partitioned cyclically. In either case, if (j) is odd, the two sides contain different numbers of tile sides. Since (a,b,c) are distinct, their multiplicity vectors differ. Equality of the two chain lengths therefore gives a **nonzero** integer relation
\[
r a+s b+t c=0
\]
with
\[
|r|+|s|+|t|\le j+2\le T+2\le11.
\]
(The closed-seam bound is even smaller.)

The side-relations script certifies rational intervals for the three spherical side lengths in each candidate using the spherical law of cosines and interval cosine comparisons. It then checks all 2046 nonzero integer triples with (L^1)-norm at most 11 using exact rational interval arithmetic. No interval contains zero. Thus, conditional on the exact angle census and seam decomposition, each of the four cases is impossible.

## Review checklist

1. Re-run the exact census; verify the pattern bounds, RREF span test, DP, rank-deficient cases, and all four incidence witnesses.
2. Check that every T-junction lies on exactly one maximal seam and that the open/closed seam side-occurrence counts are correct.
3. Re-run the interval certificate; independently check the spherical-law-of-cosines side order and the rational interval endpoints.
4. Only after these checks should the triangular (p=11) case be promoted to an established partial theorem.

Files:
- `sims/p11_triangle_census.py` — exact rational angle/vertex census.
- `sims/p11_triangle_side_relations.py` — interval-certified side relation exclusion.
- `sims/p11_triangle_relations.lean` — Lean kernel check of the finite rational interval arithmetic (conditional on the side interval bounds).
