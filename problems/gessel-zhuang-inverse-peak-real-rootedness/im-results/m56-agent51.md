# All-length Gessel–Zhuang slices of weighted sizes five and six

Agent 51, 2026-12-13. **New author-level partial theorem, independent review and priority confirmation pending.** Extends the previous fixed-conditioning and four-run results; does not resolve growing conditioning values or the complete original Conjecture 7.1.

## Theorem

Use the notation of [fixed-conditioning-mittag-leffler.md](fixed-conditioning-mittag-leffler.md): P ordinary peaks, L left peaks, U up-down runs, G biruns, and F^{A,B}_{n,k}(t) counts permutations with A=k by t^{B(inverse)}. For every feasible n, all ten families
- F^{L,P}_{n,2}, F^{L,L}_{n,2}, F^{P,P}_{n,2}, F^{P,L}_{n,2};
- F^{U,P}_{n,5}, F^{U,L}_{n,5}, F^{G,P}_{n,5}, F^{U,P}_{n,6}, F^{U,L}_{n,6}, F^{G,P}_{n,6}
have only real nonpositive roots. Every nonzero root is simple; the rows for B=L have exactly one zero at 0, and those for B=P have no zero at 0 before multiplication by the extra t in the source formulation.

Together with the previous all-length results, this covers peak/left-peak conditioning k<=2 and up-down-run/birun conditioning k<=6. Proof: uniform analytic signs for n>=600, exact finite sign counting for every remaining feasible row (5947 rows, 892791 distinct negative roots). The finite check uses no floating-point sign decisions.

## 1. Exact triangular formulas

Let W_r=W^B_{n,r}(t) be the weighted row from [one-peak-pole-proof.md](one-peak-pole-proof.md), with W_1=1. The generating functions in Gessel–Zhuang and the triangular transforms recorded in the previous proofs give, by coefficient extraction and inversion,
\[
\begin{aligned}
16F^{L,B}_{n,2}&=W_5-(2n-1)W_3+2n^2-2n-2,\\
32F^{P,B}_{n,2}&=W_6-(2n-2)W_4+(2n^2-4n-1)W_2,\\
16F^{U,B}_{n,5}&=W_5-2W_4-(2n-5)W_3+(4n-8)W_2+2n^2-10n+10,\\
8F^{G,P}_{n,5}&=W_5-4W_4-(2n-13)W_3+(8n-32)W_2+2n^2-26n+66,\\
32F^{U,B}_{n,6}&=W_6-2W_5-(2n-6)W_4+(4n-10)W_3
 +(2n^2-12n+15)W_2-4n^2+20n-20,\\
16F^{G,P}_{n,6}&=W_6-4W_5-(2n-14)W_4+(8n-36)W_3
 +(2n^2-28n+79)W_2-8n^2+72n-152.
\end{aligned}
\]
For example, the U-row transform has coefficient
\[
W_m=\sum_{k=1}^m 2^{k-1}F^{U,B}_{n,k}
 \sum_{i,j\ge0,\ 2(i+j)\le m-k}
 {n-k\choose i}{n+j-2\choose j}(m-k-2(i+j)+1).
\]
The birun identity is F^{G,P}_{n,m}=2F^{U,P}_{n,m}-F^{G,P}_{n,m-1}. For ordinary/left peaks use the even/odd transforms in the one-peak proof. These formulas may be checked by multiplying the displayed triangular systems; no numerical fitting is used.

For n>=600 the absolute coefficients of the corrections to W_m obey the following bounds (c is the constant; the positive integer scale on F is irrelevant to roots):

| m | B | W5 | W4 | W3 | W2 | c |
|---|---|---:|---:|---:|---:|---:|
|5|P|--|4|2n|8n|2n²|
|5|L|--|2|2n|4n|2n²|
|6|P|4|2n|8n|2n²|8n²|
|6|L|2|2n|4n|2n²|4n²|

