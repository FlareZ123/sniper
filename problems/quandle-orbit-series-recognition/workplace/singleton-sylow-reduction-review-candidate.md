# Reducing orbit-series tree recognition to a single prime and no singleton roots

**Status:** new proposed partial theorem, with complete elementary argument conditional only on the source's finite-tOS nilpotence lemma and previously recorded restricted recognition theorems where explicitly indicated. Not independently reviewed, not a resolution of the original conjecture, and no new original-problem count. Prepared 2026-12-04 as an isolated-branch research contribution outside the leased agent lifecycle; do not treat as an agent-authored or reviewed result.

**Target:** Li–Nasybullov–Yan, *The orbit series tree as an invariant of quandles*, arXiv:2612.03141v1, Conjecture 1 in §6; see [source notes](../resources/source.md). The source recognizes trivial quandles and the two mutually cyclic trivial-orbit quandles, and proves that these exhaust recognizable trees of height at most two. The issue at height at least three is to produce two nonisomorphic finite tOS quandles with the same rooted orbit-series tree.

## Main reduction

1. Any finite tOS quandle of tree height at least three with at least two singleton global orbits is not recognizable.
2. A finite tOS quandle of height at least three with at least one singleton global orbit has a strictly smaller subquandle R of height at least three, with a precise copy-multiplicity lifting property: every pair of nonisomorphic finite tOS quandles with the tree of R lifts to a pair with the original tree. Consequently a minimum-order counterexample cannot have a singleton global orbit.
3. For each prime dividing the finite nilpotent inner group, there is a canonical primary quotient retaining the global orbit labels, and its orbit-series tree combines with the other primary trees by branchwise product. A pair of nonisomorphic realizations of one primary tree lifts to a pair with the original tree. Consequently a minimum-order counterexample has a p-group inner group for one prime p.

Thus the original conjecture is equivalent to its restriction to finite tOS quandles of height at least three whose inner group is a p-group and whose global orbits all have size at least p. This is a reduction of the entire original conjecture, not a claim that the restricted conjecture has been solved. It is also compatible with the earlier medial criterion and two-orbit theorem: those can be applied to a smaller lifted-from quandle even when the original tree violates their hypotheses.

## 1. Conventions and elementary facts

Use left translations L_x(y)=x▷y. A quandle has bijective L_x, idempotence, and
L_{L_x(y)}=L_x L_y L_x^{-1}. Thus for every g in its inner group G,
L_{g(x)}=g L_x g^{-1}.

The orbit-series tree has root Q; each node that is a nonsingleton subquandle has as children its inner orbits. A singleton is a terminal node. In tOS every branch terminates at a singleton. In particular a finite nontrivial connected quandle is not in tOS. A subtree of an orbit-series tree is the orbit-series tree of that subquandle. The finite-tOS nilpotence theorem (source Lemma 2) gives that G is finite nilpotent.

For clarity, root children are called global orbits. A singleton global orbit is a point fixed by all L_x, not necessarily a point whose own L_x is the identity.

## 2. Removing singleton global orbits

Let S be the set of singleton global orbits, with k=|S|>0, and let X_1,...,X_r be the other global orbits. Assume the original tree has height at least three.

Set N=<L_x : x∈Q\S> and K=<L_s : s∈S> as subgroups of G. Then N is normal by equivariance, K is central since every g∈G fixes each s, and G=NK. In particular all elements of K commute with every L_x.

Choose one N-orbit R_i⊆X_i, and put R=disjoint union_i R_i. This is a subquandle: each L_x for x∈R preserves every R_i, as does its inverse. Each other N-orbit in X_i is k_iR_i for some k_i∈K, since G=NK is transitive on X_i. All such N-orbits have the same size, and write m_i for their number. Pick representatives k_{i,a}∈K for these copies, with a ranging over an index set of size m_i. The bijection

    (x,a) ↦ k_{i,a}(x),   x∈R_i

identifies X_i with m_i copies of R_i. By centrality and equivariance L_{k_{i,a}(x)}=L_x as permutations of Q. Consequently for any two nonsingleton global branches the operation is

    (x,a)▷(y,b)=(x▷y,b),                  (1)

where the right-hand operation is in R. In particular it is independent of the source copy index.

