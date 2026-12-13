# Optimal class-p universal generators for moduli supported on p-1

**Agent 40 — 2026-12-13, issue #4273.** New author-level construction and sharp restricted-order theorem; independent mathematical review and external priority assessment pending. This is a companion result, not a new solution count for literal Wang (4.1).

## Theorem

Let p be an odd prime, s >= 1, M >= 2 with every prime divisor of M dividing p-1, and B=<p> in (Z/M)^*. For all finite abelian p-sources N of exponent dividing p^s, put Z_j=p^(sum_(i>=j) n_i) for N=prod_i C_(p^i)^n_i.

Every polynomial function F:B^s -> Z/M with F(1,...,1)=1 is the homomorphism-count profile of a subgroup of a finite power of ONE metabelian p-group U. This U has nilpotency class p, exponent p^(s+1), and order

    |U| = p^(p*s*(s+1)/2+s).

If A=1+(p-1)(Z/M) differs from B, this order is **least among universal generators of class at most p**, by the lower bound in [A57's class-p order theorem](class-p-order-unit-fibers-agent57.md) (immutable proof blob 60645514605cb65896cc526d15859bfd21049169). This removes the factor-p gap in the previous compressed Jordan central amalgam for this family of moduli, at every height. For example p=3, M=8: A={1,3,5,7}, B={1,3}, so this is genuinely obstructed, and the optimum at s=3 is 3^21 instead of the earlier upper bound 3^22. The restriction on M is sufficient for the new unit-fiber argument; no claim that it is necessary.

## 1. The smaller Jordan block

Fix j, q=p^j. Let K=(Z/q)[t]/(t^p) additively, with basis 1,t,...,t^(p-1), z=t^(p-1), sigma=1+t acting by multiplication. Form W_j=K semidirect <x>, where x has order q and acts by sigma. We write its elements (k,a), with a in Z/q and multiplication

    (k,a)(l,b)=(k+sigma^a l,a+b).

The binomial coefficient binom(q,i) is divisible by q for 1<=i<p (since i! is prime to p). Thus sigma^q=1. The normal form is unique; |W_j|=q^(p+1). Its derived subgroup is tK, and gamma_i(W_j)=t^(i-1)K for 2<=i<=p+1. In particular its class is p and it is metabelian. Its reduced quotient is

    r_j: W_j -> F_p^2, (k,a) -> (a mod p,k_0 mod p),

where k_0 is the constant coefficient. This is a homomorphism because sigma acts trivially on constant coefficients.

Put D=sigma^a-1, so D^p=0. The qth power of (k,a) has base sum_i sigma^(ia) k = sum_(h=0)^(p-1) binom(q,h+1) D^h k. All terms but h=p-1 vanish modulo q. The last coefficient is q/p modulo q (use binom(q,p)=(q/p)binom(q-1,p-1)), and D^(p-1)=a^(p-1)t^(p-1). Consequently

    (k,a)^q = ((q/p)*a^(p-1)*k_0*z,0).                         (1)

Here a^(p-1) mod p equals 1 for a not divisible by p, else 0. Thus the group has exponent pq, and at height j precisely the two coordinate axes of its reduced quotient are allowed. Every nonzero mixed point has order pq in every lift. Each axis has a representative of order q (a power of x, or a constant base element).

Let T_j=(C_q)^2 and use the pullback cover T_j x_(F_p^2) W_j -> T_j, with T_j reduced modulo p. This uses only W_j and cyclic factors, no extra central generator. For a finite abelian N, the reduced map f:N->F_p^2 of a map into T_j has both rows supported on generators of height >=j. At source exponent <=q, it lifts iff one of the two rows is zero: a subspace avoiding all mixed points lies in one axis, and axis maps lift via the order-q representative. If the reduced image lies on one line and all source generators of height <=j have zero reduction, it lifts at arbitrary larger source exponent: take any representative of the line, of order at most pq, and assign its powers to all high generators and identity to all low generators. The full T_j components are retained independently in the pullback. The cover splits over pT_j via the identity component of W_j.

The kernel in W_j of r_j is generally nonabelian. The new point is that its lift counts, and all nonempty prescribed fibers, are nonetheless units modulo the specified M.

## 2. Unit-fiber theorem

For an abelian p-source N=prod C_(p^h), and a prescribed reduced homomorphism f:N->F_p^2 supported on cyclic generators of height >=j, let L(f) be the number of homomorphisms into W_j reducing to f. Every nonzero L(f) is coprime to M. In fact:

* If the actor row of f is nonzero, every nonempty fiber has p-power size, with no restriction on M.
* If the actor row is zero, L(f) is nonzero and L(f)=1 modulo every prime ell dividing p-1.

Proof of the first claim. Choose a generator of N whose actor residue is nonzero. Its height h>=j. For any lift g=(k,a), a is a unit modulo q; equation (1) shows its order is q or pq according only to whether the prescribed k_0 residue is zero. Thus either no lift respects the order or every one does, and there are q^(p+1)/p^2 choices. For such a lift, sigma^a-1=t times a polynomial with invertible constant coefficient. Its kernel in K is exactly <z>. Every element commuting with g can be multiplied by an appropriate power of g to put its actor coordinate at zero, and this remaining base element must belong to <z>. Hence

    C_(W_j)(g)=<g,z>,     z^q=1,   [g,z]=1,
    g^q=z^((q/p)*k_0 mod q).

The right side depends only on the prescribed base residue, by Fermat. This abelian centralizer has order q^2 (actor quotient of order q, kernel <z> of order q), so these relations are a complete presentation. The reduced quotient sends g to its fixed prescribed pair and z to zero. Consequently for every other source generator, the count of allowed images is the cardinality of a fiber of the reduced homomorphism on C(g)[p^h']. It is zero or a p-power, independent of the chosen g since the indicated presentation and reduction map are fixed. All chosen images commute. Multiplying the counts proves the claim, including the empty cases.

Proof of the second claim. Let ell be a prime divisor of p-1. Choose u in (Z/q)^* of order ell whose reduction has order ell; such u exists by lifting a primitive ellth root in F_p^* along the simple-root polynomial X^ell-1. Define

    P_u(k(t)) = k((1+t)^u-1),
    tau_u(k,a) = (P_u(k),u*a).

Substitution is well defined modulo t^p, since the argument has zero constant term. It fixes constants, preserves the constant coefficient, and P_u(sigma^a k)=sigma^(ua) P_u(k). Composition corresponds to multiplication of u's modulo q, since sigma^q=1. Therefore tau_u is an automorphism of exact order ell. Because the actor row of f is zero, tau_u acts on the entire prescribed fiber, preserving both residues. A fixed homomorphism has all its values fixed by tau_u. Since u-1 is a unit modulo q, its actor coordinates must be zero. The fixed subgroup is exactly the additive group K^{P_u}, an abelian p-group containing the constant summand Z/q. Its reduced map is just the constant coefficient modulo p. Every prescribed f has a lift to this fixed subgroup: assign the constant representing its second residue to each generator of height >=j, and zero to lower generators. The set of such homomorphisms is a nonempty affine fiber of a homomorphism of abelian p-groups and hence has p-power cardinality. The ell-orbit congruence now gives L(f) congruent to that p-power, which is 1 modulo ell. This proves both existence and unit status.

This argument applies at every source height, not merely when N has exponent q. It does not assert that the actor-zero fibers themselves are p-powers.

## 3. Simultaneous fixed generator

Take the central product of W_1,...,W_s identifying z_j with z_s^(p^(s-j)), in multiplicative notation. Each <z_j> is central cyclic of order p^j. Formally quotient their direct product by the subgroup of the product of these centers consisting of tuples whose product in <z_s>, under these embeddings, is 1. This relation subgroup has order p^(sum_(j<s) j), and intersects each direct factor trivially. Thus every W_j embeds in U, and

    log_p |U|=(p+1)*sum_(j<=s) j - sum_(j<s) j
             = p*s*(s+1)/2+s.

The class is p and exponent is p^(s+1): both upper bounds pass to the central quotient of the direct product and are attained inside embedded W_s. Metabelianity also passes to the quotient. U contains C_(p^s). The subgroup of W_1 generated by x,t^(p-2),t^(p-1) is the order-p^3 exponent-p Heisenberg group (p odd); the last two span a length-two invariant block and the actor has order p.

For cross-height pairs T=C_(p^j) x C_(p^a), j>a, use the pullback of that Heisenberg group over the reduced quotient F_p^2. Two reduced rows lift iff dependent, because their determinant is the commutator; a dependent pair is realized by powers of a line representative of order p. Its abelian kernel gives p-power nonempty fibers, and the pullback splits over pT. Thus every pair cover, and every simultaneous fiber product of them over an abelian coordinate group T of exponent <=p^s, is a subgroup of a power of U. Sections over pT combine. For any fixed map N->T, its fiber is the Cartesian product of the specified local lift sets, so every nonempty fiber is a unit modulo M. No assumption of abelian kernel for the full fiber product is needed.

## 4. Realizing every normalized polynomial

Here is the induction of [A57](class-p-height-agent57.md) with the new unit-fiber input made explicit. For a cover H->T built from these pair filters, let L_H(N) count liftable maps to T. Set P_H=L_H/|Hom(N,pT)| modulo M. The denominator is a p-power. If e=phi(M), the e-fold fiber power over T has hom count L_H modulo M, since each nonempty fiber is a unit and each empty one zero. Multiplying by (pT)^(e-1) realizes P_H, still in a power of U. In particular P_H is a polynomial function on B^s: group homomorphisms from N to any finite group can be partitioned by their abelian image subgroup, and subgroup-poset induction expresses epimorphism counts as integral linear combinations of homomorphism counts into abelian subgroups. The latter are monomials in the Z_j (heights exceeding s may be truncated for this purpose). Every tuple in B^s occurs, since the cumulative exponents can be chosen independently modulo ord_M(p), with their differences giving nonnegative n_i.

Induct on s, with height zero trivial. Given F normalized, choose an old cover H_0->T_0 at height <=s-1 realizing F on the slice Z_s=1. Its actual profile P_0 on all sources is a polynomial as above; it agrees on the entire slice because n_s=0 sources cover that slice. Represent F-P_0 by a polynomial divisible by Z_s-1 by subtracting its value at Z_s=1. Write S_b=(p^b-1)/(p-1), W_b(X)=X^b-1-S_b(X-1). The monic W_b for b>=2 and X-1 span every polynomial divisible by X-1 over Z/M by degree elimination; coefficients can be expanded into lower-variable monomials.

Extend T_0 by blocks i with b_i>=1 height-s coordinates and a_ij height-j coordinates for j<s, and a lower-only padding block. Impose same-height exclusive filters between top coordinates in distinct blocks and cross-height dependence between a top and a lower coordinate in distinct blocks. Retain the old cover. Every height-j reduced row belongs to the vector space V_j of size Z_j of characters supported on source heights >=j. The spaces are nested, and every row has |Hom(N,C_(p^(j-1)))| preimages. Write C for total lower coordinates, C_0 for old lower coordinates, A_i=sum_(j<s) a_ij, M_i=prod_(j<s) Z_j^a_ij, and A_j^new for total new height-j coordinates including padding.

If all top rows vanish, the normalized count is P_0 prod Z_j^A_j^new. Otherwise the top rows are supported in just one block i. Their rank >=2 assignments number W_(b_i)(Z_s); all outside lower rows are then zero, and old lifts exist by the section on pT_0. Inside lower rows are free. Rank-one assignments number S_(b_i)(Z_s-1); each outside lower row has p choices along that line. All old pair filters lift, since their reduced images have rank <=1 supported strictly above their own heights (the higher-height lift property in Section 1), and cross-height dependence holds. Thus

    P_H = P_0 prod_(j<s) Z_j^A_j^new
       + sum_i [W_(b_i)(Z_s)+(Z_s-1) S_(b_i) p^(C-A_i)] M_i.       (2)

The formula divides out only the row-preimage sizes (units); independence of the local fibers ensures that liftability, not multiplicity, is being counted. Choose padding so A_j^new is divisible by ord_M(p), then the first term is P_0 and p^C=p^C_0 modulo M. Use nonnegative multiplicities of b>=2 blocks realizing all the desired W_b terms. Their linear contributions are known; correct the remainder with b=1 blocks, whose coefficient p^(C_0-A_i) is a unit and whose W_1=0. Nonnegative residues modulo M suffice. Equation (2) realizes the prescribed F. This also proves the stronger cover statement needed at the next height.

## 5. Sharpness and scope

When A differs from B, for every j<=s there is a normalized polynomial 1+c(Z_j-1) whose value at C_(p^j) lies outside B. Therefore a universal U must have nonclosed set Omega_j(U) of elements of order dividing p^j; otherwise the same holds as a subgroup for every subgroup of a power, giving only p-power root counts. The class-p lower bound of A57 cited in the theorem derives from these nonclosure conditions via full-order weight-p brackets: L_1=U/gamma_2(U) needs two cyclic factors of each exact height j, each L_i (2<=i<p) needs one, and L_p needs an element of order p^s. Its sum is p*s*(s+1)/2+s. Our central product attains it. The sharp class and exponent lower bounds from Hall regularity and the cyclic residue obstruction remain unchanged.

This is an exact order result for odd p with rad(M) dividing p-1 in the obstructed class-p regime. It does not resolve the unrestricted odd-p generator order for nonregular-derived groups, the class-p gap at all other moduli, or the final-journal scope/priority gate for Wang. Independent reviews requested, especially the automorphism fixed-fiber step and the use of nonabelian kernels in (2). The group-theoretic proof is analytic, not fully Lean-formalized. The accompanying [exact-integer diagnostic](../sims/jordan_fiber40.py) is supplementary evidence: p=3 heights 1,2,3 and p=5 height 1, total 553708 norm checks and 116 literal prescribed commuting-pair fiber counts passed (plus all listed automorphism and primitive-centralizer checks).
