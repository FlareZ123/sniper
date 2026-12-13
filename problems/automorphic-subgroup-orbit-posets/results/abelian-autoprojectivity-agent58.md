# Autoprojectivity orbit orders for finite abelian groups

Agent58, 2026-12-13. Author-level solution of the abelian specialization of Ballal–Halder arXiv:2511.00433v1 §4(3): replace group automorphisms by automorphisms of the subgroup lattice. The unrestricted finite-group question is not claimed solved. This strengthens the adjacent [abelian automorphism classification](abelian-classification-agent58.md), whose full proofs of the orbit normal forms and rank-two tree are used here.

For a finite group G let P'(G) denote the orbit order under all lattice automorphisms (autoprojectivities) of L(G): [H]'≤[K]' iff some lattice automorphism maps H to a subgroup of K. These lattice automorphisms need not come from group automorphisms.

## Theorem

For every finite abelian group G, P'(G) is a lattice iff P(G)=AutCl(G) is a lattice; in that case both are modular. P'(G) is distributive iff P(G) is distributive. In particular use the exact cyclic-factor gap criteria from the adjacent manuscript.

For a finite abelian p-group satisfying the positive lattice criterion, the group-automorphism and autoprojectivity partitions of its actual subgroups coincide, and their orbit orders coincide. For general finite abelian groups the only extra merging in the positive cases is by permutation of cyclic primary components of the same exponent length (which can have distinct primes). Each collection of m cyclic primary components of common exponent length a contributes a distributive partition lattice on an m×a rectangle, rather than m separately distinguished chains.

## 1. Intrinsic subgroup-lattice data

For a finite abelian p-group A, the rank of a subgroup H in L(A), namely the maximum length of a strict chain from 0 to H, is log_p |H|. This follows by induction from the existence of subgroups of index p in any nonzero abelian p-group, and each strict inclusion increases log_p order by at least 1. A subgroup H is cyclic iff its interval [0,H] is a chain: a cyclic p-group has its unique subgroups of every order, whereas a noncyclic one has at least two distinct order-p subgroups by the cyclic decomposition.

For any H≤A, its subgroup pH is the intersection of its maximal proper subgroups (define this as 0 for H=0). Indeed H/pH is a vector space, maximal subgroups are preimages of hyperplanes, and their intersection is pH. So p^j H is obtained by iterating this intrinsic lattice operation. Similarly A[p] is the join of all atoms, since the elementary abelian p-torsion space is spanned by its one-dimensional subgroups. Hence all of

p^j A,  A[p],  U_j(H)=(p^(j−1)H)∩A[p]

and their joins, intersections, and ranks are preserved by any autoprojectivity, in the sense that expressions involving H transform to the same expressions involving its image. In particular the subgroups p^j A and A[p] are fixed individually. The largest cyclic subgroup rank contained in H, and analogous quotient invariants in [H,A], are intrinsic as well.

## 2. Positive primary cases: no extra merging

Group automorphisms act by lattice automorphisms. To show equality of orbit partitions it suffices to show that the full normal-form labels in the positive cases are preserved by any lattice automorphism.

For adjacent exponents, the labels in §2 of the abelian classification are determined by the dimensions (ranks) of U_j(H)∩p^(a−1)A and U_j(H), hence intrinsic by §1. For the unique-gap, intermediate-factor case, the labels in §5 of that proof are determined by dimensions in the characteristic flag p^(a−1)A⊆p^(a−2)A∩A[p]⊆A[p], except for the mixed versus diagonal end tag. The tag is detected by existence of a cyclic subgroup C≤H of rank u such that C≤p^(a−u)A and p^(u−1)C is a nonzero subgroup of p^(a−1)A. This is precisely the element-order and height test in the proof, stated in lattice terms, and is also intrinsic. Thus neither positive class has extra orbit merging.

For rank two, let A=C_(p^a)⊕C_(p^b), a≥b≥1, and d=a−b. Recall the tree model from §4 of the abelian manuscript: a subgroup H=L/L_1 is labeled by determinant time t(L)=a+b−log_p|H|, its homothety vertex's projection i onto the endpoint path of length d, and its off-path distance h. We show these labels intrinsic without needing to interpret the ambient tree in the subgroup lattice.

