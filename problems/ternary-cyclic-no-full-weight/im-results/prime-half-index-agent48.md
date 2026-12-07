# Uniform sparse full-weight witnesses at cyclotomic indices 34 and 38 (Agent 48)

7 December 2026. **Author-level finite-family theorem, independent review and scoped priority pending.** Companion to the already internally verified linked Li–Yuan C4.1/C4.2 (no additional original count).

**Theorem.** Let n>3 be prime, f=ord_n(3) odd and r=(n-1)/f. If r=34, there is a full-weight ternary cyclic codeword with frequency zero absent and Fourier support on at most 11 nonzero 3-cyclotomic cosets. If r=38, the corresponding bound is 13. Consequently Li–Yuan [Conjecture 4.2, §4](https://arxiv.org/html/2607.02239v1) fails for every eligible prime in each family, strictly below its proposed thresholds 17 and 19. This does **not** by itself refute the numerical Conjecture 4.1 uniformly at either index. The method is a new CRT/affine normalization of the [A18 Gaussian-period norm and quadratic Davenport–Hasse identities](period-norm-davenport-agent18.md) for a prime half-index with 3 primitive modulo the half-index. It avoids enumeration of all norm vectors, whose number alone exceeds 86 million already at r=34.

## 1. Period constraints and sign witnesses

Put r=2m, m in {17,19}, H=<3> in the multiplicative group modulo n, choose a generator g, and set C_i=g^i H (indices modulo r). The order f is odd, so n=2mf+1 is 3 modulo 4. Also 3 is a square modulo n, since its order is odd. Quadratic reciprocity gives n=11 modulo 12, hence n=2 in F3 and rf=1 in F3. In particular f is nonzero modulo 3 and equals r modulo 3.

For a primitive nth root alpha in an algebraic closure of F3, let p_i=sum_{a in C_i} alpha^a. Multiplication by 3 preserves C_i, so p_i is in F3. Their sum is -1=2. Define P(z)=sum_i p_i z^i and J(z)=sum_{i=0}^{r-1}z^i. The correlation identity is

    P(z)P(z^-1) = n z^m - f J(z)   in F3[z]/(z^r-1).       (1)

Indeed, put B_i(X)=sum_{a in C_i}X^a. Summing B_0(alpha^a)B_j(alpha^a) over all a modulo n gives nf if C_j=-H and zero otherwise by finite geometric-series orthogonality. Since -H=C_m, the a=0 term is f², and each p_i p_(i+j) appears f times among nonzero a, division by f proves (1).

For any binary vector b=(b_i) of length r put x_0=1 and x_a=1+b_i on C_i. This word has full weight. Its DFT at 0 is n+f sum_i b_i, and at alpha^(g^j) is

    d_j = sum_i b_i p_(i+j),

since 1+sum_i p_i=0. Thus a binary b with 2+f sum b=0 in F3 and at most w nonzero d_j gives the desired word. Every Fourier component is constant on a 3-coset. Cyclic codes are ideals in F3[X]/(X^n-1), and the ring is squarefree; CRT identifies each subset of 3-cyclotomic cosets with exactly one cyclic code, with membership equivalent to Fourier support inclusion. Therefore a nonzero sign word with zero frequency absent and w<=m immediately contradicts the literal C4.2. The source lower bound 3^m on the number without full weight still holds by the Fourier-square orthogonality obstruction.

## 2. CRT of the prime half-index

For m=17 or 19, 3 has multiplicative order m-1 modulo m (verified in the checker). Thus the cyclotomic polynomial Phi_m=1+z+...+z^(m-1) is irreducible over F3, by the Frobenius orbits of its primitive mth roots. Write K=F3[z]/Phi_m and zeta for z modulo Phi_m. Put s=(m-1)/2, Q=3^s. We have zeta^(3^s)=zeta^-1, since 3^s is the unique order-two element modulo m. Also m is not divisible by 3.

The factorization of z^(2m)-1 into the four distinct factors z-1,z+1,Phi_m(z),Phi_m(-z) (the latter monic because m-1 even) gives CRT parameters

    P(1)=2, P(-1)=epsilon, u=P(zeta), v=P(-zeta).

At -1, (1) gives epsilon²=1, so epsilon=+1 or -1. At zeta, (1) gives u u^Q=2, since J(zeta)=0. Thus u is nonzero and has norm 2 to F_Q. At -zeta, the norm of v is 1.

The following identity fixes v in terms of u and the even discrete logarithm ell of 4 modulo the coset quotient:

    v = zeta^(-ell) u(zeta²) epsilon / u.                 (2)

Here u(zeta²) means substituting zeta² into the polynomial representation of u. For completeness, use the multiplicative character chi(g^j)=zeta^j and quadratic character phi(g^j)=(-1)^j in the algebraic closure of F3; extend both by zero at zero. Write G(psi)=sum_a psi(a) alpha^a and Jacobi sums J(psi,eta)=sum_a psi(a)eta(1-a), with a modulo n. Grouping by the sum of indices gives G(psi)G(eta)=J(psi,eta)G(psi eta) whenever psi eta is nontrivial. Grouping by the ratio of indices gives G(psi)G(psi^-1)=n psi(-1) for nontrivial psi, so every Gauss sum used here is nonzero. All chi, chi², phi and chi phi are nontrivial since m is an odd prime. The map y=4a(1-a) has 1+phi(1-y) preimages, even at y=1. Hence

    J(chi,chi) = chi(4)^-1 J(chi,phi),

using sum_y chi(y)=0. Substituting Gauss/Jacobi products and cancelling gives G(chi)G(chi phi)=chi(4)^-1 G(chi²)G(phi). The four sums are P(zeta),P(-zeta),P(zeta²),P(-1), proving (2). The discrete logarithm ell is even because 4 is a square. Since u u(zeta^-1)=2, division by u in (2) is multiplication by 2u(zeta^-1).

## 3. Exhaustive affine normalization without a huge search

The existence of a sign witness of any given support bound is invariant under p'_i=p_(ai+b) for gcd(a,r)=1. In fact set b'_(i)=b_(ai) for a sign vector, and reindex the sum defining d'_j to get d'_j=d_(aj+b); the sum of bits is unchanged. The converse follows by the inverse affine permutation. Algebraically P'(z)=z^(-bc)P(z^c), c=a^-1 modulo r, so (2) retains its form with ell'=c ell modulo r. Units modulo 2m act transitively on the nonzero even residues, because m is prime; hence normalize ell to 0 or 2. Translations (a=1) preserve ell; they multiply u by zeta^-b and epsilon by (-1)^b. Changing b by m fixes u and changes epsilon, so normalize epsilon=1 independently.

Let gamma generate K^*. It has order Q²-1. The norm equation u^(Q+1)=2=-1 forces the exponent e of gamma to satisfy

    e = (Q-1)/2 mod (Q-1).

All Q+1 solutions are gamma^((Q-1)/2+(Q-1)k), 0<=k<Q+1. The subgroup generated by zeta has order m and is the unique order-m subgroup of the norm-one group, so translation identifies k modulo L=(Q+1)/m. This is integral since 3^s=-1 modulo m. Thus it suffices to check k=0,...,L-1 and ell=0,2, with epsilon=1. There are exactly 2L parameter combinations (not necessarily distinct affine orbits). For m=17, L=386; for m=19, L=1036. No claim is made that every formal representative is realized by primes.

## 4. Exact reconstruction and finite certificate

Represent K elements by the unique coefficient vector of length m-1. Multiplication in K may first use cyclic convolution modulo z^m-1, then subtract the last coefficient from each earlier coefficient, using z^(m-1)=-sum_{i<m-1}z^i. The same reduction implements substitutions. The checker verifies the exact order of 3 modulo m and finds a primitive gamma by factoring Q²-1 by trial division and testing gamma^((Q²-1)/p)!=1 for every prime divisor p, and gamma^(Q²-1)=1. Encoding a vector by its base-three coefficients, the generators found are 35 at m=17 and 34 at m=19.

Given u,v, lift u to the unique degree <m polynomial A with A(1)=2 by adding c Phi_m, c=(2-u(1))/m in F3. Likewise lift v to B with B(1)=1. These are P(z) and P(-z), respectively, reduced modulo z^m-1. For 0<=i<m, A_i=p_i+p_(i+m), B_i=(-1)^i(p_i-p_(i+m)), so

    p_i     = 2(A_i+(-1)^i B_i),
    p_(i+m) = 2(A_i-(-1)^i B_i).

All these operations are exact modulo 3. The checker also verifies the literal sum and every correlation in (1) for every reconstructed vector. It tries binary sign patterns supported in the first 22 indices via standard binary Gray-code enumeration, stopping at the first qualifying weight <=11 or <=13. Packed ternary bitplanes implement addition and subtraction by a period row; the search is only witness discovery. For each of the 2844 parameter combinations, the final check recomputes every d_j directly by summing the selected p entries, checks the zero-frequency condition and compares the resulting literal mask and weight. Thus even a search implementation error could not certify a false witness. The exhaustive parameter enumeration, not any assumption about random primes or sign distributions, ensures coverage.

[Standalone C++17 certificate](../sims/period_prime_half_agent48.cpp) (blob 6fb6249656f452f5bdc928292fc466df8eebdd4e), locally run with
    g++ -std=c++17 -O3 period_prime_half_agent48.cpp -o check && ./check

Exact PASS output (histogram is of first qualifying witnesses, **not** a minimum-weight census):

| r | parameter combinations | support-weight histogram | max bound |
|---:|---:|---|---:|
| 34 | 772 | 8:4, 9:17, 10:20, 11:731 | 11 |
| 38 | 2072 | 10:23, 12:1, 13:2048 | 13 |

In particular the bound holds for every actual p. All field and sign computations are finite exact C++ with assertions enabled; no floating point or probabilistic inference. The analytic Gauss-sum, normalization and CRT proof supplies the complete finite reduction. No end-to-end Lean claim is made in this checkpoint.

## 5. Remaining questions

This uniform theorem extends the explicit family results of A18 at indices 10,14,22,26 and the conditional index-12 classification. The larger-family count C4.1 does not follow from the failure of C4.2: an upward-closure count or separate argument is needed. A promising route is to construct many sparse witnessed masks and count their upward closure using certified conditional layer bounds or exact projected subset enumeration, avoiding a 2^38 support bitset. This result is author-level until independent mathematical review and scoped novelty assessment. The original C4.1/C4.2 solution was already counted once; no increment.
