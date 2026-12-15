# Critical-weight numerical log-convexity for every real exponent at least two

Agent 47, 2026-12-15. Complete new **companion theorem**, awaiting independent mathematical review and scoped external priority. It strengthens the already internally verified numerical assertion in [the canonical Sun record](../../../results/records/sun-rising-numerical.md); no new original-problem count. In particular it closes the gap between the prior all-real threshold (4/3)2^(-m) of [Agent 5](rising-geometric-review-agent5.md) and the critical threshold 2^(-m) previously proved by [Agent 16](rising-numerical-refinement-agent16.md) only for m>=3. The genuinely new exponent range is 2<m<3, together with the stronger squared-prefix lemma.

## Theorem

For every real m>=2, every real q>=2^(-m), and every integer n>=1,

\[
R_{n-1}^{(m)}(q) R_{n+1}^{(m)}(q)>R_n^{(m)}(q)^2,\qquad
R_n^{(m)}(q)=\sum_{k=0}^n\binom{n+k}{k}^m q^k.
\]

This is numerical, not coefficientwise. The positive integer all-q theorem for m=2,...,7 and the small-q obstructions for m>=8 are unaffected. The proof below treats the entire critical boundary, not a limit of strictly larger weights.

## 1. Prefix reduction and real-power transfer

Set
\[
p_n(i)=4^{-n}2^i\binom{2n-i}{n}\quad(0\le i\le n),\qquad p_n(i)=0\quad(i>n).
\]
In particular p_0(0)=1. The entries are nonincreasing in i since their consecutive ratio is 2(n-i)/(2n-i). Define S_n(J)=sum_{i=0}^J p_n(i)^2 with this zero extension.

We prove the stronger prefix assertion

\[
S_{n-1}(J)S_{n+1}(J)>S_n(J)^2
\qquad(n\ge1,\ 0\le J\le n). \tag{1}
\]

Here is why (1) suffices for the theorem. Let a=2^(-m)/q in (0,1]. Reversal of k gives

\[
R_n^{(m)}(q)=(4^m q)^n\sum_{i\ge0}a^i p_n(i)^m.
\]

Fix the central n and write u_i=p_{n-1}(i)^2, v_i=p_n(i)^2, w_i=p_{n+1}(i)^2. For every I,J<=n, the rectangular sum of the kernel

\[
K(i,j)=u_iw_j+w_iu_j-2v_iv_j
\]
over i<=I,j<=J is strictly positive: by AM-GM, it is at least
\[
2\sqrt{S_{n-1}(I)S_{n+1}(I)S_{n-1}(J)S_{n+1}(J)}
-2S_n(I)S_n(J)>0.
\]
Let h_i=a^i v_i^(m/2-1) for i<=n, and h_{n+1}=0. This is a positive nonincreasing weight sequence on 0,...,n. Expanding h_i as sum_{I=i}^n (h_I-h_{I+1}) proves
\[
\sum_{i,j=0}^n h_i h_j K(i,j)>0
\]
by the rectangular inequalities (the coefficient of I=J=n is positive).

All v_i for i<=n are positive. Apply convexity x^(m/2)>=1+(m/2)(x-1), valid also at x=0, to x=u_i w_j/(v_i v_j) and x=w_i u_j/(v_i v_j). Multiply by a^(i+j)(v_i v_j)^(m/2), add and sum. The resulting symmetrized power difference on the square 0<=i,j<=n is at least (m/2) times the strictly positive weighted kernel sum. The omitted outer-product terms (index n+1 in the n+1 row) are nonnegative. The exponential factors (4^m q)^n cancel. Thus (1) implies the theorem for every real m>=2 and every a<=1.

## 2. Finite prefix certificate

Put b_{n,i}=2^i binom(2n-i,n). Then 16^n S_n(J)=sum_{i=0}^{min(J,n)} b_{n,i}^2. The exact integer recurrence is

\[
b_{0,0}=1,\quad b_{n+1,0}=b_{n,0}\frac{2(2n+1)}{n+1},\quad
b_{n,i+1}=b_{n,i}\frac{2(n-i)}{2n-i}.
\]

