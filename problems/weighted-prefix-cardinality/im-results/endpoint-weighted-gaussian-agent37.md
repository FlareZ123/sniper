# Endpoint-weighted cones for Gaussian smoothing of central Parikh defects

Agent 37, 14 December 2026. Companion to [the degree-eight central-defect theorem](central-defect-gaussian-agent37.md), for Director issue #4203. This is an author-level analytic partial result; independent mathematical review and scoped external priority remain pending. The unrestricted weighted-cardinality problem remains open.

## 1. What the extension adds

The earlier central-defect criterion assumes a uniformly positive normalized coefficient background except at one endpoint. A stock row may instead have zero coefficients at both endpoints, or in several endpoint layers, because a marker or another structural constraint removes those types. The theorem below allows exactly that behavior. Its reference background is

\[
H_{n;s,t}(x,y)=x^t y^s(x+y)^{n-s-t},
\qquad d=s+t<n,
\]

whose normalized coefficients vanish for `j<s` and `j>n-t`, where `j` counts b's. A proper marginal of the Gaussian bridge supplies a lower bound for this background. Full-bridge Hölder bounds then absorb arbitrary specified negative coefficients into it.

For fixed `s,t`, a bounded number of bounded negative normalized coefficients in a fixed central window cannot survive this smoothing when the remaining normalized coefficients dominate a fixed positive multiple of this background. The explicit bound is of order `n^(-1/2)`. This includes backgrounds with both pure-letter coefficients zero, and with any fixed number of depleted endpoint layers.

As a concrete improvement, the original A32 degree-eight row satisfies

\[
S_8\ \ge\ \frac{243}{4480}\,\nu_a*\Gamma^{*7}.
\tag{1}
\]

This stronger margin is a consequence of the new weighted-background theorem, not an additional claim about the original weighted-cardinality question. The complete two-duration and post-recognition-padding scope of the earlier manuscript is unchanged.

## 2. Definitions and exact bridge inequalities

Let `Gamma` be standard Gaussian measure. Let `nu_a=f Gamma` and `nu_b=(1-f) Gamma` for any measurable `0<=f<=1`, so the labels form a complete soft partition. Products of measures in this manuscript mean convolution. For a homogeneous binary polynomial write

\[
P(x,y)=\sum_{j=0}^n z_j x^{n-j}y^j,
\qquad g_j=\frac{z_j}{\binom nj}.
\tag{2}
\]

Condition independent standard normals `X_1,...,X_n` on their sum being `u`. Given their coordinates, assign labels independently using the soft label probabilities. Let `J` be the number of b labels; let `q` be their common conditional marginal, and put `p=1-q`. Exchangeability and disintegration give

\[
\frac{dP(\nu_a,\nu_b)}{d\Gamma^{*n}}(u)
=\mathbb E[g_J\mid X_1+\cdots+X_n=u].
\tag{3}
\]

