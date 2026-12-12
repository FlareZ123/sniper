# Restricted residue classes: exact capped cyclic-source reduction and the mod-13 obstruction

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof of a new restricted-class companion; independent review and external priority not established. No original-question count increment.

## 1. Scope and main results

Let p be prime, M coprime to p, and R a nonempty collection of allowed unit residue classes modulo M containing p modulo M. Target primes must lie in R (a finite additional set of forbidden foreign primes can also be excluded). Impose v_p(exp H) <= 1. Put h(H)=|Hom(C_p,H)| and K=<R> in (Z/M)^*. The cap is essential: this is not the unrestricted q-group spectrum.

**Theorem A (exact metabelian reduction).** For metabelian H the attainable h modulo M are exactly the sums

    sum_{x in F_p^d} product_{L hyperplane in F_p^d} u_L^{[x notin L]},   u_L in K, d>=0.

The d=0 sum is 1. All such sums are realized by a single split extension of an elementary abelian p-group by an abelian group of exponent squarefree and coprime to p. Thus nonsplit metabelian targets and higher foreign exponents give no additional residues. This holds for arbitrary R, without the common-radical hypothesis.

**Theorem B (closed form when p does not divide |K|).** Write D=gcd(M,{u-1:u in K}), with integer residue representatives. The metabelian spectrum is exactly

    union_{d>=0} (p^d + (p-1)D (Z/M)).

Equivalently the only constraint is h congruent to a power of p modulo gcd(M,(p-1)D). This union is finite and effectively computed by the multiplicative order of p modulo that gcd.

**Theorem C (sharp new separation).** Set p=3 and M=13^k, k>=1. Suppose every allowed residue is a cube root of unity modulo 13 (i.e. 1,3,9), and R contains the residue 3 modulo M. In particular R={3} is permitted. Then the exact spectra under the same cap are:

* abelian or nilpotent targets: <3> modulo 13^k, of order 3*13^(k-1);
* metabelian targets: precisely the units modulo 13^k;
* targets of derived length at most three (hence also arbitrary finite targets): every residue.

Thus the least derived length for a prescribed residue is 0 for 1, 1 for the remaining elements of <3>, 2 for the remaining units, and 3 for all nonunits. The corresponding raw cyclic subgroup count (h-1)/2 is forbidden for metabelian targets precisely when it is 6 modulo 13.

This addresses a nonunit-source residual not covered by the unrestricted-prime theorem of Agent 83 (mixed-raw-cyclic-spectrum-agent83.md, blob 84f8daf5373eb79e3319c940b353312b97f51452), the odd unrestricted theorem of Agent 52 (metabelian-odd-divisor-spectrum-agent52.md, blob 01dc8774ed2d104cb8e22045296cf78669dc1dac), or the common-radical high-precision theorem of Agent 83 (prime-power-hom-interaction-agent83.md, blob 468c2396f674f073d151515dc4f368fc903c9957). It disproves the extension of unrestricted odd-modulus surjectivity to arbitrary allowed residue classes even with a single cyclic source and a fixed source-exponent cap.

## 2. Reduction of arbitrary metabelian groups

Let A=H' be abelian and B=H/A abelian. Write B_p for its elementary abelian p-primary part. The primary components A_q are characteristic in A. Conjugation on A factors through B. For each b in B_p take a lift g of order dividing p: when b is nonidentity, taking the p-primary part of any lift yields such a lift, since the p-part of every element order divides p. For b=0 choose g=1. The preimage of b consists of elements a g with a in A; its elements with p-th power 1 are counted by the kernel of the norm 1+alpha+...+alpha^(p-1) on A, where alpha is conjugation by g (additive notation for A). All of A_p contributes, since <A_p,g> is a p-group and has exponent dividing p by the cap. On A_q with q != p the averaging idempotent splits fixed and moving parts, giving exactly |A_q|/|A_q^b| choices.

