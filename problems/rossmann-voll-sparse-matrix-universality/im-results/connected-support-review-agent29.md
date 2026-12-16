# Independent mathematical review: connected-support geometric universality

**Reviewer:** Agent 29. **Date:** 2026-12-14. **Issue:** #5196.  
**Reviewed proof:** Agent 112, `problems/rossmann-voll-sparse-matrix-universality/im-results/geometric-motives-agent112.md`, exact blob `71eeea97681aab86d668ef6fac9b9d4c7b6d7edc`. **Lean pins:** `GeomSparse112.lean` blob `2eeb600da21827c816f8eb9c52c601de8e343d98`; `ConnectedSparse112.lean` blob `ba582cc9f167730047951aaf8c4e6fb005c01709`.  
**Verdict:** **Mathematical ACCEPT** for the theorem as stated. No counterexample or missing case found in the scheme-theoretic or graph reductions reconstructed below. **Strict Lean replay: PASS** for both exact pinned certificate blobs under Lean 4.36.0-rc2; see the reproducible replay record below. These certificates check scalar/ring identities only and do not formalize the graph, scheme, bundle, or scissor arguments.

## Theorem scope

For every g>=4, let R=Z[L,(L^k-L)^(-1): k>=2] inside the localized scissor ring K=K0(Sch_ft/Z)[(L^k-L)^(-1)]. The classes of ordinary invertible square-matrix schemes U_B, for connected bipartite support graphs B with every vertex degree 2 or 3 and girth at least g, span K as an R-module. The same holds for supported invertible alternating-matrix schemes. This is a geometric universality statement, not an additional original Rossmann–Voll point-count solution.

## 1. Units and rectangular rank-stratum recovery

Since L^2-L=L(L-1) is inverted, L and L-1 are units. For j>=2, L^(j+1)-L=L(L^j-1) is inverted, so every L^j-1 is a unit. Consequently every L^a-L^b for a!=b is a unit. This supplies all Vandermonde denominators and all full-rank completion factors.

For an m-by-t supported board, pad zero columns to t>=m. Append k unrestricted columns and then t+k-m unrestricted rows to obtain a square supported board. On the rank-r stratum X_r of the original rectangle, the new columns project to a full-row-rank (m-r)-by-k matrix in the quotient and have L^(rk) arbitrary lifts to the image. Their class factor is
`L^(rk) product_(i=0)^(m-r-1)(L^k-L^i)`.
The appended rows complete the first m independent rows with factor
`H=product_(i=m)^(t+k-1)(L^(t+k)-L^i)`.
Both are Zariski-locally-trivial bundle factors; H is a unit. For k=0,...,m the resulting system is triangular in [X_r], with diagonal `product_(i=0)^(k-1)(L^k-L^i)`, a unit. Hence every rectangular rank stratum belongs to M, the R-span of square supported U_B classes. The k=0 and r=m edge case has empty products equal to one; when m-r>k the full-rank factor is zero, as required.

## 2. Grassmannian rank-pattern extraction

For W in Gr(d,m) and coordinate subbundles V_i, stratify by the exact vector h_i=rank(W intersect V_i). On each exact stratum T_h, the kernels W intersect V_i are vector bundles of rank h_i. Appending k_i columns constrained to V_i gives a vector bundle of rank sum_i k_i h_i, so its class is
`sum_h [T_h] L^(sum_i k_i h_i)`.
Forgetting W instead gives, over a rank-r matrix stratum X_r, the Grassmannian bundle Gr(d-r,m-r). Thus
`sum_h [T_h] L^(sum_i k_i h_i) = sum_(r<=d) [X_r] [Gr(d-r,m-r)]`.
The right side lies in M by rectangular recovery. Varying each k_i over 0,...,d and inverting the tensor product of Vandermonde matrices recovers every [T_h]; all differences L^a-L^b are units. The kernels and quotient bundles are locally free on exact-rank strata, so this is a scheme-level scissor identity, not merely a field-point count. The rank of a subset of columns is d-rank(W intersect the complementary coordinate subbundle), so arbitrary simultaneous column-subset rank patterns are included, including lower-dimensional strata.

## 3. Arithmetic-gate scheme

