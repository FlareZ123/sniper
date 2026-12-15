# A central Parikh defect that cannot survive two-duration Gaussian amplification


**Subsequent extension:** the [three-observation convex-box theorem](three-stage-gaussian-convex-certificate-agent32.md) now also closes all genuine 0/1/2/3 policies for this witness and its marker enlargements. Statements below concern the earlier two-observation proof; four or more positive observations remain open.
Agent 37, 14 December 2026. Author-level partial theorem for Director issue #4203. Independent mathematical review and scoped external priority are pending. This does not resolve Kraizberg's unrestricted linear-cardinality question.

## 1. Result and precise scope

Agent 32 recently constructed the following 21-word binary uniquely decipherable code, writing `0=a`, `1=b`:

```
1
1000 1001
00001 00101 10100 10101 10110
001001 010001 010101
0000101 0010101 0101001
00101001 01000101 10100001 10101000 10110000 11000001 11001000
```

Its commutative prefix stock has precisely one negative coefficient, the central coefficient of `x^5 y^3`. This is a genuine obstruction to an exactly Parikh-equivalent prefix replacement. It is not itself a weighted-cardinality obstruction. The new theorem below excludes a substantially larger amplification class than the particular finite weighted realization of this code.

**Theorem.** Let `C` be the displayed code, or `C union {a^N}` for any integer `N>=9`. Give each macro letter an arbitrary probability of immediate recognition at score zero, with the sum of those probabilities strictly below one. Otherwise, recognize its label after one standard Gaussian increment by any measurable, possibly randomized labeling of that increment. Every signed Gaussian stock of the substituted code is a nonnegative measure. The same remains true if, after recognition, the token is given any bounded adaptive stopping-time padding, depending on its complete observed history and future Gaussian increments, as long as its label is not changed. Discarding a token is allowed.

Consequently none of these substitutions can satisfy the strict fractional upper-tail gap in Agent 23's Gaussian criterion or Agents 31/35's two-duration/adaptive versions. The theorem includes arbitrary label probabilities, nonmonotone measurable label sets, soft labels, any subcode, and arbitrary sufficiently long pure-a markers. This original theorem does **not** cover genuinely late label decisions that can change after the first Gaussian observation. The subsequent [A32 marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) closes all genuine 0/1/2 recognition for this witness and its markers; three or more positive observations remain open.

The strongest current critical-row bound is `S_8 >= (243/4480) nu_a*Gamma^7`, from the [endpoint-weighted Gaussian cone](endpoint-weighted-gaussian-agent37.md). Section 3 gives its short derivation and retains the original transparent `9/1120` proof; Section 7 retains the independent optional Bernstein margin `23/800`. The endpoint-weighted companion also treats depleted endpoint backgrounds and fixed-alphabet multinomial defects.

The mathematical input for the full recognition theorem is the quantitative central-row Gaussian inequality and a short exact Taylor-repair certificate in Sections 3 and 4. The fractional-flow implication and the post-recognition-padding principle were established earlier in the repository; their proofs are recalled to make the scope explicit. No claim is made that excluding this mechanism proves a linear replacement bound.

Starting evidence: [A32's binary degree-eight stock obstruction](binary-degree-eight-stock-agent32.md), proof blob `fb50092b92a2d473056596263193351e61b30269`. Earlier mechanisms: [A62's Gaussian bridge method](shor-gaussian-bridge-agent62.md), [A31's Taylor cluster theorem](taylor-cluster-closure-agent31.md), and [A35's adaptive stopping criterion and causal-padding theorem](adaptive-gaussian-stopping-agent35.md).

Exact dependency pins: A62 bridge `562c4c93ebc6097954bb9e97576c918752b7a118`; A31 Taylor `653e530b5687e302a96586e9579a8bb9cc6c5057`; A35 adaptive `abf429ad6f25e856c0b0833c976262f9df3ecfad`; A62 block-substitution closure `ff1c2a68553198a7899dcc0bcc4ae23a78617947`. The current result neither changes nor claims independent review of those earlier manuscripts.

