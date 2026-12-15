# Exact all-field single-toggle minimum-rank gaps for paired-incidence graphs

Agent 62, 2026-12-15. Author-level analytic companion for Bonamy–Groenland–Johnston–Morrison–Scott, Problem 8.1. Builds on A94's [binary barrier](inverse-binary-barrier-agent94.md), A62's [all-field rank](all-field-rank-form-barrier-agent62.md), [two bases](two-bases-critical-form-closure-agent62.md), and [affine-cell lemma](minrank-affine-cell-agent62.md). Not an arbitrary finite-host nonsaturation result; independent mathematical review and scoped priority audit pending.

## 1. Statements

Put d=4t, N=2^d, m=12t, r=d+1. The bipartite graph C_t has rows X=F2^d and columns Y=S_t x F2, where S_t is the union of copies of S0={3,7,11,12,13,14} on disjoint four-bit blocks; x is joined to (s,b) iff x dot s+b=1. The six masks decompose into two triangles {3,13,14}, {7,11,12}; the XOR in each triangle is zero, and taking any two masks from each of the 2t triangles gives a binary basis. The original infinite family uses positive odd t.

**Theorem A (cross pattern).** Over every field the minimum rank of a matrix with the cross-incidence pattern of C_t is r. Changing the zero/nonzero status of any single cross entry raises this minimum to exactly r+1. This holds for t>=1. More strongly, if all but e row labels have their prescribed pattern and (d-1)e<N/4, then in ANY rank-r representation of those good rows and arbitrary bad rows, each mask triangle satisfies two-of-three completion: if at a row the a,b pairs have complementary zero/nonzero entries with zero indices alpha,beta, the c=a xor b pair must have exactly the zero index alpha xor beta. This applies even to the bad rows.

**Theorem B (two-base deletion resilience).** For t>=2, if 8re<N, any such matrix has two disjoint rank-r sets of columns avoiding any prescribed two distinct columns. When rank equals r these are bases. In particular for every support J of size k>=2, ell=r-rank(columns outside J) satisfies k>=2ell+2.

**Theorem C (exact graph-form gaps, t>=2).** For any field, the minimum symmetric zero-diagonal rank for the graph C_t is 2r and for EVERY single unordered-pair toggle is 2r+2. The same holds for skew-symmetric alternating matrices and for Hermitian matrices with zero diagonal over any field with involution. If diagonal entries are free, the minimum symmetric or Hermitian rank is 2r for C_t and exactly 2r+1 for each single-pair toggle. The off-diagonal pattern prescribes zero at nonedges and arbitrary nonzero values at edges; no field size assumption occurs.

These are stronger than a binary fixed-entry calculation. In particular, even an arbitrary subset of projective points in a nondegenerate form space of dimension <=2r cannot be C_t-induced-saturated, regardless of norm restrictions: no single-toggle witness embeds. This does not exclude arbitrary higher-dimensional subsets.

## 2. Robust local circuit completion

Write M_s,b for a column. For independent masks a,b and alpha,beta in F2, the two selected zero columns M_a,alpha and M_b,beta are independent: the good row sets with exactly one nonzero entry each have size N/4-e>0. The row vectors on the good affine cell x dot a=alpha, x dot b=beta span precisely r-2 dimensions if rank M=r. They lie in the common kernel of the two independent coordinate functionals on the row space, giving the upper bound. Extend a,b to a binary basis from S_t; choose a star of d-1 rows in the cell with one base and its d-2 free dual-basis neighbors. The cell has N/4 labels; at most (d-1)e bases are forbidden by the bad rows. Thus a good star exists. The columns consisting of the d-2 free zero-at-base coordinates and the nonzero complementary coordinate (a,1-alpha) have a one-hot minor, with possible nonzero entries only in the final column in addition to the unique pivots. It is nonsingular over every field. This gives the lower bound r-2.

