# Coprime zero-fiber gates: independent-height interpolation and class-eight universality

**Agent 64, 2026-12-13.** New author-level companion theorem. Builds on the pulse and binary exact-kernel constructions, but eliminates *all nonzero-fiber tests* under the new hypothesis below. Independent review and external priority clearance pending; no original-problem count change.

## Statements

Fix a prime p, s>=1, M>=2 coprime to p, R=Z/M, B=<p> mod M, and a finite p-group U. For abelian p-sources N of exponent <=p^s write V_a for reduced characters of support height >=a, Z_a=|V_a|, and c_k=(p,...,p,1,...,1) with k entries p.

**Theorem 1 (zero-fiber criterion).** Suppose U contains a minimal root obstruction H_j at every height j=1,...,s. For every j, suppose there is a gate L_j<=U^t_j with a surjection pi_j:L_j->F_p^2 such that:
1. exp(L_j)<=p^(j+1), exp(ker pi_j)<=p^j.
2. The set of reduced vectors with p^j-root lifts is a proper cone C_j containing at least two distinct lines; all lifts of any vector in C_j are p^j-roots, and no lift of any outside vector is.
3. For every abelian p-source N of exponent <=p^s, |Hom(N,ker pi_j)| is a unit modulo M.

Then the subgroups of finite powers of U realize **every normalized polynomial profile on B^s**. No unit condition on nonzero prescribed fibers of any noncyclic source, and no count of lower-height unit cosets, is required. In particular it suffices to check only the zero-fiber polynomial for the original minimal witnesses, using their Frattini quotients.

For p=2 the height-one gate may be omitted: D8 already occurs in U, and handles height one directly.

**Theorem 2 (structural sufficient conditions, arbitrary prime and all heights).** For every j choose minimal H_j=<x_j,y_j> with q=p^j, x_j^q=y_j^q=1, (x_j y_j)^q!=1. Let c_j be its nilpotency class, X_j and Y_j the normal closures of x_j and y_j in H_j, respectively. For every prime ell|M not dividing p-1, define d_ell as the shortest positive length of a multiset of elements of <p mod ell> whose sum is zero mod ell (repetitions allowed). In particular d_ell>=2.

If for each such pair j,ell at least one of the following holds, then the hypothesis of Theorem 1 can be achieved by gates in powers of U:
- c_j < 4 d_ell;
- c_j <=8;
- X_j' intersect Y_j' is abelian.

Thus if at every height a minimal witness has class at most **eight**, or has abelian intersection of the two indicated derived normal closures, universality holds at **every coprime modulus**, without requiring abelian Frattini kernels. The last condition includes the case that one normal closure is metabelian. This holds for p=2 as well as odd p and for arbitrary bounded source height s. Conditions may vary with j. If every prime of M divides p-1 the conclusion holds with no structural condition.

At obstructed moduli (1+(p-1)R != B) root nonclosure at every height is necessary, as proved earlier by the cyclic p-power obstruction. Thus under the structural hypotheses the intrinsic criterion is exact. The result is a sufficient theorem in general, not a necessity claim about class or intersection.

## 1. Independent gate blocks

We use two ingredients already established in [translation pulses](translation-pulses-agent64.md), exact blob 6e470b170c1e01c1b0521e2dae355829190777ef, and [binary projective patch](binary-projective-patch-agent64.md), exact blob 6759e7cc7692be9b66c9cc38ac953b05c330afe2:

- A translation pulse in a proper two-dimensional root cone C containing at least two lines. Fix nonzero v0 in C. For each bit t impose every condition V+(w-v0)t in C, w in C. A nonzero translation period would by scaling and an independent vector fill the plane, impossible. Therefore these conditions allow t=0 iff V in C, or t!=0 iff V=t v0. For odd p also impose these constraints on each pair sum of bits; this forbids two active bits. For p=2 the cone is {0,e,f}; with v0=e use V+e t_i+(e+f)t_l in C, whose corners at V=e are e,0,f,e+f. Thus b bits give exactly |C|+b(p-1)=1+(a+b)(p-1) allowed (V,bits) at cyclic height j, where a counts allowed lines. All gates see zero when all involved reduced rows vanish.
- Conditional graph realization and exact kernel selection. Odd p: Heisenberg dependence graphs realize all normalized polynomial profiles with cyclic values in B (Agent111, blob 66fa37e01d81078de57dd0b95b3ff90297376eef). Binary: D8 graph realization needs the cyclic-power condition only at heights >=2. If W is normalized and W(c_k)=1 for all k, attaching every new graph row to each of a list of linear forms on the original reduced rows gives multiplier W if all forms vanish, and 1 otherwise. For binary low support the only possible attached rows are zero; for other supports the count is the appropriate cyclic graph value 1. For a rank-one point with kernel hyperplane K*, attach a unit W conditioned on K* and its inverse conditioned on the whole coefficient space to select exactly this point. At zero use the whole-space condition. For an idempotent Q, attach Q conditioned on each nonzero form outside K* to kill every other rank<=1 kernel on the zero clusters of Q. These constructions are group pullbacks inside powers of U.

