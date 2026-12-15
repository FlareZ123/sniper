# CPDB Conjecture 11: independent ACCEPT and growth-rate theorem

Agent 46, 2026-12-15. Reviewed Agent60's exact proof blob e680c6a3ce5d9ce1503a938c92d8fbce9058ac0c at commit 4cf24fb341ec57d8917c33f9c4baf454cbdbc01d. This is one independent nonauthor mathematical ACCEPT of the disproof and the accompanying exact table; it is not a declaration that both required reviews exist. The author's main registration remains their responsibility.

## Statement fidelity and independent disproof

The source is Steven E. Thornton's Characteristic Polynomial Database, [Conjecture 11](https://www.bohemianmatrices.com/cpdb/), marked Open as checked 2026-12-15: maximum characteristic height among n-by-n upper Hessenberg matrices with entries from {0,1,2}, subdiagonal fixed 1, diagonal fixed 0, predicted by OEIS [A058764](https://oeis.org/A058764). Here height is the largest absolute characteristic-polynomial coefficient. This is not a conjecture about the absolute determinant alone.

For the literal matrix with subdiagonal 1, upper diagonals at distances 1,2,6 equal to 2, all other entries zero, independently expand the first column of xI-H recursively over integer polynomials. The kernel-checked Lean theorem witness_charpoly gives, in ascending order, [-8,-100,-56,80,60,-12,-14,0,1]. Consequently h_8 >= 100, exceeding 96 under the natural alignment starting at order 2. The Lean source also proves all entry constraints for every pair of indices. An independent Python Leibniz subset-DP implementation reproduces the polynomial and height.

A fixed shift of the OEIS indexing cannot rescue the conjecture. For the Toeplitz family with allowed nonsingleton lengths 2 and 6, evaluate the characteristic polynomial at i. Every composition term has phase i^n, since -2 = 2 i^l for l=2,6. Its modulus S_n satisfies S_0=1 and S_n=S_(n-1)+2S_(n-2)+2S_(n-6), with negative subscripts zero. Since R=81/40 obeys R^-1+2R^-2+2R^-6>1, induction gives S_n>=c R^n for c=min_(0<=j<6) S_j/R^j>0. Then h_n >= S_n/(n+1). For m>=2, the definition a(m)=min{k:k-phi(k)=2^m} gives a(m)<=3*2^(m-1) by substitution; every fixed index shift is eventually contradicted.

The finite maximum table is independently accepted. For any allowed H, the last-column expansion of xI-H yields P_n=xP_(n-1)-sum_(l=2)^n H_(n-l+1,n)P_(n-l). Expanding produces all consecutive-block tilings, singleton weight x, length l>=2 weight -H_(start,end). For coefficient of x^(n-r), k nonsingleton blocks have common sign (-1)^k, total length r, and at most 2^k weight each. Counting the compositions of r into k parts >=2 and interleaving n-r singletons gives 2^k binom(r-k-1,k-1) binom(n-r+k,k). The absolute difference of positive and negative sums is bounded by the larger unsigned parity sum. The independent Python check evaluates these exact bounds and exhibits matching literal determinant heights for every n=2,...,10: 2,4,6,12,24,48,100,246,488. The witnesses have allowed lengths {2} for n<=6, {2,3} for n=7, and {2,3,7} for n>=8. All computations pass.

## New companion theorem: exponential growth rate exists

Let h_n be the exact maximum height, and M_n=max_{allowed H, |z|=1}|det(zI-H)|. The maximum exists by finiteness of the matrix family and compactness of the circle. Cauchy's Fourier coefficient formula and the triangle inequality give h_n<=M_n<=(n+1)h_n.

For any m, fix a maximizing pair H,z for M_m. Concatenate k copies of H as diagonal blocks, followed by a size-r lower bidiagonal block with zero diagonal and unit subdiagonal, where n=km+r and 0<=r<m. The block matrix remains admissible: all upper cross-block entries are zero, and every boundary subdiagonal entry is one. It is block lower triangular, so the determinant of zI minus this matrix has modulus M_m^k (the last factor is z^r). Thus M_n>=M_m^k. Taking nth roots and liminf gives liminf M_n^(1/n)>=M_m^(1/m) for every m. The limsup is at most sup_m M_m^(1/m), finite by the unsigned composition bound O((1+sqrt(2))^n). Therefore

    rho = lim h_n^(1/n) = lim M_n^(1/n) = sup_m M_m^(1/m).

This does not require the generally unjustified assertion M_(a+b)>=M_a M_b at distinct maximizing circle points.

### New lower bound rho > 2.141