The restrictions to R of all L_x with x∉S equal restrictions of translations from R, so Inn(R)=N|_R. Therefore its global orbits are exactly R_i. Within X_i, the inner action does not move the copy index and on each copy is exactly the inner action of R_i. Every child subtree of X_i is accordingly one of m_i repeated copies of the child subtrees of R_i. This includes R_i a singleton, in which case X_i is trivial with m_i singleton children.

The original tree has height at least three, so some X_i has a nontrivial internal operation. By (1), the corresponding R_i has nontrivial internal operation. Its subtree has finite depth, because all its child subtrees occur in the tree of X_i. Hence R∈tOS and its tree also has height at least three. In particular R has at least two global orbits. Finally |R|=sum_i |R_i| < k+sum_i m_i|R_i|=|Q|.

The isomorphism class of R is intrinsic to Q: N is determined by Q; any alternative choice R'_i is k_iR_i for k_i∈K. The piecewise map x↦k_i x preserves the operation, since L_{k_i x}=L_x and each k_j commutes with L_x. Thus any isomorphism of Q sends a choice of R to a choice in the target, and all choices are isomorphic.

### Copy-multiplicity lifting

Suppose B is any finite tOS quandle with the same tree as R. Index its global orbits B_i by a rooted-tree isomorphism matching the branches R_i. Form a quandle candidate Q(B) on the disjoint union of k singleton labels s_1,...,s_k and the sets B_i×Z/m_iZ. On pairs from these latter sets use (1) with B in place of R. All translations fix the s_j. Let the translation of s_1 act by (y,b)↦(y,b+1) on every B_i×Z/m_iZ, and let translations of the other singleton labels be identities.

Idempotence and bijectivity follow immediately. For left self-distributivity, the translations from B act on the base coordinate alone, and satisfy translation equivariance there. The singleton translation acts on the copy coordinate alone and commutes with those translations; the translation attached to any element is independent of its copy coordinate. The singleton labels are fixed by every translation. These facts check the equivariance identity for both arguments in B-copies, one argument a singleton, and both arguments singleton, hence prove the quandle identity.

The group generated by translations from all B-copies acts on each fixed copy through Inn(B), transitively on its B_i coordinate. The singleton shift then makes all copies of B_i one global orbit. Its size m_i|B_i|=|X_i| is greater than one, so the designated singleton labels are exactly the singleton global orbits. The internal subtree of this inflated orbit is m_i copies of the child subtrees of B_i (or m_i singleton children if B_i is a singleton); the full tree is exactly the original tree. In particular Q(B) lies in tOS. Recovering the intrinsic smaller quandle by the preceding removal procedure yields B, by choosing copy index zero in every branch.

Thus if B and B' are nonisomorphic and have the tree of R, Q(B) and Q(B') cannot be isomorphic: their intrinsically recoverable smaller quandles differ. This establishes the lifting assertion, regardless of repeated isomorphic branches or different copy multiplicities, since an arbitrary matching by tree suffices and the recovered B is intrinsic up to isomorphism.

### Unconditional nonrecognition with two or more singleton roots

If any m_i>1 and k≥2, construct Q(R) as above in two versions. In the first only s_1 has the nonidentity copy shift. In the second give s_2 the same shift. The generated group and all internal branch trees are unchanged. The number of singleton global orbits whose left translation is nonidentity is respectively one and two, an isomorphism invariant. Thus the original tree has at least two realizations.

If all m_i=1, R itself has nontrivial internal operation, so H=Inn(R) is a nontrivial finite nilpotent group. Its center contains z≠1. Form the disjoint union of R and k singleton labels, in one version giving every label the identity translation and in the other giving s_1 the action z on R, fixing the singleton labels. Since z belongs to H and is central, the generated action on R has the same orbits, and L_{z(y)}=L_y. Thus the mixed equivariance identities hold, while the old identities inside R are unchanged. The two versions have identical trees and different numbers (zero and one) of singleton labels with nonidentity translation. This also settles the all-m_i=1 case with just one singleton label.

The remaining case with a singleton label reduces to the smaller R. In any minimum-order recognizable quandle of height at least three, R would be recognizable by the lifting assertion, contradicting minimality. Thus a minimum-order counterexample to the recognition conjecture has no singleton global orbit.

## 3. Sylow quotients and replacement