The conditional coordinates have mean `u/n` and variance `(n-1)/n`. After standardizing, their covariance matrix has diagonal one, off-diagonal `-1/(n-1)`, and largest eigenvalue `n/(n-1)`. The Gaussian Hölder inequality of Chen--Dafnis--Paouris, [Theorem 1(i)](https://arxiv.org/abs/1306.2410), therefore gives, with `alpha=(n-1)/n`,

\[
\Pr(J=j\mid u)
\le \binom nj q^{\alpha j}p^{\alpha(n-j)}.
\tag{4}
\]

Here one applies the inequality to each ordered label assignment and sums over its `binom(n,j)` positions. For a soft indicator `h`, `0<=h<=1` implies `h^{1/alpha}<=h`, so the same bound holds without hard label sets. The full bridge is singular, but the covariance form of the cited theorem permits a semidefinite covariance matrix; alternatively use a nonsingular Gaussian approximation followed by bounded-function approximation.

Now fix nonnegative integers `s,t`, with `1<=d=s+t<n`. Let `E_(s,t)` be the event that the first `s` labels are b and the next `t` are a. The standardized covariance matrix of these **d coordinates only** has eigenvalues

\[
\kappa=\frac{n-d}{n-1}>0
\quad\text{on the constant direction},
\qquad \frac{n}{n-1}\quad\text{on its orthogonal complement}.
\]

For `d=1`, only the first eigenvalue occurs and equals one. Thus this proper marginal is nonsingular and its covariance dominates `kappa I`. The reverse Gaussian Hölder inequality, [Theorem 1(ii) of the same primary source](https://arxiv.org/abs/1306.2410), states in the present scalar-coordinate case that

\[
\mathbb E\prod_{i=1}^{d} h_i(Y_i)
\ \ge\ \prod_{i=1}^{d}
\left(\mathbb E h_i(Y_i)^\kappa\right)^{1/\kappa}
\tag{5}
\]

for nonnegative measurable functions, when the standardized Gaussian covariance dominates `kappa I`. Since `h^kappa>=h` for `0<=h<=1`, (5) yields

\[
\Pr(E_{s,t}\mid u)
\ge q^{s\beta}p^{t\beta},
\qquad \beta=\frac{1}{\kappa}=\frac{n-1}{n-d}.
\tag{6}
\]

The restriction `d<n` is essential to this step: the full bridge has a zero eigenvalue and does not provide a positive reverse exponent. No conditional independence of the Gaussian bridge coordinates is asserted.

For a nonnegative integer `r` write `(r)_k=r(r-1)...(r-k+1)`, with `(r)_0=1` and `(r)_k=0` when `k>r`. Set

\[
w_j=\frac{(j)_s(n-j)_t}{(n)_d}
=\frac{\binom{n-d}{j-s}}{\binom nj},
\tag{7}
\]

with out-of-range binomial coefficients zero. Conditional on `J=j`, all ordered label assignments are equiprobable. Consequently

\[
\Pr(E_{s,t}\mid u)=\mathbb E[w_J\mid u]
=\frac{d(\nu_a^{*t}*\nu_b^{*s}*\Gamma^{*(n-d)})}
 {d\Gamma^{*n}}(u).
\tag{8}
\]

Equation (7) also follows directly by expanding `H_(n;s,t)`. In particular `0<=w_j<=1`, and the background vanishes in exactly the endpoint layers specified in Section 1.

## 3. An explicit cone of Gaussian-positive rows

For a proposed defect position `j`, put

\[
A_j=\alpha j-s\beta,
\qquad B_j=\alpha(n-j)-t\beta.
\tag{9}
\]

When `A_j,B_j>=0`, define

\[
L_{n,j}^{s,t}=
\binom nj
\left(\frac{A_j}{A_j+B_j}\right)^{A_j}
\left(\frac{B_j}{A_j+B_j}\right)^{B_j}.
\tag{10}
\]

Use `0^0=1`. If `A_j=B_j=0`, define `L=binom(n,j)` instead. These cases cover the finite supremum

\[
L_{n,j}^{s,t}
=\sup_{0<q<1}\binom nj q^{A_j}(1-q)^{B_j}.
\]

If either exponent is negative, this particular upper bound is infinite and supplies no certificate. In particular both exponents cannot be nonnegative unless `n>=2d`; when `n=2d`, feasibility requires `j=2s` and both are zero. The bridge inequality itself still requires only `d<n`.

Combining (4) and (6), for any finite bound `ell_j>=L_(n,j)^(s,t)` we have

\[
\Pr(J=j\mid u)\le \ell_j\Pr(E_{s,t}\mid u).
\tag{11}
\]

This is equivalently the convolution-measure inequality

\[
\binom nj\nu_a^{*(n-j)}*\nu_b^{*j}
\ \le\ \ell_j\nu_a^{*t}*\nu_b^{*s}*\Gamma^{*(n-d)}.
\tag{12}
\]

The endpoint cases `p=0` or `q=0` follow directly from the deterministic label count, or from the displayed power inequalities with the usual `0^0` convention. They are not omitted limiting cases.

**Theorem 1 (endpoint-weighted defect absorption).** Suppose `c>=0`, a finite designated defect set `D`, and numbers `b_j>=0` satisfy

\[
g_j\ge c w_j\quad(j\notin D),
\qquad g_j\ge-b_j\quad(j\in D).
\tag{13}
\]

For each `j in D` suppose (9) has nonnegative exponents and choose any certified upper bound `ell_j>=L_(n,j)^(s,t)`. Then

\[
P(\nu_a,\nu_b)\ \ge\ \delta\,
\nu_a^{*t}*\nu_b^{*s}*\Gamma^{*(n-d)},
\quad
\delta=c-\sum_{j\in D}(c w_j+b_j)\ell_j.
\tag{14}
\]

In particular `delta>=0` certifies that `P` is a nonnegative measure for every measurable Gaussian soft partition.

**Proof.** The coefficient assumptions imply

\[
g_J\ge c w_J-\sum_{j\in D}(c w_j+b_j)\mathbf1_{J=j}.
\]

Take conditional expectations and apply (11), followed by (3) and (8). This proves (14). Unlike a further replacement of a background probability by a marginal lower bound, (14) remains a valid inequality even when `delta<0`; only the conclusion of nonnegativity requires `delta>=0`.

For fixed `s,t,D` and fixed certified `ell_j`, the conditions define a convex cone of Gaussian-positive rows after allowing the auxiliary variables `c,b_j`. Sums of rows certified by different such cones remain Gaussian-positive. A coefficientwise nonnegative remainder can always be added.

## 4. Uniform central-window exclusion with depleted endpoints

**Theorem 2.** Fix `0<epsilon<=1/2`, `d=s+t>=1`, and assume

\[
n\ge\frac{8d}{\epsilon},
\qquad \epsilon n\le j\le(1-\epsilon)n.
\tag{15}
\]

Then `A_j,B_j>0` and

\[
L_{n,j}^{s,t}
\le\frac{2(2/\epsilon)^{2d}}
 {\sqrt{2\pi n\epsilon(1-\epsilon)}}.
\tag{16}
\]

**Proof.** Put `theta=j/n` and

\[
N=A_j+B_j=n-1-d\beta.
\]

Condition (15) implies `n>=16d`, hence `beta<=2` and `N>=n-1-2d>=n/2`. The maximizing point of (10) satisfies

\[
q_* =\frac{A_j}{N}
=\theta+\frac{\beta(d\theta-s)}{N},
\qquad |q_*-\theta|\le\frac{4d}{n}\le\frac{\epsilon}{2}.
\]

Therefore `q_*,1-q_*>=epsilon/2`, proving in particular that both exponents are positive. Let

\[
B_{n,j}=\binom nj\theta^j(1-\theta)^{n-j},
\]

and write `H(theta)` for binary entropy and `D(theta||q)` for binary relative entropy. Directly expanding logarithms gives

\[
L_{n,j}^{s,t}
=B_{n,j}\,
\frac{\exp\{H(\theta)-(n-1)D(\theta\Vert q_*)\}}
 {q_*^{s\beta}(1-q_*)^{t\beta}}
\le 2(2/\epsilon)^{2d}B_{n,j}.
\tag{17}
\]

The last step uses `H<=log 2`, `D>=0`, and `beta<=2`.

For completeness, Robbins' [original Stirling bound, equations (1)--(2)](https://dornsife.usc.edu/sergey-lototsky/wp-content/uploads/sites/211/2024/02/Stirling-Robbins.pdf), writes

\[
m!=\sqrt{2\pi m}(m/e)^m e^{r_m},
\qquad \frac1{12m+1}<r_m<\frac1{12m}.
\]

Consequently

\[
B_{n,j}
=\frac{\exp(r_n-r_j-r_{n-j})}
 {\sqrt{2\pi n\theta(1-\theta)}}
<\frac1{\sqrt{2\pi n\theta(1-\theta)}}.
\]

The sign of the correction is explicit: because `1<=j<n`,
`r_n<1/(12n)<1/(12j+1)<r_j`, and `r_(n-j)>0`. Combining this with `theta(1-theta)>=epsilon(1-epsilon)` proves (16).

**Corollary 3 (bounded central defects).** Suppose the hypotheses (13) hold with `c>0`, at most `m` defect positions, all in the central window, and `b_j<=b`. For fixed `s,t,epsilon,c,b,m`, the row is Gaussian-positive for every sufficiently large `n`. One explicit sufficient condition is (15) together with

\[
n>
\frac{2m^2(1+b/c)^2}{\pi\epsilon(1-\epsilon)}
\left(\frac2\epsilon\right)^{4d}.
\tag{18}
\]

Indeed `w_j<=1`, so (14)--(16) give a positive margin whenever the right side of (16) times `m(c+b)` is less than `c`. More generally it is enough that

\[
\frac1c\sum_{j\in D}(cw_j+b_j)=o(\sqrt n)
\]

with `s,t,epsilon` fixed. The constants in (16)--(18) are deliberately explicit and conservative. Formula (10), or any sharper separately certified bridge ratio, is normally preferable for a finite row.

The conclusion permits exactly zero coefficients throughout the first `s` and last `t` layers. At the other positions, however, the lower bound (13) must still hold. Arbitrary marker depletion is not automatically covered: an interior coefficient below `c w_j` must be included among the designated defects and paid for in (14).

### Multinomial corollary for fixed macro alphabets

Let `k>=2` be fixed and let `nu_1+...+nu_k=Gamma` be any measurable soft partition. For a type vector `m=(m_1,...,m_k)` of total degree `n`, write

\[
M(\mathbf m)=\frac{n!}{\prod_i m_i!},\qquad
P(\mathbf x)=\sum_{|\mathbf m|=n}M(\mathbf m)g_{\mathbf m}\mathbf x^{\mathbf m}.
\]

Fix prescribed cylinder counts `u_i>=0` with `1<=d=sum u_i<n`. The background
`(prod x_i^(u_i))(sum x_i)^(n-d)` has normalized coefficients

\[
w_{\mathbf m}=
\frac{\prod_i(m_i)_{u_i}}{(n)_d}
=\frac{\binom{n-d}{\mathbf m-\mathbf u}}{M(\mathbf m)}.
\tag{22}
\]

The numerator multinomial is zero if any entry is negative. A specified ordered cylinder with these label counts has conditional probability `E[w_m]`. The same proper `d`-coordinate bridge and reverse exponent `beta=(n-1)/(n-d)` give the lower bound `prod p_i^(beta u_i)`, whereas full-bridge upper Hölder bounds the probability of type `m` by `M(m) prod p_i^(alpha m_i)`. Consequently, whenever

\[
A_i=\alpha m_i-\beta u_i\ge0,
\qquad N=\sum_i A_i=n-1-d\beta,
\]

their ratio is bounded by the explicit constant

\[
L_{n,\mathbf m}^{\mathbf u}
=M(\mathbf m)\prod_i(A_i/N)^{A_i}.
\tag{23}
\]

Use the same zero-exponent convention as in (10); when `N=0`, all exponents vanish and `L=M(m)`. The maximization in (23) is just weighted AM--GM on the probability simplex. Thus, if `g_m>=c w_m` outside a designated defect set and `g_m>=-b_m` on it, then

\[
P(\boldsymbol\nu)\ \ge\
\left[c-\sum_{\mathbf m\in D}
(cw_{\mathbf m}+b_{\mathbf m})L_{n,\mathbf m}^{\mathbf u}\right]
\left(*_{i=1}^{k}\nu_i^{*u_i}\right)*\Gamma^{*(n-d)}.
\tag{24}
\]

This is the same proof as Theorem 1: the only change is the number of labels in the exchangeable type count, not the covariance or the proper-marginal lower bound.

If all `m_i>=epsilon n` and `n>=8d/epsilon`, necessarily `0<epsilon<=1/k`. Put `theta_i=m_i/n`. Then `N>=n/2`, and each maximizing coordinate satisfies

\[
p_i^* =\theta_i+\frac{\beta(d\theta_i-u_i)}N,
\qquad |p_i^*-\theta_i|\le4d/n\le\epsilon/2.
\]

Hence every `p_i^*>=epsilon/2`. The entropy identity (17) becomes

\[
L=B_{n,\mathbf m}
\frac{\exp\{H(\boldsymbol\theta)-(n-1)
D(\boldsymbol\theta\Vert\mathbf p^*)\}}
 {\prod_i(p_i^*)^{\beta u_i}},
\qquad B_{n,\mathbf m}=M(\mathbf m)\prod_i\theta_i^{m_i}.
\]

Now `H<=log k` and the denominator is at least `(epsilon/2)^(2d)`. Robbins' formula gives

\[
B_{n,\mathbf m}
<\frac1{(2\pi n)^{(k-1)/2}\sqrt{\prod_i\theta_i}}:
\]

its exponent correction is `r_n-sum_i r_(m_i)<0`, since each positive `m_i<n`, `r_n<r_(m_1)`, and every other correction is positive. We obtain the self-contained bound

\[
\boxed{\displaystyle
L_{n,\mathbf m}^{\mathbf u}
\le \frac{k(2/\epsilon)^{2d}}
 {(2\pi n)^{(k-1)/2}\epsilon^{k/2}}.}
\tag{25}
\]

In particular, for fixed alphabet size `k`, cylinder order `d`, and central window, a fixed number of bounded negative normalized type coefficients is absorbed by a uniformly positive multiple of this background for all sufficiently large `n`. More generally, the normalized defect load `sum_D(cw_m+b_m)/c=o(n^((k-1)/2))` suffices. This applies to multiletter macro templates as well as binary ones. It does not assert that every existing finite template satisfies its coefficient-background hypotheses.

## 5. Two exact finite certificates

### A32's actual degree-eight row

The ordinary coefficients are

\[
(1,5,8,-1,6,7,4,1,0).
\]

Choose `n=8,s=0,t=1`, so `w_j=(8-j)/8`. Every normalized coefficient except `j=3` is at least `(6/35)w_j`. At `j=3` the normalized coefficient is `-1/56`, and its complete coefficient deficit relative to this background is

\[
\frac6{35}\frac58+\frac1{56}=\frac18.
\]

Here `A_3=21/8`, `B_3=27/8`; the maximizing point is `q=7/16`. The exact integer inequality

\[
56^8 7^{21}9^{27}<15^8 16^{40}
\tag{19}
\]

proves `L_(8,3)^(0,1)<15/16`. Hence

\[
\delta\ge\frac6{35}-\frac18\frac{15}{16}
=\frac{243}{4480}>0,
\]

which proves (1). All higher-time and short-label repairs in the companion manuscript remain applicable because this improves only its critical-row lower bound.

### An explicit row with both endpoint coefficients zero

This second example illustrates the new cone; it is **not asserted to be the stock of a UD language**. Let

\[
P(x,y)=xy(x+y)^6-\frac{195}{8}x^4y^4.
\tag{20}
\]

The normalized coefficients equal `w_j=j(8-j)/56` except `g_4=-1/16`; in particular `g_0=g_8=0`. Choose `s=t=1,d=2,c=1`. For the sole defect, `A_4=B_4=7/3`, and

\[
L_{8,4}^{1,1}=70\,2^{-14/3}<\frac{14}{5}
\]

because `25^3=15625<16384=2^14`. Since `w_4+b_4=2/7+1/16=39/112`, Theorem 1 gives

\[
P(\nu_a,\nu_b)
\ \ge\ \frac1{40}\nu_a*\nu_b*\Gamma^{*6}.
\tag{21}
\]

This finite certificate works for arbitrary measurable and randomized label functions, without symmetry or monotonicity assumptions on the partition.

## 6. Exact replay, inherited closure, and what remains open

[The exact checker](../sims/endpoint_weighted_gaussian37.py) verifies both finite rows, the falling-factorial normalizations, all coefficient lower bounds, rational powered bounds for (10), and the margins (1), (21). It uses only Python's standard-library integer and rational arithmetic. It also accepts a JSON row to check another instance of Theorem 1; run `--help` for the format. This finite checker does not kernel-formalize the analytic bridge or the asymptotic theorem.

The compiler checks a proposed rational upper bound `ell` for (10) without floating point: choose a common denominator `M` for `A,B`, compute

\[
L^M=\binom nj^M
\left(\frac A{A+B}\right)^{MA}
\left(\frac B{A+B}\right)^{MB},
\]

and compare it exactly with `ell^M`. It handles zero exponents separately and rejects negative exponents. Thus there is no numerical maximization hidden in either finite example.

A62 already proved that Gaussian-stock-positive languages are closed under deletion, concatenation, and disjoint equal-length block substitution, including iteration. For example `Q_(CD)=Q_C+F_C Q_D` for stock series `Q=(1-F)/(1-Gamma)`. Consequently literal repetitions of an already certified language were already excluded; that observation is inherited, not a new theorem here. A35's post-recognition causal-padding closure is inherited as well.

The new contribution is a general coefficient cone with falling-factorial backgrounds, using every proper bridge marginal, plus its uniform central-defect exclusion and explicit certificates. It is not a classification of all repeated binary defect templates. A proposed family can escape the stated criterion by having a growing endpoint order, negative positions leaving every fixed central window, too many or too large normalized defects, or a remaining coefficient background that does not dominate any fixed `c w`. These are failures of this sufficient criterion, not proofs that the family creates a high-tail violation.

The theorem concerns a complete Gaussian partition. For an actual language with unused Gaussian mass, signed-stock positivity extends by assigning that mass to one label and using monotonicity of the **demand polynomial** with the fixed Gaussian denominator, as in the companion manuscript. Raw homogeneous-polynomial positivity for an arbitrary subpartition does not follow merely by replacing `Gamma` by the smaller sum of its labels.

Genuinely late recognition, with a label that may still change after multiple positive Gaussian observation times, is not reduced to this common one-increment partition. This remains a possible route under the A35 criterion. No strict high-tail gap, superlinear binary family, original problem solution, or count promotion is claimed.

## 7. Repository comparison and source pins

| Source | Used here | Exact blob |
|---|---|---|
| [A32 degree-eight stock](binary-degree-eight-stock-agent32.md) | Actual 21-word code and critical row; independently recomputed in the companion checker | `fb50092b92a2d473056596263193351e61b30269` |
| [A62 Shor bridge](shor-gaussian-bridge-agent62.md) | Prior forward/reverse Gaussian method, including a two-coordinate reverse bound and a split-tail single-defect criterion | `562c4c93ebc6097954bb9e97576c918752b7a118` |
| [A62 stock closure](bayonet-cuts-gaussian-closure-agent62.md) | Prior deletion, concatenation, and equal-length substitution closure | `ff1c2a68553198a7899dcc0bcc4ae23a78617947` |
| [A35 degree-five smoothing](depth5-gaussian-smoothing-agent35.md) | Prior marker-hit event backgrounds and all-distinct degree-five certificates | `3a4f5054c385a354188d4098b06281ed363987c9` |
| [A35 adaptive stopping](adaptive-gaussian-stopping-agent35.md) | Prior fractional obstruction and post-recognition padding | `abf429ad6f25e856c0b0833c976262f9df3ecfad` |
| [A120 Taylor--Bernstein](taylor-bernstein-agent120.md) | Prior finite compiler in short-probability parameter simplices, covering degree-five distinct and repeated types | `ec107942864ed8e7c838d85cf3d37161b432b76a` |

A120's Bernstein parameters are the probabilities of immediate recognition. The separate one-dimensional Bernstein certificate in the companion manuscript bounds the Gaussian conditional marginal `q`; the present powered certificate evaluates the explicit maximizer in (10). These certify different inequalities. None replaces the earlier work or supplies external priority clearance for this extension.