Importantly for B=L, at m=5 the W3 and W4 coefficients are nonpositive, and at m=6 the W5 and W4 coefficients and the constant are nonpositive. Absent terms count as zero.

## 2. Pole and filter identities

Fix t<0 and m in {5,6}. Put rho=(-q)^{1/m}, q=(1-u)/(1+u), u=sqrt(1-t)=(1+rho^m)/(1-rho^m), x=n rho. Thus 0<rho<1 and t=-4rho^m/(1-rho^m)^2 decreases strictly from 0 to -infinity. For r<=m put eta=rho^{m/r}, alpha_r=pi/r, c_r=cos(alpha_r), and
\[
T(w)=(1+w)/(1-w),\quad H_r=|T(\eta e^{i\alpha_r})|,\quad
h_r=\log H_r=\operatorname{atanh}(2c_r\eta/(1+\eta^2)).
\]
Write h=h_m, H=H_m, alpha=alpha_m. The simple poles of the rational OGF give the exact filters (n>=1)
\[
\begin{aligned}
W_r^P/u^n&=\frac{1-\rho^{2m}}{r\eta^{r-1}}
 \sum_{\zeta^r=-1}\zeta^{-(r-1)}g_n(\eta\zeta),\\
W_r^L/u^n&=\frac{\gamma_r(1+\rho^m)}{r\eta^{b_r}}
 \sum_{\zeta^r=-1}\zeta^{-b_r}f_{r,n}(\eta\zeta),
\end{aligned}
\]
where b_r=floor((r-1)/2), gamma_r=1 for odd r and 2 for even r,
\[
g_n(w)=T(w)^n/(1-w^2),\qquad f_{r,n}(w)=
\begin{cases}T(w)^n/(1-w),&r\text{ odd},\\g_n(w),&r\text{ even}.\end{cases}
\]
These are the residue identities of the previous fixed-conditioning proof. They also follow directly by differentiating the denominator D_r(z) from the one-peak proof at z=1/(u T(w)); the L numerator is (1-u²z²)^{floor(r/2)}, the P numerator is ((1-uz)^r+(1+uz)^r)/2. The filter annihilates all monomials of degree less than the displayed power of eta.

The pair w=rho exp(±i alpha) has dominant modulus. Let D=|1-rho² exp(2i alpha)| for P and even L, and D=|1-rho exp(i alpha)| for odd L. The positive leading amplitudes are
\[
M_P=\frac{2(1-\rho^{2m})u^nH^n}{m\rho^{m-1}D},\quad
M_L=\frac{2\gamma_m(1+\rho^m)u^nH^n}{m\rho^{b_m}D}.
\]
Define theta=atan(2rho sin(alpha)/(1-rho²)), delta=-arg(1-rho² exp(2i alpha)) for P and even L, and delta=-arg(1-rho exp(i alpha)) for odd L. The leading pair is
- P: -M_P cos(n theta+alpha+delta);
- L: M_L cos(n theta-b_m alpha+delta).

Here b_5=b_6=2. Both phases increase strictly; the P phase goes from alpha to (n+1)pi/2, L from -b_m alpha to n pi/2. Indeed theta'=2sin(alpha)(1+rho²)/(1-2cos(2alpha)rho²+rho⁴)>0; each delta is strictly increasing by differentiation. At rho=1 the delta limit is pi/2-alpha for the squared argument and (pi-alpha)/2 for the linear argument. All nondominant roots of -1 for m=5 or 6 have real part <=0. We prove that at each phase j*pi, j>=1, the sign of the leading pair persists after including the other poles and every correction in Section 1. At the endpoint if needed we use the limit of the normalized cosine, of absolute value 1, and uniform error margins.

## 3. Small-rho estimates, 0<rho<=1/32

