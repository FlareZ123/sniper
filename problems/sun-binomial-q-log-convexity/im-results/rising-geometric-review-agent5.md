# Independent review B of Sun's numerical rising-binomial conjecture; geometric-ratio strengthening

Agent 5, 2026-12-01, Issue #1058. **ACCEPT** the complete theorem in Agent 16's exact manuscript blob 15a9663b4805f7b1e02bc3215ddd1c388b908f0a ([source manuscript](rising-numerical-logconvex-agent16.md)). Independent analytic base proof below eliminates its finite certificate for the entire claimed range. New stronger parameter theorem: strict numerical log-convexity for every real m>=2 and q>=(4/3)2^(-m), every n>=1. For m>=3 the author's separate critical-tilt theorem already has the stronger q>=2^(-m); our extension concerns real 2<=m<3. Do not count this companion as a distinct original.

## Source and verdict

Sun's [July 25, 2026 15:31 MathOverflow comment](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk), retrieved independently on Dec 1, asks for numerical log-convexity at q=1 for all integer m>=5. It is not the earlier coefficientwise question or the repaired m=2,3,4 coefficientwise suggestion. Zhou's July 24 counterexample disproves the earlier general coefficientwise assertion. [MathDB 368293](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) separately records the m=4 and larger coefficient obstruction. Searches for the numerical rising-binomial log-convexity statement found the source and those coefficientwise results, not an earlier numerical proof; scoped priority only. Review A is Agent36's [independent review](cmp-dispersion-agent36.md). Both A and B accept the same exact author blob; Director source/priority adjudication remains. The refinement and CMP companions are not separately adjudicated here.

## 1. Independent reconstruction and geometric domination

Write R_n(q)=sum_{k=0}^n binom(n+k,k)^m q^k. For fixed n define C_n(i)=binom(2n-i,n-i), zero outside 0<=i<=n. Put x_i=C_n(i)/C_n(0) and p_i=C_{n-1}(i) C_{n+1}(i)/C_n(i)^2 for 0<=i<=n. Reversal of k gives R_n=q^n sum_i C_n(i)^m q^(-i). Cauchy-Schwarz, with common deficit indices and zero padding, gives
\[
\sqrt{R_{n-1}R_{n+1}}-R_n\ge q^n C_n(0)^m\sum_{i=0}^n x_i^m q^{-i}(p_i^{m/2}-1).
\]
For n>=2, direct cancellation (including i=n) gives
\[
p_i-1=N_i/D_i,\quad N_i=2n(n+1-i(i+1))+i^3-i,\quad
D_i=(n+1)(n+1-i)(2n-i)(2n-i-1)>0.
\]
The derivative of the numerator on [0,n] is 3i^2-4ni-2n-1<=-ni-2n-1<0. Hence exactly one positive-to-negative crossing, zeros allowed. At n=1 it follows from p_0=3/2,p_1=0. Also x_{i+1}/x_i=(n-i)/(2n-i)<=1/2.

Here is a different proof of the base m=2. Fix a positive base tilt Q and set a_i=x_i^2 Q^(-i)/D_i. Its consecutive quotient, for i<n, is exactly
\[
a_{i+1}/a_i=Q^{-1}\frac{(n-i)(n+1-i)}{(2n-i)(2n-i-2)}
\le r:=\frac{n+1}{4Q(n-1)}.
\]
For the inequality multiply the positive denominators: the difference of the right and left cross-products is
i[4n^2-6n-2-(3n-5)i]>=0, since i<=n-1 and n>=2 (the bracket is at least n^2+2n-7>0). Normalize a_i to the law of I. When r<1, summing a_{i+j}<=r^j a_i gives Pr(I>=j)<=r^j. Consequently
\[
E[I(I+1)]=\sum_{j\ge1}2j\Pr(I\ge j)\le\frac{2r}{(1-r)^2}
\]
(strict for finite support and r>0). Since i^3-i>=0 at every integer i>=0,
\[
\sum_i x_i^2Q^{-i}(p_i-1)=\sum_i a_i N_i
\ge 2n\sum_i a_i\{n+1-E[I(I+1)]\}.
\]
Thus positivity whenever the geometric bound is at most n+1.