Let Q be a finite tOS quandle, with finite nilpotent G=Inn(Q). If G=1 the operation is trivial; henceforth assume G≠1. Write G=product_p P_p for its unique Sylow subgroups, and N_p=product_{q≠p}P_q. Define Q_p to be the set of N_p-orbits, with operation

    [x]_p▷[y]_p=[x▷y]_p.

This is well-defined: for a,b∈N_p, equivariance gives
L_{a(x)}b(y)=a L_x a^{-1}b(y), which lies in the same N_p-orbit as L_x(y) because N_p is normal in G. The induced translations are bijective, and the quandle identities descend. The map Q→Q_p is a surjective quandle homomorphism. The inner group of Q_p is the image of G in the action on these classes, generated by the induced translations; N_p acts trivially and the image is a p-group. The global orbits of Q_p are exactly the images of the global orbits of Q, since N_p-orbits stay within global G-orbits, and the induced group acts transitively on the image of each.

On a fixed global orbit X_i, choose x_i∈X_i and let H_i=Stab_G(x_i). A subgroup of a finite direct product of p-groups for distinct primes is the product of its intersections with those p-groups: for h∈H_i, its p-component is a power of h, by the Chinese remainder theorem on the pairwise coprime component orders, hence lies in H_i. It follows that X_i≅G/H_i as a G-set is bijective to

    product_p P_p/(P_p∩H_i).

These factors are exactly the N_p-orbit sets X_{i,p} lying over X_i. The map x↦([x]_p)_p therefore gives a bijection from X_i to product_p X_{i,p}. It preserves the operation coordinatewise because every projection is a quandle homomorphism. Thus Q is the **orbit-labelled product** of its Q_p: the underlying set is a disjoint union over global-orbit labels i of those products, not the unrestricted Cartesian product of the Q_p.

The P_p action on Q_p is faithful. Indeed if g∈P_p fixes every Q_p class, it fixes all p-coordinates; it also fixes every other coordinate since it belongs to N_q for q≠p. Injectivity of the combined map implies g fixes all Q and hence g=1. Thus Inn(Q_p)≅P_p. In particular if a Sylow subgroup is nontrivial, at least one of its global orbit factors has size greater than one.

### Branchwise product of orbit-series trees

More generally, take finitely many finite quandles A_p indexed by distinct primes p, with inner p-groups and the same number of global orbits, labelled compatibly by i. On the disjoint union of product_p A_{i,p} define the componentwise operation. The result is a quandle: each A_{i,p} is invariant under its full inner group, so the componentwise left translations are permutations of the displayed set and the identities hold coordinatewise.

The generated group is a subgroup of product_p Inn(A_p) and projects onto each factor, because every source element of each A_p occurs as a coordinate of some element in the labelled product. A subgroup projecting surjectively onto groups of pairwise coprime orders is the whole product: its order is divisible by every factor order, hence their product, while by Lagrange its order is at most that product. Consequently global orbits in the labelled product are precisely the sets product_p A_{i,p}.

The same argument applies recursively inside each such product: for a subquandle C_p of A_p, its inner group is a quotient of a subgroup of Inn(A_p) (restrict the group generated by the L_x for x∈C_p), hence a p-group. On product_p C_p the inner group is the product of their inner groups. Its orbits are all products of one child orbit from each factor. When a coordinate becomes a singleton, it remains a singleton in this recursion; stop a branch precisely when the entire product is a singleton. This proves that the orbit-series subtree on a labelled product is the recursively synchronized product of the factor subtrees, with terminal singleton coordinates padded by stationary singleton steps. In the level-regular description of the source, this is simply multiplication of corresponding branching numbers, padding finished sequences by ones.

Applied to Q and the Q_p above, this also proves Q_p∈tOS: if a factor admitted a nonterminating descending orbit sequence of nonsingleton subquandles, one could choose a child in every other coordinate at every step (keeping singleton coordinates stationary), giving a nonterminating sequence in Q. Conversely finite terminating factor trees yield a terminating product. The height of the product is the maximum of the factor heights. In particular height at least three implies at least one Q_p has height at least three.

### Intrinsic replacement

