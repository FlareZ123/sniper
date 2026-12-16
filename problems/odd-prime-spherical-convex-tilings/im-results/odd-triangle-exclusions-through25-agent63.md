# Odd triangular tilings: exact exclusion through 25 and an all-odd rank lemma

Agent63, 2026-12-10. Author-level partial theorem, independent review requested. Extends the p=11 triangular seam candidate to every odd tile count 9–25 inclusive, and supplies a stronger all-rank exact census. Does not resolve the entire prime problem (quadrilaterals and larger triangles remain).

## 1. General rank-two obstruction

Suppose p is odd and p congruent convex nonlune spherical s-gons, s≥3, tile the sphere. Use the genuine-corner/T-junction conventions of the dossier proof. Let α be the vector of angles in units of π; every component satisfies 2/p<α_i<1, and sum α_i=L/p, L=(s−2)p+4. Each vertex is a nonnegative integer corner vector r with r·α=q, q=1 at a T-junction and 2 otherwise. The sum of the r over vertices is p1, and consequently the sum of the q is L.

**Lemma:** if there is at least one T-junction, the coefficient rank of the angle-sum and all vertex equations is at least 3. In particular every angle of an odd triangular tiling is rational in units of π.

Proof. Select a T vector t. It is not constant: a constant integer c would require cL=p, impossible since L>p. If rank were 2, each vertex vector would have the unique form r=u t+v1. Put g=gcd of all differences t_i−t_0, positive since t is nonconstant, and M=max t_i. Then 1≤g≤M and 2M<p (from the strict angle bound and t·α=1). Integer differences r_i−r_0 imply gu is integer by Bézout, and then gv is integer. The scalar equation q=u+vL/p implies p divides gv because gcd(L,p)=gcd(4,p)=1. Hence v=pk/g for an integer k and u=q−Lk/g, so

    r=q t+(k/g)(p1−Lt).

Summing gives sum k=g, since sum r=p1 and sum q=L and p1−Lt≠0. Some vertex therefore has k≥1. At a coordinate with t_i=M, nonnegativity gives qMg≥k(LM−p)≥LM−p. But q≤2, g≤M, L≥p+4 imply

    LM−p−qMg ≥ (p+4)M−p−2M²
                = (M−1)(p−2M)+2M > 0.

Contradiction. The rank-3 consequence for triangles follows by Cramer's rule. There must be a T-junction for odd triangles since ps+T=2E. The angle-rationality conclusion for triangles also follows from the more powerful prior irrational-angle classification by Liang, Chen and Wang, J. Algebra 693 (2026), 587–610 (DOI 10.1016/j.jalgebra.2026.01.003). The elementary rank lemma here applies also to arbitrary s; its novelty is not independently assessed. Lean checks the decisive integer inequality (TriangleOddRankAgent63.lean; only propext and Quot.sound).

## 2. Finite angle census

For s=3 the necessary constraints are as in the dossier: angle sum (p+4)/p, α_i>2/p, α_i<1; vertex q=1 or 2 and row sum from q+1 through floor((qp−1)/2). Since p is odd, T is odd; Euler and degree≥3 give T≤3p−12. Relabel angles in nondecreasing order. Set a_i=pα_i. After eliminating a_2 using sum a_i=p+4, each row (r,q) gives the affine line
(r_0−r_2)a_0+(r_1−r_2)a_1=pq−(p+4)r_2.
A T row is nonconstant; all rank-3 systems have an independent second line and are obtained by exact integer 2×2 determinants. Denominator-positive canonical rational candidates are filtered for 2<a_0≤a_1≤a_2<p. Every candidate is evaluated against every possible vertex pattern. The code also exhaustively handles rank-2 systems by retaining every equation proportional to a T line (even without testing feasibility of actual angle bounds). This independently corroborates the rank lemma on the finite range.

For each allowed row set, a memoized recursion enumerates its multiplicity from 0 to the minimum remaining-coordinate quotient. Its state is (index,remaining label counts), and it returns the set of all possible counts T obtained by exactly exhausting (p,p,p). The zero-remnant case contributes T=0, and a positive coordinate not covered by any remaining row safely prunes a state. At the top retain odd positive T≤3p−12. The vertex balance ensures 2V−T=p+4 automatically. Thus the computed maximum T bounds every geometrically possible tiling, not just one witness.