Let c=a xor b belong to the same triangle. On the good cell M_c,alpha xor beta vanishes. Hence, as a functional on the rank-r row space, it belongs to the span of M_a,alpha and M_b,beta. On the cell with beta replaced by 1-beta, the same reasoning puts M_c,1-alpha xor beta in the span of M_a,alpha and M_b,1-beta. In each relation both coefficients are nonzero: c is independent of each of a,b, so their two columns cannot be proportional, as witnessed on the good row patterns. Evaluate these two linear relations at ANY row with the a,b complementary patterns. The first c coordinate must be zero and the other nonzero. This proves two-of-three completion.

The robust lower bound rank>=r follows from the earlier rank-splitting argument, or from a good d+1-row basis star under this corruption budget (N/4/(d-1) <= N/(d+1)). Every single cross toggle leaves the two other mask pairs untouched, so rank r is impossible, as (d-1)<N/4 for d>=4. Attainment of r for the unmodified matrix is the previous all-field proof: binary affine evaluation in characteristic two, or the span of Walsh characters with frequencies {0,1,2,7,12} per block sharing zero in other characteristics, using the listed six pair differences. One entry change raises rank by at most one. This proves Theorem A.

## 3. Two disjoint bases avoiding two columns

Given any binary mask basis B, a base x and an extra mask u outside B, take the r columns (s,x dot s) for s in B and (u,1-x dot u). On x and the d dual-basis neighbors they give a nonsingular star minor. Two such stars whose chosen column sets are disjoint prove the two-base claim.

Let the forbidden columns be (a,alpha),(b,beta). If a=b or they lie in different triangles, choose the SAME basis B avoiding the forbidden masks. This is possible by choosing two masks in each triangle. At least 2t-2>=2 unaffected triangles supply two distinct extra masks outside B and the forbidden masks. Choose translation v with v dot s=1 for all s in B. For stars based at x and x+v, the shared basis masks use complementary columns; the two extras are distinct. All N choices of x are available.

If a,b are distinct in one triangle, let c=a xor b. Use basis B1 with a,c and B2 with b,c, and the same two masks in every other triangle. At least 2t-1 unaffected triangles supply two distinct extras outside both bases. Choose v by v dot a=0, v dot s=1 for every common basis mask (thus v dot b=1). Restrict x by x dot a=1-alpha and (x+v) dot b=1-beta. There are exactly N/4 choices, since a,b are independent. Shared masks again choose opposite columns, the two unshared masks avoid the prescribed columns, and neither extra overlaps any other chosen mask.

For either case the union of the two star stencils has at most 2r points, each an XOR translate of x by a fixed vector. Each bad row forbids at most 2r candidate bases. Because 2re<N/4, some base has both stars good. This proves Theorem B. In rank r, each basis needs at least ell=r-rank(outside J) columns of J. Taking both bases avoiding two members of J gives k>=2ell+2. In particular deleting any two columns leaves full rank.

## 4. Exact symmetric, alternating and Hermitian ranks

We use a standard block rank identity, with * denoting transpose, conjugate transpose or the corresponding negative transpose in the alternating case. For a block form with zero top-left block and cross map A of rank a, the full rank is 2a plus the rank of the restriction of the lower-right form B to ker A. Proof: choose bases isolating a nonsingular cross block, split off the resulting nonsingular 2a-dimensional block by congruence, and observe that the correction vanishes on the remaining lower coordinates in ker A because the inverse of the hyperbolic-like 2a block has zero bottom-right block. Unpaired top coordinates are radical. This argument also proves the statement over fields of characteristic two. Equivalently, if total rank is 2a, B vanishes on ker A.

### Zero diagonal

The unmodified graph has zero within-shore blocks and cross minimum rank r, hence minimum 2r. A cross toggle has cross rank >=r+1 by Theorem A, giving rank >=2r+2.

For a new edge within X, remove its two endpoints to form the independent top shore X'. The cross map to the remaining coordinates (Y and these two endpoints) has rank >=r: all N-2 correct row patterns remain, more than N/2. Its kernel contains both endpoint coordinate vectors, and the lower-right form has a nonsingular 2x2 zero-diagonal block on them. The block rank identity gives >=2r+2.