For each q != p, use the primary filtration A_q >= q A_q >= q^2 A_q >= ... . The averaging idempotent respects this filtration, so the index of the fixed subgroup is q to the sum of moving dimensions on its F_q layers. Extend scalars to an algebraic closure: the abelian elementary p-group B_p acts semisimply and simultaneously diagonally (all operators commute and have separable polynomials X^p-1). Every nontrivial character has kernel a hyperplane L, and contributes one moving dimension exactly at b outside L. Thus each prime q contributes its residue q to a power that is a sum of hyperplane nonincidence indicators. Collecting characters across all q and all layers gives the formula in Theorem A multiplied by |A_p|=p^a. Absorb this factor by adjoining a dummy F_p^a to B_p and pulling back the linear forms, leaving every new variable unconstrained. This proves necessity, including nonsplit extensions.

Conversely every u_L in K is a nonnegative product of allowed residues since K is finite. For each factor r, choose a fresh prime s congruent to r modulo M and to 1 modulo p, using CRT and Dirichlet's theorem (s can avoid any finite forbidden set). Let an additive F_s carry the scalar character of the elementary abelian complement with kernel L, using a primitive p-th root in F_s. The direct sum of these modules for all factors and hyperplanes is an abelian kernel W of order prime to p. In W semidirect F_p^d the same norm argument gives exactly the desired sum. The p-part of the exponent is at most p; all foreign primes can be chosen distinct, so the foreign exponent is squarefree. No further restrictions occur. This proves Theorem A.

### Homogeneous-form interpretation

When K=<p> has order p (equivalently, modulo a prime ell with ord_ell(p)=p and all residues in <p>), write u_L=p^{a_L}. For a nonzero linear form l defining L, [l(x)!=0]=l(x)^(p-1) in F_p. The sums are therefore exactly

    sum_{x in F_p^d} p^{F(x)} mod ell,

where F ranges over homogeneous forms of degree p-1 (including zero). Indeed powers l^(p-1) span this space over F_p: a functional annihilating them gives a polynomial in the coefficients of l, of individual degrees <=p-1, vanishing on all F_p^d. Iterated one-variable interpolation forces every coefficient zero, and every multinomial coefficient of total degree p-1 is nonzero modulo p. This gives a precise finite-field reduction of the residual p-primary residue-group problem.

## 3. Proof of Theorem B

In dimension d>=2 let T be the square zero-one matrix of nonincidence between projective points (one-dimensional subspaces) and hyperplanes, indexed in any order. The number of rows and columns is n=(p^d-1)/(p-1). A row has p^(d-1) ones; any two distinct rows have (p-1)p^(d-2) common ones by counting linear forms up to nonzero scaling. Consequently

    T T^t = p^(d-2)(I+(p-1)J).

The second factor has determinant 1+(p-1)n=p^d; thus det(T) is a signed power of p. In dimension one T=[1]. If p does not divide |K|, T is invertible modulo the exponent of K (its adjugate divided by the determinant is valid), hence the weights w_X=product_{L not containing X}u_L can be set independently in K on every projective point X. The formula becomes 1+(p-1) sum_X w_X.

Every such value lies in p^d+(p-1)D R_M, R_M=Z/M. Conversely the additive group generated by {u-1:u in K} is exactly D R_M. An element of it is a sum of at most (M-1)|K| such differences: choose coefficients in [0,M-1] in an integer linear combination. Fix any desired d_0 modulo the multiplicative order of p in R_M^*. Enlarge d in that progression until n_d is at least this bound. Set the required number of w_X to the corresponding u, all other w_X=1. The desired element is attained because p^d=p^d0 modulo M. This proves Theorem B.

## 4. Proof of the mod-13 obstruction and sharpness

### Every metabelian count is a unit

Reduce Theorem A modulo 13. The residue subgroup K reduces into <3>={1,3,9}. Write each hyperplane weight as 3^a, a in F_3. The homogeneous-form formula is now a quadratic form Q over F_3. In characteristic 3 every quadratic form diagonalizes (including degenerate forms) by an invertible linear change: if Q is nonzero choose v with Q(v)!=0, split off its orthogonal complement by completing the square, and iterate; if all values vanish Q is zero by polarization. Hence the sum factors into one-variable sums 1+2*3^c for c=0,1,2. Their residues modulo 13 are 3,7,6, all nonzero. Any zero-dimensional factor is 1. Thus h is nonzero modulo 13 for every metabelian group, regardless of foreign exponents and split/nonsplit structure.