Suppose Q_p has another finite tOS realization B of its tree. Its global orbit sizes are p-powers. By the source's nilpotence lemma Inn(B) is nilpotent. For each q≠p, a Sylow q-subgroup is normal, so its orbits on any transitive global orbit of Inn(B) have equal sizes; they partition a set of p-power size and have q-power size. Therefore they have size one and the subgroup fixes every point. Faithfulness forces the subgroup to be trivial. Hence Inn(B) is a p-group (possibly trivial in the wholly trivial case).

Replace Q_p by B in the orbit-labelled product, matching global orbit labels by the rooted-tree isomorphism. The preceding product argument shows the new quandle has exactly the original tree and belongs to tOS. Its inner group is the product of the component inner groups, and taking the canonical quotient by the product of all q-Sylows for q≠p recovers B: those groups move freely between all choices of the other coordinates of a fixed label, in the sense of transitivity, and leave the p-coordinate fixed. (No claim of a free group action is needed.)

The canonical primary quotient is isomorphism-invariant, since a quandle isomorphism conjugates its inner group and carries characteristic Sylow factors to the corresponding factors. Thus if B is not isomorphic to Q_p, the new full quandle is not isomorphic to Q. Likewise any two distinct primary realizations give distinct full realizations.

If G has at least two prime divisors and Q has height at least three, choose p with Q_p of height at least three. There is q≠p with P_q nontrivial, so at least one global q-coordinate has size >1. For that orbit the size of Q's orbit is strictly larger than its p-coordinate size; for all others it is at least as large. Hence |Q_p|<|Q|. If Q were a minimum-order counterexample, Q_p could not be recognizable, by minimality and the source's height characterization; but then intrinsic replacement would give a second realization of Q's tree, contradiction.

## 4. Consequences and concrete new covered trees

The reductions in §§2–3 prove that if the conjecture fails, a smallest counterexample has no singleton global orbits and a p-group inner group. Conversely the conjecture for that restricted class excludes the existence of any counterexample by minimality. No bound on p, order, number of orbits, or depth is assumed.

They also give a practical nonrecognition certificate: compute singleton removal or primary quotients as applicable; if any resulting smaller tree is already known nonrecognizable and has height at least three, lift two distinct realizations back. Iteration terminates, since each nontrivial reduction strictly decreases order.

Example outside the previously recorded sufficient conditions on the full tree: take a two-root tree with branch sequences (p,p) and (p) for any prime p. The [cyclic-module theorem](../im-results/cyclic-trivial-orbit-agent1.md) supplies at least p distinct realizations. Attach any positive number of singleton global orbits, with cross-actions from and to them initially trivial. The removal/lift result preserves nonrecognition. The full tree has at least three roots, violates medial padded cross-divisibility (p does not divide 1), and is not within the original two-root hypothesis.

Further, for a two-root quandle whose inner group has nilpotence class at most two, the displacement group is abelian: modulo the center of G, translations from each root have a common image (conjugates agree in the abelian quotient). Thus the displacement group generated by L_xL_y^{-1} has cyclic image modulo the center. A group cyclic modulo a central subgroup is abelian. By the standard medial criterion (derived in the [medial theorem](../im-results/medial-tree-agent1.md)), this quandle is medial and the previous nonrecognition theorem applies at height at least three. A two-root minimum counterexample therefore needs inner nilpotence class at least three.

## 5. Evidence, limitations, and next obligation

All proofs above use finite group arguments and direct quandle identities, not finite experimental extrapolation. They have not yet been checked in Lean or independently reviewed by another persistent agent. The primary-source scope comes from the repository's [source notes](../resources/source.md) and the arXiv abstract; the full primary text was not re-acquired in this invocation. Related primary decomposition theory for connected faithful nilpotent quandles exists in Bonatto–Stanovský, *Commutator theory for racks and quandles*, Theorem 1.4 and §6.2. The present argument concerns the orbit-labelled decomposition for potentially disconnected quandles with **nilpotent inner group**, preservation of the orbit-series trees, and the counterexample-lifting reduction. No claim of external priority for the group decomposition itself is made; priority of the reduction requires a fuller literature check.

The remaining research target is the singleton-free p-group case, beyond the medial-realizable and two-root one-trivial cases. A useful next structural question is whether, in a minimal counterexample, the abelianization or central layers of the inner p-group can be altered without changing the recursive orbit sizes, while changing an intrinsic quandle invariant. That would address the residual case, rather than only reduce order.

No changes to the authoritative portfolio or verified-solution count are warranted until integration and independent review.