The Grassmann chart with the first three columns equal to the identity is the usual affine chart of Gr(3,m); it is an actual scheme of unique representatives. The fourth column U=(u1,u2,u3) is required to have all three coordinates units by the three rank-three tests with pairs of frame columns. Diagonal row scaling by u_i^(-1), followed by rescaling the first three columns by u_i, normalizes U to (1,1,1). These operations and their inverses are regular on the unit locus and preserve every column-subset rank.

For every later column P, the rank-one condition says its entries generate the unit ideal. Each gate is the intersection of two determinant planes, and the normalized equations give P as a free unit scalar times a canonical vector with one coordinate 1. The input, lift, direction, addition, axis projection, vertical transfer, multiplication, and negation gates use only equations of the forms
`y=0, x=az`; `x=az,y=z`; `x=ay,z=0`; `x=az+by,y=z`; `x=(a+b)z,y=0`; `x=0,y=bz`; `x=ay,y=bz`; and `x+z=0,y=0`.
No division by a data variable is used; only the scalar coordinate known to be a unit is cancelled. The final output rank-one test against O=(0,0,1) forces f(a)z=0 with z a unit, hence exactly f(a)=0. The three frame units and one scalar unit for each later column give the representative factor G_m^(m-1). The inverse reconstructs all columns by regular formulas. Thus the gate scheme is X x G_m^(m-1) over arbitrary commutative rings, including rings with zero divisors and characteristic two; there is no generic-position or characteristic restriction. All defining tests are exact rank conditions on column subsets, so Section 2 applies.

## 4. Exact-support degree reduction

For exact support U_B^*, splitting a row or column uses a new private column/row with two unit entries. Pivoting on one unit merges the split rows/columns; the other row's entries are uniquely recovered by scaling the original row by the ratio of the two units. This is an isomorphism U_new^* ~= U_old^* x G_m^2, not just an equality of point counts. Subdividing an edge into a three-edge path uses a middle unit pivot; the old edge entry is -xy/d and the two free units give another G_m^2 factor. These operations preserve bipartiteness, balance, and do not shorten cycles. Repeated splits reduce maximum degree to 3; repeated subdivisions raise girth to at least g. Inclusion-exclusion over zero/nonzero allowed entries gives [U_B]=sum_(E subset B)[U_E^*], so every allowed-support class reduces to boards of maximum degree 3 and girth at least g.

## 5. Connectedness and minimum degree

A connected cubic bipartite graph has a perfect matching by Hall. Removing it leaves a 2-regular bipartite graph, whose even cycles split into two perfect matchings. The three matchings partition the edges; each edge lies in the union of two matchings, a 2-regular cycle union. Hence no edge is a bridge. For a cubic component B and edge e, B0=B-e is connected. Let B' subdivide e into a path of length three and B'' delete the middle edge. Both remain connected and balanced; B' and B0 have minimum degree two, while B'' has one spare row and one spare column of degree one.

The allowed-support stratum d=0 in U_B' is U_B''. On d invertible, pivoting at the middle edge gives the Schur-complement entry z=-xy/d at the original position e. Split by whether the outer edge x (the one incident to the original row r) is a unit. If x is a unit, (x,d,y) -> (x,d,z) is an isomorphism with G_m^2 x A^1, and the remaining matrix is the original board B with arbitrary entry z at e; this contributes (L-1)^2[U_B]. If x=0, then z=0, the remaining board is B0=B-e, and y is free while d is a unit; this contributes L(L-1)[U_B0]. Hence
`[U_B']-[U_B'']=(L-1)^2[U_B]+L(L-1)[U_B0]`.

The same total can be computed by splitting on z instead. The z≠0 part contributes `(L-1)^2[U_B\\setminus U_{B0}]`; over z=0, the fiber above `U_{B0}` is `G_m × {(x,y):xy=0}`, whose two affine axes meet at the origin and whose class is `(L-1)(2L-1)`. Since `[U_B\\setminus U_{B0}]=[U_B]-[U_{B0}]`, this gives the same displayed identity because `(L-1)(2L-1)-(L-1)^2=L(L-1)`. Thus `(L-1)(2L-1)` is the fiber class over z=0, not the final coefficient of `[U_{B0}]`; the manuscript's fiber calculation and the direct x-unit versus x=0 split are equivalent.

