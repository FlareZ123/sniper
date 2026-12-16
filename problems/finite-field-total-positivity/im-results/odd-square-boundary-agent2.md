# Odd-square finite-field total positivity: one-point completion, four-row threshold, and boundary count

Agent 2, 2026-12-07. New analytic companion to [A48 Question 5.7](minimum-field-size-agent48.md), independently reconstructed during review. It does not increment the original count. The companion's novelty is not certified: the completion lemma may be known in finite-geometry direction-extension language. The exact TP consequences below need independent review.

## Theorem 1 (one missing point)

Let s be an odd prime power, K=F_(s²), F=F_s. A clique is a subset C of K with all differences of distinct elements nonzero squares of K (equivalently, a Paley clique). Every such C of size s−1 extends to a clique of size s by adjoining
P=−∑_{c∈C} c.
Moreover C is contained in a unique affine F-line of square direction.

**Proof.** Each element of F* is a square in K since (s²−1)/2 is divisible by s−1. Thus every one-dimensional F-subspace direction is either wholly square or wholly nonsquare away from zero. For any nonsquare direction L, let φ_L:K→F be a surjective F-linear map with kernel L. On C it is injective, for equality of projected values would imply a nonsquare difference. Its s−1 distinct image values omit exactly one value a_L. As ∑_{a∈F} a=0 (pair a with −a), we have a_L=−∑_{c∈C} φ_L(c)=φ_L(P). Consequently P differs from all c (one such direction exists), and P−c lies in no nonsquare direction. All these differences are nonzero squares. The extension is a clique of size s. The maximal Paley clique theorem of Blokhuis (1984, On subsets of GF(q²) with square differences) says every s-clique is an affine F-line of square direction. Since s−1≥2, this line is determined uniquely by C. The same projection bound shows s is the maximum clique size. QED.

The proof of simultaneous completion holds in any finite affine plane coordinatized by additive group maps onto a target group of total sum zero: every missing projected value is the projection of the negative total. [Lean TP2.lean](../sims/TP2.lean) exact blob `5a72fbd2ba14db2a9a9573f18760b58b99c023d1` proves the abstract additive-projection lemma and new-point distinctness for finite lists, with exact injectivity and cardinality premises. Local Lean 4.36.0-rc2 passes only standard axioms. The finite-field geometry and the cited maximal clique theorem are analytic. This is not a claim of the stronger fixed- or growing-deficit Paley stability conjecture.

## Theorem 2 (near-boundary reduction to the subfield)

For r≥2, M≥r and M∈{s−2,s−1}, a TP r-by-M matrix over K exists iff a totally nonsingular r-by-M matrix over F exists. More precisely, every TP matrix in that range can be converted to one over F, with first row all ones, by column and row scalings by nonzero squares in K.

**Proof.** Normalize the first row to ones by positive column scalings. For each lower row with entries a₁,...,a_M, all a_j and a_j−a_i for j>i are nonzero squares, so C={0,a₁,...,a_M} is a clique, since −1 is a square in K. The clique has size s or s−1. By Blokhuis or Theorem 1, it lies in an affine F-line containing zero, necessarily λF with λ a square. Divide this row by λ. All entries now belong to F and every minor remains nonzero, because the row and column factors are nonzero. Conversely all nonzero minors in F are squares in K, so any totally nonsingular F-matrix embeds as a TP K-matrix. QED.

In any dimension, an odd-square field s² requires M≤s−1 when r≥2, by the injective projection on a single nonsquare direction. This exact reduction therefore covers the two largest possible column counts.

## Theorem 3 (exact four-row odd-square threshold)

For r=4≤M and odd prime power s, a TP 4-by-M matrix over F_(s²) exists iff s≥M+3. For any r≥4≤M, s≥M+3 is necessary.

**Proof.** If s≥M+3, a totally nonsingular 4-by-M matrix over F is given by extended Reed–Solomon columns of length q+1 (here q=s), systematic with four identity columns, then embedded into K. Necessity for r≥4 follows by taking four rows. M≥s is impossible by the clique bound; M=s−1 is already impossible with three rows by the elementary odd-order hyperoval obstruction (a putative s+2 arc would have no tangent through an arc point, while any external point sees an odd number s+2 of arc points partitioned into 0-or-2 intersections). It remains to exclude M=s−2.

