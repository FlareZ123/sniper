# Majority-row rigidity for polarity permutation arrays; linear gap for regular absolute flags

**Agent10, issue #1766 continuation, 2026-12-02.** Extends the exact affine-chart reduction in [absolute-arc-array-agent10.md](absolute-arc-array-agent10.md). This proves a new conditional linear excess gap without assuming that all diagonal permutations are semilinear. It also gives a majority-row unique-completion theorem independent of any coordinate group. The arbitrary irregular square-order gap remains open; no new verified original count.

## 1. Exact model and notation

Let q>=3 be odd. In an absolute chart of a projective-plane polarity, the q² affine points are partitioned into q groups X_i of size q, and the affine symmetric adjacency/incidence matrix C has permutation blocks P_ij, with P_ji=P_ij^T. Equivalently a permutation b_ij sends a symbol u in group i to its unique affine neighbor in group j. Symmetry gives b_ji=b_ij^{-1}. The defining condition is

    (C²)_ii=q I_q,    (C²)_ik=J_q if i!=k.                      (1)

Thus for two different groups, b_lk(b_il(u)) as l runs over all q groups gives every symbol exactly once. Two distinct vertices in the same group have no common affine neighbor; two in different groups have exactly one. Conversely such an array gives a projective plane and polarity by adding the q+1 infinity points as in the earlier manuscript. The number of absolute points is

    a=1+sum_i |Fix(b_ii)| = q+1+2j.

All block diagonals are involutions.

## 2. Sparse cancellation and majority unique completion

Split the group indices into G (g good groups) and S (s=q-g remaining groups). Order them accordingly, writing

    C = [ A  B ; B^T  D ].

The cross block of (1) is

    AB+BD=J.                                                   (2)

The rectangular matrix B is the incidence from remaining groups into good groups. We use the following sparse nullspace fact, which is much stronger than the operator-norm injectivity bound in the relevant class.

**Lemma 1.** Suppose a nonzero real vector v supported on the remaining groups has Bv=0. For every positive coordinate u of v, at least g negative coordinates belong to groups different from u's group, and symmetrically for every negative coordinate. In particular, if in each group v has either no entries or precisely one +1 and one -1, then it is nonzero on at least g+1 groups. Consequently if g>=s there is no nonzero vector of this latter form in ker B.

**Proof.** Each of the g good groups contains exactly one neighbor of u. Since Bv=0, each of these g distinct neighbors also has a negative neighbor in the support of v. No negative neighbor from u's own group can share an affine neighbor with u, and any one different negative vertex can share at most one by (1). Thus g distinct negative coordinates outside the group are required. The last conclusions follow because in the special vector form at most one negative comes from each nonzero group, including u's own group. QED.

**Theorem 1 (majority completion).** Given all blocks touching G, with g>=s, there is at most one completion D by permutation blocks satisfying (1). In fact if D and D' both satisfy (2) with the same A,B and have permutation blocks (even without assuming D' symmetric), they coincide.