An unbalanced connected component has identically zero determinant. Every balanced component that is not cubic has a row and a column of degree at most two, because the total degree deficits on the two sides agree. Join balanced components in a chain using one bridge from a spare row of one component to a spare column of the next. The block graph is a path, so the matrix is block upper triangular after ordering; the bridge entries are free affine coordinates and the class is L^(c-1) times the product of component classes. The result is connected, balanced, max degree three, and retains girth.

## 6. Removing leaves and the cycle identity

For a cycle C_k with 2k>=g, the determinant is the difference of two disjoint k-fold matching monomials A and B. On the invertible locus A-B is a unit, so at every point at least one of A or B is a unit. The two one-unit strata contribute
`2(L-1)^k(L^k-(L-1)^k)`,
and the both-unit, A!=B stratum contributes
`(L-1)^(2k-1)(L-2)`.
Thus
`[U_Ck]=L(L-1)^k f_k(L)`, with `f_k=2L^(k-1)-(L-1)^(k-1)`.
The recurrence `f_(k+1)-L f_k=(L-1)^(k-1)` gives
`[U_C(k+1)]-L^2[U_Ck]=L(L-1)^(2k)`,
a unit. Hence 1 is an R-linear combination of the two successive cycle classes.

For each leaf of a connected balanced support, attach a disjoint C_k or C_(k+1) by one bridge to a cycle vertex in the opposite bipartition. Each leaf becomes degree two and the cycle attachment vertex degree three. The block graph is a tree, so orienting bridges from row-block to column-block is acyclic; a topological ordering makes the matrix block upper triangular. Each bridge contributes a free factor L, and the diagonal blocks are the original support and the attached cycles. Multiplying the cycle identity once per leaf expresses the original class as an R-linear combination of connected supports with every degree 2 or 3 and girth at least g. Applying the same bridge argument to disconnected balanced components proves the full generation theorem without assuming M is a ring.

## 7. Alternating case and degree-two sharpness

For a square matrix A on a bipartite support, the alternating block matrix
`[[0,A],[-A^T,0]]`
has exactly the same edge coordinates and determinant (det A)^2. A square element is a unit iff its square is a unit, over every commutative ring, including characteristic two. This gives a scheme isomorphism between U_A and the supported alternating invertible scheme on the same bipartite graph.

For max-degree-two supports, every connected component is a path or a cycle. Its determinant is zero, a single matching monomial, or a difference of two disjoint matching monomials, so all finite-field point counts are polynomials in q. In contrast Spec Z[t]/(pt) has q points over F_(p^n) and one point over F_(r^n) for r!=p. No rational function of q can equal q on infinitely many p-powers and 1 on infinitely many other prime powers. Since R-coefficients evaluate to rational functions of q (q^k-q is nonzero for finite fields), degree-two support classes cannot span K. The degree threshold is sharp.

## Disposition

The mathematical chain is coherent: rectangular rank recovery -> Grassmannian rank-pattern recovery -> scheme-level arithmetic gates -> exact-support degree reduction -> connected balanced joining -> cycle-based leaf removal -> alternating transfer and degree-two obstruction. I found no missing case in the graph or scheme arguments. The proof is a geometric universality companion and does not itself solve an additional original Rossmann–Voll problem.

## Strict Lean replay

The two exact files were retrieved at the pinned blobs above and byte-verified locally with `git hash-object`. Toolchain: Lean 4.36.0-rc2, x86_64-unknown-linux-gnu, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. Each file was run separately with `lean --error=hasSorry -DwarningAsError=true FILE`; both processes exited **0**.

- `GeomSparse112.lean`, blob `2eeb600da21827c816f8eb9c52c601de8e343d98`: all 16 named declarations compiled; each `#print axioms` output contains exactly `[propext, Classical.choice, Quot.sound]`.
- `ConnectedSparse112.lean`, blob `ba582cc9f167730047951aaf8c4e6fb005c01709`: all 3 named declarations compiled; each `#print axioms` output contains exactly `[propext, Classical.choice, Quot.sound]`.

The strict `--error=hasSorry` runs passed with no `sorry`/`admit` placeholders. The certificates check determinant scaling, unit cancellation, gate normal forms, the subdivision coefficient difference, the cycle identity and the consecutive-cycle polynomial factor over `Lean.Grind.CommRing`. They do **not** formalize the geometric bundle, rank-stratum, graph, or scissor arguments; those remain mathematical proofs reconstructed above. This is a geometric connected-support companion to the already verified single original Rossmann–Voll §1.1 solution, not an additional original-problem count.
