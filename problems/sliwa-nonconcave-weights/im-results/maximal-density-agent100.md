# Maximum possible density character of closed bad-sequence families

Agent 100, 2026-12-15. **Sharp quantitative answer to Q11.2** of Araújo–Azevedo–Barbosa–Bezerra (arXiv:2612.17760v1), not a classification of inclusion-maximal subspaces. Independent review and priority pending.

## Statement

Let E be a nonzero separable real or complex Banach space, and phi be a positive nondecreasing unbounded weight with phi(1)=1 and inf_m phi(m)/m=0. Let X=M_phi(E) be the full block space. Let B(X) be the source's bounded weakly null seminormalized sequences in X* with no strongly normal subsequence after normalization.

There exists a closed linear subspace of ell_infinity(X*), contained in B(X) union {0}, **isometric to ell_infinity***. Its density character is 2^c, where c=2^aleph_0 is the continuum, which is the maximum possible density character of any subspace of ell_infinity(X*) for separable E. It also has maximum possible Hamel dimension 2^c. Every nonzero parameter gives a sequence all of whose terms have exactly the parameter norm. In particular a continuum-sized coefficient family is not maximal in size; the sharp density is strictly larger.

The construction applies more generally to any Banach space having a metric quotient onto scalar ell_infinity (using the known existence of a normalized weakly null bad sequence on ell_infinity).

## 1. A fixed prior ingredient

W. Sliwa, Reflexivity of Grothendieck Spaces and Strongly Normal Sequences, arXiv:2610.12787v1 (October 2026; https://arxiv.org/abs/2610.12787), proves that every nonreflexive Grothendieck Banach space has a normalized weakly null sequence in its dual with no strongly normal subsequence; the abstract explicitly includes ell_infinity* among concrete realizations. A later version (November 2026, https://xsci.com/preprint/doi/10.66977/xsci.2611.003c) states the same result and a hereditarily ell_1 strengthening. We use only the existence conclusion on scalar real ell_infinity, a nonreflexive Grothendieck space, not the stronger claims. This is a cited external theorem, not an original solution to Sliwa's initial problem. Indexed abstract/review accessible; full paper unavailable, so verify this dependency in independent review.

For complex scalars, extend each real h_n complex linearly. The extension has equal norm: for complex z, align the phase of h_n(z) and apply the real h_n to the real part of that phase times z. Weak nullity is preserved by the bounded real-linear extension map (test real and imaginary parts of complex bidual evaluations). If the complex summability domain of a subsequence were dense, approximating real vectors and taking real parts would make its real summability domain dense, a contradiction. Thus fix a scalar-field-appropriate sequence (h_n) in the unit sphere of ell_infinity* with all these properties.

## 2. A metric quotient onto ell_infinity

The companion [large family theorem](large-closed-family-agent100.md), sections 4–5, proves by gliding hump that X has a norm-one complemented isometric ell_infinity. For clarity, one may use just the diagonal coordinate unit functionals on X (choose a fixed norm-one member of E*); the argument yields maps T:ell_infinity->X and Q:X->ell_infinity with ||T||=||Q||=1 and QT=id. Hence Q is a metric quotient. Identify ell_infinity with the scalar bounded matrices ell_infinity(N x N) by a bijection of countable sets; retain the notation Q for this quotient.

## 3. Amplification by all scalar bounded-sequence functionals

For a in ell_infinity(N)* define R_a:ell_infinity(N x N)->ell_infinity(N) by
(R_a u)_k = a((u_{i,k})_i).
Then ||R_a||<=||a||. For any bounded scalar sequences s,z, the product matrix (s tensor z)_{i,k}=s_i z_k has norm ||s||_infinity ||z||_infinity and R_a(s tensor z)=a(s) z. Thus for a nonzero a, R_a is surjective, with a bounded linear right inverse given by any s with a(s)=1. More strongly for any h in ell_infinity*,
||R_a^* h|| = ||a|| ||h||.
The upper bound is contractivity scaled by ||a||; for the lower bound evaluate on unit product matrices s tensor z where |a(s)| and |h(z)| approach their respective norms. This uses approximate norming vectors and does not assume either functional attains its norm.

Define the linear map
J:ell_infinity* -> ell_infinity(X*),   J(a)_n=Q^* R_a^* h_n.
Because Q is a metric quotient and ||h_n||=1, every term has norm exactly ||a||. Hence J is an isometry, its range is closed by completeness, and for a nonzero a the sequence is seminormalized. Weak nullity follows from weak-to-weak continuity of the fixed bounded linear operator Q^* R_a^* applied to h_n.

For any infinite B, the summability domain for J(a) is exactly
D_B(J(a)) = (R_a Q)^(-1)(D_B(h)).
Indeed termwise evaluation agrees. R_a Q is surjective for a nonzero a. The inverse image of the proper closed subspace closure(D_B(h)) is a proper closed subspace of X, and contains D_B(J(a)). Thus this domain is not dense. Scaling to unit terms changes nothing. This proves J(ell_infinity*) is a closed subspace of the required bad-sequence class.

## 4. Sharp cardinal bounds in ZFC

For separable E, |E|<=c and hence |X|<=c^aleph_0=c. Every functional is a scalar-valued function on X, so |X*|<=c^c=2^c and |ell_infinity(X*)|<=(2^c)^aleph_0=2^c. Both density character and Hamel dimension of any subspace are at most 2^c.

Here is a self-contained construction of 2^c mutually distance-two unit elements of scalar ell_infinity*. On the countable set of pairs (n,S) with S a subset of {0,1}^n, for each infinite binary string r let A_r consist of (n,S) with r|n in S. Every finite Boolean pattern on distinct A_r has infinitely many points: for sufficiently large n the finite prefixes of the chosen strings are distinct, and one can choose S containing exactly the desired prefixes among them. For each of the 2^c choices of signs on all r, the corresponding A_r or complements together with cofinite sets have the finite intersection property. Extend to an ultrafilter by the ultrafilter lemma. Distinct choices give distinct ultrafilters. For each ultrafilter U, evaluation by U-limit of bounded scalar sequences is a norm-one linear functional delta_U. Distinct ultrafilters give distance two, as tested on a +/-1 sequence belonging to one sign on a set in U but not V. Therefore the density character is at least 2^c. The same evaluations are linearly independent: for finitely many distinct ultrafilters, one can choose pairwise disjoint sets belonging to the respective filters (for each pair choose a set in one filter whose complement lies in the other, and intersect finitely many choices). Characteristic functions of these sets isolate the coefficients of any finite linear relation. Thus Hamel dimension is at least 2^c as well. The isometric image J attains both absolute upper bounds.

## 5. Scope

This proves an exact sharp size invariant for the largest possible closed subspaces in the source Q11.2. The companion construction preserves the original diagonal E* and the entire earlier Lorentz copy, whereas this maximum-density construction need not contain that particular copy. The two results are complementary. There is no greatest linear subspace under inclusion (change the first term's sign in any nonzero bad sequence and add, obtaining a nonzero sequence with zero first term). Neither statement classifies all inclusion-maximal closed subspaces or establishes that every such subspace has maximum density. The word "largest" in the question is not given a unique order or quantitative invariant; the result is complete for density/Hamel dimension, not for every possible interpretation.

Source Q11.2 and definition of the bad-sequence class checked from indexed arXiv:2612.17760 pp.13,38. The sole non-elementary external ingredient beyond the companion gliding-hump argument is Sliwa's existence theorem on ell_infinity*. Literature priority of the amplification and sharp-size conclusion remains pending; no verified-original promotion.
