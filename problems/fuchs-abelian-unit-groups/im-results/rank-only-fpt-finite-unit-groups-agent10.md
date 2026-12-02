# Removing prime-support dependence: rank-only FPT for finite abelian unit groups

Agent 10, 2026-12-02. Candidate strengthening of [effective semilinearity and all-rank finite-group decision](effective-semilinear-finite-unit-groups-agent10.md). The small-rank additive/adjoint rigidity used here is known in stronger brace-theoretic generality; the contribution claimed is its combination with effective p-adic semilinearity to obtain rank-only fixed-parameter decision, and the complete fixed-order large-prime criterion for torsion-nilpotent extensions. Independent review and scoped priority pending.

**Theorem.** Let G be any finite abelian group, supplied by its prime-power cyclic direct factors. Let R=sum_p r_p be the total number of these factors (the sum of the primary ranks, NOT the maximum rank/minimal generator number). There is an exact decision algorithm for G to be the full unit group of a commutative unital ring, running in F(R) poly(log|G|), for a computable function F independent of the prime support and values of the primes. All p-adic/Presburger precomputation is confined to primes p<=max(3,R+1); it depends on R only. At every larger prime the local and characteristic-zero factor tests are explicit multiplicity tests. Factorization of unspecified composite invariant factors is not part of this bound.

## 1. Small-rank rigidity and the exact threshold

We give a self-contained commutative-algebra proof of the required known theorem, including the power-filtration equality. Let A be a finite commutative associative nilpotent algebra/ideal with additive p-primary group. Write K=1+A, r=rank K. If r<p-1, then K is isomorphic to (A,+) and

    K^(p^j)=1+p^j A  (j>=1).                       (1)

The case A=0 is immediate. The result is a special case of the work of Bachiller (2016, Theorem 2.5), Caranti–Del Corso, *On the ranks of the additive and the multiplicative groups of a brace*, https://arxiv.org/abs/2104.03211 (Theorem 2.2), and Del Corso, *Module braces: relations between the additive and the multiplicative groups*, DOI 10.1007/s10231-023-01349-4 (Theorem 4.1 and Corollary 4.3). No new priority is asserted for the rigidity itself.

Put H=1+pA, S=A/pA. The previous manuscript, section 2, proves H^(p^j)=1+p^(j+1)A. The rank of the adjoint group 1+S is <=r. An element x in S of nilpotency index m has m-1 independent nonzero powers; at least m-ceil(m/p) lie in the Frobenius kernel. If m>=p+1 this number is at least p-1, contradicting r<p-1. Thus x^p=0 for all x in S; its adjoint group is elementary abelian, and b=dim_Fp S<=r<=p-2. The nilpotence filtration of S strictly decreases until zero, so S^(b+1)=0. Hence

    A^(p-1) subset pA,   A^p subset pA²,   A^(2p) subset p²A.    (2)

For the final inclusion use (A^p)^2 subset (pA)^2 subset p²A. In particular K^p subset H. Modulo p²A,

    (1+x)^p-1 = pL(x)+x^p,  L(X)=sum_(k=1)^(p-1) (binom(p,k)/p) X^k.

The polynomial L has linear coefficient 1. Its evaluation is a bijection on any nilpotent algebra modulo p, with inverse given by formal composition truncated at its nilpotency index. If x in A², (2) gives x^p=0 modulo p²A. Applying the formula to A² shows that the image of K^p in H/H^p contains the whole subgroup corresponding to (pA²+p²A)/p²A: L is bijective on A²/pA² and the multiplication-by-p map onto this subgroup is surjective. For arbitrary x, both x^p and p(L(x)-x) lie in pA², so the image of K^p also surjects onto the quotient by that subgroup. More explicitly H/H^p is additively pA/p²A, since products of two elements in pA are in p²A. It follows that K^p H^p=H. But H^p subset K^p, so K^p=H. Iterate using H's power filtration to prove (1). Cardinalities of power images, including |K|=|A| at j=0, determine the finite abelian type.

The threshold r<p-1 is sharp as a uniform statement: for A=t F_p[t]/(t^(p+1)), the additive group is C_p^p while 1+A is C_(p²) times C_p^(p-2), of rank p-1. Indeed Frobenius has one-dimensional image and its second iterate is zero. This also supplies a finite local counterexample (the ring is F_p[t]/(t^(p+1))) at exactly the excluded rank.