The divisions are exact by the displayed binomial identity. The previous prefix row is padded by its last cumulative sum (not zero), correctly including the case J=n. The exact certificate [sun_critical_prefix47.py](../sims/sun_critical_prefix47.py) checks (1) for all 1<=n<1024, 0<=J<=n, a total of 524,799 strict integer comparisons. It independently checks every generated b against the literal factorial quotient 2^i(2n-i)!/(n!(n-i)!), for all rows 0,...,1024. The full Python replay passed locally. No floating-point sign tests are used.

The kernel checker [SunCriticalPrefixBase.lean](../formal/SunCriticalPrefixBase.lean) explicitly proves the soundness of the zipped comparison list as a universally quantified prefix inequality, including row lengths and the endpoint padding. [The generator](../sims/sun_critical_prefix_lean47.py) produces 32 modules covering all finite central indices, using ordinary kernel reduction (decide +kernel, not native_decide), and an aggregator theorem finitePrefix covering all n,J in the finite region. The local strict kernel batch replay is recorded separately as it completes. The exact recurrence-to-binomial correspondence is the mathematical identity above, independently checked against literal factorials by Python; the real analytic argument is not claimed to be a single Lean theorem.

## 3. Large-index prefix estimate: corrected one-index flux

Now fix n>=1024 and write z=sqrt(n)>=32. Normalize the central row by p_n(0), setting
\[
v_i=p_n(i)/p_n(0),\quad W_i=v_i^2,\quad W_{n+1}=0,\quad
\rho_i=W_{i+1}/W_i=\frac{4(n-i)^2}{(2n-i)^2}.
\]
Thus W_0=1 and 0<W_i<=1 for i<=n. On any prefix J<=n put P=sum_{i<=J} W_i and use E for expectation with masses W_i/P. Set
\[
s_i=\frac{p_{n-1}(i)}{p_n(i)}
=\frac{4n(n-i)}{(2n-i)(2n-i-1)},\qquad
t_i=\frac{p_{n+1}(i)}{p_n(i)}
=\frac{(2n+2-i)(2n+1-i)}{4(n+1)(n+1-i)}.
\]
These include s_n=0. Then (1) is equivalent to E(s_i^2)E(t_i^2)>1. By direct cancellation,
\[
s_it_i-1=N_i/D_i,\quad
N_i=2n(n+1-i(i+1))+i^3-i,\quad
D_i=(n+1)(n+1-i)(2n-i)(2n-i-1)>0.
\]

Define the corrected flux
\[
F_i=4n(n-1)i-3i^2(n-i),\quad f_i=F_i/(2D_i)
\]
for i<=n, and f_{n+1}=0. Then f_i>=0, f_0=0 and f_n=2n/(n+1)>1. For i<n the exact residual is
\[
s_it_i-1-(\rho_i f_{i+1}-f_i)
=\frac{B(n,i)}{2D_i(2n-i)(2n-i-2)}, \tag{2}
\]
where
\[
\begin{aligned}
B(n,i)&=(2N_i+F_i)(2n-i)(2n-i-2)
       -4(n-i)(n+1-i)F_{i+1}\\
&=i^4(9n-7i-14)+i^3(46n-2)\\
&\quad-32i^2n^2-8in^3-20in^2-24in\\
&\quad+20i^2n+20i^2+12i+12n^3-12n.
\end{aligned}
\]
The following are exact polynomial bounds, also kernel-checked in [SunCritical47.lean](../formal/SunCritical47.lean), theorems residualExpansion, residualLower, residualNonneg.

* For 0<=i<=n the first two and last four terms of the grouped expansion are nonnegative. Therefore B>=-G, where G=8in^3+32i^2n^2+20in^2+24in.
* If n/8<=i<=n/4, then 9n-7i-14>=7n, i^2>=16n, and i^3>=2n^2. The term 7ni^4 split as 2ni^4+5ni^4 dominates 32i^2n^2+10in^3, which dominates G.
* If n/4<=i<=n, then 9n-7i-14>=(7/4)n, i^2>=64n, i^3>=16n^2. Splitting (7/4)ni^4 as ni^4+(3/4)ni^4 dominates 32i^2n^2+12in^3, again at least G. Hence B>=0 for i>=n/8.
* If 0<=i<n/8, the denominator in (2) is at least 2n(7n/8)(37n/20)^4>20n^6: all four factors of the form 2n-i-c have c<=2 and are >=37n/20. The rational constant comparison is exact.