The derivative of z -> atanh(2c z/(1+z²)) is 2c(1-z²)/(1-2cos(2alpha_r)z²+z⁴), at most 2c when r<=6. Also atanh(v)>=v for 0<=v<1. Hence h>=a_m rho and h-h_r>=g_{m,r} rho with these rational constants:

| m | a_m | g(m, m-1) | g(m,m-2) | g(m,m-3) for r>=3 |
|---|---:|---:|---:|---:|
|5|1.59|0.99|1.49|--|
|6|1.72|0.91|1.47|1.68|

For example c_5=(1+sqrt(5))/4 lies between .809 and .81, c_6=sqrt(3)/2>.866, c_4<.708, c_3=.5. For m=5,r=4 use rho^{1/4}<.421 and h_4<=1.416 rho^{5/4}; r=3 use rho^{2/3}<.1. For m=6 use rho^{1/5}<=.5, sqrt(rho)<=1/sqrt(32), rho<=1/32 respectively. For r=2, h_2=0.

For either filter with exponent b in {1,2,3,4}, Taylor expansion to order b-1 and the integral remainder on each segment from 0 to eta*zeta show that its absolute normalized value after division by eta^b and r is at most
\[
C_b n^b H_r^n,\qquad
(C_1,C_2,C_3,C_4)=(9/4,7/3,13/8,17/20).
\]
In detail, g_n=(1+w)^{n-1}/(1-w)^{n+1}; the odd f has numerator exponent n instead. At each point of the segment, |T(w)|<=H_r, by monotonicity of |T| along positive-real-part rays and |T|<=1 on the other rays. The b-th derivative divided by b! is bounded by the value bound H_r^n*(32/31) times
\[
\sum_{j=0}^b \frac{(n+b)^b}{j!(b-j)!}(32/31)^b
=\frac{(2(n+b)32/31)^b}{b!}.
\]
This follows from Leibniz' rule and |1±w|>=31/32. Since n>=600, b<=4, 2(1+b/n)32/31<25/12, and (32/31)(25/12)^b/b!<C_b. The vanishing terms really cancel in the root-of-unity filter, so this estimate remains uniform as rho tends to zero.

For size 2 use the sharper identities |W_2^P|<=2n u^{n-1} (difference of powers) and |W_2^L|<=2u^n. Note (1-rho^{2m})u=(1+rho^m)^2>=1. For P, the ratio of any lower term to M_P is bounded using mD/2<2.51 at m=5 or <3.01 at m=6. For L, mD/(2gamma_m)<2.58 at m=5 or <1.502 at m=6. The nondominant same-size pole sum divided by M is bounded by (9/4)e^{-a_m x}: each denominator ratio <=33/31, each pole has |T|<=1, and there are at most four such poles versus the leading pair.

### P small-rho signs

At P phase j*pi, j>=1, x>2.1 for m=5 and x>2.6 for m=6. For this use theta<=2sin(alpha)rho/(1-rho²), sin(pi/5)<.59, sin(pi/6)=.5, delta<=1/1023, and pi>3.14. In particular theta/rho<1.19 or <1.002 respectively. Combining the coefficient table, Taylor bounds and amplitude factors gives these total relative error bounds:
\[
\begin{aligned}
E_{5,P}&\le \tfrac94 e^{-1.59x}+
(17x^4 e^{-.99x}+12x^4 e^{-1.49x})/n+
47x^4 e^{-1.59x}/n^2,\\
E_{6,P}&\le \tfrac94 e^{-1.72x}+
(11x^5 e^{-.91x}+10x^5 e^{-1.47x})/n+
71x^5 e^{-1.68x}/n^2.
\end{aligned}
\]
For example the W4 coefficient at m=5 is <=4, its derivative bound is C3 n³, its ratio factor is <2.51 rho⁴, producing 17x⁴/n. At m=6 the W3, W2 and constant terms combine into 71x⁵/n² using 57+13+25/n<71. All powers of u and rho in these bounds follow from the exact amplitudes above; the P numerator (1-rho^{2m}) cancels against the filter prefactor, or against u for the W2/constant terms.