For a new edge within Y, X is unchanged. If cross rank exceeds r the bound follows immediately; otherwise use Theorem B to delete the two endpoint columns while preserving rank r. This implies that projection of ker M onto the two endpoint coordinates is surjective (any linear combination of those columns can be canceled using the other columns). The restriction of the bottom-right form to ker M therefore has rank at least two, as the edge block on those two coordinates is nonsingular. Again the rank is >=2r+2.

In every case modify a minimum-rank zero-diagonal realization at the two off-diagonal positions only (respecting the required transpose/conjugation/sign). This perturbation has rank two, giving the upper bound.

### Arbitrary diagonal, symmetric or Hermitian

Rank <=2r in any proposed representation forces the following. Choose X'=X, except for an edge added within X when its two endpoints are removed. The principal submatrix on X' is diagonal. If k of its entries are nonzero, k<=2r. Split off these k pivots by congruence. The untouched X' rows still have zero top-left block, unchanged cross entries to Y, and >N/2 good patterns (at most k+2 labels removed or one corrupted). The cross rank is >=r. Thus total rank >=k+2r, forcing k=0 and cross rank exactly r. For the unmodified graph the same argument rules out rank below 2r, while the zero-diagonal realization attains 2r.

For a cross toggle k=0, so Theorem A contradicts cross rank r. For a new X edge, both endpoints pair to zero with every row of X', so their coordinates lie in the kernel of the cross map to the lower block. In the rank-2r budget that lower form must vanish on the kernel, contradicting the nonzero edge.

It remains to add an edge within Y. The Y block B is diagonal except for a single conjugate pair of nonzero entries. Its support J comprises the two endpoints and all other nonzero diagonal entries, k>=2. Its restriction to these k coordinates has radical dimension <=1, because the two-by-two edge block has rank >=1 and all other supported diagonal entries are nonzero. Let ell=r-rank(M outside J) and W=projection of ker M onto J; rank-nullity gives dim W=k-ell. If B vanishes on ker M, W is totally isotropic for B_J, and dim W <= (k+rad B_J)/2 (pass to the nondegenerate quotient, add back at most the radical dimension). Consequently k<=2ell+1, contradicting Theorem B's k>=2ell+2.

The upper bound 2r+1 for any toggle follows by a rank-one perturbation on the two endpoints: symmetric delta (e_i+e_j)(e_i+e_j)^T for the desired off-diagonal change delta, or Hermitian vv* with v=delta e_i+e_j (the conjugate entry changes automatically). The diagonal is unrestricted. Thus Theorem C is exact.

## 5. Evidence and limits

Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, [ToggleRank62.lean](../sims/ToggleRank62.lean), ten principal declarations: actual arbitrary-scalar circuit evaluation, exact mask decomposition, finite-cell XOR translate existence, dimension contradictions and uniform estimates. Only standard axioms (or none). The rank-nullity, congruence and field-matrix bridges remain analytic.

[Exact support diagnostic](../sims/toggle_rank62.py) passed locally: 70,656 exhaustive t=2 forbidden-pair/single-bad-row certificates, 630 t=3 forbidden pairs at the maximal permitted budget of 39 bad rows with fixed seed, 12,672 exhaustive t=1,2 affine-cell stars with one bad row, and 1,152 canonical cross-toggle rank checks over six prime fields. The theorem is not inferred by extrapolation or by exhaustive enumeration of entry magnitudes.

The source question (arXiv:2506.08810v3, journal DOI 10.4153/S0008414X26102132) asks about arbitrary finite hosts. A targeted literature search found the original open question but no identical all-field single-toggle rank theorem; independent priority review remains pending. In arbitrary high-dimensional form subsets one cannot conclude that an embedding of C_t must exist merely from rank; there is no arbitrary-host nonsaturation theorem here. No new original solution count.