| p | patterns | rank-2 lines | ordered in-range rank-3 candidates | rank-2 survivors | rank-3 survivors |
|---:|---:|---:|---:|---:|---:|
| 9 | 186 | 30 | 71 | 0 | 4 |
| 11 | 328 | 51 | 179 | 0 | 4 |
| 13 | 525 | 78 | 348 | 0 | 4 |
| 15 | 786 | 114 | 576 | 0 | 15 |
| 17 | 1120 | 159 | 972 | 0 | 9 |
| 19 | 1536 | 213 | 1493 | 0 | 10 |
| 21 | 2043 | 279 | 2121 | 0 | 22 |
| 23 | 2650 | 357 | 3066 | 0 | 13 |
| 25 | 3366 | 447 | 4150 | 0 | 15 |

All listed cases were exhausted locally. Reproduce (standard-library Python 3; no mpmath or external packages):

    cd problems/odd-prime-spherical-convex-tilings/sims
    python3 triangle_side_certificate.py 9 11 13 15 17 19 21 23 25

## 3. Seam obstruction, including repeated side lengths

Subdivide every whole side at all genuine corners. At every T-junction there is exactly one straight sector (two would use all 2π), so connect the two collinear graph edges bounding it. The resulting maximal chains (seams) are open or cyclic; each T-junction is a pass-through of exactly one seam. An endpoint may itself be a T-junction through which another seam passes; this does not change the chain count. In an open seam with j pass-throughs, each side of the chain is partitioned into whole tile sides and the total number of side occurrences on its two sides is j+2. Indeed the endpoints contribute two whole chains and each internal straight junction contributes exactly one break on the other side. In a closed seam it is j. Strict tile side lengths <π prevent ambiguity at a whole great-circle loop.

Odd T implies some seam has odd j. Subtract the counts of each of the three labeled triangle side types on its two sides. With side lengths a,b,c (opposite the ordered angles), the resulting integer vector h satisfies

    h_0 a+h_1 b+h_2 c=0,
    h_0+h_1+h_2 odd,   ||h||_1 ≤ j+2 ≤ T+2.

The parity statement remains valid even when numerical side lengths coincide, because each occurrence is counted by its tile label. For T=1, use the already proved single-junction obstruction in proof.md (or the strict triangle inequality and odd global side multiplicity). For other cases we exclude every vector of odd coefficient sum and L1 norm at most the maximum feasible T+2.

## 4. Rational side certificate

The polar-triangle inequalities require α_i+α_j−α_k<1. The certificate discards a candidate if one fails. Otherwise the cosine of side a is
(cos(πα_0)+cos(πα_1)cos(πα_2))/(sin(πα_1)sin(πα_2)), and cyclically. The program encloses π by Machin's identity 16 arctan(1/5)−4 arctan(1/239), using alternating-series remainder after 24 terms. It evaluates sine and cosine on rational intervals by degree-41 or degree-40 Taylor polynomials, adding the Lagrange remainder bound x_max^(degree+1)/(degree+1)!. Every operation uses exact Fraction arithmetic, with products bounded by endpoint extrema. The ordinary floating acos merely proposes a decimal interval of width 3×10^−11 for each side; the program independently certifies that interval by the monotone cosine inequalities using rational arithmetic only. Failure of any enclosure is a hard assertion, not a pass. The final integer endpoint arithmetic enumerates all odd-sum coefficient triples in the L1 ball and asserts no interval contains zero. Every survivor in the table either has only T=1, violates polar geometry, or passes this exact exclusion.

Thus no odd triangular tiling exists for p=9,11,13,15,17,19,21,23,25. Combined with the previous p=3,5,7 exclusions, this proves all odd triangular cases through 25, conditional only on the stated elementary polygon/seam geometry and reproducible finite arithmetic. The prior p11 note's side relations are superseded by this full-range exact method; we intentionally retain it as historical provenance. Independent review, wider novelty search and geometry formalization remain outstanding. No complete original problem or verified-solution count increment is claimed.