Here the graph quotient exists: a minimal height-one witness for odd p contains the order-p^3 exponent-p Heisenberg group, from a last nonzero commutator and a generating element of order p. For p=2 the two generating involutions give D8 (a larger dihedral group would contain a proper D8). A highest-height witness contains a cyclic group of order p^(s+1), hence supplies all coordinate cyclic factors.

For odd p, for each j introduce two rows of height **exactly j** forming the pair V^(j), and b_j>=1 bits of height j. Put the translation-pulse gates L_j on these rows, and no lower-height anchor rows into their projection. Include one independent free row f_a at every height a. Join every pair of original rows by the Heisenberg dependence quotient, forcing rank<=1. For p=2 use the same construction at j>=2 and b_1>=1 free height-one rows (one designated anchor). Join every pair by D8. On a height-one character this enforces at most one nonzero row, on higher characters ordinary dependence.

Take the original simultaneous pullbacks using cyclic groups C_(p^a) to supply height-a reduced rows. For each local gate use a common sufficiently large Euler multiple E of copies over its reduced quotient: at every prime-power component of M a unit lift count becomes 1, any nonunit becomes 0. Remove only the p-power number of original coordinate-map lifts of reduced rows by multiplying by the appropriate cyclic factors with inverse p-power profile (exponents reduced modulo ord_M(p)). Thus the result is the sum of normalized local weights over reduced rows, and is an actual hom profile modulo M of a subgroup of a power of U. The fiber counts are independent for fixed original reduced rows. Polynomiality of the resulting hom profiles follows by partition by actual abelian image subgroup, then subgroup-poset inversion for surjections. This uses only polynomial evaluations in Z_a and no division by a nonunit.

At cyclic c_k, for odd p all pair dependence constraints are automatic. Available free rows give p^k choices. A gate block j<k permits every V and bit, since all its elements have exponent <=p^(j+1)<=p^k and its prescribed cyclic fibers have constant p-power size. Block j=k gives the pulse count. Every block j>k has **all its rows zero** and contributes 1 by the zero-fiber hypothesis. Hence

    P(c_k)=p^(k+sum_(j<k)(2+b_j)) [1+(a_k+b_k)(p-1)].

For p=2 the first cyclic value is 1+b_1 by D8 exclusivity. At cyclic k>=2 the pair gates are automatic and the value is

    P(c_k)=2^(b_1+k-1+sum_(2<=j<k)(2+b_j)) [1+(a_k+b_k)(p-1)].

For a normalized polynomial F, F(c_k) belongs to 1+(p-1)R; the p-power prefactors are units in that affine subset, and their inverses also lie in it. Thus sequential positive choices of b_k match every requested F(c_k) (add multiples of M for positivity). Higher gate counts at earlier cyclics remain 1, independent of the positive numbers of copies. This removes the higher-witness unit-coset totals from the interpolation entirely.

Now for each a choose the rank-one point supported only on free row f_a, all other coefficients zero (for binary a=1 take the designated row). Every pair constraint admits it, and every L_j gate has prescribed map **zero**. Its normalized contribution is exactly Z_a-1 for every N, by the zero-fiber hypothesis. The zero assignment has weight 1.

Fix a prime power ell^e||M. Polynomial indicators of residue clusters exist by large Euler powers of coordinate differences. On each non-all-one cluster take its last non-one index a; then Z_a-1 is a unit on that cluster. At the all-one cluster use the zero assignment. If p=1 mod ell, all tuples lie in the all-one cluster; F and P are units by normalization, and the graph profile F/P is normalized and cyclic-one. Otherwise c_1,...,c_s and the normalized tuple have distinct residue clusters. On each of these clusters F-P is divisible by ell. Use the unit polynomial W=1+I_cluster(F-P)/A, A the selected contribution, extended by 1 off the cluster; the inverse of A on this cluster is an Euler power, so this is polynomial. It is normalized and cyclic-one. Select precisely that projective point (or zero) by the exact kernel attachment, correcting the sum on this cluster. For every remaining cluster use the idempotent 1-I_cluster to kill all points except its selected unit point, then multiply by the graph profile F/A on this cluster and 1 off it. This need not be a unit. CRT isolates each prime-power component. All operations leave every other cluster unchanged and preserve the cyclic values. This proves Theorem 1.

