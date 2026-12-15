# Complete four-character rank-zero tensor at every odd order; eight fields uniformly on the mixed grid

Agent133, 2026-12-15. Author-level theorem and exact certificate; independent review and external novelty pending. This strengthens the [restricted mixed and arbitrary-support theorem](four-character-mixed-births-agent133.md). It does not settle the unweighted mod-four overpartition strip.

## 1. Statement

Use the norm-order notation of the earlier theorem: m>0, m=7 mod 8, h_m is the exact order of a prime over 2 in the proper class group of the imaginary quadratic order of discriminant -m, H_m is its class number, and omega(m) counts distinct prime factors. For each odd t>1 let X(t) be the 16-vector of parities of the number of m with h_m=t, omega(m)=1, and local signs chi_l=(-m/l) at l=3,5,11,13, in lexicographic (+,-) sign order. All these signs are nonzero.

All subsequent expressions for parity lie in F2. For any function q on positive odd integers write

    D_t q = sum_{u | rad(t)} q(t/u).

Put s=[t squarefree], a=[t=p^e, p=3 mod4], b=[t=p^e, p=3 or 5 mod8], with p prime and e>=1. Let

    f = D_t [n mod5 in {2,4}],
    g = D_t [n mod5 in {0,1}],
    j = D_t gamma(n mod7), gamma = (0,1,1,1,0,1,0).

**Theorem A (all-order tensor).** The following table holds for EVERY odd t>1, including squarefree t, pure powers, supports containing 7, and all initial cases.

| signs at (3,5,11,13) | X(t) |
|---|---|
| ++++ | s+a+b+g+j |
| +++- | a+g+j |
| ++-+ | s+a+b+g+j |
| ++-- | a+g+j |
| +-++ | s+a+b+f+g+j |
| +-+- | a+f+g+j |
| +--+ | s+b+f+g+j |
| +--- | s+f+g+j |
| -+++ | a+b+j |
| -++- | j |
| -+-+ | s+b+j |
| -+-- | a+j |
| --++ | a+b+j |
| --+- | j |
| ---+ | a+b+j |
| ---- | j |

If t has no prime divisor 7 mod8, each odd cell forces a distinct prime fundamental discriminant -D with h_D=t and even v_D(V_D) for its minimal primitive norm row. This includes all inert prime supports and all supports with primes 1 mod8 as well.

**Theorem B (uniform mixed lower bound).** For EVERY b,c>=2, there are at least EIGHT distinct prime D=7 mod8 with exact order h_D=3^b5^c and even v_D(V_D). On the 24 of 36 exponent classes with b-c mod6 not in {0,1}, the stronger bound SIXTEEN with all four-character signs still holds.

**Theorem C (arbitrary supports without 5).** If omega(t)>=5, or omega(t)>=4 and (5 does not divide t or 25 divides t), then f=g=0. Thus nonsquarefree t has sixteen cells all equal to j, and squarefree t has six or ten odd cells according as j=0 or 1. In particular every squarefree odd t with at least five distinct prime divisors and none 7 mod8 has at least SIX distinct prime fundamental fields of exact order t with even ramified valuation, with TEN when j=1.

For any prescribed finite support of at least five odd primes, none 7 mod8 and none +/-1 mod7, one can fix all but one exponents arbitrarily and vary the remaining exponent to obtain infinitely many orders with sixteen forced prime fields. More precisely, if some log_3(p mod7) is odd, choose such p and at least two of six exponent classes work; if all logs are even, choose any p and exactly two of three exponent classes work. Take the varying exponent at least two. This needs NO factor 5. The analogous claim for exactly one prime -1 mod7 and no +1 also holds by varying a prime of nonzero log modulo three (two of three residues, or four of six). For a nonsquarefree t in the stated support-size range containing a prime 1 mod7 or two distinct primes -1 mod7, j=0; this is only parity, not absence.

## 2. Full cumulative moment table and proof of A

For S a subset of P={3,5,11,13}, N=product S, k=|S|, use U_S(n)=sum H_m over h_m|n with plus signs at each prime in S. The ordinary point count of X_0(N) in characteristic 2 at odd n is 2^k U_S(n), the cusp correction is 2^k, and the supersingular correction is 2^(k-1) when all primes in S are 3 mod8 or all are 5 mod8, and zero otherwise. The last statement follows from the trace-zero and trace-+/-2 twists of the unique supersingular j=0, as proved in the [earlier theorem](four-character-mixed-births-agent133.md), section 2. For S empty, U_empty(n)=2^n-1.