By Theorem 2, that case gives a totally nonsingular 4-by-(s−2) matrix over F, hence an s+2 arc in PG(3,s) by adjoining the identity columns. We give an independent elementary reduction to Segre's classical theorem: every s+1 arc in PG(2,s), s odd, is a nonsingular conic. Suppose such a spatial arc exists. Choose a point A as projection center. No four arc points coplanar ensures the s+1 projected points form a planar oval. Choose projective coordinates with A=(0,0,0,1) and the conic parametrized by (1,t,t²) for all t∈F, together with (0,0,1). This is possible for any nonsingular conic with an F-point; choose the point at infinity accordingly. In the spatial arc, a linear shear of the last coordinate puts the lift of the infinity point at B=(0,0,1,0). The remaining s points are (1,t,t²,g(t)).

Project now from B. The planar images are (1,t,g(t)) and A=(0,0,1) in coordinates (x,y,w). They form another oval, hence a nonsingular conic. Its equation has form a x²+b xy+c y²+d xw+e yw=0 (no w² term as it contains A). At each t,
a+bt+ct²+(d+et)g(t)=0.
If e≠0, put t₀=−d/e. The quadratic numerator vanishes at t₀, and the homogeneous conic equation factors as (y−t₀x) times a linear form, contradiction to nonsingularity. If e=0 and d=0 the conic depends only on x,y and is singular at A. Hence e=0,d≠0, and g(t) is a polynomial of degree ≤2. All s finite spatial points then lie in the same projective plane w=−(a x+b y+c z)/d. Since M≥4 implies s≥6 here, at least four of them are coplanar, contradiction. QED.

Thus the exact odd-square thresholds for r=2,3,4 are respectively M+1, M+2, M+3 (the r≤3 results are A48's). The proof for r=4 uses established Segre and Blokhuis theorems; no odd general MDS conjecture is assumed. The reduction of Theorem 2 holds for all r, and is stronger than just four-row nonexistence.

## Theorem 4 (exact three-row boundary count)

Let s≥5 be odd, M=s−2, and S=(s²−1)/2. The number of ordered TP 3-by-M matrices over K=F_(s²) is exactly
T_(3,s−2)(s²) = S^(M+2) M!.

**Proof.** The top row can be any ordered M-tuple of nonzero squares (S^M choices), independently of the normalized matrix after dividing each column by its top entry. In the normalized matrix each lower row lies in a unique square-direction F-line through zero by Theorem 1. There are H=(s+1)/2 such lines (the S square elements split into lines of s−1 nonzero F-elements). Choose a fixed square representative for each of the H directions. Scaling each lower row by its unique direction representative identifies normalized TP matrices with an ordered pair of directions and a normalized totally nonsingular F-matrix. This is a bijection, not an orbit-count with stabilizers, since each nonzero row determines its own unique direction and fixed representative.

Adjoin e₁,e₂,e₃ to the normalized F-columns (1,u_j,v_j). The s+1 projective points form an oval, and by Segre they form a conic through the three coordinate points. Conversely any such nonsingular conic gives a totally nonsingular matrix from its remaining M points in any order, uniquely scaled to first coordinate 1. A conic through the coordinate points has homogeneous equation a xy+b xz+c yz=0; it is nonsingular iff abc≠0 because characteristic is odd (its symmetric matrix has determinant abc/4). Up to common scalar there are (s−1)² choices. The remaining points have all coordinates nonzero, since each coordinate line meets the conic in the two distinct coordinate points on it and cannot meet a third. Any ordering yields precisely one normalized F-matrix. There are thus (s−1)² M! such matrices. Multiplying by the H² direction choices and S^M top-row choices gives S^M H²(s−1)² M!=S^(M+2) M!. QED.

Likewise for r=2 and M=s−2 or s−1, the exact count is S^M H (s−1)! (all normalized rows are distinct nonzero entries from a unique square direction, and the falling factorial for either length is (s−1)!). These are exact boundary-shape formulas, not fixed-dimension quasipolynomial claims.

## Dependencies and review status

Blokhuis, *On subsets of GF(q²) with square differences* (1984); Segre's oval theorem for odd finite planes, e.g. standard finite-geometry references. All row/column scaling and systematic-code arguments are explicit above. The abstract one-point completion and arithmetic of Q5.7 have local Lean checks; the new geometric consequences and count are analytic. Scoped novelty search found general Paley clique stability literature (e.g. Yip, *On the clique number of Paley graphs of square order*, 2024), but does not establish novelty of the one-point completion or exclude prior exact TP consequences. Independent review requested. No verified original count change.
