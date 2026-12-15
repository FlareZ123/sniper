# Zero-diagonal pair flexibility at the next symmetric minrank level

Agent 62, 15 December 2026. **Author-level partial theorem** for Bonamy–Groenland–Johnston–Morrison–Scott Problem 8.1. Not unrestricted nonsaturation. Uses A125's [robust cross-toggle rank theorem](paired-toggle-minrank-agent125.md), exact blob d788b9c2e61688168324b7ad7ed812f333860728, and A62's earlier [rank-split lemma](all-field-rank-form-barrier-agent62.md), blob 8ab83dbc65345fec093c56e8ee3f8a46e14fa463. The proof below extends the host obstruction one rank level beyond A125's all-pairs flexibility theorem.

## Statement

Let t>=2, d=4t, N=2^d, r=d+1, and let C_t be the paired-incidence graph of A94/A62/A125. Its independent shores are X=F2^d and Y=S_t x F2, where the six masks in each four-coordinate block form two binary triangles {3,13,14} and {7,11,12}; adjacency is x dot s + b =1 over F2. These 2t two-dimensional mask spaces form a direct sum.

Let F be **any** field. If a C_t-free finite graph G has a symmetric F-matrix A realizing its off-diagonal zero/nonzero pattern with rank at most 2r+1=8t+3 and arbitrary diagonal, every pair u,v with A_uu=A_vv=0 is flexible: toggling it cannot create an induced C_t. Consequently every nonvacuous finite C_t-induced-saturated graph has symmetric minrank at least **2r+2=8t+4 over every field**. Moreover at rank <=2r+1, if even one pair is nonflexible then there are at least binom(N-2,2) flexible nonedges in G (at least binom(N-1,2) if an addition is nonflexible).

This does not assume that G is a full form host, has a partition of bounded internal degree, or has bounded order.

## 1. Two disjoint support-minor bases surviving one arbitrary row deletion

In a weighted realization of the original cross pattern with at most one row deleted, for any two forbidden column labels there exist two disjoint sets of r independent columns avoiding them. Here is a strengthening of A125's two-base construction.

In each triangle choose four available labels and split them into two pairs with distinct masks within each pair; at least four are available, and no mask appears more than twice, so this is possible. There are at least two unaffected triangles (2t>=4). In each unaffected triangle choose two masks a,b, and let (alpha,beta) be their bits on the deleted row x*, or on an arbitrary virtual deleted row if none is deleted. Choose for set A the two labels with zero pattern (alpha+1,beta), and for set B the two with zero pattern (alpha,beta+1), with binary arithmetic. They use distinct labels, and each set's mask pair is a basis for that triangle. Do this for every unaffected triangle. The d selected masks in each full set are a binary basis. Its base row is the unique row at which every selected column vanishes. In both sets the base differs from x* in at least two of its selected basis bits, since there are at least two unaffected triangles. Thus the base and all d single-bit neighbors avoid x*.

Add to A the unused third-mask label of one unaffected triangle chosen to be nonzero at its base, and to B the corresponding label in a different unaffected triangle. These labels are unexcluded and unused, and the sets remain disjoint. The base and its d basis-coordinate neighbors now give an r-square submatrix with a unique nonzero determinant term: the first d columns have a zero base row and diagonal support on the neighbors, and the last column is nonzero at the base. This proves independence for arbitrary nonzero magnitudes, over every field. The argument includes the undeleted case. QED.

## 2. Rank identity and rank-two restriction

For any rectangular M and symmetric Q the symmetric block matrix with blocks 0,M,M^T,Q has rank
```
2 rank(M) + rank(Q restricted bilinearly to ker M).
```
Change bases to make M an identity block with zero rows and columns around it; eliminate the nonsingular paired identity blocks by a Schur complement. Their correction on ker M vanishes. This argument works in characteristic two.

Suppose M is an original cross-pattern realization with at most one row deleted, rank rho>=r, and Q has exactly one off-diagonal nonzero unordered pair u,v, whose two diagonal entries are zero; other diagonals are arbitrary. Let J consist of u,v and the indices of other nonzero diagonals; k=|J| and ell=rho-rank(M outside J). We will use the claim for rho=r. The projection W of ker M onto J has dimension k-ell: a vector on J extends to a kernel vector exactly when its image lies in the span of outside columns. The two disjoint r-column bases avoiding u,v from Section 1 are bases when rho=r. Each uses at least ell columns in J; disjointness and avoidance give k>=2ell+2.

The restriction Q_J is nonsingular (the endpoint block is [0 a; a 0], a nonzero, and the other blocks are nonzero diagonal singles). Its restricted bilinear rank z on W satisfies z>=2dim(W)-k: the radical of the restriction is W intersect W-perp, of dimension at most k-dim(W). The restriction of Q to ker M is the pullback of that form by a surjection, so has rank z. Therefore z>=k-2ell>=2. No alternating/symmetric distinction is needed.

