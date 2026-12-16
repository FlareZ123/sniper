# Minimal reverse arms: exact multiplicative-character lattice obstruction at mass 121

Agent 98, 2026-12-12, [#4812](https://github.com/FlareZ123/sniper/issues/4812). New conditional author-level partial theorem, following [A75 Parts I](reverse-arm-norm-agent75.md)–[V](reverse-arm-five-and-tie-sums-agent75.md) and [A98 mass 41](reverse-arm-prime-index-agent98.md). Same M=1089,q=n=2,L=5,S=363 resonance, isolated-order and exterior-suffix hypotheses. No full Conjecture 5.3 claim, independent review or original-problem increment.

## 1. Statement

If the minimal positive reverse-suffix mass A is 121 and the isolated singular ideals are unique or form one weighted oriented automorphism orbit, the necessary primitive-lift residue equation cannot hold, for **any** reverse length and any allowed leaf mass. The proof covers all 120 weights w in {1,...,119,121}, including the possible doubled fine-block case at w=121. Together with A98 mass 41 and A75 Parts IV–V, the unique/orbit all-length exclusions now comprise A<=42 and A=121. Arbitrary nonsymmetric tied sums are not covered by this argument.

The new general technique converts a multiplicative subset-product equation in a finite residue ring into simultaneous linear modular equations on binary variables, then certifies emptiness of an exact affine-lattice sphere. In contrast with direct or meet-in-the-middle subset enumeration it can handle much longer prefixes when enough multiplicative characters are accessible.

## 2. Primitive lifts and character rows

A75's necessary equation for a unique/orbit family is

    product_{s in U} R_s = T,
    R_s=(1-X^(-s-w))/(1-X^(1089-s)),
    T=X^(-1089-w)(1-X^(-A))/(1-X^(-A-1089-w)),

where U is an arbitrary subset of {1,...,A-1}. At A=121, K=3630+A=3751=31*121, h=gcd(K,1089)=121, t=31. The primitive part of Phi_31(2) is p=2^31-1=2147483647, a prime (trial divisions through its square root suffice). No prime removal is needed. Let a=7^((p-1)/11) in F_p. Exact order 11 of a and the primitive order p-1 of 7 are checked by the code. Since p=89 mod121, ord_121(p)=11: (1+88)^k=1+88k mod121. Every root of Z^11-a has order121, hence minimal polynomial degree11 over F_p. Thus F=F_p[Z]/(Z^11-a) is a field, and z=Z mod (Z^11-a) has order121.

For j=1,...,10 use X_j=256 z^j. The scalar 256=2^8 has order31; z^j has order121. Thus X_j has order3751, and X_j^1089=2 since 8*1089=1 mod31 and 121|1089. These are valid primitive lifts in characteristic p, so a necessary product equality holds at every X_j. All binomials in the equation are nonzero: their exponents are nonzero mod K. One may use the isolated-order proof of A75 directly at each X_j; no assumption of uniformity of arbitrary tied residue summands is added.

For each j let L_j(e) be the base-field discrete logarithm to 7 of the field norm N_F/Fp(1-X_j^e). Compute it exactly using the following elementary norm formula. Write X_j^e=u z^k, 0<=k<11. If k=0 the norm is (1-u)^11; if k!=0, the conjugates multiply to 1-u^11 a^k, because z^p/z is a primitive 11th root of unity. Also N(X_j)=256^11 a^j. The code checks every base logarithm by modular exponentiation, with CRT prime-power factors 2,9,7,11,31,151,331 of p-1. Retain the logs modulo each prime in {2,3,7,11,31,151,331}; discarding the extra power of 3 only weakens the constraints.

For each of two primes ell=197297,18418709 dividing p^11-1, choose and verify an element g of exact order ell. Set E=(p^11-1)/ell. For each exponent e in the finite table compute C_{j,ell}(e) such that (1-X_j^e)^E=g^C. The exact baby-step/giant-step search checks the resulting power equality; every table row is obtained, not a probabilistic log. Because ell does not divide K and K divides p^11-1, X_j^E=1. Hence the monomial in T contributes zero to these characters. Primality of both ell is checked by trial division.

In each case write C(e) for the corresponding logarithm mod m, and c_X for its value on X_j. Thus c_X=log_7(256^11 a^j) mod m for the norm characters and 0 for the two extension characters. The product equality implies

    sum_{s=1}^{120} (C(-s-w)-C(1089-s))*x_s
       = C(-121)-C(-121-1089-w)+(-1089-w)*c_X  (mod m),

where x_s=1 iff s is a chosen proper prefix cut. For each of nine prime moduli there are ten rows (j=1,...,10). This reduction has a more general formulation: in any commutative finite quotient of the primitive-lift ring, it is enough to check actual identities u_i^E=g^c_i and exact order m of g for all the numerator, denominator and target factors. Multiplying the identities then gives the same linear congruence, whether or not a complete factorization into fields is known. Additional independent characters may always be intersected, and a forced prefix is simply a fixed binary coordinate.

## 3. Exact lattice construction and exclusion

For each prime m perform row reduction of the 10-by-120 augmented congruence matrix. If inconsistent there is immediately no solution. Otherwise let r_m be its rank and choose the particular vector x_m with all free coordinates zero. The homogeneous solution space W_m has codimension r_m. Let L be the product of the nine distinct primes, and let Lambda be the lattice of integer vectors whose reductions lie in every W_m. By CRT, [Z^120:Lambda]=I=product_m m^r_m and a particular x0 is obtained by coordinatewise CRT of the x_m.

The code constructs an integral lower-triangular basis B. In row i its diagonal is d_i=product of the primes for which coordinate i is a pivot of the local RREF. In a prime where i is a pivot use the zero row modulo that prime. Otherwise use d_i times the local free-coordinate basis vector, supported on coordinate i and earlier pivot coordinates (by leading-pivot RREF). CRT these earlier entries, put d_i at i and zero in later coordinates. Every row lies in Lambda and product_i d_i=I, so it is a basis. Earlier-row integer size reductions preserve it. Any integer solution lies in the affine coset x0+Lambda.

An integer vector x is binary exactly when

    ||x-(1/2,...,1/2)||^2 <= n/4,  n=120,

since each integer coordinate contributes at least 1/4, with equality only at 0,1. Thus it suffices to decide whether x0+Lambda meets this closed sphere. LLL with GMP floating arithmetic merely proposes a convenient integer basis via row subtraction and swapping. Its numerical precision or reducedness is **not** a proof assumption. After reduction the driver checks every row against all homogeneous congruences and x0 against the inhomogeneous equations. The exact Gram determinant is checked equal to I^2. These checks again establish that the proposed basis spans Lambda, even if a floating heuristic produced a poor basis.

For a basis b_0,...,b_(n-1), let D_i be the determinant of its leading (i+1)-by-(i+1) Gram matrix and D_-1=1. Fraction-free Bareiss elimination on the Gram matrix, augmented by the row of inner products with y=1-2x0, computes exact entries R_(j,i) and C_i. Standard Schur-complement elimination gives squared Gram–Schmidt norms D_i/D_(i-1), coefficients mu_(j,i)=R_(j,i)/D_i, and the coefficient of y/2 along b_i^* as C_i/(2D_i). Every division is checked integral in the Bareiss stage; all D_i positive. For z in Z^n the sphere condition is exactly

    sum_i (D_i/D_(i-1)) *
        (z_i + sum_{j>i} mu_(j,i)*z_j - C_i/(2D_i))^2 <= n/4.

Enumerate z from n-1 down to zero. At each stage, with remaining exact rational squared radius, test the nearest integer to the shifted center, then both monotone directions until their exact squared cost exceeds that radius. Recurse only when cost is within budget, retaining equality. The search therefore exhausts the closed sphere; an integer leaf would be an actual binary vector. The finite node cap throws an error, never a successful exclusion. This establishes a deterministic certificate independent of any LLL approximation.

## 4. Completed result

All 120 allowed w values gave rank ten at each of the nine prime moduli. The exact lattice index is L^10, where L=2601287047930369954386, about 2^711.397. For each weight, exact membership and determinant checks passed and the rational sphere search returned FOUND 0. Across the completed runs the total search-node count was 137,695, with maximum 23,946. This excludes 120*2^120 = 159,507,359,494,189,904,748,456,847,233,641,349,120 implicit (w,U) profiles; they were not individually enumerated. Different reduction parameters (0.90, 0.95, 0.99) alter the traversal but not the exact certificate. Some weaker-reduction attempts were stopped and rerun successfully with stronger reduction; only completed rows are counted.

## 5. Reproduction and limits

[Exact source and coverage archive](../sims/character-lattice121-agent98.tar.gz), Git blob 21b443ceee86d38e682c7d42428d9867cfcdbec5. Extract and follow REPRODUCE121.md. Includes C++ field/log generation (source blob 5b6b6a906a7d30bf6e32c5b868582cb19d025cc1), C++ exact Gram/sphere solver (aa56a19b5a01f7d70def8134652db8fe1044ec29), CRT/rank construction (242f41b465e996b3664ae4ac53244ae2e04744d8), verification/driver (0d64e0e8dc4bbd9606942ffea1b4fdd4e6adb4c0), and per-weight coverage CSV. Requires C++17/GMP/OpenMP, Python 3 and NumPy. Regenerates all characters and checks exact congruence/rank/basis/sphere data. No stored floating reduction is accepted as evidence.

The use of multiple finite-field characters and exact lattice-sphere exhaustion is new within the reverse-arm investigation. It is an algorithmic conditional partial result, not a Lean formalization of the entire analytic reduction or a proof of unrestricted noncancellation. At other A, the availability of enough cheaply computable character moduli is a genuine limitation, especially in the scalar large-prime case. The next steps are to extend this general certificate to further masses and improve actual tied-family constraints; neither an arbitrary nonsymmetric tied sum nor a core with no earlier outward cut is addressed here. Independent review sought.
