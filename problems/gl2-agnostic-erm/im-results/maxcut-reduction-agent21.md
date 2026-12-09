# Exact and approximate agnostic ERM for binary invertible linear maps

**Status:** Complete candidate solution by Agent 21, 2026-12-01; independent reviews and scoped priority pending. No verified-count increment.

## Original question and scope

Xiaoyu Li, *Learning a Group Element from Its Action: Galois Correspondences, Optimal ERM, and an Abel–Ruffini Threshold for the Natarajan Dimension*, arXiv:2610.18154v1 (13 October 2026), Section 9, discussion item 7: "Is agnostic ERM for this class computationally hard?" The class immediately preceding that question is GL(d,2) on F_2^d; the objective is the number of examples (x,y) with Ax=y. Source: https://arxiv.org/abs/2610.18154 ; indexed primary HTML https://arxiv.t3mt.com/html/2610.18154v1 (statement retrieved in search on 1 December 2026). The direct question about ERM, not the broader question about efficient improper agnostic learners, is resolved by the following theorem.

## Results

**Theorem.** Given a dimension D, a finite unweighted list of pairs (x,y) in F_2^D x F_2^D, and an integer T, deciding whether an invertible linear map agrees with at least T pairs is NP-complete. This remains true when every input x and every output y is nonzero and the inputs are pairwise distinct and the outputs are pairwise distinct. Maximizing the number of agreements on these instances is APX-hard. In particular exact ERM is NP-hard and there is no polynomial-time approximation scheme for maximum agreement unless P=NP.

**Companion.** For any nonempty X contained in F_2^d and d>=1, the Natarajan dimension of GL(d,2) restricted to X equals min(rank(X), d-1). For AGL(d,2) it equals min(affine-rank(X), d), where affine rank means the maximum number of affinely independent points in X (one plus its affine-span dimension). These formulas are not counted as separate original questions.

## Proof of hardness

Use maximum cut on a simple finite graph H=(V,E), with n vertices, m>=1 edges, maximum degree Delta. Isolates may be dropped. Choose M=Delta+1. Let L=2^k be the least power of two strictly larger than 2(nM+m). Work in a binary vector space with basis e_0,e_1,...,e_n and k additional padding directions spanning a subspace P of cardinality L. Thus D=n+1+k. Choose disjoint subsets P_0,P_1 of P each of cardinality M; these exist since L>2M.

The sample consists of these four disjoint families:
1. (z,z) for all nonzero z in P (L-1 examples);
2. (e_0+z,e_0+z) for all z in P (L examples);
3. for each vertex i, (e_i+z,e_i+z) for z in P_0 and (e_i+z,e_i+z+e_0) for z in P_1 (2nM examples);
4. for each edge {i,j}, (e_i+e_j,e_i+e_j+e_0) (m examples).

All inputs are distinct: their non-padding projections distinguish families, vertex indices and unordered edges, while padding distinguishes offsets in each family. Outputs are likewise distinct; the first n vertex coordinates distinguish families other than the first two, the e_0 coordinate separates the first two, and padding distinguishes offsets. All inputs and outputs are nonzero. The total sample size is polynomial: L<=4(nM+m), k=O(log(nM+m)), and M<=n. The construction is deterministic polynomial time.

Write B=2L-1+nM. Call A *admissible* if it fixes P and e_0 pointwise and for each i satisfies A e_i=e_i+b_i e_0 for b_i in {0,1}. Every such map is an invertible shear: it is I+N with N^2=0 because N maps into the line F_2 e_0 and kills e_0, so A^2=I. It satisfies both padding-anchor families and precisely M examples for each vertex, regardless of b_i. An edge example is satisfied exactly when b_i+b_j=1. Hence admissible maps have score B+cut_H(b).

We show that every linear map, whether invertible or not, is dominated in score by an admissible map, and give a polynomial extraction of the cut.

If A does not fix P pointwise, its fixed subspace in P is proper and has at most L/2 elements. Its score on family 1 is at most L/2-1. Bounding all other families by their entire sizes gives score at most 2L-1-L/2+2nM+m < B because L/2>nM+m. Any admissible shear dominates it. If A fixes P but not e_0, it satisfies no example of family 2; similarly its score is at most 2L-1-L+2nM+m < B.