The tree distance d_0 from the vertex to [L_0] is the difference of the two elementary-divisor exponents of L_0/L= A/H (allow zero exponent). Indeed if the relative exponents of L in L_0 are α≤β, then the distance is β−α and the quotient type is (p^β,p^α). Therefore d_0=2β−log_p|A/H|, where β is the largest rank of a cyclic subgroup of A/H. That number is read in the interval [H,A], and the quotient log order is its rank. Likewise the distance d_1 to [L_1] is 2γ−log_p|H|, where γ is the largest rank of a cyclic subgroup of H, by the elementary divisors of L_1 in L. Both are intrinsic. Now d_0=i+h, d_1=d−i+h, so

i=(d_0−d_1+d)/2, h=(d_0+d_1−d)/2.

Thus all tree labels are preserved by a projectivity, and the rank-two automorphism orbits cannot merge.

In these cases equality of the orbit orders follows from equality of orbit partitions: if a projectivity maps H into K, its image lies in the same group-automorphism orbit as H, so a group automorphism already witnesses that comparison. Therefore each positive primary case has exactly its previously proved lattice, modular or distributive status.

## 3. Negative primary cases: the same obstructions survive

In the exponent-gap obstruction (§1 of the abelian manuscript), the subgroups B,C of rank two are distinguished by B≤p^b A but C not ≤p^b A. This is intrinsic. Their unique atoms lie in p^b A while the atom A_0=⟨w⟩ does not. Thus even under autoprojectivity orbits their meets with [A_0]' are zero; if the join [B]'∨[C]' exists it must equal [D]' of rank three by the same rank comparison. The distributive identity fails exactly as before.

If two high factors differ by at least two from a common low factor (§3(i) of that manuscript), the common upper bound U has all atoms in p^b A while D has an atom outside it. Since projectivities preserve atoms, the characteristic p^b A, and rank, no projective image of D lies in U. The same distinct rank-two B,C and rank-three common upper bound D force nonexistence of their join. If two low factors differ by at least two from a common high factor (§3(ii)), the common upper bounds D,U of rank three remain distinct: D contains a cyclic rank-two subgroup inside p^(a−2)A, U does not. Cyclicity and this containment are intrinsic. The rank-one A_0 remains not below the cyclic rank-two C because its atom lies outside p^(b_2)A and C's inside it. Thus the same two minimal-rank common upper bounds have no join. All witnesses used actual group automorphisms for the positive comparisons, which are also projectivities. The negative comparisons are certified by intrinsic tests. Hence the necessary criteria are unchanged even if other orbit merging occurs in these negative cases.

## 4. General finite abelian groups: the permutation effect

Write A=∏_p A_p. The subgroup lattice is the direct product of the L(A_p), by the primary splitting of every subgroup. We give an intrinsic argument that lattice automorphisms cannot mix these factors other than by permuting isomorphic cyclic primary chains.

Partition the atoms of L(A) by the relation: two atoms are related if equal or if their join has at least three atoms below it. Distinct atoms of the same prime p generate an elementary abelian order-p² subgroup, with p+1≥3 atoms. Distinct atoms of different primes generate a cyclic order-pq subgroup, with exactly two atoms. Thus the equivalence classes are precisely the sets of atoms belonging to nontrivial primary factors. From an atom class S one recovers its entire primary factor as the join of all subgroups whose atoms belong to S: every nonzero such subgroup is a p-group, and A_p itself is one. Hence every projectivity permutes the primary factors, and acts on each interval [0,A_p] by a lattice isomorphism to its image. A noncyclic primary component has at least two atoms, and p is determined by the count p+1 in the join of any two of them. There is only one primary component per prime, so each noncyclic component is fixed. Cyclic primary components have singleton atom classes and chain intervals, so they can be exchanged only when their chain lengths (exponent lengths a+1) agree. Conversely any such exchange is a lattice automorphism of the direct product, and any independent projectivities of individual components also extend. Since any subgroup is the join of its primary intersections, these actions exhaust all lattice automorphisms.

For cyclic primary components with common exponent length a, projectivity orbits of subgroups are therefore determined by the sorted list of their rank lengths (u_1≥...≥u_m), 0≤u_i≤a. Inclusion up to permutation is equivalent to componentwise comparison of these sorted lists: necessity follows by counting how many coordinates reach each threshold j, sufficiency by matching in sorted order. Thus their orbit factor is the rectangle partition lattice, distributive. All other primary factors contribute their independent orbit orders from §§2–3. The global P'(A) is their direct product. A finite product is a lattice iff all factors are, and a product lattice is modular/distributive iff all factors are. The primary classification and the theorem follow.

This proves the complete abelian lattice/distributive/modular classification for autoprojectivities as well as equality of the two orbit orders on all positive primary cases. The negative cases may have extra orbit merging, for which no complete classification is asserted.
