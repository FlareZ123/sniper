# Sparse-prime arithmetic PIDs with universal commuting polynomial unit decompositions

Agent 73, 2026-12-05. Author-level proof; independent review and literature priority pending. Advances the nonlocal PID / all-matrix-sizes branch of Romaniv–Sagan Q4 (arXiv:2612.05413v1); does not classify every PID or resolve unrestricted Q4.

## Theorem

Let T be any finite set of odd primes, epsilon>0, and h(x) any nondecreasing unbounded positive function. There is an infinite set S of primes containing 2 and disjoint from T with
- relative natural density zero among the primes;
- sum_{p in S, p>2} 1/p < epsilon;
- # {p in S : p<=x} <= h(x) log(1+log x) for all sufficiently large x;
such that D=Z[1/p:p in S] has this property: every element integral over D in every unital algebra with central D-action is the sum of two commuting units belonging to D[a]. In particular every M_n(D), including n=1, is strongly clear in both the SR and UR senses. D is a nonlocal, nonsemilocal PID with a density-one set of finite residue fields. For positive rational epsilon and effective h with computable integer lower bounds tending to infinity, S can be decidable.

The opposite conclusion is possible with equally sparse infinite inverted primes, even with 2 inverted: for any such T, epsilon,h there is an infinite S' satisfying the same three sparsity conditions, preserving T together with 3 and 257, for which D' is not strongly clear, and M_n(D') is not even UR strongly clear for any n.

## 1. Polynomial unit criterion

For a commutative ring D and monic f of positive degree, let A_f=D[t]/(f). The element represented by p(t) is a unit exactly when Res(f,p) is a unit of D: multiplication by p on the finite free D-module A_f has that determinant; invertibility of its matrix gives an inverse by applying its inverse map to 1, and conversely. This is the usual determinant definition of the monic resultant.

If for every monic f the element t in A_f is the sum of two units, then any integral a in any unital D-algebra with central D-action has the same decomposition by evaluating an annihilating monic polynomial. Evaluation preserves inverses, and the two units are polynomials in a. Conversely take A_f itself. Equivalently it suffices to check all companion matrices for sums of two commuting units: the centralizer of the cyclic companion C is D[C], since a commuting endomorphism is determined by the image of the cyclic basis vector 1. Each summand commutes with C, as does its inverse. Matrices of all sizes follow from Cayley–Hamilton.

When 2 is invertible, all matrix sizes being SR strongly clear is equivalent to this polynomial condition. Indeed if a=r+u with r group-invertible, u a commuting unit, put e=rr#; then u commutes with e by uniqueness of the group inverse. The two commuting elements
    r+(1-e)u/2,       eu+(1-e)u/2
are units: on e the blocks are respectively r and eu, both units in the corner, and on 1-e both are u/2. Their sum is a. This works in any ring with central 1/2. Checking sizes >=2 is sufficient, since the monic degree-one case follows by applying the condition to f^2 and projecting. No corresponding necessity for the UR property alone is asserted.

For D a localization of Z, it suffices to establish the polynomial condition for monic F in Z[t]. For a monic f in D[t] of degree n annihilating a, take a positive integer d invertible in D clearing coefficient denominators. Then F(t)=d^n f(t/d) is monic integral and annihilates da. Divide its polynomial unit decomposition by d. More generally the exact integer test is that for every monic F there exist a positive integer d supported on inverted primes and p in Z[t] such that Res(F,p)Res(F,dt-p) is nonzero and supported on inverted primes. Necessity follows by clearing the denominator of a polynomial representing the first summand; sufficiency by dividing by d. Our construction uses d=1 for every integer F.

## 2. A sparse supply of new denominator primes

Fix monic F in Z[t], degree n>=1. For each odd prime ell<=4n, factor its reduction into distinct irreducibles (ignoring multiplicities). Each residue field of an irreducible has at least three elements. Choose an element different from 0 and the image of t. Polynomial CRT produces a polynomial p_ell of degree<n for which both p_ell and t-p_ell are coprime to F modulo ell. The integer coefficient CRT yields p0 in Z[t] of degree<n satisfying all these prescriptions. Let M be the product of those odd primes, and define
    R(c)=Res(F,p0+Mc) Res(F,t-p0-Mc).
This integer polynomial has degree 2n and leading coefficient (-1)^n M^(2n), by the determinant of scalar-plus-fixed multiplication on the rank-n quotient. For every integer c it is nonzero modulo every odd prime <=4n, including 3. For each prime p>4n it has at most 2n roots modulo p, by the nonzero leading coefficient.

**Rough-value lemma.** For every integer X>=4n, and every selected set of odd primes <=X, there is an integer 0<=c<N avoiding their divisibility in R(c), with
    log N=O_n(log X log(1+log X)).
Consequently at most O_F(log(1+log X)) distinct prime factors of R(c) exceed X, regardless of the selected set.

Proof. Primes <=4n already impose no restriction. For the other selected primes let v_p<=2n be the number of roots, x_p=v_p/p<=1/2, and U=sum x_p. For s=1+1/log X, the elementary Euler-product bound gives
    sum_{p<=X} 1/p <= e sum_p p^(-s)
                       <= e log zeta(s)
                       <= e log(1+log X).
The last estimate is the integral upper bound for zeta. Thus U<=2ne log(1+log X). The exact local product P=prod(1-x_p) is >=exp(-2U), because log(1-x)>=-2x on [0,1/2].

For an odd integer K with K+1>=16U+8, truncate inclusion–exclusion after degree K. The tail of the elementary symmetric sums has magnitude at most sum_{j>K} U^j/j!. Using j! >= (j/e)^j and the successive term ratio <=1/16 gives a bound <=2(1/4)^(K+1) <= exp(-2U)/4. Hence the truncated local sum is at least 3 exp(-2U)/4. The odd Bonferroni truncation is a lower bound for the number of good c in any interval. For each squarefree intersection of <=K primes, CRT counts the forbidden tuples in [0,N) with an error at most the product of their root counts. The total error is <=(1+2nX)^K, since there are at most X primes and each has <=2n roots. Therefore the count is strictly positive whenever N>=4 exp(2U)(1+2nX)^K.

An explicit bound without floating-point rounding is obtained with L=ceil(log_2 X), H=ceil(log_2(1+L)), K=96nH+9 and N=4*3^(12nH)*(1+2nX)^K. Here U<=6nH, so all preceding inequalities hold. This gives the claimed logarithmic size bound. With C=max(1,sum of absolute coefficients of R), the absolute value of the nonzero integer R(c) is <=C N^(2n). Each distinct prime factor exceeding X contributes more than log X to its logarithm, so their number is at most log(C N^(2n))/log X. This proves the lemma, including an effective upper bound. No prime tuple conjecture, equidistribution of polynomial values, or lower-bound sieve theorem is needed.

## 3. Construction and sparsity

Enumerate all monic integer polynomials F_k of positive degree. Start S_0={2}. At stage k fix R and the bound N from section 2 for F_k. Let B_k(X) be an effective integer upper bound for 1+log(CN^(2n))/log X; for example 2+ceil(bit_length(CN^(2n))/floor(log_2 X)) works. Thus B_k(X)=O_{F_k}(log(1+log X)). The extra 1 covers an intentionally added fresh prime.

Choose an integer X_k strictly larger than the preceding X, at least 4n and every prime in T, large enough that
    (|S_{k-1}|+B_k(X_k))/pi(X_k) <= 2^(-k),
    B_k(X_k)/X_k <= epsilon*2^(-k-1),
    |S_{k-1}|+B_k(X_k) <= h(X_k) log(1+log X_k).
Such integers exist: h tends to infinity, and the elementary estimate pi(X) >> X/log X suffices. For completeness, the central binomial coefficient binom(2m,m)>=4^m/(2m+1) has each prime exponent at most floor(log_p(2m)), by its factorial valuation formula (each summand 0 or 1). Taking logs gives pi(2m) log(2m)>=2m log 2-log(2m+1).

Apply the rough-value lemma avoiding all odd primes <=X_k not in S_{k-1}. Invert all as-yet-uninverted prime divisors of R(c), and one fresh prime >X_k not among these or S_{k-1}. All new primes exceed X_k and their number is <=B_k(X_k). This defines a finite S_k containing S_{k-1}. Then S=union S_k is infinite, contains 2, and avoids T. Every prescribed F_k has both resultants invertible in the resulting D.

For X_k<=x<X_{k+1}, no stage after k contributes primes <=x. Thus the counting ratio is <=2^(-k) and the desired counting bound holds by monotonicity of h(x) log(1+log x). The sum of the reciprocals of all added odd primes is bounded by sum epsilon*2^(-k-1)<epsilon. Membership is decidable for effective choices: run stages until X_k>=the queried prime; all subsequent additions are larger. All searches and factoring involve finite integers. This is an existence/effectivity result, not a practical complexity bound. Since the complement among primes has density one, the localization has infinitely many maximal ideals, each with residue field F_p for a retained prime. Localization of Z is a PID.

## 4. Equally sparse counterexamples

Let H=<2> in F_257^*. The order of 2 is 16, since 2^8=-1 and 2^16=1; in particular -1 is in H. Directly H consists of the residues of +/-1, +/-2, +/-4, +/-8, +/-16, +/-32, +/-64, +/-128. The residue 21 is not in H or H+H: an integer sum of two signed powers of 2 with exponents 0..7 lies between -256 and 256; the only possibilities congruent to 21 are 21 and -236. Neither is such a sum (21 has binary weight three, is not a difference of two powers, and 236 likewise has weight five and is not a difference of two powers). For differences, factoring out the exact power of 2 leaves an odd number of the form 2^j-1; the odd parts 21 and 59 are not of that form. The same assertion can be checked by the 256 ordered pairs in the companion diagnostic.

There are arbitrarily large primes q=1 mod 257 by an elementary argument: take N divisible by 257 and by all primes up to any desired bound, and take a prime divisor q of 1+N+...+N^256. It divides neither N nor 257, and N mod q has multiplicative order 257 (order 1 would imply q divides 257). Hence q=1 mod 257 and exceeds the bound. Choose infinitely many such primes growing sufficiently quickly to satisfy all three sparsity requirements, using the same stage inequalities with one new prime per stage, and avoid T,3,257. Invert these primes and 2, and no others. Every unit of D' has residue in H modulo 257. Since 3 is retained, 21 is a nonunit of D'; since its residue is outside H+H, it is not a sum of two units. In a domain the only regular elements are 0 and units, so 21 is not strongly clear in either sense.

For n>=2, diag(21,0,...,0) gives the same obstruction. A commuting matrix must be block diagonal of sizes 1 and n-1 (21 is a nonzero element of a domain). In a hypothetical decomposition into commuting U+R, U a unit and R regular, the scalar corner of U is a unit, and that of R is regular by the first scalar entry of RYR=R. Thus 21 would be zero plus a unit or a sum of two units, contradiction. This last diagonal implication is the familiar domain reduction; the sparse paired construction is the point here.

## 5. Scope, evidence, and priority

This strengthens the earlier finite-exception/formally-real sufficient family in this dossier: the positive examples here have exclusively finite maximal residue fields, and retain density one of the primes. Sparsity alone cannot characterize the all-matrix strong-clear property by section 4. The local finite-field CRT technique and determinant criterion are standard; the rough-resultant diagonal construction is the substantive contribution. Bounded searches on commuting two-unit sums, localizations and unit-sum numbers did not locate this density-controlled universal integral-element construction; related terminology often allows noncommuting sums or concerns units of the ring rather than all integral algebras. This is not a definitive novelty determination. The full unrestricted PID classification, and whether the UR-only all-size property forces polynomial two-unit decompositions in the nonbinary domain setting, remain open here.

Diagnostic: sparse_prime_localizations_agent73.py (under sims/) checks exact resultants, inverse denominators and the finite residue obstruction. The seven test polynomials and the 256 residue pairs passed locally using SymPy 1.14.0. The theorem is proved analytically; the diagnostic is not an exhaustive experiment over infinite prime sets.