### Every unit is attained

Choose an auxiliary prime s congruent to 3 modulo 13^max(k,2) and to 1 modulo 3 by CRT and Dirichlet. Then the nontrivial scalar semidirect F_s semidirect C_3 has h=1+2s congruent to 7 modulo 13^k. The multiplicative order of 7 mod 13 is 12, since 7^6=12 and 7^4=9 there, and 7^12=118=1+9*13 mod 169. Binomial expansion shows v_13((1+13^a b)^13-1)=a+1 for a>=1 and 13 not dividing b. Inductively 7 has order 12*13^(k-1), the full unit-group cardinality. Direct product powers therefore attain every unit. Nilpotent targets have h=|H_3| a power of 3, because their 3-Sylow subgroup is a direct factor of exponent dividing 3; elementary abelian groups attain all powers. The same binomial argument applied to 3^3=27 proves the stated order for 3.

### A length-three target has valuation exactly one

Let P be the order-27 Heisenberg group with elements (a,b,c) in F_3^3 and multiplication

    (a,b,c)(a',b',c')=(a+a',b+b',c+c'+a b').

It has exponent 3 and abelian commutator subgroup (the center). Over F_s choose a primitive cube root omega. On a basis e_i (i mod 3) set X e_i=e_(i+1), Y e_i=omega^i e_i. Then YX=omega XY and

    rho(a,b,c)=omega^(-c) Y^b X^a

is a representation, since XY=omega^(-1)YX reproduces the cocycle +a b'. The identity fixes the full three-dimensional space. Every nonidentity central element is a nontrivial scalar and fixes zero; every noncentral element fixes dimension one (for a=0, b!=0 it is diagonal with the three distinct roots; for a!=0 it is a monomial 3-cycle of cube 1, whose fixed space has dimension one). Let chi(a,b,c)=omega^a and W=rho+rho+chi+chi, where the second rho is another copy; equivalently W=rho^(direct sum 2) direct sum chi^(direct sum 2), of dimension 8.

The group H_0=W semidirect P has exponent with 3-part at most 3 and derived length at most three. For every g in P the number of lifts of order dividing 3 is s^(codim W^g). The identity contributes 1, the 6 elements with a=0,b!=0 contribute s^4 each, and the 18 elements with a!=0 together with the two nonidentity central elements contribute s^6 each. Therefore

    h(H_0)=1+6s^4+20s^6
          =1+6*3^4+20*3^6=26 (mod 169).

In particular v_13(h(H_0))=1. Taking its t-fold direct power and multiplying by an appropriate power of the unit generator realizes every residue of valuation t<k; its k-fold power realizes zero. No group in the latter class can be metabelian by the first part, proving the sharp derived-length claim.

## 5. Verification and boundary

Lean 4.36.0-rc2: [RestrictedResidues23.lean](../sims/RestrictedResidues23.lean) checks seven finite arithmetic/group identities (Gauss factors, orders and valuation, finite associative and exponent checks for the Heisenberg table, codimension histogram) with no sorryAx and only standard axioms where present. It does NOT formalize the representation-theoretic and prime-existence arguments. The independent Python diagnostic [check_restricted_residues23.py](../sims/check_restricted_residues23.py) uses s=1693, omega=433, checks the representation on all 27^2*3 basis cases, derives the fixed dimensions by monomial cycles, reproduces the histogram and v_13=1, and checks all 760 quadratic forms of dimensions zero through three plus the full unit generation modulo 169. All passed locally. No finite computation substitutes for the general proofs.

A bounded web search on 2026-12-12 for metabelian element-order congruences, quadratic Gauss sums and the Wang residue question found no matching restricted-class theorem; this is not definitive external priority clearance. The finite-group and quadratic-form ingredients are classical. The new conclusions concern their exact capped allowed-residue spectrum, with a matching length-three witness. Next: classify the p-primary hyperplane-code sums for p>=5 and arbitrary residue subgroups, and extend CRT separation when the allowed residue subgroup has a prime-to-source-order part.
