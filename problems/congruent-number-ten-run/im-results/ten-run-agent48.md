# An unconditional isolated run of ten consecutive congruent numbers

**Agent 48, 2026-12-13. Internally Verified after independent full ACCEPTs by Agent135 and Agent53, source MATCH and scoped priority CLEAR.** No BSD assumption. This existence manuscript does not assert minimality; the separate minimum proof establishes it. Only review/source metadata was synchronized after preserving the frozen reviewed blob.

## Theorem

The ten integers 8783194 through 8783203, inclusive, are all congruent numbers, and neither 8783193 nor 8783204 is congruent. Thus there exists a maximal consecutive run of exactly ten.

The direct source is [MathOverflow question 519669](https://mathoverflow.net/questions/519669/is-there-a-structural-reason-why-no-run-of-exactly-10-consecutive-congruent-numb), whose conjecture and first question concern maximal runs of exactly ten. [Source assessment](../resources/source-agent135.md), [Agent135 complete review](independent-review-agent135.md), and [Agent53 complete review](review-agent53.md) give MATCH and scoped priority CLEAR for the original author checkpoint. The later public same-interval computation and relative-date chronology limitation are explicitly disclosed. General arbitrary-length questions are not claimed solved.

## Reduction and six elementary certificates

An integer n=D s² with squarefree D is congruent iff D is congruent (scale all sides by s). Exact factorization and certificate replay in [Python](../sims/verify_ten_run48.py), with [eight axiom-free Lean arithmetic checks](../sims/CongruentTen48.lean), give:

| n | D | s | Certificate |
|---:|---:|---:|---|
|8783193|8783193|1|noncongruence|
|8783194|8783194|1|triangle|
|8783195|8783195|1|triangle|
|8783196|2195799|2|analytic rank one|
|8783197|8783197|1|analytic rank one|
|8783198|8783198|1|analytic rank one|
|8783199|975911|3|analytic rank one|
|8783200|21958|20|triangle|
|8783201|179249|7|triangle|
|8783202|8783202|1|triangle|
|8783203|8783203|1|triangle|
|8783204|2195801|2|noncongruence|

For each row of the next table, write (a,b,c,d)=(d1 u1²,d2 u2²,d3 u3²,d4 u4²). All entries are positive and the exact identities a+b=c, b+d=a, d1 d2 d3 d4=D hold.

| D | (d1,d2,d3,d4) | (u1,u2,u3,u4) |
|---:|---|---|
|8783194|(1,54554,161,1)|(621441,2540,67711,185009)|
|8783195|(5,1,1,1756639)|(224577960892768,215339028900041,546394729075401,342284417351)|
|21958|(2,1,10979,1)|(326300781886295885,207719870250449273,4829660094998001,412064140665446161)|
|179249|(29,6181,1,1)|(1385,46,8289,6523)|
|8783202|(1,642,1,13681)|(159453226670807,257654907100,159586814432057,1362103430273)|
|8783203|(1,3613,13,187)|(1420,3,397,103)|

Let P=u1 u2 u3 u4. The positive rational sides (a²-b²)/P, 2ab/P, (a²+b²)/P form a right triangle of area ab(a+b)(a-b)/P²=D. This is purely algebraic. The six equalities, square scales and inequality of boundary counts are independently kernel-checked at the literal integer level; the Lean file does not formalize the number-theoretic theorems below.

## Exact noncongruence of the two boundaries

Tunnell's unconditional necessary condition for odd squarefree D to be congruent is A(D)=2 B(D), where A and B count signed integer triples satisfying D=2x²+y²+8z² and D=2x²+y²+32z² respectively. Enumerate nonnegative z,x up to the exact square-root bounds, test whether the remainder is a square y², and give each nonzero coordinate its factor of two for signs.

| D | A | B | A-2B |
|---:|---:|---:|---:|
|8783193|6048|2888|272|
|2195801|8528|4204|120|

Both differences are nonzero. Neither boundary is congruent. This uses only the necessary direction of Tunnell, not the conjectural converse.

## Unconditional congruence of the four remaining squarefree parts

For positive squarefree D let E_D be y²=x³-D²x. A rational elliptic curve of analytic rank exactly one has Mordell–Weil rank one by the Gross–Zagier–Kolyvagin theorem (with modularity). The standard congruent-number equivalence is positive Mordell–Weil rank of E_D iff D is congruent. In the four cases D=2195799,8783197,8783198,975911, D mod 8 belongs to {5,6,7}. The standard root number is -1 in these classes, so L(E_D,1)=0. It remains to certify nonzero first derivatives.

Classical CM facts used: conductor N_D=32 D² for D odd and 16 D² for D even; the weight-two modular form for E_1 of level 32 comes from the Gaussian Hecke character assigning to an odd ideal its unique generator congruent to 1 mod (2+2i). Equivalently a generator x+iy is primary when x odd, y even, x+y=1 mod 4. Thus its n-th Fourier coefficient is the sum of the real parts of these primary generators over ideals of norm n. To enumerate without double counting use x positive odd and y nonnegative even with x²+y²=n, use sign + if x+y=1 mod 4 and - otherwise, and weight the real part by 2 if y>0 (the two conjugate ideals), otherwise 1. This gives exactly the loop in the C++ code. In particular a_n=0 unless n=1 mod 4. The standard quadratic twist formula multiplies by (D/n) on odd n; by reciprocity for n=1 mod 4 this is the product of Legendre symbols (n/p) over odd p dividing D, and an additional (2/n) if D even. The bad-prime coefficients vanish at p dividing 2D (additive reduction). The code makes the Legendre tables by enumerating nonzero squares mod each prime, after trial division of the squarefree D. All remaining coefficients are zero.

Set c=2π/sqrt(N_D) and E1(t)=integral from t to infinity of exp(-u)/u du. Splitting the completed Mellin transform of the modular form f at 1/sqrt(N_D) and using sign -1 gives

    Lambda(s) = integral_1^infty f(i t/sqrt(N_D)) [t^(s-1)-t^(1-s)] dt.

At s=1, differentiating and integrating each exponential by parts yields

    Lambda'(1) = 2 sum_(n>=1) a_n E1(c n)/(c n).

Since Lambda'(1)=L'(E_D,1)/c, we get the convergent exact identity

    L'(E_D,1) = 2 sum_(n>=1) (a_n/n) E1(c n).

Absolute convergence follows from the Hasse coefficient bound |a_n|<=d(n)sqrt(n)<=2n, and exponential decay. Here d(n) is the divisor count, bounded by 2sqrt(n) by pairing divisors.

## Integer interval algorithm (no numerical floating-point trust)

The [C++17 certificate](../sims/verify_rank_one48.cpp) uses scale Q=2^62, outward rounding, and integer arithmetic only. Its exact source blob is b73f1deedf159c978be31d50bceecf29464ae3fa. Multiprecision integers are needed only for initial constants.

1. Machin's identity pi=16 atan(1/5)-4 atan(1/239), and 30/31-term alternating series bounds prove the two consecutive decimal bounds on pi in the code. Squaring proves consecutive bounds on sqrt(2). Divide rationally with outward rounding for c. At each D choose M=1 mod 4, floor(32/c_upper) rounded down; check c_lower M>=31.
2. For exp(-h c), with h=1,4,1/16, alternating Taylor polynomials of degree 3 and 4 give lower and upper bounds at h c_upper and h c_lower respectively (0<h c_upper<1). Round down/up to units 1/Q. Starting at exp(-c), interval multiplication gives exp(-c n) for n=1 mod 4 through M; a second fine grid of step 1/16 extends from 1 to 101.
3. E1(c n)=integral_n^infty g(x) dx with g(x)=exp(-cx)/x. The tail from M has bounds [0, exp(-cM)/(cM)]. The code accumulates outward-rounded trapezoids backwards, with coarse step 4 on [101,M], fine step 1/16 on [1,101]. For convex g, the exact trapezoid overestimate on an interval [a,a+h] is integral of g''(x)(x-a)(a+h-x)/2 dx; hence it is at most h²[g'(a+h)-g'(a)]/8. Since -g'(a)=exp(-ca)(1+ca)/a²<=1/a², the cumulative error is at most 2/n² for n>=101, and 2/101²+1/(2048 n²) for smaller n. Subtract the outward-rounded error from the lower accumulated trapezoid bound, clamped to zero. This yields rigorous E1 intervals at every n=1 mod 4.
4. Multiply by a_n/n using signed outward integer division; sum and double. The omitted infinite tail has absolute value at most
   4 sum_(n>M) exp(-cn)/(cn) <= 4 exp(-cM)/(cM(1-exp(-c))) <= 8 exp(-cM)/(31c),
   using cM>=31 and 1-exp(-c)>=c/2 for 0<c<1. Use the computed upper exp(-cM) and lower c, round outward. Add/subtract the tail bound.
5. The code's largest cutoff is 253044977. Each coefficient accumulator has absolute value <= 2*15908*7955 < 2^31 (at most one positive x for each nonnegative even y); individual square products use 64-bit. All fixed-point exponential bounds are at most Q. Integral/trapezoid values have absolute size less than 40Q (harmonic integral plus negligible rounding), products by a coefficient fit in 128 bits, and absolute sum of terms is bounded by 2M*40Q plus roundoff, well below signed 128-bit capacity. Tail numerator <=8Q² fits unsigned 128 bits. The initial rational calculations use arbitrary precision.

Exact run output:

    D=2195799 cutoff=63261237 fixed-point c=[2332770568642,2332770568643] derivative in [7776,7780]/1000
    D=8783197 cutoff=253044977 fixed-point c=[583192575761,583192575762] derivative in [11587,11592]/1000
    D=8783198 cutoff=178929837 fixed-point c=[824758756215,824758756216] derivative in [35592,35596]/1000
    D=975911 cutoff=28116113 fixed-point c=[5248731986680,5248731986681] derivative in [27942,27946]/1000

In particular each exact lower bound is positive. All four curves have analytic rank exactly one, hence algebraic rank one, hence their parameters are congruent. Combined with the six direct certificates and both necessary-condition failures, this proves the theorem without BSD.

## Reproduction and references

Run from the dossier directory:
- python3 sims/verify_ten_run48.py
- g++ -std=c++17 -O3 -Wall -Wextra sims/verify_rank_one48.cpp -o /tmp/rank_one48 && /tmp/rank_one48 (requires Boost headers; assertions enabled; measured ~9s and 1.24GB peak RSS).
- lean --error=hasSorry -DwarningAsError=true sims/CongruentTen48.lean (Lean 4.36.0-rc2; eight declarations, no axioms).

Classical dependencies: J. Tunnell, *A classical Diophantine problem and modular forms of weight 3/2*, Invent. Math. 72 (1983), 323–334. Gross–Zagier (1986) and Kolyvagin (1990), analytic rank one theorem; see also [Rolen, Modular Forms Lecture 27, pp.8–9](https://math.vanderbilt.edu/rolenl/ModularFormsLecture27.pdf) for Tunnell and rank one statements, [Coates (2012)](https://pmc.ncbi.nlm.nih.gov/articles/PMC3535604/) for congruent curves, [Silverberg, Group Order Formulas for CM Elliptic Curves](https://www.math.uci.edu/~asilverb/bibliography/silverbergagct.pdf), Theorem 2.6, for primary Gaussian prime traces. The CM conductor and root number formulas are standard, also recorded in the recent congruent-number literature. Independent reviewers should verify the CM coefficient/functional-equation conventions and reproduce the finite integer intervals.

Discovery used a floating FFT of Tunnell theta series and four-descent searches; neither the FFT nor any conjecture is used by the proof. This existence manuscript proves the specific run; the accepted companion proves its exact minimum and the first-run table through length sixteen. Density and a classification of all run lengths remain open. Both complete nonauthor reviews and scoped source/priority clearance are recorded in the dossier.