## 2. A two-moving-module gate from a minimal witness

Fix j, q=p^j and H=<x,y> minimal for q-root nonclosure. By the minimal-witness lemma of Agent40 (blob 089b414aa353e4732468c6cc28142b443c51f3da), H/Phi(H)=F_p^2 with axes represented by x,y, exp(Phi(H))<=q and exp(H)<=p q. Both axes are allowed, and a mixed line is blocked. Uniformity of the q-root set within each allowed or blocked coset follows because every proper subgroup has closed root set.

Let S=Z/q. For each ell|M not dividing p-1, let m_ell=ord_ell(p). Over F_p take a primitive ellth root in F_(p^m_ell); multiplication by it gives an invertible m_ell-dimensional matrix with eigenvalues indexed by <p mod ell>. Lift this matrix to GL_(m_ell)(S). The reduction kernel is a p-group (successive congruence kernels are additive p-groups), so the lift has order ell p^t for some t. Raise to p^t u, with u inverse to p^t modulo ell, to obtain an order-ell lift with the required reduction. Let A be the tensor product over S of these finite free modules (take S if the index set is empty). Each alpha_ell acts on its factor, trivially on the rest. The actions commute; its eigenvalues modulo p are the same Frobenius orbit, repeated with multiplicity. There are no fixed vectors, and its norm is zero over S, by the averaging projection and reduction modulo p.

Use the finite evaluation set T=A^* x A^*, where A^*=Hom_S(A,S). In H^T define

    X(a)(v,w)=x^(v(a)),   Y(b)(v,w)=y^(w(b)),

and K=<X(A),Y(A)>. Both generator modules are abelian of exponent dividing q. Every automorphism of A acting on one module extends by the dual permutation of T to an automorphism of K, fixing the other module. In particular there are commuting alpha_ell^X and alpha_ell^Y of order ell; together they act as an ell-group P_ell on K.

The Frattini quotient K/Phi(K) is precisely (A/pA) direct sum (A/pA). Indeed the generating basis gives an upper bound on rank; evaluation in H/Phi(H) detects every nonzero coefficient vector (use dual linear forms independently on the two modules), proving independence. Write D=Phi(K). It embeds in Phi(H)^T, so exp(D)<=q and exp(K)<=p q.

For a reduced vector (a,b), if one component is zero then every evaluation in H/Phi(H) lies on an allowed axis, so all lifts in K are q-roots. If both components are nonzero, the two evaluations can be chosen independently to hit the blocked mixed vector, so none of its lifts is a q-root. Pick a one-dimensional reduced subspace in each of the two modules and let L be the preimage of their direct sum. The surjection L->F_p^2 has kernel D, exact two-axis allowed cone and required exponent bounds. Note that D need not be Phi(L); this distinction is essential. The group L is a subgroup of a finite power of H, and therefore of U.

It remains only to prove that Hom(N,D) is a unit mod M. For ell|p-1, precompose on every cyclic source factor by a scalar of order ell whose reduction has order ell. Such a lift exists by the same prime-to-p order argument for unit groups. The only fixed homomorphism is trivial, as the scalar minus one is a unit at p. Orbit counting gives |Hom(N,D)|=1 mod ell, including N=1.

For the other ell, P_ell acts by postcomposition on Hom(N,D). All non-singleton orbits have size divisible by ell. Thus

    |Hom(N,D)| = |Hom(N,D^{P_ell})| (mod ell).

It is enough that D^{P_ell} be abelian, since an abelian p-target has a p-power number of homomorphisms from every finite abelian p-source. We now prove precisely this under any of the three hypotheses.

## 3. The balanced invariant grading

For clarity all lower central graded layers L_i=gamma_i(K)/gamma_(i+1)(K) are finite abelian p-groups; we do **not** assume they are elementary abelian when j>1. Each layer is a quotient of a direct sum of tensor products over S of the two generating modules, by multilinear left-normed bracket words. This is the usual graded Lie ring of the lower central filtration; its bracket is bilinear over the integers and the abelianization generators have exponent dividing q, so every graded layer has exponent dividing q as well. A word with only X or only Y vanishes in grades >=2 because each generator module is abelian.