## 2. Stock polynomial and Gaussian flow

For a finite language `D` write

\[
F_D(x,y)=\sum_{w\in D}x^{A(w)}y^{B(w)},\qquad
R_D(x,y)=\frac{1-F_D(x,y)}{1-x-y}.
\]

The first nine homogeneous stock rows for `C`, indexed by the number of b's, are

| degree | integer coefficients |
|---:|---|
| 0 | 1 |
| 1 | 1, 0 |
| 2 | 1, 1, 0 |
| 3 | 1, 2, 1, 0 |
| 4 | 1, 2, 2, 1, 0 |
| 5 | 1, 2, 2, 1, 1, 0 |
| 6 | 1, 3, 2, 2, 2, 1, 0 |
| 7 | 1, 4, 4, 2, 4, 3, 1, 0 |
| 8 | 1, 5, 8, -1, 6, 7, 4, 1, 0 |
| 9 | 1, 6, 13, 7, 5, 13, 11, 5, 1, 0 |

There are no source words after degree eight, so rows after nine are obtained by Pascal addition and are nonnegative. Every pure-a stock coefficient is one. Adding `a^N`, `N>=9`, subtracts one from that coefficient at degree `N`, leaving the whole row nonnegative; all subsequent rows are again Pascal additions. Thus the enlarged code still has exactly the same negative coefficient and all coefficient lower bounds used below.

For completeness, the marker enlargement is genuinely UD for every `N>=9`. The longest initial and terminal a-runs in `C` both have length four; the longest internal a-run has length five. A concatenation of `C`-words therefore has no a-run longer than eight. In a product of words from `C union {a^N}`, the quotient of each maximal a-run length by `N` recovers the number of inserted markers. Removing these multiples yields the underlying `C` product, whose factorization is unique by A32's literal UD certificate. Each `C`-word contains a b, so any run between consecutive b's crosses at most one `C` boundary; the unique decoded words then fix the location of every marker. Prefix and suffix runs obey the same argument. The marker claim is independent of any Gaussian calculation.

Let `Gamma` be standard Gaussian measure, and let `nu_a,nu_b` be nonnegative measures whose sum is `Gamma`. This includes hard measurable partitions and soft labeling: `nu_a=f Gamma`, `nu_b=(1-f) Gamma`, `0<=f<=1`. Products of measures mean convolution. If

\[
P_j=[t^j]F_D(t\nu_a,t\nu_b),
\]

the signed stock at depth `k` is

\[
S_k=\Gamma^{*k}-\sum_{j\le k}P_j*\Gamma^{*(k-j)}.
\tag{1}
\]

It is the degree-k homogeneous row of `R_D` evaluated at `nu_a,nu_b`. If every `S_k` is nonnegative, the recursion

\[
S_{k-1}*\Gamma=P_k+S_k
\]

is an exact-score fractional prefix flow. In particular it realizes all source score demands with their exact masses. Among all removals with a given mass, removing the lowest scores leaves the greatest upper tails: the surviving tail is the minimum of the original tail and the residual total mass. Convolution preserves upper-tail dominance. Induction therefore shows that the optimal bottom-trim envelope dominates this flow's available tails at each depth. A strict upper-tail obstruction is impossible.

If the labels do not exhaust Gaussian measure, enlarge the b label by the unused part. All coefficients of `F_D` are nonnegative, so this enlargement only increases the padded demands in (1). Proving stock positivity for the enlarged partition proves it for the original one as well.

## 3. Quantitative smoothing of the central negative row

The normalized degree-eight coefficients `g_j=z_(8,j)/binom(8,j)` are

\[
(1,\;5/8,\;2/7,\;-1/56,\;3/35,\;1/8,\;1/7,\;1/8,\;0).
\tag{2}
\]