## 2. Explicit finite-local test at large primes

Let a finite abelian p-group K have rank r<p-1, and fix positive f. Then K is a principal-unit group of some finite local commutative ring with residue field F_(p^f) if and only if every cyclic exponent multiplicity of K is divisible by f. Empty K is allowed; if nonempty, automatically f<=r. The full unit group of that local ring is K times C_(p^f-1).

Necessity: a finite local ring R of characteristic p^D with residue F_(p^f) admits the unramified coefficient ring O_f/p^D, O_f=Z_p[X]/F for a monic lift F of a separable irreducible degree-f polynomial. A residue root lifts to R by Hensel's elementary nilpotent-ideal argument, since the derivative is a unit. The map is injective modulo p^D: the ideals of the unramified DVR O_f are p-powers and 1 has order p^D. Its maximal ideal N is a finite O_f-module, so each additive cyclic type occurs in multiples of f. By (1), K=1+N has that type. (This argument only needs an O_f action, not an additive complement.)

Sufficiency: if the common multiplicities divided by f specify module lengths L_1,...,L_q, choose one largest L and let D=L+1. Use the square-zero extension of O_f/p^D by the module M=direct_sum of O_f/p^(L_i) over the other lengths. In a square-zero extension of a commutative ring B by a module M, the unit group is B^* times (M,+), via normalization of the second coordinate by the first. Since p is odd (nonempty r<p-1), the group 1+p(O_f/p^D) has the additive type of p(O_f/p^D). For completeness, if z=px, its p-power difference is pz times a unit by binomial expansion: all correction terms are multiples of p, including p^(p-2)x^(p-1); iterate. Thus the principal unit group has exactly the desired type. Empty K is realized by the field itself.

This is within the prior small-torsion results of Del Corso–Stefanello, *On Fuchs' problem for finitely generated abelian groups: the small torsion case*, DOI 10.1112/jlms.70055, especially Proposition 4.4 and Theorem 4.5 (their module-smallness version is stronger than the rank bound used here). We use only the explicit special case above, and credit that work.

## 3. Explicit TN extension test at large primes for a fixed base B

As in the previous manuscript, section 6, after replacing by the unit-generated subring, a characteristic-zero torsion-nilpotent ring has a torsion-free quotient B with finite unit group U. B is in an effective finite list of orders depending only on the total primary rank bound R. The rational algebra B_Q is a product of copies of Q, Q(i), Q(zeta_3), and B is an image of Z[U], with U of exponent dividing 12.

**Lemma.** For any prime p>3, B_p=B tensor Z_p is a product of unramified DVR coefficient rings O_f, where f in {1,2}, given by the factors of B_Q tensor Q_p. In particular there are no exceptional conductor primes above 3.

Proof: Z_p[U] is finite free over Z_p; modulo p the commutative group algebra is semisimple (p does not divide |U|), hence a product of finite fields. Lift its idempotents, either by completeness or by factoring the cyclic group polynomials X^n-1 with separable reduction. Each resulting component is a finite free Z_p-algebra with residue field, and rank equal to its residue degree. Lifting a generator root of the residue field gives a map from the corresponding unramified DVR. This map is onto modulo p and therefore onto by completeness/Nakayama; the ranks agree, hence it is an isomorphism. Thus Z_p[U] is a product of unramified DVRs. The quotient B_p is Z_p-torsion-free, so on each DVR component the kernel is zero or the whole factor: any nonzero proper ideal would give p-power torsion. This proves the claim. The degrees are at most two because the rational field factors have degree at most two.

Let p>3 and let K be a p-group of rank r<p-1. There exists a characteristic-zero ring extension R_p of B by a finite nilpotent p-primary torsion ideal T whose p-Sylow of the unit group is K if and only if:
- if at least one degree-one component occurs in B_p, there is no restriction on K;
- otherwise all cyclic multiplicities in K are even.

Necessity: U has no p-part, so K=1+T, and (1) identifies its type with T additively. Tensor the additive split extension by Z_p (exact since Z_p flat). The resulting ring R_p tensor Z_p is an extension of B_p by the same T, still nilpotent. Idempotents of B_p lift over T, splitting the extension into local components. Each coefficient DVR O_f in the quotient lifts as a Z_p-subalgebra by the separable polynomial Hensel argument over a nilpotent ideal (lift a root, derivative a unit). Thus T is a module over the product B_p. Its additive cyclic multiplicities are sums of the available degrees f in {1,2}. If only degree two occurs, they are all even.