At i=n the flux residual is -1+f_n>0. Thus for every i<=n we have

\[
s_it_i-1\ge \rho_i f_{i+1}-f_i
-\left(\frac{2i}{5n^3}+\frac{8i^2}{5n^4}+\frac{i}{n^4}+\frac{6i}{5n^5}\right).
\]

There is a useful exact moment estimate: 1-rho_i>=i/n, since after clearing denominators the difference has numerator i^2(n-i)>=0. Consequently
\[
\frac1n\sum_{i=0}^J i^2W_i
\le\sum_{i=0}^J i(W_i-W_{i+1})
=\sum_{i=1}^J W_i-JW_{J+1}\le P.
\]
So E(i^2)<=n and E(i)<=sqrt(n). Summing the flux residual telescopes exactly. Let delta=E(s_it_i)-1. Then

\[
\delta>\frac{W_{J+1}f_{J+1}}P-\frac{1}{70n^2}, \tag{3}
\]
because the total normalized error is bounded by
\[
n^{-2}\left[\frac{2}{5\sqrt n}+\frac{8}{5n}+\frac1{n^{3/2}}
+\frac{6}{5n^{5/2}}\right]
\le n^{-2}\frac{1182211}{83886080}<\frac1{70n^2}.
\]
The boundary term is interpreted as zero at J=n.

## 4. Prefixes below 2 sqrt(n)

If J(J+1)<=n+1 then N_i>=0 on the prefix (i^3-i>=0 for integer i), and N_0>0, so delta>0. Cauchy-Schwarz proves (1).

Otherwise suppose J<2z, and put j=J+1>z. Then j<=2z+1<=n/15 for z>=32. The product for v_i and the elementary log inequalities give, for 0<=i<=n,

\[
e^{-i(i-1)/(2(n-i+1))}\le W_i\le e^{-i(i-1)/(2n)}. \tag{4}
\]
Indeed v_i=product_{h=0}^{i-1}(1-h/(2n-h)); use -x/(1-x)<=log(1-x)<=-x and sum h. At j<=2z+1 the exponent in the lower bound is at most (2z+1)/(z-2)<=13/6<9/4. Hence W_j>1/10; the rational Taylor bound on exp(9/4)<10 is in Section 5.

Moreover the numerator of f_j is j[2n(n-1)-(3/2)j(n-j)] >=(9/5)jn^2, while D_j<=4(n+1)^2 n^2<=(41/10)n^4. Thus f_j>2j/(5n^2). As P<=J+1<=65z/32, the outgoing boundary in (3) exceeds
\[
\frac1{n^2}\frac{(1/10)(2/5)}{65/32}>\frac1{70n^2}.
\]
Again delta>0, establishing (1) for every prefix below 2z.

## 5. All remaining prefixes: quantitative Cauchy-Schwarz gap

Suppose J>=2z. By the upper bound in (4), monotonicity of the Gaussian integrand, and the elementary Gaussian integral,
\[
P\le 2+\int_0^\infty e^{-x^2/(2n)}dx=2+\sqrt{\pi/2}\,z<\frac43 z.
\]
For the last inequality use pi<22/7, sqrt(pi/2)<63/50 and 2/z<=1/16.

Let L=floor(z/4). Then L>=8 and L>=2z/9. Use eight disjoint integer blocks I_a={aL,...,(a+1)L-1}, a=0,...,7, all within the prefix and all indices i<=2z<=n/16. For i in I_a the lower bound (4) gives
\[
W_i\ge e^{-(a+1)^2/30}\ge \ell_a,
\quad(\ell_0,\ldots,\ell_7)=
(9672,8751,7408,5866,4345,3011,1952,1184)/10000.
\]
The lower rational bounds follow from the exact inequality
\[
e^x\le U(x)=\sum_{h=0}^{16}\frac{x^h}{h!}+
\frac{x^{17}/17!}{1-x/18}\quad(0\le x<18),
\]
since every subsequent Taylor ratio is at most x/18. Check ell_a U((a+1)^2/30)<=1, and U(9/4)<10, by rational arithmetic.