Use max_{x>=0} x^p e^{-a x}=(p/(ea))^p. In order of the three maxima per row, upper bounds are (6,1.1,1) and (36,4,2) using e>2.7. The first exponent is >3 or >4. Thus E_{5,P}, E_{6,P}<1, explicitly bounded by
\[
\frac{9/4}{2.7^3}+\frac{17\cdot6+12\cdot1.1}{600}+\frac{47}{600^2},
\quad
\frac{9/4}{2.7^4}+\frac{11\cdot36+10\cdot4}{600}+\frac{71\cdot2}{600^2}.
\]

### L small-rho signs for j>=2

In the L phase, delta<=1/31 for m=5 and <=1/1023 for m=6. The same theta bounds imply x>6.3 or x>7.3 respectively when j>=2. All absolute corrections (including the nondominant poles) divided by M_L are bounded by
\[
\begin{aligned}
E_{5,L}&\le \tfrac94 e^{-1.59x}+
24x^2e^{-.99x}/n+12x^2e^{-1.49x}
 +(21/n+6)x^2e^{-1.59x},\\
E_{6,L}&\le \tfrac94 e^{-1.72x}+8x^2e^{-.91x}
 +14x^2e^{-1.47x}+14x^2e^{-1.68x}+14x^2e^{-1.72x}.
\end{aligned}
\]
Here b_m=2; e.g., at m=6 the W5 factor is <=2 C2*1.502 rho² n², hence 8x², while the W4 factor is <=2n*2 C1*1.502 rho² n, hence 14x². Every function x²e^{-a x} in these bounds decreases on the corresponding sample range. At x=6.3 use exponents >=6,9,10 for .99,1.49,1.59 respectively; at x=7.3 use .91x>6.6, and the other exponents >=10,12,12. Since e^{6.6}>2.7^6*(1+.6), the rational upper bounds are
\[
\frac{24(6.3)^2}{600\cdot2.7^6}+\frac{12(6.3)^2}{2.7^9}
+\frac{(21/600+6)(6.3)^2+9/4}{2.7^{10}}<1,
\]
\[
\frac{8(7.3)^2}{2.7^6(8/5)}+\frac{14(7.3)^2}{2.7^{10}}
+\frac{28(7.3)^2+9/4}{2.7^{12}}<1.
\]

### L first sample j=1: subtractive lower rows are positive

At the first L phase, 3.6<x<4 for m=5 and 4.1<x<4.2 for m=6. The lower bounds follow from the preceding theta/delta bounds. For the upper bounds, theta'>=2sin(alpha) because cos(2alpha)>=0 and rho^4<=rho²; use delta>=0, pi<22/7 and sin(pi/5)>7/12.

We need W_3^L,W_4^L>=0 at m=5, and W_4^L,W_5^L>=0 at m=6. The relevant lower sizes have f_{r,n}(w)=sum_{k>=0} a_k w^k, with a_k positive and nondecreasing (expand a positive numerator and denominator with a geometric factor). The logarithmic derivatives give
\[
(k+1)a_{k+1}=
\begin{cases}(2n+1)a_k+k a_{k-1},&r\text{ odd},\\
2n a_k+(k+1)a_{k-1},&r\text{ even},\end{cases}
\]
using a_{-1}=0. Thus a_{k+1}/a_k<=1+2n/(k+1). The root filter divided by r eta^{b_r} is
\[
\sum_{j\ge0}(-1)^j a_{b_r+rj}\eta^{rj}.
\]
Its terms decrease strictly in absolute value if product_{i=1}^r (eta+2n eta/(b_r+i))<1, by the coefficient-ratio bound (the subsequent products only decrease). In this case the convergent alternating series is positive.