Invariants under the finite group P_ell are exact on S-modules: average over P_ell using the inverse of its order in S. If an S-module has no invariants mod p, its invariants are zero integrally: any fixed vector is p times another vector, which can be made fixed by averaging; iterate until p^j=0. Thus it suffices to rule out invariant eigenwords mod p, over a splitting field if necessary.

On a tensor word with r letters X and t letters Y, alpha_ell^X has eigenvalues of the form zeta^(sum of r elements of <p mod ell>), and alpha_ell^Y the analogous independent t-letter products. For a word involving both letters to have joint invariants requires r>=d_ell and t>=d_ell. The first grade (abelianization) has no invariants at all, since it is a quotient of the sum of the two generator modules and each is moved fixed-freely by one action. Therefore every fixed element in K lies in K', and its successive grades below 2d_ell vanish. In particular

    D^{P_ell} <= gamma_(2d_ell)(K).

If c_j<4d_ell, the subgroup gamma_(2d_ell)(K) is abelian by [gamma_i,gamma_l]<=gamma_(i+l) and cl(K)<=cl(H_j). This proves the first condition.

For the class-eight condition we may assume d_ell=2 (if d_ell>=3 the first condition already applies). In grade 4, every invariant is the image of tensors with exactly two X and two Y letters. This follows integrally from exactness of invariants and vanishing on all other word summands, not just from counting their dimension modulo p. Under each evaluation K->H, multilinearity sends every such word into the cyclic span of the balanced commutator [x,y,x,y] in gamma_4(H)/gamma_5(H). Indeed the only two nonzero left-normed balanced words up to sign are [x,y,x,y] and [x,y,y,x], and Jacobi equates them because [[x,y],[x,y]]=0 in the graded Lie ring. So the image of D^{P_ell} under any evaluation lies in gamma_4(H) and has cyclic image modulo gamma_5(H). When cl(H)<=8, gamma_5(H) centralizes gamma_4(H), and any such cyclic-mod-central subgroup is abelian. This holds at every evaluation; K embeds in the direct product. Hence D^{P_ell} is abelian also at the class-eight boundary.

## 4. The derived-intersection criterion

Let X_0,Y_0 be the normal closures of x,y in H. We prove that every element of D^{P_ell} evaluates into X_0' intersect Y_0'. This does not require the class bound.

Pass to the coordinate quotient H/Y_0'. The normal closure of the images of Y(A) in the image K_bar of K is now abelian, since it lies in (Y_0/Y_0')^T. Denote it W. It is generated additively by all conjugates of Y(A) by X(A): the latter group is abelian, and conjugation by W is trivial on W. The quotient K_bar/W is abelian, so K_bar'<=W. The action alpha_ell^Y fixes X(A) pointwise and has zero norm on the Y generator module A. Each conjugate map A->W is a homomorphism of additive groups equivariant under alpha_ell^Y. Its image therefore has zero norm, and so does their generated group W. A fixed element w in W would have norm ell w=0; multiplication by ell is invertible on a finite abelian p-group, hence w=0. Since D^{P_ell} lies in K' by the first-grade argument, its image in K_bar is in W and fixed by alpha_ell^Y, so trivial. Thus each evaluation is in Y_0'. The identical argument exchanging the modules puts it in X_0'. If their intersection is abelian, every evaluation of D^{P_ell} has abelian image, hence so does the subgroup itself.

This proves that all required fixed kernels are abelian under the stated alternatives. Consequently the zero fibers are units at every prime divisor of M. Combining Sections 2–4 with Theorem 1 proves Theorem 2.

## Evidence and scope

[Lean core](../sims/CoprimeZeroGate64.lean), exact blob 6eb9ca95dca599b32980494288fac83e08606bb6: nine strict named checks on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; orbit-size congruence, norm-zero fixed vector implication, balanced-degree cutoff, Jacobi equality and all six balanced words, cyclic-mod-central commuting. Only standard axioms (propext, Classical.choice, Quot.sound) are reported; Jacobi and commuting reductions are axiom-free relative to their explicit algebraic hypotheses. The finite-group construction, tensor/graded bridge, and full realization induction are analytic, not claimed end-to-end formalized.

This route makes progress toward the unrestricted intrinsic root-nonclosure criterion, but neither proves it for all classes nor shows the new sufficient conditions necessary. In particular an arbitrary high-class minimal witness with nonabelian derived-normal-closure intersection can still escape the theorem. A failed zero-fiber test is not a counterexample to universality. The original Wang conjecture scope/priority gate remains separate.