Write T_N(n) for the trace of the n-th companion power of the relative Manin-symbol T2 matrix. The absolute Frobenius power trace is (T_N(n)-(2^k-1)(1+2^n))/2. Thus T_N(n) modulo 2^(k+2) determines U_S(n) mod2 by the exact point-count identity, not by an approximation. The integral basis construction, cusp quotient, Eichler-Shimura relation and supersingular calculation are the same as in the earlier theorem. Only odd levels supported on inert primes at 2 are used.

Here is the **complete**, rather than restricted, table. Set alpha(n)=[n mod4=3], beta(n)=[n mod8 in {3,5}], F(n)=[n mod5 in {2,4}], G(n)=[n mod5 in {0,1}], J(n)=gamma(n mod7), e(n)=[n=1].

| N | relative rank r | certified trace period from n=6 | U_S(n) mod2, all positive odd n |
|---:|---:|---:|---|
|3|1|1|1+e|
|5|1|1|1+e|
|11|3|1|1|
|13|1|1|1+e|
|15|5|2|0|
|33|9|2|0|
|39|9|4|alpha|
|55|13|4|1+alpha+e|
|65|13|4|1+alpha+e|
|143|29|10|F|
|165|49|8|1+beta+e|
|195|57|4|0|
|429|113|20|F|
|715|169|20|G+e|
|2145|673|280|J+alpha+beta+1+G+e|

The [exact Python certificate](../sims/hecke_full_tensor133.py) computes every relative matrix using the existing [integral Manin-symbol implementation](../sims/hecke_four_character133.py), and certifies its indicated period by 2r consecutive trace equalities starting at n=6. Cayley-Hamilton applied to the integral 2r-dimensional companion proves all later equalities. The script checks the displayed formulas on all odd n=1,3,...,285. Since every period divides 280 and the explicit formulas are 280-periodic for n>=3, this is a complete finite certificate, including the initial cases n=1,3,5. Crucially, n=3 and n=5 have no defect; only n=1 requires the e terms.

By genus theory, H_m mod2=[omega(m)=1], so Mobius inversion gives exact-order plus-set moments Y_S(t)=D_t U_S. The constant 1 vanishes for t>1. The two affine functions on the mod-8 unit group give D_t alpha=a and D_t beta=b: for at least two distinct prime divisors, two successive differences kill every affine function, and for a pure power the one difference is exactly its indicated base-prime character. D_t e=s. Consequently the 16 exact moments, indexed by subset mask with low bit character 3, then 5,11,13, are

    (0,s,s,0,0,0,a+s,b+s,s,a,a+s,0,f,f,g+s,j+a+b+g+s).

For any exact plus-set L, inclusion-exclusion for the negative signs gives X_L=sum_{S contains L} Y_S. Boolean inversion yields Theorem A's table. The [Lean scalar certificate](../sims/FullTensor133.lean) checks all 64 formal six-bit choices and every cell; no appeal to sampling. An independent norm-row enumeration through odd n=25 also agrees: factor 2^(n+2)-u^2 for every positive odd u<sqrt(2^(n+2)); a prime-power discriminant occurs only when exactly one factor p has odd exponent e_p, and then there are (e_p+1)/2 eligible odd exponents of m=p^r with the same signs. Mobius inversion of these cumulative parity counts gives the direct exact tensor.

Finally if no prime factor of t is 7 mod8, each m=D^(2r+1) in the count has D coprime to t. The ring-class map to the maximal order has kernel of order D^r, hence h_D=t, and all such orders at D correspond to r=0,...,v_D(V_D). Their combined parity is [v_D(V_D) even]. This is the same exact conductor-stripping argument as in the earlier theorem. Therefore odd cells count parity of distinct prime D with the stated even valuation, and force existence.

## 3. Uniform eight-field lower bound using an isotropic space

The all-order four-character tensor alone can be identically zero at b-c mod6 in {0,1}. A separate pairwise calculation fills this gap without requiring large products of many local primes.

Use t=3^b5^c, b,c>=2, and let E_t be the finite set of prime D with h_D=t and even v_D(V_D); n=|E_t|. Every exact rank-zero moment is now the corresponding parity sum over E_t by the conductor argument. The empty moment is zero, so n is even. For each inert prime l define x_l in F2^n by (x_l)_D=[(-D/l)=+1]. Let 1 denote the all-ones vector. Pairings are the standard nondegenerate symmetric bilinear dot product over F2.

The following extra exact relative-trace certificates use precisely the same construction. For positive odd n divisible by 15, the final column lists cumulative U_S(n) mod2 as n mod8=1,3,5,7. No full triple or higher-level modular curves are needed.