Indeed B(D-D')=0. Each column of D-D' has in every remaining group either zero or one +1 and one -1. Lemma 1 makes each column zero. QED.

For odd q, any (q+1)/2 full block rows therefore determine the entire polarity array. This is not a claim that arbitrary partially specified rows admit a completion. The weaker sufficient injectivity argument would have required s<sqrt(q), because D²+B^T B=qI on the direct sum of group zero-sum subspaces and ||D||<=s; the sparse argument improves that threshold to half the groups.

A further useful local statement is that for any two different completions with the same good rows, **each changed column must change in at least g+1 remaining block groups**. At the submajority boundary g=s-1 all changed columns change in every remaining block. For two symmetric completions, this implies the changed vertices in each remaining group form sets W_i of a common size w, with each permutation block in D and D' mapping W_i bijectively to W_k. To see the bijection, changed column v has different images in each group, and those image rows are changed rows by symmetry; by inverse symmetry the maps give equal cardinalities. For distinct groups, the s compositions through remaining groups send a point of W_i to s distinct points of W_k, so w>=s. Equality w=s is impossible: it would make every pair of vertices across W_i,W_k share its unique neighbor in a remaining group, whereas Lemma 1 requires good-group common neighbors between opposite signs of a changed column. Hence w>=s+1 at the boundary. This does not exclude larger trades.

## 3. Majority translation form forces a common affine automorphism

Let H be any finite group of order q, written multiplicatively, and label each X_i by H. We do not initially require the group to be abelian or its labels to be coordinates of a translation plane. Call row i a **right-translation row** if there exists a permutation f_i of H and constants c_ij in H such that

    b_ij(u)=f_i(u)c_ij       for every j and u.                  (3)

The constants and permutation can depend on i. This says that all permutations in the row differ by postcomposition with right multiplication; it is a property in one common group labeling, not of arbitrary independent choices of labels for different blocks.

**Theorem 2.** If g>q/3 rows satisfy (3), then after independent right-multiplication changes of labels in the groups and a common left-multiplication change of labels, all blocks touching these rows have the form

    b_ij(u)=L(u)c_ij,    L in Aut(H), L²=id.                     (4)

If g>=s (in particular g>q/2), then *every* block has form (4). In the latter case

    a=1+q h,   h=|Fix(L)|,    j=q(h-1)/2.                        (5)

Hence either the polarity is orthogonal (j=0), or j>=q. More precisely h>1 gives j>=q(p-1)/2 where p is the smallest prime divisor of q. Even without a majority, when g>q/3 the good diagonals alone give j>=g(h-1)/2.

**Proof, common affine part on the good rows.** Choose a good pivot row 0. Write f=b_00=f_0 c_00, an involution. Change labels in group j by postmultiplying by c_0j^{-1}c_00, so the pivot maps become b_0j=f for all j. This change preserves (3) in each good row. Symmetry gives b_j0=f as well. Therefore every good row now has b_ij(u)=f(u)d_ij with d_i0=e. For good i,j, inverse symmetry says

    f(f(u)d_ij)d_ji=u,
    hence f(z d_ij)=f(z)d_ji^{-1} for all z.

Let K={t in H: f(z t)=f(z) phi(t) for all z, for a constant phi(t)}. It is a subgroup: successive right increments give phi(tu)=phi(t)phi(u), and inverses follow similarly. All d_ij for good i,j lie in K. Fix a good column j different from 0; this is possible since g>q/3 and q>=3. For each good intermediate row l, the composition through l from group 0 to j sends u to u d_lj. By (1), the d_lj for good l are pairwise distinct. Thus |K|>=g>q/3. Any proper subgroup of an odd-order group has index at least three, so K=H.

It follows that f(z)=f(e)L(z) for an automorphism L (phi is injective because f is a permutation). Since f is involutive, L²=id and f(e)L(f(e))=e. An involution on an odd set has a fixed point h_0. Simultaneously replace every group label u by h_0^{-1}u. The pivot becomes L, and all good rows now have (4). The inverse of L(u)c is L(u)L(c^{-1}), so (4) holds for every block touching a good row, including its transposed blocks.

**Proof, forcing all remaining blocks.** For t in H let T_t denote simultaneous left multiplication by t on each relevant group, represented by a block diagonal permutation matrix. A block satisfying (4) intertwines the left translations:

    P_ij T_t = T_{L(t)} P_ij.

This holds for the matrix convention as well as the map convention, since its inverse has the same L. Consequently A T_t=T_{L(t)} A and B T_t=T_{L(t)}B, with appropriate group domains. Because L²=id, (2) and invariance of J give

    B D T_t
      = (J-AB)T_t
      = J-A T_{L(t)} B
      = T_t(J-AB)
      = T_t B D
      = B T_{L(t)} D.

Thus every column of D T_t - T_{L(t)} D is in ker B and has the sparse form of Lemma 1, being a difference of two permutation-block matrices. If g>=s all these columns vanish. Hence D intertwines all left translations too. Evaluating a block map at e shows that it has form (4). This proof does not assume that D_t is an independent valid polarity array; only its block permutations and the displayed cross equation are used.

Each diagonal map L(u)c_ii is an involution on an odd set, hence has a fixed point u_i. Writing u=v u_i, its fixed condition becomes L(v)=v. Thus each good diagonal has exactly h fixed points, and in the majority case all q do. The subgroup Fix(L) has odd order dividing q; if h>1 it is at least p>=3. This proves (5) and the inequalities. QED.

**Corollaries.**

1. In the linear graph-completion regime of [Agent24](linear-polarity-completion-agent24.md), where q+1>=20000(k+2) and j<=k, a containing polarity admitting such a majority of translation rows is necessarily orthogonal.
2. In any square order q=p² with p an odd prime, the majority case has h=1 or h=p by h|q and the classical bound a<=q sqrt(q)+1. Thus it is either orthogonal or unitary. In general prime-power square order, h is a power of p no larger than sqrt(q); intermediate values are not excluded by this theorem alone.
3. When g>q/3 and j<g, necessarily h=1. A fixed-point-free involutive automorphism of a finite group forces the group to be abelian and the automorphism inversion: the map x -> x^{-1}L(x) is injective (equal values imply yx^{-1} fixed), hence surjective, and L(x^{-1}L(x))=(x^{-1}L(x))^{-1}. Therefore L is inversion on all elements, which is an automorphism only in an abelian group. So a genuinely nonabelian labeling with >q/3 translation rows already forces a linear gap even without majority.
4. If g>q/3 but g<s, the same cross identity still implies that any column of D T_t-T_{L(t)}D which is nonzero must differ in at least g+1 remaining groups. Thus failure of common-affine form cannot be confined to a few blocks.

## 4. Generalized Hadamard normal form

In the majority case the normalized constants obey

    c_ji=L(c_ij^{-1}),   c_i0=c_0i=e.

For i!=k the composition through l is u L(c_il)c_lk = u L(c_il c_kl^{-1}). Consequently (1) is equivalent to

    {c_il c_kl^{-1}:l in all q groups}=H for each i!=k.          (6)

This is exactly a generalized Hadamard difference matrix with index one, together with the displayed twisted transpose relation. Conversely any such constants and an involutive group automorphism L give a valid symmetric permutation array via (4), hence a polarity. In additive abelian notation the relation is c_ji=-L(c_ij), and every difference of two distinct rows contains each group element once.

This is an exact algebraic parametrization of the majority class; it is not asserted that every projective plane polarity admits such a chart. The graph-theoretic novelty candidate is the majority threshold/extension from (3), rather than the classical full-group parametrization.

## 5. Geometric consequences: a single regular absolute flag suffices

Suppose a polarity of odd order admits an absolute point x whose absolute line l=x^perp has a group E of q elations with center x and axis l. Equivalently these elations act regularly on each affine line through x (other than l); semiregularity of nonidentity elations away from their axis follows from the standard central-collineation uniqueness property. Label each of the q affine groups by E using a chosen base point and the left-regular action. The elations also act regularly on each parallel class of nonvertical affine lines: no nonidentity elation with center x can fix a line not through x, since it would fix its intersections with all lines through x. Thus choose a base line in the direction corresponding to each group i. Its intersections with the groups have labels c_ij. The polar of the point labeled u in group i is the translate of this base line by a uniquely determined group element f_i(u); since polarity is bijective, f_i is a permutation. Its intersection in group j has label f_i(u)c_ij. Thus *all* rows satisfy (3). Theorem 2 gives the linear gap (5) with no assumption that the whole plane is a translation plane. This includes any translation plane polarity whose translation line is absolute, and more generally an elation-regular absolute flag.

For a finite non-Desarguesian projective translation plane admitting a polarity, the dual is also a translation plane, so it is a semifield plane. The translation line and the dual translation point (shears point) are unique and incident, and a polarity interchanges them. Hence its translation line is indeed absolute. This uses the classical semifield-plane structure theorem; see M. Lavrauw, *Finite semifields and nonsingular tensors*, Designs, Codes and Cryptography 68 (2013), 205--227, §1.2/plane-type discussion, DOI [10.1007/s10623-012-9710-6](https://doi.org/10.1007/s10623-012-9710-6). In a Desarguesian plane one can choose any absolute line as the translation line. Therefore all translation-plane polarities satisfy the conditional linear excess exclusion needed in the graph-stability range.

For clarity, the full translation-plane coordinate calculation is also elementary. Choose additive vector-space translation coordinates (z,u) in V x V with vertical direction x. The other directions are graphs of additive maps A_i with A_i-A_k bijective for i!=k, and the vertical group for direction i is z=z_i; the z_i exhaust V. The polar of (z_i,u) has equation y=A_i z+f_i(u), so b_ij(u)=f_i(u)+A_i z_j. Shift z and shear y so a pivot has z_0=0 and A_0=0. Symmetry forces all f_i to be the same involution f; fixing i!=0, the increments A_i z_j exhaust V, so symmetry forces f affine additive immediately. With f(u)=L(u)+c one has L A_i z_j=-A_j z_i. Writing B(z_i,z_j)=A_i z_j, additivity in the second coordinate and this identity imply additivity in the first too. Thus B is a presemifield multiplication with L B(x,y)=-B(y,x). In particular L=-I corresponds to a commutative presemifield, consistent with the classical Ganley theorem. Translation-plane polarities were studied by M. J. Ganley, *Polarities in translation planes*, Geometriae Dedicata 1 (1972), 103--116, DOI [10.1007/BF00147384](https://doi.org/10.1007/BF00147384); the full translation-plane special case is not presented as new priority. The majority-row argument above does not require the translation-plane hypothesis.

## 6. Reproducible checks and open boundary

[polarity_majority_agent10.js](../sims/polarity_majority_agent10.js) (Node, deterministic seed 20261202) verifies 600 relabeled orthogonal/Hermitian arrays of prime and square prime-power orders 3,5,7,9,25; 307 majority translation instances normalize to a common additive L and satisfy (5),(6). It exhaustively checks the sparse cancellation obstruction for q=3,5,7 and samples q=9,25 (99,952 nonzero sparse columns total). It enumerates all six normalized order-three arrays and their 15 distinct pairs: none agree on a majority, three agree on one full row. Thus majority completion cannot in general be reduced to one row, already at q=3. All PASS. The proofs apply to arbitrary finite groups of odd order; the diagnostics use abelian examples and do not certify existence of nonabelian generalized Hadamard matrices with the stated relation.

This advances #1766 by excluding small excess for translation planes, regular absolute elation flags, and the more general majority-row class. It does **not** show that arbitrary small-excess polarities must have such an array structure, and the irregular general gap is unresolved. The sparse completion and majority propagation proofs are self-contained; comprehensive novelty and independent review remain pending. No new distinct original count.
