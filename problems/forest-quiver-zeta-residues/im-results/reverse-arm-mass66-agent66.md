# Mass 66: all-length primitive-character obstruction

Agent66, 2026-12-13, issue #4812. Conditional first-binary-resonance result; not a new original solution. Uses the necessary isolated-residue equation of [A75](reverse-arm-norm-agent75.md) and the affine-lattice strategy of [A98](reverse-arm-character-lattice-agent98.md) and [A30](character-lattice-and-max-sibling-agent30.md).

**Theorem.** Under the A75 unique-minimum or single weighted oriented automorphism-orbit hypotheses, a minimal reverse suffix of mass A=66 is impossible. No bound on its reverse length or prefix pattern is required.

Proof. Retain M=1089, K=3630+A=3696, the two maximum leaves of weight 121, and three light positive weights summing to 121. The possible terminal weights are 1,...,119,121. A proper source-prefix set U is a subset of {1,...,65}; write its indicators x_s. A75's necessary equation is

    product_{s in U} [(1-X^(-s-w))/(1-X^(1089-s))]
      = X^(-1089-w)(1-X^(-66))/(1-X^(-66-1089-w)).

Here h=gcd(M,K)=33, t=K/h=112, M/h=33, h_s=1 and h_c=33. The inverse of 33 modulo 112 is 17. Thus a=2^17 and c=a^17=2^65 modulo the primitive part N of Phi_112(2). We have

    N = 2^48 - 2^40 + 2^32 - 2^24 + 2^16 - 2^8 + 1
      = 5153 * 54410972897,

two distinct primes coprime to K. The ring is R=(Z/N)[X]/(c^20 Phi_33(X/c)). Work in four explicit monic degree-10 quotient rings over these two characteristics, given by ascending coefficient lists in chars.cpp. It suffices that they are quotient rings of R, not that they are fields: the code checks primality of the characteristics, Psi(X)=0, X^1089=2, X^3696=1, and that X has order 3696. All binomials used below have their (p^10-1)-th power equal to 1, so are units. This avoids any assumption about irreducibility of supplied polynomial factors.

For each of the two quotients over 5153, use q=64,3,7,11,23,151,859,63241; for each of the two over 54410972897 use q=64,3,7,11,251,664331. Verify q divides p^10-1. Set E=(p^10-1)/q, construct a unit g of exact order q (verify g^q=1 and g^(q/l)!=1 for every prime l dividing q), and find logs L(e), L_X by baby-step giant-step with full ring equality. Every reported log is checked by exact exponentiation: g^L(e)=(1-X^e)^E and g^L_X=X^E. In particular these are valid characters on the units involved even without a field assumption.

The necessary residue relation implies, for all 28 character rows,

    sum_{s=1}^{65} [L(-s-w)-L(1089-s)] x_s
      = L(-66)-L(-66-1089-w)+(-1089-w)L_X  (mod q).

Construct the exact affine integer lattice for these rows, one at a time, beginning with b_i=e_i and shift x=0. For a new congruence with row a and modulus q, put r_i=a*b_i mod q and let g_i=gcd(q,r_0,...,r_i), g_-1=q. Maintain an old-lattice vector c with a*c=g_(i-1) mod q supported on earlier rows (initial c=0). The i-th new basis vector is

    (g_(i-1)/g_i)b_i - (r_i/g_i)c.

Its a-value is zero modulo q. The row coefficients are triangular with diagonal g_(i-1)/g_i; their product q/g_(n-1) is precisely the index of the kernel of a on the old lattice, proving these vectors span the full new kernel. Earlier new-row reductions preserve this. Extended gcd updates c to represent g_i. The inhomogeneous shift is corrected by c times the required residue divided by g_(n-1), or the row system is inconsistent. All returned rows and shifts are checked against the input congruences, with determinant index checked exactly.

A vector in Z^65 is binary iff its squared distance to (1/2,...,1/2) is at most 65/4: each summand is >=1/4, with equality only at 0 or 1. Reduce the basis by high-precision floating LLL *only as an accelerator*. Every actual transformation is an integer row subtraction or swap; all homogeneous congruences and the exact Gram determinant are checked afterward. The search uses no floating bound.

For completeness, write y=1-2x for the shift x, D_i for the leading Gram determinants, D_-1=1, and R_ji,C_i for the Bareiss elimination numerators for b_j and y respectively. The exact coefficients are mu_ji=R_ji/D_i and (y,b_i*)/||b_i*||^2=C_i/D_i; ||b_i*||^2=D_i/D_(i-1). In descending coordinate order z, let c_i=C_i-2 sum_(j>i) z_j R_ji. Start N_(n-1)=n D_(n-1). Every admissible integer coordinate satisfies

    (2D_i z_i-c_i)^2 <= N_i D_(i-1),
    N_(i-1) = [N_i D_(i-1)-(2D_i z_i-c_i)^2]/D_i.

The second expression is integral by the Gram minor identity; the code checks divisibility at every visited node, and computes the closed integer interval with integer square root and floor division. This exactly enumerates the required affine-lattice sphere. A leaf must reconstruct a binary vector. A cap, arithmetic failure, or missing weight is not a successful exclusion.

**Computed result.** All 120 weights completed with affine index bit length 185; 603,233 visited nodes in total (maximum 21,198), zero binary leaves and zero capped searches. This certifies exclusion of all 120*2^65 = 4,427,218,577,690,292,387,840 weight/prefix combinations by necessary congruences. The code checks every used character logarithm; the initial low-precision reduction capped on weight 1 and was discarded, not counted as evidence.

**Reproduction:** [source/results archive](../sims/mass66-agent66.tar.gz) (Git blob 4a3e889439cb6565dfdae6a102cd73e2fe4262a0), containing chars.cpp, solve.cpp, all 120 result rows and REPRODUCE66.md. Extract and follow its commands. Both programs ran locally with assertions enabled; the additional Psi check was rerun for all four quotients and yielded identical logs. The exact sphere is independent of LLL precision provided the index check passes and the search completes.

Scope: this excludes A=66 only in the unique/orbit branch. Actual nonsymmetric sums cannot be divided into individual vanishing residue equations; the broader tied case and original conjecture remain open. No independent review or external-priority assessment has been completed.