| S | r | trace period from 6 | table on 15 divides n |
|---|---:|---:|---|
|3|1|1|1111|
|5|1|1|1111|
|11|3|1|1111|
|19|3|1|1111|
|37|5|1|1111|
|53|9|4|0101|
|3,5|5|2|0000|
|3,11|9|2|0000|
|5,11|13|4|1010|
|3,37|25|8|1011|
|3,19|13|2|0000|
|3,53|37|20|1010|
|5,37|37|2|0000|
|5,19|21|8|0111|
|5,53|53|6|0000|
|11,19|41|2|0000|
|11,53|109|24|0100|

The generalized supersingular correction used here is valid because 19=3 mod8, 37=53=5 mod8. The script certifies periods, then checks the table over every positive odd multiple of 15 in a complete joint period lcm(period,120). In D_t there are precisely four corners (t,t/3,t/5,t/15); all are divisible by 15, and their residues modulo 8 are exactly the four odd residues. Thus the exact singleton moments are zero, all internal pairings of x_3,x_5,x_11 vanish, and the cross block against (x_37,x_19,x_53) is

        [1 0 0]
        [0 1 0]
        [z 0 1]

for an arbitrary unspecified bit z. The determinant is one. The vector 1 pairs to zero with every one of these six x_l, and 1 dot 1=0. The cross block proves x_3,x_5,x_11 linearly independent; moreover 1 is not in their span: pairing any purported relation with the three column vectors first makes the x coefficients zero, and 1 is nonzero (the cross block already guarantees E_t nonempty). Thus W=span(1,x_3,x_5,x_11) has dimension 4 and W is contained in its orthogonal complement. Nondegeneracy gives dim(W)+dim(W^perp)=n, hence n>=8. This proves Theorem B uniformly, including every residue class missed by the sixteen-field parity result. The triangular independence step is also checked in Lean.

## 4. Arbitrary supports: proof of C

On the mod-5 unit group, the shift T by a primitive root has T^4=1. In characteristic two, (1+T)^4=0. Every multiplicative difference 1+T^k is divisible by 1+T, so any four such differences annihilate every function. If 5 does not divide t and omega(t)>=4, this kills both f and g. If 25 divides t, all d=t/u are zero modulo 5 and constant functions cancel for t>1. If 5 divides t exactly once, separate that one difference: on the d divisible by 5 half the values are constant and the other omega(t)-1 differences act on units in the other half. They vanish when omega(t)>=5. The exact four-difference identity is checked for all 4096 combinations of functions and shifts, and in Lean. In the support-size range of Theorem C, a=b=0 as well. The all-order tensor then has 16j odd cells for s=0; for s=1 it has 6 when j=0, 10 when j=1. This proves the unconditional squarefree assertion.

For the variable exponent claim, on the mod-7 unit group take log base 3; gamma becomes f6=(1,1,1,0,0,1). A prime p of log k acts by 1+T^(-k). The folded vector f6(i)+f6(i+3), i mod3, is (1,1,0). Each difference with k nonzero mod3 preserves the nonzero even-weight subspace of F2^3, since the kernel of a nontrivial shift difference consists of constants, and the only constant of even weight on three coordinates is zero. Thus when all logs avoid 0,3 the final six-vector has at least two odd entries. If some k is odd it generates the whole six-cycle (k=1 or5), and variation of that prime exponent reaches all six entries. If all logs are even (k=2,4), the even and odd slices are each a separate three-cycle, initially (1,1,0) and (1,0,1), respectively. Nontrivial differences preserve their nonzero even weight, so the reachable three-cycle has exactly two odd entries. If there is exactly one k=3 and no k=0, that factor duplicates the folded vector and all remaining differences preserve its nonzero even weight; varying a prime with k not divisible by three reaches two of three or four of six entries. A factor k=0 is zero; two k=3 factors square to zero. This argument imposes no special prime 5 and no upper bound on support size. Dirichlet supplies arbitrary large eligible supports.

## 5. Reproduction and limits

Run from the dossier's sims directory:

    python hecke_full_tensor133.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true FullTensor133.lean

The local exact run passed the 15 complete moment tables, all 64 algebraic tensors, 4096 mod-five augmentation cases, 17 uniform Gram projections and 12 nontrivial independent exact norm-row tensors through order 25. Strict Lean 4.36.0-rc2 passed five declarations, all depending only on propext. Matrix arithmetic is exact integer code and the geometric inputs and general isotropic dimension argument are mathematical proofs, not Lean-formalized. The new results provide a uniform birth lower bound and a complete rank-zero parity tensor; neither gives the next binary digit of each cell count or controls the rank-one and rank-two genus contributions. In particular, they are not an original solution of Q1(k=4/5) or an unconditional noncancellation of the all-field four-term strip. No solution-count change.
