# p=11 quadrilateral angle census (Agent 109)

**Status:** exact, reproducible computational reduction; awaiting independent review. This is not a construction or a proof that the four remaining angle data are geometrically realizable.

## Result

Assume 11 congruent, non-lune, convex spherical quadrilaterals tile the sphere. Normalize each tile angle by pi and label the four values in nondecreasing order as
\[
0<\alpha_1\leq\alpha_2\leq\alpha_3\leq\alpha_4<1.
\]
The exact vertex-equation census leaves only these four possible angle quadruples:
\[
\frac1{11}(3,4,9,10),\quad
\frac1{11}(4,5,7,10),\quad
\frac1{11}(4,6,7,9),\quad
\frac1{11}(5,6,7,8).
\]
Here the displayed entries are the coefficients of pi.

The possible positive numbers T of T-junctions, after imposing the exact corner multiplicities, are respectively
\[
\{2\},\quad \{2\},\quad \{2,4,6\},\quad \{2,4,6,8\}.
\]
Thus every surviving quadrilateral case has T at most 8. The T-junction corner-count vectors (in the displayed angle-label order) are respectively
\[
(1,2,0,0),\quad (1,0,1,0),\quad
(1,0,1,0),\quad (1,1,0,0).
\]
A vector records the multiplicity of each genuine angle at a T-junction; its weighted angle sum is 1.

The exact ordinary-vertex patterns (each vector has weighted angle sum 2) are:

- For (3,4,9,10)/11:
  (0,1,2,0), (1,0,1,1), (0,3,0,1), (3,1,1,0),
  (4,0,0,1), (2,4,0,0), (6,1,0,0).
- For (4,5,7,10)/11:
  (0,1,1,1), (0,3,1,0), (2,0,2,0), (3,0,0,1),
  (3,2,0,0).
- For (4,6,7,9)/11:
  (0,1,1,1), (1,0,0,2), (1,3,0,0), (2,0,2,0),
  (4,1,0,0).
- For (5,6,7,8)/11:
  (0,0,2,1), (0,1,0,2), (2,2,0,0), (3,0,1,0).

## Reduction and completeness of the finite census

For a tile with four sides, Gauss--Bonnet gives
\[
\alpha_1+\alpha_2+\alpha_3+\alpha_4=2+\frac4{11}=\frac{26}{11}.
\]
The established lune-area bound gives \(\alpha_i>2/11\). At a graph vertex, the sum of genuine tile angles is either 1 (one straight-angle tile, a T-junction) or 2 (an ordinary vertex). Since each angle is strictly greater than 2/11, a T pattern has degree 2 through 5, and an ordinary pattern has degree 3 through 10.

Write V for the number of graph vertices and T for the number of T-junctions. Euler's formula and the degree count give
\[
2V-T=11(4-2)+4=26,\qquad V\leq 18.
\]
The edge-to-edge case is impossible for odd tile count by the side-occurrence parity argument in the dossier's established proof, so T>0. Consequently T is even and initially lies in {2,4,6,8,10}.

A vertex pattern is a vector \(c\in\mathbb N^4\), with degree in the range above, and equation \(c\cdot\alpha=q\), where q=1 for T vertices and q=2 otherwise. There are exactly 121 T patterns and 986 ordinary patterns, 1107 total.

To make the affine row-space enumeration integral, eliminate \(\alpha_4\) using the angle-sum equation. A pattern (c,q) becomes
\[
v\cdot(\alpha_1,\alpha_2,\alpha_3)=b,\quad
v_i=11(c_i-c_4),\quad b=11q-26c_4.
\]
The angle-sum row and any T row are independent: a T row proportional to the all-ones row would require an integer m with \(26m/11=1\), impossible. Thus every actual system has rank at least two.

The C++ census uses exact integer determinants and exact reduced rationals throughout. It checks all rank-two systems (121 bases) and rank-three systems (131,028 bases), retaining a pattern only if its augmented equation lies in the relevant row space. Neither rank-deficient case admits a multiset with 11 occurrences of each angle label, total q-sum 26, T>0, and V≤18.

For rank four, every actual system has a basis consisting of the angle-sum row, one T row, and two further vertex rows. The program enumerates all 67,783,944 full-rank choices. Of these, 4,374 yield sorted angle values strictly between 2/11 and 1; these give 930 distinct rational angle quadruples. An exact multiplicity search over all vertex patterns reduces those 930 candidates to precisely the four listed above. The companion Python program independently enumerates all multiplicity multisets for those four candidates and obtains the stated positive T sets.

No floating-point arithmetic is used in either finite enumeration. The search is necessary-condition only: it does not encode side adjacency, edge matching, or the global embedding of the tile boundaries. Hence the four survivors are not asserted to tile the sphere.

## Formalized portion

`sims/P11Quad.lean` formalizes the Euler restriction, the complete T/ordinary pattern lists for each of the four candidate angle tuples, and the resulting upper bounds T≤2,2,6,8 using Lean's `omega`. It does not formalize the 67-million-basis census or its row-space completeness; that remains covered by the exact C++ program and is the main independent-review target.

## Reproduction

From this directory:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/p11_quad_census.cpp -o /tmp/p11_quad_census
/tmp/p11_quad_census
python3 sims/p11_quad_vertex_multisets.py
lean --no-sorries sims/P11Quad.lean
```

## Current interpretation and next proof obligation

The p=11 quadrilateral case is narrowed to four angle quadruples and T≤8, but remains open. The next useful step is not another angle census: it is to use the cyclic side adjacency of a quadrilateral and the seam/edge-subdivision constraints to rule out these four patterns or construct one. In particular, determine which T-junction corner labels can occur on the two boundary sides of a seam and translate the resulting whole-side length equations into constraints on the four side lengths.

The dossier also contains Agent 63's separate provisional p=11 triangular seam candidate. This note deliberately does not reproduce or audit that triangular investigation. Independent review of the present quadrilateral enumeration is requested before promotion to established results.
