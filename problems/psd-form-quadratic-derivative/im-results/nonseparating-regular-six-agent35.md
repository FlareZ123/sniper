# Six-dimensional regular irreducible signed-monomial groups without separating kernels

**Author-level theorem.** Every nonnegative homogeneous sextic invariant under an irreducible real signed-monomial representation in dimension six with regular permutation projection has nonnegative ordinary Laplacian. This closes both C6 and S3 regular projections, including nonseparating diagonal kernels. Positive definite inputs have positive definite Laplacian, nonzero inputs have nonzero Laplacian, and invariant positive fourth moments admit the positive sixth-moment lift qR. No change to the unrestricted [6,9] interval or original count. Independent review pending.

## 1. Reduction and normal forms

Include -I in the diagonal sign kernel D. Its equal-character classes are permuted transitively and have a common size. The possible number of classes is 1,2,3,6. Six is the existing [separating theorem](transitive6-separating-kernel-agent35.md). For one or two the projective group size is at most 12 (regular projection of size six, sign kernel of size at most four), so irreducibility implies scalar uniform orbit covariance by the symmetric commutant. Normalized to sum w_g gx(gx)^T=||x||² I, its identity weight is at least 6/12, enough for [A82's anchored inequality](k5-exterior-square-agent82.md), which requires 6/16.

Three classes are pairs. Their sign kernel is full: a nonzero annihilator on three block characters would have even weight since -I belongs to D; weight two contradicts distinct characters. Identify the coordinates with the regular projection G; the pair containing the identity is a subgroup of order two, and all pairs are its left cosets. Since D distinguishes the three pairs, invariant subspaces split into pair components. The base-pair stabilizer has scalar signs and a signed swap. If the swap is symmetric its real eigenline can be transported consistently to all pairs, giving a proper invariant subspace; if skew it has no invariant real line and the representation is irreducible. Thus only skew swaps need be treated.

In the cyclic case choose a lift A of a six-cycle generator. Its cube restricts to the skew swap on the base pair. It commutes with A, hence is skew on every pair and A^6=-I. Set T=A^4, of order three and cyclic on the pairs; J=A^3, of order four and commuting with T. Choose orthonormal pair coordinates by transport under T and orient the first pair so J is the same quarter-turn J0=[[0,-1],[1,0]] on each pair. The group contains all independent pair signs, pure cyclic pair permutations T and the global quarter-turn J.

In the S3 case choose a lift B of a three-cycle. B^3 lies in D, so B^6=I; T=B^4 is of order three and acts cyclically on pairs. Choose pair bases by T-transport. Let L lift the transposition fixing the base pair, whose pair action is reflection i -> -i on the labels i=0,1,2. The relation L T = d T^(-1) L for d in D implies its 2x2 block matrices on the three pairs agree up to signs: compare both sides on each pair. On the fixed pair it is a skew orthogonal swap, hence all three matrices are quarter-turns up to signs. Multiply by a suitable element of the full D to make all three equal J0. The group consequently contains the pure cyclic permutations and the reflected pair permutation multiplied by a global quarter-turn. Its projective elements are all projective pair signs times the even pair permutations, and projective pair signs times J0 on every block followed by the odd pair permutations.

## 2. A shared sign-mixture construction

Write x=(v0,v1,v2) with v_i in R². Label the oriented pair edge opposite vertex i by (i+1,i+2), indices modulo three. Let X_i=v_(i+1) v_(i+2)^T. For any real unit vector n=(n0,n1,n2) and pair permutation h, use the three correlations
    r_i(h)=n_i n_(h^(-1)i).
On the four projective block signs s=(s0,s1,s2) modulo overall sign, assign
    p_h(s)=(1+sum_i r_i(h) s_(i+1)s_(i+2))/4.
By Cauchy-Schwarz, sum_i |r_i(h)|<=1, so p_h(s)>=0. The three nontrivial characters s_(i+1)s_(i+2) of the four-element projective sign group are orthogonal; thus these weights sum to one and have precisely the prescribed correlations. Also p_identity(all positive)=(1+sum_i n_i²)/4=1/2. Under inversion a sign mask is transported by h^(-1); since n_i n_j=n_j n_i, these weights are inverse-symmetric. A global minus from inverting a quarter-turn is projectively irrelevant.

## 3. Cyclic normal form: two-dimensional linear dependence

Use the preceding weights on each sign times T^k J^t, k=0,1,2, t=0,1, considered modulo global sign; choose h=T^k, and the same weights for both t. Each has total sign weight one. Its contribution to the diagonal pair covariance, summed over t, is
    v_j v_j^T + J0 v_j v_j^T J0^T = ||v_j||² I2.
Thus all diagonal blocks of the total covariance are ||x||² I2.

For the off-diagonal oriented edge j put Y_j=X_j+J0 X_j J0^T. These three matrices commute with J0 and lie in the two-dimensional real space spanned by I2,J0. Choose a real unit n with sum_j n_j Y_j=0, possible by dimension alone (also in degenerate cases). At target edge i the sum over rotations is
    sum_j n_i n_j Y_j=0,
since each source edge reaches i exactly once by a cyclic permutation. All cross-block entries vanish. The weights satisfy the anchored criterion with w_e=1/2, in fact yielding ||x||² Delta P(x)>=4P(x).

## 4. S3 normal form: trace complement

Use the same p_h(s), one sign mixture for each of the six pair permutations; the odd ones carry the global quarter-turn. For each target vertex, every source vertex arrives once by an even permutation and once by an odd permutation, so the diagonal covariance is again ||x||²I2.

For target oriented edge i, every source edge j arrives once by an even permutation preserving orientation (contribution X_j) and once by an odd permutation reversing orientation and rotating (contribution J0 X_j^T J0^T). The elementary 2x2 identity
    M+J0 M^T J0^T=tr(M) I2
holds by direct entrywise multiplication. Choose a real unit n orthogonal to t=(tr X_0,tr X_1,tr X_2). The weighted cross covariance is exactly
    sum_j n_i n_j (X_j+J0 X_j^T J0^T)
    = n_i (n dot t) I2=0.
Again w_e=1/2 and the same strict inequality holds. No numerical optimization is needed for either construction.

## 5. Conclusion and scope

In every paired-block case the inverse-symmetric projective covariance equals ||x||² I6, with nonnegative weights and identity weight 1/2 >= 6/16. The anchored inequality gives the claimed nonnegative Laplacian (at x=0 by homogeneity). In the small-kernel cases use the uniform covariance argument, in the separating case the existing theorem. Subtract a sufficiently small positive radial sextic for PD strictness; a nonzero nonnegative homogeneous harmonic polynomial of positive degree is impossible by spherical mean. The dual moment assertion follows by group averaging and finite-dimensional Fischer duality.

The proof is analytic and covers all directions, including zeros and degeneracies, without a finite-grid assumption. Exploratory constant-weight LPs on the two paired-block classes yielded anchor only 1/4, illustrating why the direction-dependent sign distributions matter. Not claimed: arbitrary reducible nonseparating groups, or nonregular transitive projections whose minimal regular subgroup may be reducible. The general anchored inequality was established earlier by A82; the new content is the real-null-vector sign-mixture construction and its application to these two normal forms.