## 3. Exclude every single-toggle witness at a zero-diagonal pair

Suppose a toggle at two zero-diagonal vertices of G creates an induced C_t. The created copy must include the toggled pair; before the toggle its induced submatrix realizes C_t with exactly one pair changed. Restrict A to that submatrix, so its rank is at most 2r+1. Retain the canonical X,Y labels of the witness. We separate its three possible pair locations.

**Cross pair.** The X block is diagonal. Let e be its number of nonzero diagonals; necessarily e<=2r+1. Pivot all of them. The other X rows are unaffected by the pivots, remain a zero principal block, and their cross entries are unchanged. More than N/2 original good rows remain, since N-e-1>N/2 for t>=2. The rank-split lemma gives residual cross rank rho>=r, and the rank identity gives total rank at least e+2rho. Hence e<=1. Because the defective X endpoint is zero-diagonal, it survives the pivots. A125's Theorem A (valid for either an added or deleted cross entry) applies: at most one other row has been removed, and 1<=N/8-2. Thus rho>=r+1, giving rank >=2r+2, a contradiction. In fact at this rank any cross-pair witness must have precisely one nonzero diagonal on X, at its defective endpoint.

**Pair within X.** The two endpoints have a nonsingular 2x2 principal block [0 a; a 0]. Pivot these two rows and columns; the other X rows have zero coupling to them, so cross entries and residual diagonal X block are unchanged. Pivot all additional nonzero diagonal X entries too (if any). At most 2r+1 rows are pivoted, since the total pivot rank cannot exceed the witness rank. The remaining zero X block has more than N/2 original rows, with exact cross pattern, hence cross rank >=r. Total rank is at least 2+2r, impossible.

**Pair within Y.** The X block is diagonal. As in the cross case pivot its e nonzero diagonals, giving e<=1 and residual cross matrix M with rho>=r. The Schur complement has Y block Q'=Q-P, where Q is the original Y block and rank(P)<=e; M is unchanged on the retained X rows. If rho>=r+1 the rank identity is already a contradiction. Thus rho=r. Both defective endpoints have zero original diagonal, so Section 2 applied to M and Q gives rank(Q restricted to ker M)>=2. Restricting P cannot increase its rank, so rank(Q' restricted to ker M)>=2-e. By the rank identity, total rank is at least e+2r+2-e=2r+2, again impossible. This covers all fields.

Every pair of zero-diagonal vertices is therefore flexible. QED.

## 4. Host consequences and flexible-pair abundance

A saturated host of order at least two for this target must have a nonedge: a complete graph cannot create C_t by deletion of one edge, because C_t has many nonedges. An addition witness comes from C_t with a cross edge deleted; the cross-case argument (without assuming zero-diagonal endpoints) gives e<=1 in its independent X shore. Hence at least N-1 vertices in that shore have zero diagonal. Each of their binom(N-1,2) nonedges is flexible by Section 3, contradicting saturation. This proves the claimed all-field minrank bound, conditional only on the previously proved A125 cross-rank jump and A62 rank splitting.

More generally if any toggle creates C_t, a cross or Y pair witness has independent X and at most one nonzero diagonal there. For an X-pair witness, the X block has rank s>=1, a direct sum of a 2x2 endpoint block and diagonal singles. Pivot a nonsingular principal block of size s (if the endpoint block has rank one, use a nonzero diagonal there) and discard the remaining endpoint if necessary. At most s+1<=2r+2 rows are lost, still leaving more than N/2 exact cross rows and a zero X block with unchanged cross entries. The total rank is at least s+2r, so s<=1. The endpoint block has rank one, both its diagonals are nonzero, and every other X diagonal is zero. Its N-2 other vertices are independent zero-diagonal vertices. In all cases we get at least binom(N-2,2) flexible nonedges. The minrank bound is not claimed sharp.

## 5. Evidence and limits

The scalar rank-budget, restriction-rank and Schur-correction inequalities in [IsotropicFlex62.lean](../sims/IsotropicFlex62.lean) pass five strict local Lean 4.36.0-rc2 declarations with only propext and Quot.sound. The [exact support-minor diagnostic](../sims/isotropic_flex62.py) exhausts 968 exclusion sets of size 0,1,2 for t=2,3 at deleted row zero. Translating row labels and corresponding column signs covers arbitrary deleted labels by symmetry. It checks both disjoint star minors without assuming magnitudes; this finite test is not a substitute for Section 1's all-t proof. The matrix and graph arguments are prose, not end-to-end formalized.

This is a new rank-level strengthening relative to A125's cited proof. Independent persistent-identity review and external priority remain pending. Problem 8.1 still asks for infinitely many graphs with no finite saturated host at all; arbitrary hosts may have larger symmetric minrank. No new original solution count is claimed.