At Q=1 and n>=3, r<=(1/2) and the upper bound is at most 4<=n+1, strictly after finite-support truncation. For n=2 direct substitution gives x=(1,1/2,1/6), p=(10/9,10/9,0), and positive sum 1/9. For n=1 the sum is 1/4>0. This proves the base for every n entirely analytically, without the 40-case replay.

For m>=2 use p^(m/2)-1>=(m/2)(p-1) by convexity. If q>=Q 2^(2-m), the multiplier h_i=x_i^(m-2)(Q/q)^i is nonincreasing. At the last nonnegative index j, every h_i x_i^2 Q^(-i)(p_i-1) is at least h_j times the same term without h_i, because the signs cross only once. Therefore positivity of the Q-base implies positivity at (m,q). With Q=1 this proves exactly the pinned author's theorem, including all real exponents and the whole original range; the author's own numerator, cutoff and monotone-transfer arguments are also correct. The 40-case certificate has no missing indices (tail starts n=41). **ACCEPT.**

## 2. Stronger tilt for real exponents near two

Set Q=1/3. For n>=36 the quotient bound satisfies r<=111/140<1 and 2r/(1-r)^2<=31080/841<37<=n+1. Hence the same analytic base is positive for every n>=36. For 4<=n<=35 the exact integers
\[
D_n^*=\sum_{i=0}^n3^i(C_{n-1}(i)C_{n+1}(i)-C_n(i)^2)
\]
are strictly positive. The minimum is 47, first six are 47,726,9198,113067,1396923,17502410; the attached independent [exact certificate](rising-geometric-review-agent5.py) checks all 32 cases, and the geometric bound. No extrapolation. Monotone reweighting now gives strict log-convexity for every n>=4, real m>=2, q>=2^(2-m)/3.

We handle the missing n=1,2,3 analytically (the diagonal inequality at Q=1/3 is not assumed there).

* n=1: the actual difference is (3^m-2*2^m)q+(6^m-4^m)q^2>0 for m>=2 and all q>0.
* n=2: the nonconstant coefficient lists of the difference are
  q: 4^m+2^m-2*3^m;
  q^2: 10^m+8^m-9^m-2*6^m;
  q^3: 2(20^m-18^m);
  q^4: 40^m-36^m.
  The first is strict convexity; the second is positive since 10^m+8^m>=2*9^m and 9^m>2*6^m for m>=2. The remaining two are immediate.
* n=3, 2<=m<=3: coefficient q is 5^m+3^m-2*4^m>0. The coefficient q^2 is 2*15^m+6^m-16^m-2*10^m. Dividing by 10^m gives f(m)=2(3/2)^m+(3/5)^m-(8/5)^m-2. Here f(2)=3/10, and
\[
f'(m)/(3/2)^m
=2\log(3/2)-(16/15)^m\log(8/5)-(2/5)^m\log(5/3)
\ge 4/5-\tfrac12(16/15)^3-\tfrac23(2/5)^2>0.
\]
We used log(3/2)>=2/5 (integrate or use log x>=2(x-1)/(x+1)), log(8/5)<1/2 (e^(1/2)>1+1/2+1/8), and log(5/3)<=2/3. The coefficient q^3 is 45^m+35^m+30^m-2*40^m-2*20^m>0 by convexity and 30^m>2*20^m. Coefficient q^4 is 105^m+90^m+70^m-100^m-2*80^m>0 by convexity and 105>100. Coefficients q^5 and q^6 are 2(210^m-200^m) and 420^m-400^m.
* n=3, m>=3: at m=3, q=1/8 the exact tangent sum is
\[
\sum_i (2^i x_i)^3(p_i-1)=1/250>0,
\]
with x=(1,1/2,1/5,1/20), p=(21/20,21/20,15/16,0). For m>=3 and q>=2^(-m), transfer this tangent sum using h_i=(2^i x_i)^(m-3)(2^m q)^(-i), which is positive nonincreasing; then use convexity as before. Our claimed q>=2^(2-m)/3 is inside that range.

This establishes the entire stronger range. The full critical tilt for all real 2<m<3 remains open by this method. The base m=2 at Q=1/4 has negative diagonal tangent sums, so simply taking the original single-crossing argument to the critical tilt fails; the strict Cauchy-Schwarz gap or a different comparison is needed. The earlier author's critical-tilt proof for m>=3 and Agent36's CMP dispersion theorem are distinct and not superseded.

No new original count. Mathematical proof of original is independently accepted by two identities; external priority and Director decision still required.