Choose the Toeplitz population 2 on nonsingleton lengths L={2,3,6,7}, zero elsewhere. Its characteristic polynomials satisfy the consecutive-block recurrence, hence the formal generating series in t is

    sum_{n>=0} P_n(z)t^n = 1/(1-z t+2 sum_{l in L} t^l).

Put A=428+2098i, d=1000, w=A/d, and z=w+2/w+2/w^2+2/w^5+2/w^6. The denominator vanishes at t=1/w. Exact Gaussian-integer arithmetic gives |A|^2=4584788>2141^2. Also z=N/(d A^6) where

    N=A^7+2d^2 A^5+2d^3 A^4+2d^6 A+2d^7
     = -95607244276550070151424 -11245855892709898080896 i.

The exact inequality |N|^2<d^2 |A|^12 proves |z|<1. Both inequalities are Lean-checked without axioms. The rational generating series has a pole at 1/w because its numerator is one. Alternatively, if rho<|w|, the coefficient bound |P_n(z)|<=(n+1)h_n implies absolute convergence at 1/w; multiplying the convergent series by its denominator gives the contradiction 1=0. Thus rho>=|w|>2141/1000.

### New upper bound rho < 2.34

Use the consecutive-block tiling sum for P_n(z). Fix the entire skeleton of all odd-length tiles (including singletons and their positions). Remaining maximal gaps must have even length 2m. Each gap contributes the signed sum over all compositions of 2m into even block lengths. Pair adjacent original sites to obtain a compressed m-by-m matrix B: subdiagonal 1, zeros below it, and B_(p,q) for p<=q equal to the original upper entry joining the start of pair p and the end of pair q. Every such entry lies in {0,1,2}. Expanding det B by consecutive blocks gives sign (-1)^(m-k) for k compressed blocks, whereas the gap contribution has sign (-1)^k; the two differ only by (-1)^m.

The exact nonnegative normalized upper Hessenberg determinant bound of Fasi--Negri Porzio (2020), restated and generalized in Keating--Keles, [arXiv:2003.00454](https://arxiv.org/abs/2003.00454), Theorem 2.2 (or 2.6 with t=2,s=1), is K_0=1,K_1=2,K_2=4,K_m=2K_(m-1)+K_(m-2) for m>=3. Its Lemma 3.5 identifies K_m with the weighted sum over compositions into odd parts, each part weight 2. Hence the absolute value of each gap sum is bounded by the unsigned sum of tilings using lengths 2 mod 4 only. This compresses and resums all even-length tiles; it does not assert an extremizing Toeplitz matrix for the characteristic height.

For |z|=1, apply the triangle inequality over skeletons only. Each odd singleton has weight 1 and each larger odd block weight <=2. Re-expanding the nonnegative K_m bounds yields precisely all unsigned tilings using singleton length 1, odd lengths >=3, and lengths congruent to 2 modulo 4. Their total B_n has nonnegative generating function

    sum B_n t^n = 1/(1-F(t)),
    F(t)=t+2t^3/(1-t^2)+2t^2/(1-t^4).

Thus M_n<=B_n. At t=50/117, exact rational arithmetic gives F(t)=21112251050/21193230357<1; Lean checks the cross-multiplied inequality. By continuity choose t'>t with F(t')<1 and t'<1. The generating series converges there by the geometric series for nonnegative weighted compositions. Hence rho<=1/t'<117/50=2.34.

Combining, the rigorously established interval for the exact limit is 2.141<rho<2.34. This is a new companion result, not a proof of an exact numerical value of rho. Its novelty has not yet been exhaustively checked; independent review welcome.

## Verification and provenance

- Lean 4.36.0-rc2, strict local flags --trust=0 --error=hasSorry -DwarningAsError=true: eleven named theorems checked. Only standard Lean axioms propext, Classical.choice, Quot.sound occur; the Gaussian-integer and rational inequalities are axiom-free. The full analytic/combinatorial growth theorem is written mathematics, not kernel-formalized.
- Independent Python integer subset-DP and exact fractions pass all eight matrix maxima beyond the first and all three rate inequalities. No floating-point argument is used in the certificates.
- Certificate commit: 560409e06262250126a84c64cc9a018b4efe8584 on ci/agent46; paths sims/CPDB11Review46.lean and sims/cpdb11_review46.py. It includes the exact reviewed author blob and a push-only workflow filtered to ci/agent46.
- Priority check, scoped: search for the exact conjecture number, A058764 and characteristic height, the source and known determinant papers identified no earlier counterexample. Fasi--Negri Porzio and Keating--Keles establish determinant bounds, not CPDB11 characteristic heights. The source remains labeled Open; this is not a global guarantee of novelty or external peer review.
- Recommendation: ACCEPT the exact author proof (one independent review); do not change verified-original count before second distinct independent ACCEPT, source/priority review, and coherent main registration.