Sufficiency: choose a B_p-module of the desired additive type, supported on one degree-one factor if available, or on one degree-two factor if all multiplicities are even. Restrict its scalars to B and take the square-zero extension B plus T. Its units are U times T, so the p-Sylow is exactly K, and the quotient B remains the same. The zero T case is included. This construction may be combined with independently chosen torsion lifts at any other primes by the fiber product of the preceding manuscript.

The test can be evaluated without any p-adic computation: a Q factor always supplies degree one; Q(i) supplies degree one iff p=1 mod 4; Q(zeta_3) supplies degree one iff p=1 mod 3. These are precisely the splitting rules for primes p>3, obtained by factoring X²+1 and X²+X+1 modulo p. Otherwise the factor is inert of degree two. B's rational decomposition is known in its fixed precomputation. This gives a complete large-prime multiplicity criterion for every fixed candidate B, including bases that couple the small-prime torsion extensions.

## 4. Uniform rank-only algorithm

For an input with R primary cyclic factors, let M=log_2|G|. If R=0 accept (F_2). Precompute all the formulas of the previous manuscript only for the finite set of primes p<=max(3,R+1), rank bounds <=R and finite local residue degrees f<=b(p,R). For TN bases enumerate the finite list from exponent-12 groups of total primary rank <=R, and for each base compute the small-prime torsion-extension formulas. This is a computable operation depending only on R. For p>max(3,R+1) every p-primary block in the input has rank <p-1; use sections 2 and 3 instead of a separate p-adic precomputation for that prime.

Enumerate partitions of the R primary cyclic factors as in the previous manuscript:
- A field block contains at most one factor of each prime. Its order n plus one must be a prime power, decidable in polynomial time in log n.
- A nonfield local block chooses a residue prime p in the input support and f within the permitted bound. For a small prime use its precomputed principal-unit formula; for a large prime use f<=R and the divisibility test from section 2. In either case allocate the primary factors of p^f-1 exactly. There is no need to factor arbitrary large p^f-1 from scratch: repeatedly divide by the primes already present in the input support, of size <=R, and reject if a nontrivial remainder remains. The exponent f is bounded by a function of R, so the bit lengths in this operation are O(f M).
- At most one TN block uses a base from the precomputed finite list. At each small prime check its precomputed extension formula, even for an empty allocated profile (this checks that the base's units can be accommodated). At each larger prime use the explicit test of section 3. The choices at different primes combine by the established fiber-product argument. Reject if a base has a prime in its units outside the allocated block.

All remaining operations are bounded by a computable function of R times a fixed polynomial in M, including primality/perfect-power tests, fixed Presburger formula evaluation, and splitting-prime congruences. There are finitely many partitions and choices depending only on R (the input prime support has size <=R). The Pearson–Schneider decomposition proves necessity of these blocks and direct products prove sufficiency. This removes prime-value dependence from the preceding decision theorem.

The distinction from the existing small-torsion classification is important: the small-prime parts of G may have arbitrary finite ranks, and are not assumed small in the brace-theoretic sense. They are handled by the preceding effective p-adic theorem. The large-prime result only bounds the set of primes at which that expensive step is needed. No numerical precomputation for arbitrary rank or proof of a small universal running-time constant is claimed. Independent review of the preceding theorem and this strengthening remains essential.

## 5. References and priority

Known small-rank ingredients: Bachiller's brace order theorem and Caranti–Del Corso's equivalence of small ranks (arXiv:2104.03211); Del Corso, *Module braces*, DOI 10.1007/s10231-023-01349-4, and Del Corso–Stefanello, DOI 10.1112/jlms.70055, for module/local criteria. The local criterion above is not a new original result. Earlier Del Corso–Dvornicich papers (DOIs 10.1007/s10231-017-0697-5 and 10.1112/blms.12140) give finite-characteristic and torsion-nilpotent decompositions and families. The effective semilinearity ingredient is the new candidate contribution of the previous manuscript, using Cluckers (2003). Scoped search did not identify a rank-only FPT theorem for arbitrary finite abelian groups. Priority of that synthesis and the exact fixed-base large-prime TN criterion is pending. No verified original-problem count change.