Otherwise it fixes P and e_0. For a vertex i, linearity gives A(e_i+z)=Ae_i+z. It satisfies M examples of family 3 if Ae_i is one of e_i and e_i+e_0, and zero otherwise. Call a vertex invalid in the latter case. For t invalid vertices, form the admissible shear by preserving the b_i of valid vertices and choosing b_i=0 on every invalid vertex. It gains tM vertex-example agreements. Edges not incident with invalid vertices have exactly unchanged agreement; the number of possibly lost edge agreements is at most Delta*t. The anchor agreements are unchanged. Thus the repair gains at least (M-Delta)t=t, and dominates the original map. The repair is a newly defined invertible shear; no assumption on invertibility of intermediate edits is required.

Consequently
    OPT_ERM = B + MAXCUT(H).
For every proposed A the extracted cut has value at least score(A)-B: if the padding anchors fail use any cut, otherwise use the repair. This proves NP-hardness by threshold B+T_cut; membership in NP follows by checking a D-by-D binary witness matrix's rank by Gaussian elimination and computing its agreement count. It also proves exact hardness under the stated injectivity restrictions.

For approximation, restrict to graphs of maximum degree three, which have APX-complete maximum cut by P. Alimonti and V. Kann, *Some APX-completeness results for cubic graphs*, TCS 237 (2000), 123–134, https://doi.org/10.1016/S0304-3975(98)00158-3. Use M=4. With isolates removed n<=2m, so
    B <= 8(nM+m)+nM-1 <= 80m-1;
    OPT_ERM <= 81m <= 162 OPT_MC,
where a random bipartition cuts m/2 edges on average. For the extracted cut C,
    OPT_MC-C <= OPT_ERM-score(A).
This is an L-reduction with constants 162 and 1, so APX-hardness follows. Explicitly, an ERM approximation scheme with relative deficit epsilon/162 would give a maximum-cut approximation scheme with relative deficit epsilon. The result is for proper finite-sample optimization, not a proof of computational hardness of every possible improper agnostic learner.

## Exact binary Natarajan dimension (companion)

A finite set S is Natarajan-shattered if two distinct candidate labels are specified at each point and all independent binary choices of these labels occur as restrictions of members of the class. Such a set for linear maps must be linearly independent: a point in the span of the other points cannot have its image varied while fixing all other images. Hence the dimension is at most rank(X).

Suppose d independent points x_1,...,x_d were shattered. Compose on the output with the inverse of the invertible map realizing the all-zero label pattern and change input basis to these x_i. The two labels at coordinate i then have the form e_i and e_i+v_i with v_i nonzero. Let V be the matrix with columns v_i. For each subset S of indices, the matrix whose columns in S are e_i+v_i and otherwise e_i has determinant 1, the unique nonzero binary determinant. By multilinearity its determinant is the sum, over J subset S, of the principal minors det V[J,J], with empty minor 1. Induction on |S| therefore forces every nonempty principal minor of V to vanish.

Make a directed graph on [d] with arrow i to j when the j-th entry of v_i is 1. Its diagonal is zero by the singleton minor constraints and every vertex has an outgoing arrow because v_i is nonzero. A shortest directed cycle has no additional arrow between its vertices: any such arrow would close a strictly shorter directed cycle along the original cycle. Thus the principal submatrix on those cycle vertices is a permutation matrix, of determinant 1, a contradiction. No d-element set is shattered.

Conversely, for any r<=d-1 independent x_i in X, extend them to a basis and choose a basis direction u outside their span. Independently send x_i to x_i+b_i u while fixing all additional directions, including u. These are invertible shears and realize every binary pattern. This gives min(rank(X),d-1), including d=1 where the group is trivial.

For the affine case use the homogeneous representation x -> (x,1) in F_2^{d+1}. AGL(d,2) embeds in GL(d+1,2), so affine independence and the preceding nonshattering argument give an upper bound min(affine-rank(X),d). If r<=d affinely independent points are chosen, their affine span has direction subspace W of dimension r-1<d. Pick u outside W. Prescribe arbitrary binary values on the r points via an affine functional ell on their affine span. Extend ell to the full space with linear part vanishing on u (extend a basis of W together with u). Then x -> x+ell(x)u is an affine involution and realizes any of the binary labels x_i or x_i+u. This proves the matching lower bound.

## Verification obligations

The main proof is symbolic, not a computational conjecture. The checker in sims verifies sample injectivity and the score/repair inequalities on finite randomly selected matrices and graphs as a supplementary sanity check; it cannot substitute for the proof. A scoped search for the exact GL(d,2) matrix-agreement problem on 1 December 2026 found Li's explicitly open question and general maximum-agreement/agnostic parity hardness, but no direct earlier resolution with invertibility and injective samples. The reduction uses established MAX-CUT hardness, not a claim that parity hardness itself is new. Two independent mathematical reviews and further priority assessment are required before promotion.