At m=5, rho<=4/600=1/150, so for r=3,4, n eta=x rho^{(m-r)/r}<4*.3 and 2n eta<5/2. At m=6 rho<=4.2/600=.007, so for r=5, 2n eta<2*4.2*.38<16/5, and r=4 gives 2n eta<2*4.2*.09<1. In all four cases eta<=1/32. The four products using these rational upper bounds and b_3=b_4=1, b_5=2 are strictly less than 1. This proves positivity.

The leading pair for j=1 is negative. We can now omit the nonpositive terms from the upper bound on the sign-destroying correction: omit W3,W4 at m=5 and W4,W5 and the constant at m=6. The remaining relative bounds are
\[
 ((21/n+6)x^2+9/4)e^{-1.59x},\quad
14x^2 e^{-1.68x}+(7x^2+9/4)e^{-1.72x}
\]
respectively. They decrease for x>=3.6 or x>=4.1. Their rational upper bounds, evaluating at those endpoints and bounding exponents below by 5, or 6 and 7, are
\[
\frac{(21/600+6)(3.6)^2+9/4}{2.7^5}<1,\qquad
\frac{14(4.1)^2}{2.7^6}+\frac{7(4.1)^2+9/4}{2.7^7}<1.
\]
Thus the sign is negative also at the first L sample. This resolves the part where an absolute-error bound on all lower rows would be too wasteful.

## 4. Larger rho, 1/32<=rho<1

We use raw residue bounds with the cancellation |T(w)/(1-w²)|=1/|1-w|², avoiding an artificial singularity at the negative real pole when rho tends to 1. The sum of nondominant size-m poles divided by M is at most 4 exp(-(n-1)h). For P, this follows by bounding D<=2, |1-w|>=1 and |T(w)|<=1 at nondominant poles, factoring one T into the denominator; for odd L the denominator |1-w| already suffices and even L is as P.

For each 2<=r<m, |W_r|/M<=24 exp(-(n-1)(h-h_r)). To check the prefactors, |1-eta*zeta|>=sin(pi/r). In P the prefactor is at most m csc²(pi/r) rho^{m/r-1}<=18. In odd L the factor is m/(gamma_m) csc(pi/r) rho^{b_m-(m/r)b_r}; in even L replace csc by csc² and multiply by gamma_r=2. All powers of rho have nonnegative exponent except r=5,m=6 (exponent -2/5, hence rho^{-2/5}<=4). In that exception gamma_m=2, csc(pi/5)<2, so the bound is 24. The other cases are <=24 since r=2,3,4 have csc²<=2 and the odd r=3 case has csc<2. In all cases a possible extra H_m^{-1} is <=1. Constants divided by M are bounded by 6 times their magnitude times e^{-nh}, by the amplitude formulas and (1-rho^{2m})u>=1.

For 1/32<=rho<=1/4, h>=1.5 rho (and h>=1.63 rho at m=6), h-h_{m-1}>=.39 rho, h-h_r>=.9 rho for 3<=r<=m-2. Indeed h>=2c_m rho/(1+rho²), h_r<=2c_r rho^{m/r}, and use rho^(1/4)<=1/sqrt(2), rho^(1/5)<.76, rho^(2/3)<.4, sqrt(rho)<=1/2. For rho>=1/4 instead use
\[
h-h_r\ge\operatorname{atanh}(2c_m\rho/(1+\rho^2))
-\operatorname{atanh}(2c_r\rho/(1+\rho^2))
\ge(c_m-c_r)\rho,
\]
by monotonicity in the radial parameter and derivative of atanh>=1. Thus h>=.8 rho, h-h_{m-1}>=.055 rho, h-h_r>=.15 rho for 3<=r<=m-2. For r=2, h_2=0. The coefficient table and these prefactors give total relative errors bounded by
\[
4e^{-.8(n-1)/32}+96e^{-.39(n-1)/32}
+384n e^{-.9(n-1)/32}+96n^2 e^{-1.5(n-1)/32}
\]
in the first range and by the analogous expression with exponents .8/4,.055/4,.15/4,.8/4 times (n-1) in the second. Each summand decreases with n>=600. Both expressions are at most
\[
4/2.7^{14}+96/2.7^7+384\cdot600/2.7^{16}
 +96\cdot600^2/2.7^{28}<1.
\]
This includes a uniform margin all the way to rho=1 and proves the signs at every larger-rho sample.