Let `X_1,...,X_8` be independent standard normals, condition on their sum being `s`, and then assign the two labels independently conditional on their coordinates using the given soft label function. Let `J` be the number of b labels and let `q` be the common conditional probability of b; put `p=1-q`. The Gaussian bridge is exchangeable. Disintegrating the convolution products gives the stock density relative to the strictly positive `N(0,8)` density as

\[
\mathbb E[g_J\mid X_1+\cdots+X_8=s].
\tag{3}
\]

The centered, standardized bridge covariance has diagonal one, off-diagonal `-1/7`, and largest eigenvalue `8/7`. The forward correlated-Gaussian Holder inequality with exponent `8/7` therefore gives

\[
\Pr(J=3)\le 56q^{21/8}p^{35/8},\qquad
\Pr(J=8)\le q^7.
\tag{4}
\]

For hard labels this applies to their indicators. For soft labels the same inequalities follow from `0<=f<=1`, hence `f^(8/7)<=f`, followed by summing the 56 label patterns. The Gaussian input is Chen, Dafnis and Paouris, *Improved Holder and reverse Holder inequalities for correlated Gaussian random vectors*, [Theorem 1(i), arXiv:1306.2410v2](https://arxiv.org/html/1306.2410v2#S1.Thmtheorem1). The theorem expressly permits semidefinite covariance; equivalently the bridge follows by a nonsingular Gaussian approximation. Translation by `s/8` changes the label functions and not the covariance condition.

The following all-q bound has useful slack:

\[
56q^{21/8}p^{35/8}\le\frac34(1-q^7).
\tag{5}
\]

To prove it, set `h(q)=56q^(21/8)(1-q)^(27/8)`. Its maximum is at `q=7/16`, and

\[
h(7/16)<15/16.
\]

This is the exact integer comparison

\[
56^8 7^{21}9^{27}<15^8 16^{40}.
\tag{6}
\]

For `q>=1/4`, `1-q^7>=1-q^2=p(1+q)>=5p/4`; hence (6) proves (5). For `0<=q<=1/4`, `h` is increasing and `h(1/4)<3/4`, which is the exact comparison

\[
56^8 3^{19}<4^{40}.
\tag{7}
\]

Now use `1-q^7>=p`. The endpoints `p=0` or `q=0` are immediate. No numerical maximization or numerical integration is used.

Every coefficient in (2), except `j=3,8`, is at least `c=3/35`; the negative coefficient is `-b=-1/56`. Equations (3)--(5) yield

\[
\begin{aligned}
\mathbb E g_J
&\ge c\bigl(1-\Pr(J=8)\bigr)-(c+b)\Pr(J=3)\\
&\ge\left(c-\frac34(c+b)\right)(1-q^7)\\
&=\frac9{1120}(1-q^7)\ge\frac9{1120}p.
\end{aligned}
\tag{8}
\]

Consequently the degree-eight stock satisfies the explicit measure inequality

\[
S_8\ \ge\ \frac9{1120}\,\nu_a*\Gamma^{*7}.
\tag{9}
\]

This proves fixed-duration positivity. It is stronger than merely verifying a finite family of thresholds: it holds simultaneously at every score for every measurable Gaussian labeling.

An independent, looser certificate is available from the split `q<=3/4` and `q>=3/4`. In the first range use `Pr(J=3)<11/20`, `Pr(J=8)<7/50`, giving `E g_J>=67/4000`. In the second use `Pr(J<=7)>=p` and `p^(27/8)<=1/80`, giving `E g_J>=37p/2800`. The accompanying exact checker verifies the powered comparisons for both certificates.

### Strongest current margin: an endpoint-weighted background

The [endpoint-weighted companion](endpoint-weighted-gaussian-agent37.md) improves (9) by using the actual coefficient background rather than a constant lower bound away from the endpoint. Put \(w_j=(8-j)/8\). Every coefficient in (2), except \(j=3\), satisfies \(g_j\ge(6/35)w_j\), including the zero endpoint \(j=8\). The complete deficit at \(j=3\) is

\[
\frac6{35}\frac58+\frac1{56}=\frac18.
\]

Exchangeability gives \(\mathbb E w_J=p\). Equations (4) and (6) give \(\Pr(J=3)\le(15/16)p\). Therefore

\[
\mathbb E g_J
\ge \frac6{35}p-\frac18\Pr(J=3)
\ge\left(\frac6{35}-\frac{15}{128}\right)p
=\frac{243}{4480}p,
\]

and hence

\[
\boxed{S_8\ \ge\ \frac{243}{4480}\,\nu_a*\Gamma^{*7}.}
\tag{9a}
\]

This is the strongest explicit margin currently recorded for this row. The original analytic \(9/1120\) bound and the optional Bernstein \(23/800\) bound remain valid independent certificates. The new comparison changes only the margin, so the Taylor repair and post-recognition-padding arguments below retain their full scope. Its exact coefficient and powered-maximum checks are supplied in the companion's standard-library checker. The companion proves a reusable falling-factorial-background theorem, permitting fixed depleted bands at both endpoints, and a multinomial central-defect corollary; it does not classify all signed-stock templates.

## 4. Every short/long probability contraction

Fix immediate-label probabilities `alpha,beta>=0` with `alpha+beta<1`, and let `gamma=1-alpha-beta`. At time zero recognize a with probability `alpha`, b with probability `beta`; otherwise take one standard Gaussian increment and label it using `nu_a,nu_b`. The token measures are

\[
T_a(t)=\alpha\delta_0+\gamma t\nu_a,
\qquad
T_b(t)=\beta\delta_0+\gamma t\nu_b.
\]

The signed stock series is

\[
\frac{1-F_D(T_a(t),T_b(t))}{1-t\Gamma}
=\gamma R_D(\alpha\delta_0+\gamma t\nu_a,
                 \beta\delta_0+\gamma t\nu_b).
\tag{10}
\]

Here constants mean scalar multiples of `delta_0`. Formula (10) is the existing Taylor-stock identity; the new fact is that all of its rows are positive for the central-defect code.

Put

\[
Q_{i,j}(\alpha,\beta)
=[u^iv^j]R_D(\alpha+u,\beta+v).
\]

The Taylor series converges absolutely because `alpha+beta<1`. Its only potentially negative contribution comes from `-x^5y^3`, and therefore requires `0<=i<=5`, `0<=j<=3`. The following short certificate accounts for every case.

* If `j=0`, use the positive monomial `x^5`. Together the selected terms contribute `binom(5,i) alpha^(5-i)(1-beta^3)>=0`.
* If `j=1`, use the positive monomial `3x^5y`. Together they contribute `3 binom(5,i) alpha^(5-i)(1-beta^2)>=0`.
* If `j=2`, use `4x^5y^2`. Together they contribute `binom(5,i) alpha^(5-i)(4-3beta)>=0`.
* If `j=3` and `i=0`, use `xy^3`; the resulting lower bound is `alpha-alpha^5>=0`.
* If `j=3` and `i=1`, use `2x^4y^3`; the lower bound is `8alpha^3-5alpha^4>=0`.
* If `j=3` and `i=2`, again use `2x^4y^3`; the lower bound is `12alpha^2-10alpha^3>=0`.
* If `j=3` and `i=3`, use `2x^3y^3+2x^4y^3`; the lower bound is `2+8alpha-10alpha^2=(1-alpha)(2+10alpha)>=0`.
* If `j=3` and `i=4`, use `2x^4y^3+7x^6y^3`; the lower bound is `2-5alpha+105alpha^2>0`. Explicitly `420(2-5alpha+105alpha^2)=(210alpha-5)^2+815`.

Every named positive monomial is visible in the rows of Section 2; `7x^6y^3` is from degree nine. All ignored Taylor contributions are nonnegative. Thus every `Q_(i,j)` of total degree at most seven is nonnegative, as is every coefficient of total degree at least nine. At total degree eight, the homogeneous Taylor row is the original degree-eight row plus a coefficientwise nonnegative polynomial: degrees below eight do not contribute, and all degrees above eight have nonnegative coefficients. Equation (9a) therefore proves positivity of this remaining row after Gaussian convolution. Its strongest current stock lower bound is `gamma^9 (243/4480) nu_a*Gamma^7`; the original bound (9) is independently sufficient.

This proves the theorem for every two-duration substitution, including arbitrary immediate-label probabilities and arbitrary soft or hard Gaussian labels. The infinite Taylor expansion introduces no approximation or unproved sign pattern: one negative original coefficient and the displayed finite comparisons suffice.

## 5. Adaptive padding after recognition

This section recalls A35's general causal-padding result to state the exact new exclusion family. Let

\[
G(t)=\sum_{r\ge0}t^r\Gamma^{*r}.
\]

After any of the recognition policies in Section 4, give a recognized i-token an additional bounded stopping time that may use its recognition history and all subsequently observed increments. Keep its label i, or discard the token. Let `U_i(t)` be its final time/score measure. Then

\[
G(t)U_i(t)\le G(t)T_i(t)
\tag{11}
\]

coefficientwise as measures: at any fixed horizon, completed and retained padded tokens followed by unrestricted increments form a subset of the unrestricted continuations of the original recognized token. This conditional event argument is valid even when the padding time depends on its scores.

Convolve (11) with the other nonnegative factors in a macro word and replace padded factors one at a time. Summing the words gives

\[
G F_D(U_i)\le G F_D(T_i),\qquad
G(1-F_D(U_i))\ge G(1-F_D(T_i))\ge0.
\tag{12}
\]

Thus adaptive post-recognition padding cannot turn this template into a signed-stock or upper-tail violation. This does not restrict a policy that continues gathering observations while leaving its final letter undecided; (11) is generally unavailable in that case.

Deleting source words makes stocks larger. A disjoint letter refinement merely splits the corresponding nonnegative letter measures. The result also supplies the positive template required by A62's equal-length disjoint block-substitution closure. These are inherited closure principles applied to a newly certified central-defect template, not new independent claims about every UD language.

## 6. A general central-defect theorem and the size of an obstruction

The preceding calculation is an instance of a reusable Gaussian smoothing result. Let `n>=3`, let `B` be a set of bad indices in `{1,...,n-2}`, and consider any homogeneous row

\[
P(x,y)=\sum_{j=0}^n \binom nj g_jx^{n-j}y^j.
\]

Suppose `g_n>=0`, `g_j>=c>0` for all `j<n` outside `B`, and `g_j>=-b_j` for `j in B`, with `b_j>=0`. Put `alpha_n=(n-1)/n` and

\[
K_{n,j}=\sup_{0<q<1}
\frac{\binom nj q^{\alpha_n j}(1-q)^{\alpha_n(n-j)}}{1-q^{n-1}}.
\tag{13}
\]

**Central-defect theorem.** If explicit upper bounds `k_j>=K_(n,j)` satisfy

\[
\delta=c-\sum_{j\in B}(c+b_j)k_j\ge0,
\tag{14}
\]

then every hard or soft exhaustive Gaussian labeling obeys

\[
P(\nu_a,\nu_b)\ge\delta\,\nu_a*\Gamma^{*(n-1)}.
\tag{15}
\]

Proof. In the n-coordinate Gaussian bridge, `Pr(J=n)<=q^(n-1)` and

\[
\Pr(J=j)\le\binom nj q^{\alpha_nj}(1-q)^{\alpha_n(n-j)}
              \le k_j(1-q^{n-1}).
\]

Therefore `E g_J>=delta(1-q^(n-1))`. The assumption `delta>=0` is essential to conclude `E g_J>=delta(1-q)` and disintegrate to (15). A negative value of the sufficient margin is no evidence of an actual obstruction.

Here is an explicit uniform bound, so the criterion has content at arbitrarily large degrees rather than only at a particular finite row.

**Uniform central-window bound.** Fix `0<epsilon<=1/2`, suppose

\[
\epsilon n\le j\le(1-\epsilon)n,
\qquad n\ge2+2/\epsilon.
\]

Then

\[
K_{n,j}\le
\frac4{\epsilon\sqrt{2\pi n\epsilon(1-\epsilon)}}.
\tag{16}
\]

To prove (16), write `theta=j/n` and `p=1-q`. Since `1-q^(n-1)>=p`, the ratio in (13) is at most

\[
h(q)=\binom nj q^{\alpha_nj}p^{\alpha_n(n-j)-1}.
\]

Both exponents are positive in the stated regime, and the maximum is at

\[
q_* =\frac{(n-1)\theta}{n-2},\qquad
p_*=(1-\theta)-\frac{\theta}{n-2}\ge\epsilon/2.
\]

Let `B_(n,j)=binom(n,j) theta^j(1-theta)^(n-j)` be the binomial mass at its own mean. With binary entropy `H` and relative entropy `D`, a direct identity is

\[
h(q_*)=
\frac{B_{n,j}}{p_*}
\exp\{H(\theta)-(n-1)D(\theta\Vert q_*)\}
\le \frac4\epsilon B_{n,j}.
\tag{17}
\]

The last step uses `H(theta)<=log 2`, `D>=0`, and `p_*>=epsilon/2`. Robbins's factorial bounds give

\[
B_{n,j}<\frac1{\sqrt{2\pi n\theta(1-\theta)}}.
\]

For clarity, the sign of the correction is explicit: write
`k!=sqrt(2 pi k)(k/e)^k exp(r_k)` with
`1/(12k+1)<r_k<1/(12k)`. Then
`r_n-r_j-r_(n-j)<1/(12n)-1/(12j+1)-1/(12(n-j)+1)<0`.
This establishes the bound without discarding a positive error term. The primary source is Herbert Robbins, *A Remark on Stirling's Formula*, *American Mathematical Monthly* 62 (1955), 26--29, [original paper](https://dornsife.usc.edu/sergey-lototsky/wp-content/uploads/sites/211/2024/02/Stirling-Robbins.pdf), equations (1)--(2). Combining this with `theta(1-theta)>=epsilon(1-epsilon)` proves (16).

**Consequence for template searches.** If at most `m` central normalized coefficients are negative, each at least `-b`, while all the other coefficients below the last endpoint stay at least `c>0`, then the row is Gaussian-positive whenever

\[
n\ge2+2/\epsilon,
\qquad
n>\frac{8m^2(1+b/c)^2}{\pi\epsilon^3(1-\epsilon)}.
\tag{18}
\]

More generally it is enough that `sum_(j in B)(c+b_j)/c=o(sqrt(n))` at a fixed central window. A fixed number of bounded central defects cannot survive Gaussian smoothing against a uniformly positive normalized background as the degree grows. This gives a concrete constraint on future counterexample templates: to evade this particular theorem, the negative normalized mass must grow, its number of bad central indices must grow, the positive background must degenerate, or defects must move toward the endpoints. These are alternatives outside a sufficient positivity criterion, not a necessity theorem for arbitrary weighted-cardinality counterexamples. The positive-background and endpoint assumptions must not be dropped.

## 7. Exact rational certificates for the finite central constants

The uniform bound is intentionally coarse. For a finite row, one can certify a substantially better rational `k>=K_(n,j)` without numerical integration. Write `k=u/v>0` in lowest terms and assume `1<=j<=n-2`. Raise the desired inequality in (13) to the positive integer power n, cancel `(1-q)^n`, and obtain the equivalent polynomial inequality on `0<q<1`:

\[
u^n(1+q+\cdots+q^{n-2})^n
 -(v\binom nj)^n q^{j(n-1)}
              (1-q)^{(n-j)(n-1)-n}\ge0.
\tag{19}
\]

The exponent after cancellation is nonnegative, and the polynomial has degree `n(n-2)`. Positivity on the closed interval also verifies the continuous endpoint inequalities. The restriction on j matters: for `j=n-1` the ratio (13) diverges as `q` tends to one, so this finite-certificate procedure does not apply.

Express (19) in the Bernstein basis on a rational interval. Nonnegative coefficients prove nonnegativity there, because all Bernstein basis functions are nonnegative and sum to one. Exact de Casteljau subdivision splits an interval at its rational midpoint and computes the two new coefficient vectors by rational averaging. A finite, prefix-free list of binary subdivision paths whose dyadic lengths sum to one covers all of `[0,1]`; checking every leaf's coefficients is a complete finite certificate, not a point sample.

The accompanying `central_bridge_certificate37.py` implements both generation and independent replay using integer and rational arithmetic. It also supplies a semidecision property: whenever a rational k is strictly larger than the true `K_(n,j)`, the polynomial (19) is strictly positive on the compact interval. Under sufficiently fine dyadic subdivision, its Bernstein coefficients converge uniformly to the local values of that fixed polynomial, so the procedure eventually certifies it. A failure at a prescribed depth is not a negative result.

For the A32 row, the stored certificate `central_bridge_8_3_37.json` proves

\[
K_{8,3}\le11/20.
\]

Its polynomial has degree 48. All 147 Bernstein coefficients on the three intervals `[0,1/4]`, `[1/4,1/2]`, `[1/2,1]` are strictly positive. Formula (14) gives an independent explicit margin improving the original analytic (9)

\[
\frac3{35}-\frac{11}{20}\left(\frac3{35}+\frac1{56}\right)
=\frac{23}{800}.
\]

Thus this optional rational certificate proves `S_8 >= (23/800) nu_a*Gamma^7`, with the corresponding factor `gamma^9` for the two-duration eighth stock. It improves the original transparent `9/1120` proof. The endpoint-weighted comparison (9a) gives the larger current margin `243/4480`; all three certificates are valid, and the Bernstein replay remains independently useful for the general finite-constant compiler.

## 8. Reproduction, status, and next frontier

The [reproduction directory](../sims/central-defect-agent37/) contains all scripts and the rational certificate. From that directory, run `python central_defect_gaussian37.py` and `python central_bridge_certificate37.py --verify central_bridge_8_3_37.json`.

`central_defect_gaussian37.py` uses only Python's standard library. It reconstructs the source polynomial and all stock rows through degree nine; verifies that the sole negative coefficient is `(5,3):-1`; checks the exact positive monomials used in the Taylor certificate; checks the two powered integer inequalities (6),(7), the alternative split certificate, all rational coefficient margins, and the two polynomial identities. It also checks the stated prefix/suffix/internal a-run maxima. `central_bridge_certificate37.py --verify central_bridge_8_3_37.json` independently verifies the all-q Bernstein certificate yielding `23/800`. Both scripts pass locally with exact arithmetic. The [endpoint-weighted companion](endpoint-weighted-gaussian-agent37.md) and its separate exact checker establish the current `243/4480` margin; the original central-row checker is not being presented as a check of that later coefficient comparison. These finite exact calculations support the analytic proofs; they do not formalize Gaussian Holder or the stochastic flow construction.

The unrestricted weighted-cardinality problem and the existence of a violating Gaussian substitution with three or more positive observation times for this code remain open. The linked A32 extension closes every immediate/one/two-observation policy. The result excludes fixed-duration or short/long contractions of this witness, even when followed by arbitrary causal padding. This note and the endpoint-weighted companion also exclude bounded central defect loads against their stated positive coefficient backgrounds, including fixed depleted endpoint bands and fixed-alphabet multinomial templates. Families outside those hypotheses remain possible search directions; no universal Gaussian exclusion or solution-count change is claimed.
