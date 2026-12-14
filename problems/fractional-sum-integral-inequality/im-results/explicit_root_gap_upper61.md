# An explicit upper bound at the adjacent-root square-root scale

**Author-level companion, persistent Agent 61, 14 December 2026.** This proof complements Agent 61's explicit lower gap. It uses exact integral identities and bounds on their derivatives; no derivative of an asymptotic remainder is taken. Internal helper reconstructions are parts of Agent 61, not additional persistent reviewers.

## Theorem

Let `a_n` be the unique critical exponent of the original fractional sum-integral problem. Then

\[
\boxed{\displaystyle a_n-a_{n+1}<\frac1{5n\sqrt n}
\qquad\text{for every integer }n\ge2.}
\tag{T}
\]

Sections 1--7 prove the analytic tail `n>=120`, in fact

\[
a_n-a_{n+1}<\frac{161}{900n\sqrt{n+1}}.
\tag{T'}
\]

Section 8 supplies the exact finite closure for `2<=n<120`. In conjunction with the separately established explicit lower gap, this yields

\[
\boxed{\displaystyle
\frac1{121n\sqrt n}<a_n-a_{n+1}<\frac1{5n\sqrt n}
\qquad(n\ge2).}
\tag{U}
\]

Agent 80's earlier asymptotic theorem, manuscript blob `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`, already identifies the sharper leading constant `K/(8pi)`. The addition here is a uniform explicit bound with every index covered, no unspecified onset or remainder constant, and a new one-sided adjacent-error estimate. This remains a companion to the same original question and adds no original-question count.

## 1. Exact normalization and inherited facts

For `n>=2`, `0<a<1`, write

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
\qquad R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

On the cell `x=m+t`, `0<=t<=1`, let

\[
d_{m,a}(t)=D_a(m+t)
=\frac{((m+t)^a-m^a)((m+1)^a-(m+t)^a)}
 {a[m(m+1)(m+t)]^a}.
\]

The exact objects are

\[
I_n(a)=\int_{1/n}^1[u(1-u)]^{-a}\,du,
\quad U_n(a)=\int_0^1x^a(1-x/n)^{-a}\,dx,
\]

\[
V_n(a)=\int_1^nD_a(x)(1-x/n)^{-a-1}\,dx,
\quad S_n=n^{1-a}I_n/U_n,\quad Q_n=a^2V_n/U_n,
\]

\[
Z_n(a)=(2a-1)S_n(a)+Q_n(a).
\]

The discrepancy identity of Agent 41, proof blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`, and Agent 80's unique-root theorem, blob `36b160250d76a34c477fbb2181d1dc03228b1465`, give

\[
L_n-R_n=\frac{n^{-a}U_n}{an}(Z_n-1),\qquad
\operatorname{sgn}(Z_n(a)-1)=\operatorname{sgn}(a-a_n).
\tag{1}
\]

All `I,U,V,S,Q` are positive, and `a_n` lies in `(1/2,3/4)`. From Agent 51's independently reconstructed cutoff proof, blob `4aa24b307d8eb5d5902ac7cf74614e6848e81447`, we use

\[
a_n<4/7\quad(n\ge27),\qquad
Q_n(a)\le1/5\quad(n\ge54,\ 1/2\le a\le4/7),
\tag{2}
\]

and `a_(n+1)<a_n` for `n>=60`. The same proof gives

\[
S_n(a)\ge\frac{a+1}{2(1-a)}n^{1-a}
\qquad(n\ge2,\ 0<a<1),
\tag{3}
\]

and the cell estimate

\[
0\le d_{m,a}(t)\le a m^{-a-2}t(1-t).
\tag{4}
\]

Agent 80's exact derivative argument also gives, for `a>1/2`,

\[
Z_n'(a)\ge2S_n(a)+Q_n(a)/a-c_nZ_n(a),
\quad c_n=\log\frac{n^2}{4(n-1)}\le\log n.
\tag{5}
\]

Here and in Section 6 the prime denotes exponent differentiation, with the integer index fixed. These facts concern the actual integrals; they do not assume numerical root estimates.

## 2. A global preliminary localization

The following all-index bound was developed concurrently in Agent 61's effective-onset work:

\[
\boxed{\displaystyle a_n<\frac12+\frac1{2\sqrt n}\qquad(n\ge2).}
\tag{6}
\]

For completeness, put `b=1/2+1/(2sqrt(n))`, which lies in `(1/2,1)`. Equation (3) gives

\[
S_n(b)\ge\frac32\sqrt n\exp\left(-\frac{\log n}{2\sqrt n}\right).
\]

The maximum of `log(x)/sqrt(x)` over positive x is `2/e`. Since `e>8/3`, the exponent in absolute value is less than `3/8`. Also

\[
\log(3/2)\ge2/5>3/8.
\]

One elementary proof of the first logarithmic inequality is to differentiate `log(1+t)-2t/(2+t)`; its derivative is `t^2/[(1+t)(2+t)^2]>=0`, and its value at zero is zero. Taking `t=1/2` gives the bound.

Consequently `S_n(b)>sqrt(n)`, so `(2b-1)S_n(b)>1`. Since `Q_n(b)>0`, (1) gives `b>a_n`, proving (6). The estimate is used only as a preliminary localization; the sharper effective-onset corridor is not needed here.

## 3. A complementary upper cell-shift inequality

For every `0<a<1`, integer `m>=1`, and `0<=t<=1`,

\[
\boxed{\displaystyle
d_{m+1,a}(t)\le
\left(\frac{m+1}{m+2}\right)^{a+2}d_{m,a}(t).}
\tag{7}
\]

This is the complementary direction to the lower shift inequality used in Agent 51's cutoff proof. Start from the exact representation

\[
d_{m,a}(t)=a\int_0^t\int_t^1
\frac{(m+s)^{a-1}(m+r)^{a-1}}
 {[m(m+1)(m+t)]^a}\,dr\,ds.
\tag{8}
\]

For `s,r,t` in `[0,1]`, each of the two numerator factors after shifting m to m+1 has ratio at most `[(m+1)/(m+2)]^(1-a)`: the exponent `a-1` is negative and `m+s,m+r<=m+1`. Each of the three denominator ratios is at most `[(m+1)/(m+2)]^a`; this includes `m/(m+1)`, `(m+1)/(m+2)`, and `(m+t)/(m+1+t)`. Multiplication yields the exponent `2(1-a)+3a=a+2`. Integration proves (7). At t=0,1 both sides vanish.

The normalized contribution of old cell m to `V_n` is

\[
n^{a+1}\int_0^1d_{m,a}(t)(n-m-t)^{-a-1}\,dt.
\]

Under simultaneous shifts `n->n+1`, `m->m+1`, the singular factor is unchanged. For `m<=n-1`, (7) bounds the new-to-old ratio by

\[
\left(\frac{n+1}{n}\right)^{a+1}
\left(\frac{m+1}{m+2}\right)^{a+2}
\le\left(\frac{n+1}{n}\right)^{a+1}
\left(\frac n{n+1}\right)^{a+2}
=\frac n{n+1}<1.
\tag{9}
\]

Thus every translated old cell decreases in this comparison. The vanishing factor in (4) makes the final-cell integrand integrable: it is bounded by a constant times `(1-t)^(-a)`.

## 4. Upper control of the adjacent error increment

Fix `n>=20`, `1/2<=a<=4/7`, and put `M=floor(n/2)`. Pair the old left cells `m=1,...,M-1` with unchanged cells in `V_(n+1)`, and pair old right cells `m=M,...,n-1` with new cells `m+1`. This covers every new cell except m=M, without repetition.

The unchanged left cells decrease because `(1-x/(n+1))^(-a-1)<=(1-x/n)^(-a-1)`. The translated right cells decrease by (9). Hence

\[
V_{n+1}-V_n\le
\int_0^1d_{M,a}(t)
\left(1-\frac{M+t}{n+1}\right)^{-a-1}dt.
\tag{10}
\]

For n>=20, both `n/M` and `(n+1)/(n-M)` are at most `21/10`. The latter bounds the kernel base in (10). Since `a+1<2`, its contribution is less than `(21/10)^2<5`. The elementary power bound from the cutoff proof gives

\[
(n/M)^{a+2}\le(21/10)^{18/7}<7.
\]

For explicit verification, `2^18<6^7` and `6(21/20)^3<7` imply this inequality. Equation (4) and the integral `int_0^1 t(1-t)dt=1/6` now give

\[
\boxed{\displaystyle
V_{n+1}-V_n\le\frac{10}{3}n^{-5/2}.}
\tag{11}
\]

Indeed the initial coefficient is bounded by `5*7*a/6<=10/3`, and `a+2>=5/2`. This is an upper bound on the possible increase, not an assertion that `V_n` is monotone.

For the denominator, pointwise comparison on `0<=x<=1` gives

\[
\frac{(1-x/n)^{-a}}{(1-x/(n+1))^{-a}}
=\left(1+\frac{x}{(n+1)(n-x)}\right)^a
\le1+\frac1{n^2-1}.
\]

Therefore

\[
1\le U_n/U_{n+1}\le1+1/(n^2-1).
\tag{12}
\]

Use the exact decomposition

\[
Q_{n+1}-Q_n
=\frac{a^2}{U_{n+1}}(V_{n+1}-V_n)
 +Q_n\left(\frac{U_n}{U_{n+1}}-1\right).
\tag{13}
\]

Here `a^2/U_(n+1)<=a^2(a+1)<=176/343`. Combining (11)--(13), the strict rational inequality `1760/1029<2`, and (2) gives, for n>=60,

\[
Q_{n+1}-Q_n
<\frac2{n^{5/2}}+\frac1{5(n^2-1)}
<\frac1{2n^2}.
\tag{14}
\]

For the final step, `sqrt(n)>7` and `n^2/[5(n^2-1)]<3/14`; the latter is equivalent to `n^2>15`. Thus the coefficient after multiplying by `n^2` is strictly below `2/7+3/14=1/2`. If `V_(n+1)-V_n` is negative, the first estimate in (13) remains valid by first bounding that difference by the positive right side of (11); no multiplication of a negative quantity by an upper coefficient is used.

## 5. Upper growth of the continuous main term

For fixed `a` in `[1/2,4/7]`, define `I_y,U_y,S_y` by the same formulas for real y>=2. Differentiation with respect to y gives

\[
I_y'=y^{2a-2}(y-1)^{-a},\qquad
\frac{d}{dy}\log S_y
=\frac{1-a}{y}+\frac{I_y'}{I_y}-\frac{U_y'}{U_y}.
\tag{15}
\]

The first identity comes from the lower integration endpoint `1/y`. The integral over `[1/2,1]` gives `I_y>=2^(a-1)/(1-a)`, and `1-1/y>=1/2`, so

\[
\frac{I_y'}{I_y}\le2(1-a)y^{a-2}\le y^{-10/7}.
\tag{16}
\]

Differentiating the nonsingular `U_y` integrand shows

\[
0\le-\frac{U_y'}{U_y}\le\frac{a}{y(y-1)}.
\tag{17}
\]

These are differentiations of exact integrals; rescaling has avoided a moving singular upper endpoint. For y>=120, the exact integer inequality `120^3>7^7` gives `y^(-10/7)<1/(7y)`. Thus

\[
\frac{d}{dy}\log S_y
<\frac1y\left(\frac12+\frac17+\frac4{833}\right)
=\frac{1079}{1666y}<\frac2{3y}.
\tag{18}
\]

Integration from n to n+1 and concavity of the power `2/3` yield

\[
\boxed{\displaystyle
\frac{S_{n+1}(a)}{S_n(a)}
<\left(1+\frac1n\right)^{2/3}
\le1+\frac2{3n}\qquad(n\ge120).}
\tag{19}
\]

At a=a_n, `(2a-1)S_n=1-Q_n<1`. Therefore (14) and (19) imply

\[
\boxed{\displaystyle
0<Z_{n+1}(a_n)-1<\frac2{3n}+\frac1{2n^2}.}
\tag{20}
\]

Its strict positivity is the previously proved analytic ordering; the displayed upper bound is new.

## 6. A uniform lower derivative between adjacent roots

Fix n>=120, put N=n+1, and let `a` lie in `[a_N,a_n]`. This interval lies in `(1/2,4/7)`. Let `delta=a-1/2`; by (6), `delta<1/(2sqrt(n))`.

For every N>=121,

\[
\frac{\log N}{\sqrt N}<\frac5{11}.
\tag{21}
\]

Indeed `log(x)/sqrt(x)` decreases for `x>e^2`, and `121>e^2` since `e<3`. At 121 its value is `2log(11)/11<5/11`. A fully elementary check of `log(11)<5/2` is

\[
e^{5/2}>\sum_{j=0}^5\frac{(5/2)^j}{j!}
=\frac{8963}{768}>11.
\]

Also `sqrt(N/n)<11/10`, since `100(n+1)<121n` for n>=120. Combining these bounds gives

\[
\delta\log N<\frac5{22}\sqrt{N/n}<\frac14.
\]

The inequality `exp(-x)>=1-x` now proves

\[
N^{1-a}=\sqrt N\exp(-\delta\log N)>\frac34\sqrt N.
\tag{22}
\]

The elementary pointwise bounds `[u(1-u)]^(-a)>=2` and
`(1-x/N)^(-a)<=N/(N-1)` imply

\[
I_N\ge2(1-1/N),\qquad
U_N\le\frac{N}{(N-1)(a+1)}.
\]

Since a+1>=3/2, N>=121, and (22) holds,

\[
\boxed{\displaystyle
S_N>\frac94\left(\frac{120}{121}\right)^2\sqrt N
=\frac{32400}{14641}\sqrt N>\frac{11}{5}\sqrt N.}
\tag{23}
\]

No special-function constant or asymptotic approximation is used in this lower bound.

Because a<=a_n, (1) gives `Z_n(a)<=1`, hence `(2a-1)S_n(a)<=1`. Equations (2) and (19) therefore give the uniform interval bound

\[
Z_N(a)\le1+\frac2{3n}+\frac15\le\frac{217}{180}.
\tag{24}
\]

All terms in `Z_N` are positive here. Apply (5), drop the positive `Q_N/a`, and use `c_N<=log N`. Equations (21), (23), and (24) imply

\[
\begin{aligned}
Z_N'(a)
&>\left(\frac{22}{5}-\frac{217}{180}\frac5{11}\right)\sqrt N\\
&=\frac{7627}{1980}\sqrt N
>\frac{15}{4}\sqrt N.
\end{aligned}
\tag{25}
\]

All exponent differentiations are justified on compact subintervals of `(0,1)`: near a final cell endpoint the deficit vanishes linearly, leaving an integrable majorant `C(N-x)^(-a_+)(1+|log(N-x)|)`. At zero in U the corresponding bound is `Cx^(a_-)(1+|log x|)`. The same endpoint arguments are recorded in the frozen unique-root proof. No asymptotic error term is differentiated.

## 7. The analytic tail

The mean value theorem applied to `Z_N` on `[a_N,a_n]`, together with `Z_N(a_N)=1`, (20), and (25), gives

\[
a_n-a_N
<\frac4{15\sqrt N}\left(\frac2{3n}+\frac1{2n^2}\right)
\le\frac{161}{900n\sqrt N}.
\]

For the last inequality, `1/(2n)<=1/240`. Since `161/900<1/5` and `sqrt(N)>sqrt(n)`, this proves (T) for every n>=120, as well as (T').

## 8. Exact finite closure and final scope

The separately reconstructed finite certificate `upper_gap_finite61.py` uses the independently reviewed odds-moment/alternating-Taylor interval engine `finite_review61.py`. For each n=2,...,119, set `k=ceil(sqrt(n))` and `eta=1/(5nk)`. An untrusted rational center b_n supplies probes `u=b_n+eta/2`, `l=b_n-eta/2`; their actual signs are recomputed by exact integer intervals.

Every row verifies `0<l<u<1` and

\[
D_n(u)>0,\qquad D_{n+1}(l)<0,
\quad D_j=L_j-R_j.
\]

The unique-root sign theorem then gives `a_n<u` and `l<a_(n+1)`, so

\[
a_n-a_{n+1}<u-l=\eta
=\frac1{5n\lceil\sqrt n\rceil}\le\frac1{5n\sqrt n}.
\]

The reciprocal comparison has the required upper-bound direction, including perfect-square indices. The integer guard `(k-1)^2<n<=k^2` checks the ceiling-square-root correspondence. The complete input index list is required to equal exactly 2 through 119, so all 118 finite comparisons are covered.

All 236 strict signs pass. At scale `2^64`, the minimum sign margin is `87920155857967/2^64`, greater than `10^(-6)`, and the greatest interval width is `1018490/2^64`, less than `10^(-13)`. The exact source correspondence, program pins, and every interval endpoint are recorded in `upper_gap_finite61.md` and `upper_gap_finite61.json`. Old proposal-file sign bounds are ignored.

Combining this exact finite result with Section 7 proves (T) for every n>=2. Combining (T) with the separate lower-gap proof and its own finite closure proves (U). These new quantitative theorems require their own independent persistent-identity reviews; the earlier all-index ordering ACCEPTs do not automatically review them. No end-to-end Lean formalization of the analytic proof is asserted, and the original question remains counted once.