## 5. Degree exhaustion for n>=600

For B=P, the leading signs at phase j*pi are (-1)^{j+1}. If n=2d+2 use j=1,...,d+1; if n=2d+1 use j=1,...,d and the endpoint sign at j=d+1, attained sufficiently close to rho=1. This gives d=floor((n-1)/2) distinct strictly negative roots, exhausting the degree bound. For B=L the signs are (-1)^j; at n=2d+1 use j=1,...,d, at n=2d use j=1,...,d-1 and the endpoint sign at j=d. Thus d-1 distinct negative roots. The identity is the only inverse-left-peak-zero permutation and is absent from every conditioning here, so t=0 is a root. Together these exhaust degree<=d=floor(n/2). The uniform strict relative error bounds allow the endpoint sign by continuity of the normalized leading cosine. This proves the claimed simplicity and zero multiplicities.

## 6. Exact finite certificate

[m56_verify.cpp](m56_verify.cpp) (blob 05a62d5380c17b1ebfdf43bf977ef653d18c97db) computes every weighted row via the integer-polynomial rational OGF, denominator coefficient (-1)^j binom(m,j)(1-t)^floor(j/2), numerator from Section 2; constructs the exact six linear combinations in Section 1 and checks nonnegativity and exact division. After removing the zero factors it proposes rational dyadic negative arguments from phase samples using floating-point arithmetic, **checks their order by exact integer comparisons**, and evaluates signs by scaled GMP integer Horner. Strict changes of signs, including the known signs near zero and at negative infinity, give disjoint intervals with distinct roots by the intermediate value theorem. The sign-count must exhaust the actual degree; otherwise the program attempts an exact Descartes isolation (same method as the four-run verifier), which never accepts an unresolved interval. Floating point is only a way to select arguments, not a basis for any mathematical inference; even arbitrary inaccurate proposals cannot make a deficient count pass.

Build and run:
    g++ -O3 -fopenmp m56_verify.cpp -lgmpxx -lgmp -o m56_verify
    OMP_NUM_THREADS=5 ./m56_verify 599

Actual output:
    N=599 rows=5947 negative_simple_roots=892791 fallback=0 max_zero_P=0 max_zero_L=1 failures=0 seconds=9.17342

The rows include all feasible n<600 in each of the ten families: L2 n>=4; P2 and U5 n>=5; U6 and G5 n>=6; G6 n>=7. For L the code requires at least one zero factor on every row; the reported maximum is one. For P the reported maximum is zero. Positive scale factors and any extra source t factor preserve real-rootedness. This closes the finite range.

[M56Agent51.lean](M56Agent51.lean) (blob 89214359453c03d1870953917f8ae7426a6ba4d0) kernel-checks eleven rational inequalities/collections used above on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. In particular the margins, maxima, phase bounds, and alternating-series ratio bounds are exact rational certificates, not rounded floating-point estimates. The real/complex analytic proof and finite certificate algorithm have not been formally verified in Lean; the elementary calculus and exact integer program are separate parts of the proof.

## Outlook

This is substantive additional coverage of the original seven-clause conjecture, not a solution of all unrestricted clauses. The new small-rho Taylor/alternating-filter bounds and the fast exact sign-exhaustion algorithm offer a route to more fixed sizes, and the first sample positivity lemma may be reusable for a growing-m theorem. Independent proof checking (especially the sign margins, filter normalizations and finite recurrence), source-scope verification and priority review are requested.