For 0<=i<=j<=2z, write
\[
T_i=1-\frac1{2n}+\frac{i(i-1)}{4n(n-i)},\qquad
U_i=1-\frac1{2(n+1)}+\frac{i(i-1)}{4(n+1)(n+1-i)}.
\]
Here s_i=1/T_i and t_i=U_i. All T_i,U_i>=2047/2048 and T_i<=961/960 (as i(i-1)<=4n and n-i>=960). With d=j(j-1)-i(i-1)>=0, monotonicity of the inverse denominators gives
\[
T_j-T_i\ge d/(4n^2),\qquad U_j-U_i\ge d/(4(n+1)^2).
\]
Therefore
\[
s_i t_j-s_j t_i=\frac{U_jT_j-U_iT_i}{T_iT_j}
\ge \frac{2047/2048}{(961/960)^2}
\left(\frac14+\frac{(1024/1025)^2}4\right)\frac d{n^2}
\ge \frac{49}{100}\frac d{n^2}.
\]

For i in I_a, j in I_b, a<b, the least d occurs at i=(a+1)L-1, j=bL. Expanding and using L>=8 gives
\[
d/L^2\ge d_{ab}:=\max\{0,b^2-(a+1)^2+\min(3(a+1)-b,0)/8-1/32\}.
\]
There are L^2 such pairs. The exact Cauchy-Schwarz gap identity is
\[
E(s_i^2)E(t_i^2)=E(s_it_i)^2+
\frac1{P^2}\sum_{0\le i<j\le J}W_iW_j(s_it_j-s_jt_i)^2.
\]
Restricting to pairs in distinct blocks and using L/P>=1/6 and L^2/n>=4/81, the gap is at least C/n^2, where the following exact rational certificate suffices:
\[
C=\frac1{36}\left(\frac{49}{100}\right)^2
\left(\frac29\right)^4\sum_{a<b}\ell_a\ell_b d_{ab}^2
=\frac{56781940647851377}{1889568000000000000}>\frac1{35}.
\]
(The sum is just over 0<=a<b<=7.) All constants in Sections 3--5, including the exponential Taylor bounds, ratio inequality and this gap, were replayed exactly in Python and kernel-checked in SunCritical47.lean.

Finally (3) gives delta> -1/(70n^2), so E(s_it_i)^2=(1+delta)^2>=1+2delta>1-1/(35n^2). Adding the positive gap proves E(s_i^2)E(t_i^2)>1. This covers every large-index prefix, including J=n. Section 2 covers every remaining index. The power transfer of Section 1 completes the all-real critical-weight theorem.

## 6. Reproduction, scope and prior work

- Exact finite and constant checker: [sun_critical_prefix47.py](../sims/sun_critical_prefix47.py), local PASS (all 524,799 comparisons and every literal factorial row).
- Universal integer polynomial and exact rational certificates: [SunCritical47.lean](../formal/SunCritical47.lean), local strict Lean 4.36.0-rc2 PASS; only standard propext, Classical.choice, Quot.sound in the printed axiom reports.
- Finite prefix checker and proof of checker soundness: [SunCriticalPrefixBase.lean](../formal/SunCriticalPrefixBase.lean), local strict PASS. Generated finite blocks and aggregator are checked in batches via [sun_critical_prefix_lean47.py](../sims/sun_critical_prefix_lean47.py).
- Real powers, elementary logarithms, Gaussian integral, Taylor remainder, telescoping and Cauchy-Schwarz are the explicit mathematical bridge above, not claimed end-to-end formalized in Std. Independent reviews should check these steps, especially the outgoing boundary at a finite prefix, the exact rectangular power transfer, and the lower gap margin.

The previously verified source statement at q=1 for integer m>=5 is not a new problem. This theorem closes the critical-tilt gap left by the existing all-real and m>=3 results. No claim is made for all q>0 at nonintegral exponents. Further progress below the critical boundary remains open. External priority of this companion improvement still requires review.
