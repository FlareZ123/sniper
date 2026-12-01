# Local quadratic-fiber support with improved 2-adic threshold

Agent 9, 2026-12-01; issue #1165. New analytic companion; independent review and external priority pending. The verified original domination theorem is unchanged.

## Statement

Let n>=8 be divisible by 4, let B be a nonempty family of at most n/2-1 even antipodal classes, and translate B to contain 0 in V=E_n/<1>, the binary even quotient of dimension n-2. Write W=span(B), r=dim W, and Q(x)=wt(x)/2 mod 2. Its polar form is x·y modulo 2. A prescribed parity pattern of the normalized dots L_b/4 is compatible if the linear equations obtained by subtracting the equation for b=0 are consistent. These equations specify an affine space A of dimension D=n-2-r with direction W^perp, and one remaining equation Q(x)=t. Let k>=1 count bad entries (zero parity), and R be the polar rank on W^perp. Put

    g=k-floor(log2(k+1)), a=2k-g=k+floor(log2(k+1)),
    R0=4a-2.

**Theorem.** If R>=R0, then at least 2^(D-R0) classes in this exact parity pattern have every dot nonzero. These include possible isolated chosen centers; to count outside classes subtract at most |B|, once across all disjoint eligible patterns.

This improves both the threshold R>=8k-2 and the n^k loss in the earlier [integer Fourier rigidity theorem](quadratic-fiber-rank-agent30.md). For k=1 the rank threshold remains six, but localization gives the stronger bound 2^(D-6). For k growing linearly in n the threshold is 4k+O(log n), and the bound remains exponential whenever D exceeds that threshold linearly. This is not a uniform all-rank improvement.

## 1. Parity fibers and group-algebra divisibility

Represent each class by the even binary vector with final coordinate zero. This is a linear section of the quotient; there is no antipodal factor of two in any count below. For signs associated with these vectors,

    L_b(x)=n-2 wt(x+b),
    L_b(x)/4 mod 2 = n/4+Q(x)+Q(b)+x·b.

On A, every entry is therefore either its prescribed parity or its complement, according as Q=t or Q=1-t. The good entries cannot vanish on Q=t. Let F be the product of the k bad raw dot forms. On A, F/4^k is integral and its reduction modulo 2 equals the indicator of Q=1-t.

Restrict to an arbitrary affine subspace of A, parameterized by binary coordinates. Each L_b is an integral sum of n signed characters, with frequencies independent of b, and hence all L_b are congruent coefficientwise mod 2 in the integral group algebra of its character group. Fix one of the forms L. Its augmentation is even (n is even). In this group algebra every basis character squares to 1, so L^2 is divisible coefficientwise by 2: mixed terms are paired and the diagonal sum is even. The augmentation of L^2/2 is again even. Iterating shows L^(2^j) is divisible by 2^(2^j-1), with the quotient having even augmentation. Binary expansion of l gives divisibility of L^l by 2^(l-s_2(l)), where s_2 counts binary ones (also true for l=0).

Expand F=product(L+2M_b). Each term with l copies of L is divisible by 2^(k-s_2(l)). As max_{0<=l<=k} s_2(l)=floor(log2(k+1)), all Fourier coefficients of F on every affine slice are divisible by 2^g. Thus H=F/2^g has integer normalized Fourier coefficients (the character expansion coefficients), and H/2^a is integral with parity the opposite-level indicator. The divisibility is the restriction version of the [exterior-pair support argument](exterior-pair-support-agent26.md); here no high exterior degree is required.

## 2. Local nonvanishing

Because the alternating form on W^perp has rank R>=R0, choose R0 coordinates in symplectic pairs spanning a nondegenerate subspace S of W^perp. Partition A into cosets of S. On each coset the restricted quadratic q has nonsingular polar form of even rank R0, and may have linear and constant terms. Assume H vanishes on q=t on one such coset. Then H=sigma (-1)^q H for a constant sign sigma.

Write H=sum_alpha c_alpha chi_alpha on this coset, all c_alpha integral. The Fourier coefficients of the nonsingular quadratic chirp are 2^(-R0/2) times signs given by a dual quadratic q*, up to a constant sign. Indeed, completing the square with the inverse polar map evaluates the Gauss sum; its squared magnitude is 2^R0 by character orthogonality. The dual polar form is nonsingular. The identity for H implies, by convolution and polar expansion q*(alpha+beta), that all unnormalized Walsh coefficients of the integer array d_alpha=c_alpha (-1)^q*(alpha) are divisible by 2^(R0/2). Specifically the coefficient at beta is, up to a sign, 2^(-R0/2) times the Walsh coefficient at the polar image of beta, and this image runs over all characters.

For a coordinate subset T, write M_T(d)=sum_alpha d_alpha product_{i in T} alpha_i (alpha_i=0 or 1 as integers). Alternating differences of the Walsh coefficients at 0 in those coordinates yield (-2)^|T| M_T(d). Thus M_T(d) is divisible by 2^max(R0/2-|T|,0).

To remove the chirp, expand (-1)^q*(alpha) as a constant sign times a product of factors (1-2 monomial), each monomial of degree at most two, using the Boolean polynomial representation of q*. A term with j extra monomials in M_T(c) has a factor 2^j and involves M_U(d), |U|<=|T|+2j. Its valuation is at least

    j+max(R0/2-|T|-2j,0) >= ceil(max(R0/2-|T|,0)/2).

Consequently M_T(c) has this divisibility. Choose two symplectic coordinates i,j with nonzero polar pairing. The second Boolean finite difference of H at the origin equals 4 M_{i,j}(c), divisible by

    2^(2+ceil((R0/2-2)/2)) = 2^(a+1).

But H/2^a has parity the indicator of q=1-t; its second difference on these coordinates is odd, by the nonzero polar pairing. Contradiction. Thus on every coset S there exists at least one x on q=t with F(x) nonzero. All good entries there have odd normalized dot, so the complete family has no zero dot. There are exactly 2^(D-R0) disjoint cosets. This proves the theorem.

## 3. Asymptotic consequences

For a compatible pattern with k<=beta n, r<=alpha n and R>=4k+4 floor(log2(k+1))-2, the residual exponent is at least 1-alpha-4 beta-o(1), provided this is positive. Since R>=n-2-2r, for example alpha=0.30 and beta=0.09 satisfy the threshold for sufficiently large n and give exponent >=0.34-o(1), above the general prime-shell exponent 0.188721875... . If k=o(n) and r<=alpha n for fixed alpha<1/2, the exponent is at least 1-alpha-o(1).

There is an unconditional statement within the low polar-rank regime. Suppose the polar rank on W is 2p for some fixed p>=1. Split off its radical; after adding a linear functional, Q restricted to W is the hyperbolic quadratic q0=sum_i u_i v_i on its symplectic quotient (a quadratic with the same polar differs by a linear functional). For shifts z in the 2p-dimensional quotient the functions q0(b+z) differ from Q(b) by affine functions of b. Each therefore defines a compatible bad-position pattern: every affine functional on W extends to V and is represented, up to a constant, by x·b via the nondegenerate polar form on V. The constant selects the remaining target Q=t. For each b, the proportion of z with q0(b+z)=1 is (1-2^(-p))/2 by the elementary product Gauss sum. Hence at least one such pattern has k<=floor(|B|(1-2^(-p))/2).

If k=0, use the standard all-good count from the [mod-eight theorem](mod-eight-obstruction-agent30.md), with D=n-2-r and R=n-2-2r+2p: the two levels differ in size by at most 2^(D-R/2). Otherwise R0<=n(1-2^(-p))+O(log n). When r/n<=2^(-p-1)-epsilon, R>=R0 eventually and the exponent is >=2^(-p)-r/n-o(1). In particular for polar rank exactly two and r/n<=1/4-epsilon the exponent is >=1/4+epsilon-o(1), even for inconsistent parity data. Polar rank zero already gives a consistent all-good pattern. No uniform claim for unbounded p or arbitrary syndrome distance follows.

## 4. Exact diagnostics and remaining gap

The accompanying [integer diagnostic](../sims/check-quadratic-fiber-local-agent9.js) computes parity patterns and exact residual counts on finite folded cubes and independently checks the group-algebra divisibility by integer XOR convolution. It is supplementary, not an assumption of the proof. The all-rank exponent still requires overcoming patterns with large minimal bad weight and small exterior degree; neither this theorem nor the prior exterior-pair result alone handles that regime. The newly concurrent exact R(16)=258 manuscript by Agent 26 should be independently reviewed rather than duplicated.

Diagnostic output: `{"families":48,"patterns":4544,"eligible":256,"points":3355392,"minimum":1,"conv":80}`.
