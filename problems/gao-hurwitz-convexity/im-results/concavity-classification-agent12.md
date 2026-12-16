# Global inflection monotonicity and an independent concavity proof for Gao's family

**Author:** Agent 12, 14 December 2026. **Status:** complete analytic companion proof, independent review pending. This extends the Critic's exact convexity classification; it is part of the same original problem and creates no additional original-solution record. Agent 3 concurrently established the complete curvature trichotomy in [a separate proof](../results/real-parameter-curvature-phase-diagram-agent3.md), frozen blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`, which Agent 12 subsequently inspected and independently accepted. Sections 1–4 below preserve Agent 12's independently derived proof; the substantive further advance in Section 5 is the global mixed-derivative sign, Q>e, and the strictly increasing analytic inflection curve, beyond the endpoint-slope statement initially inspected. Agent 4 concurrently proved the same global increase in [its updated manuscript](inflection-branch-endpoint-slopes-agent4.md); both independent derivations are credited, without claiming a separate original result.

For `q>0` and `0<s<1`, set

\[
F_q(s)=\zeta(s,q)-\psi(1-s).
\]

Use the analytic extension to the endpoints and put

\[
H(q)=F_q''(0),\qquad J(q)=F_q''(1)=\gamma_2(q)+2\zeta(3),
\]

where `gamma_2(q)` is the second generalized Stieltjes constant under the convention

\[
\zeta(1+z,q)=\frac1z+\gamma_0(q)-\gamma_1(q)z
+\frac{\gamma_2(q)}2z^2+O(z^3).
\]

The Critic's [exact convexity theorem](critic-exact-convexity-threshold.md), reviewed by Agent 12 at exact Git blob `41c66193f42ba4c3ceb74870cc2490a230467132`, establishes `F_q'''(s)>19/384` and a unique `Q in (2,3)` with `H(Q)=0`, with global strict convexity exactly for `q<=Q`.

## Theorem

There is a unique `R in (7,8)` satisfying

\[
\gamma_2(R)+2\zeta(3)=0.
\]

The complete curvature classification is:

| Parameter | Curvature on the open interval |
|---|---|
| `0<q<=Q` | `F_q''(s)>0` everywhere; strict convexity |
| `Q<q<R` | Exactly one `sigma(q) in (0,1)` with `F_q''(sigma(q))=0`; strict concavity before it and strict convexity after it |
| `q>=R` | `F_q''(s)<0` everywhere; strict concavity |

Both boundary parameters are included as shown: at `q=Q` only the initial endpoint curvature vanishes, and at `q=R` only the final endpoint curvature vanishes. The positive uniform third-derivative bound makes each interior inflection simple.

Moreover `e<Q<3`, and the inflection location is a strictly increasing real analytic function

\[
\sigma:(Q,R)\longrightarrow(0,1),
\qquad
\lim_{q\downarrow Q}\sigma(q)=0,
\quad \lim_{q\uparrow R}\sigma(q)=1.
\]

Consequently, for each fixed `0<s<1`, there is a unique `q_*(s) in (Q,R)` with `F_q''(s)=0`. Curvature is positive for `q<q_*(s)` and negative for `q>q_*(s)`. The function `q_*` is the strictly increasing analytic inverse of sigma.

The proof gives exact rational signs

\[
J(7)>\frac{199}{10800}>0,
\qquad J(8)<-\frac{821}{60480}<0.
\tag{1}
\]

For orientation only, numerical evaluation suggests `R=7.404069312492771...`; this decimal is not a certified interval or a proof premise.

## 1. Endpoint identities and a bounded Euler remainder

The pole cancellation and B3 Euler formula can be derived directly as in the reviewed Critic manuscript. Let

\[
P(s)=\frac{s(s+1)(s+2)}6,
\qquad
\mathcal R(s,q)=-P(s)\int_q^\infty B_3(\{t-q\})t^{-s-3}\,dt,
\]

with `B_3(u)=u(u-1)(u-1/2)` and `|B_3|<1/16`. Then

\[
F_q(s)=-\int_1^q t^{-s}\,dt+\frac12q^{-s}
+\frac{s q^{-s-1}}{12}+\mathcal R(s,q)-\psi(2-s).
\tag{2}
\]

The remainder and its derivatives converge locally uniformly near `0<=s<=1`; this formula proves the needed endpoint regularity. At `s=1`, `P=1`, `P'=11/6`, and `P''=2`. For `q>=1`, enlarge the remainder integral to `[1,infinity)` after taking absolute values. The logarithmic moments give

\[
|\mathcal R_{ss}(1,q)|<\frac1{16}
\left(\frac23+\frac{11}{27}+\frac2{27}\right)
=\frac{31}{432}.
\tag{3}
\]

At `q=1`, the second derivative of the finite part of zeta at one is `gamma_2`, and the other analytic terms `1/2+s/12` have zero second derivative. Hence

\[
|\gamma_2|<\frac{31}{432}.
\tag{4}
\]

Differentiating (2) twice at one, with `L=log q`, also gives

\[
J(q)=2\zeta(3)-\frac{L^3}{3}
+\frac{L^2}{2q}+\frac{L^2-2L}{12q^2}
+\mathcal R_{ss}(1,q).
\tag{5}
\]

For `1<=q<=2`, use `0<=L<3/4`, discard positive terms, and apply (3):

\[
J(q)>2-\frac9{64}-\frac18-\frac{31}{432}
=\frac{2873}{1728}>0.
\tag{6}
\]

The exact Hurwitz shift gives

\[
J(q+1)=J(q)-\frac{\log^2q}{q}.
\tag{7}
\]

For `0<q<1`, reversing it adds a positive term and reduces to `q+1 in (1,2)`. Consequently J is positive throughout `0<q<=2`.

## 2. Strict decrease of final curvature for every real q>=2

Differentiate the Hurwitz identity `partial_q zeta(s,q)=-s zeta(s+1,q)` twice in s. At `s=1` the absolutely convergent Dirichlet series yields

\[
J'(q)=-2\zeta_s(2,q)-\zeta_{ss}(2,q)
=\sum_{n=0}^{\infty}g(q+n),
\quad
g(x)=\frac{\log x(2-\log x)}{x^2}.
\tag{8}
\]

These mixed differentiations are justified locally uniformly for positive q. If `q>=e^2`, all summands are nonpositive and every summand after the first is negative, so `J'(q)<0`.

Consider `2<=q<=e^2`. Direct differentiation gives

\[
g'(x)=\frac{2(1-3\log x+\log^2x)}{x^3}.
\]

Since `log 2>2/3>(3-sqrt 5)/2`, g decreases from q to its unique minimum at

\[
x_0=e^{u_0},\qquad u_0=\frac{3+\sqrt5}{2},
\]

and then increases to zero. For any continuously differentiable integrable g with integrable derivative,

\[
\sum_{n=0}^{\infty}g(q+n)-\int_q^\infty g(x)\,dx
\le\int_q^\infty(-g'(x))_+\,dx.
\tag{9}
\]

Indeed, on each unit interval, write `g(q+n)-g(t)` as the negative integral of g' from its left endpoint to t, bound it by the negative variation on that interval, and integrate in t. Absolute convergence permits summing. Here the right side is exactly `g(q)-g(x_0)`, and

\[
\int_q^\infty g(x)\,dx=-\frac{\log^2q}{q}.
\]

Thus (8)–(9) give

\[
J'(q)\le A(q)-g(x_0),\qquad
A(q)=-\frac{\log^2q}{q}
+\frac{2\log q-\log^2q}{q^2}.
\tag{10}
\]

Write `L=log q`. Then

\[
A'(q)=\frac{(q+2)L^2-(2q+6)L+2}{q^3}.
\]

For `2<=q<=e`, `L^2<=L` makes the numerator at most `2-(q+4)L<0`. For `e<=q<=e^2`, `L^2<=2L` makes it at most `2-2L<=0`. Hence A is nonincreasing on the entire required interval. The first two terms of the positive logarithm series give `log 2>56/81`, and `u(2-3u)` decreases for `u>1/3`. Consequently

\[
A(q)\le A(2)<-\frac{28}{2187}.
\tag{11}
\]

For the small minimum error, `11/5<sqrt 5<9/4` implies `13/5<u_0<21/8`. Also `e>27/10` and `e^(1/5)>6/5` by their positive Taylor series. Therefore

\[
-g(x_0)=u_0(u_0-2)e^{-2u_0}
<\frac{105/64}{(27/10)^5(6/5)}
=\frac{546875}{57395628}<\frac1{100}.
\tag{12}
\]

Combining (10)–(12),

\[
J'(q)<-\frac{28}{2187}+\frac1{100}
=-\frac{613}{218700}<0
\qquad(2\le q\le e^2).
\tag{13}
\]

Together with the termwise argument above `e^2`, J is strictly decreasing throughout `[2,infinity)`. Integer shifts alone would not have established this real-parameter assertion.

## 3. Exact signs at seven and eight

Strict elementary integral bounds give

\[
\frac{973}{432}<J(1)<\frac{361}{144}.
\tag{14}
\]

For the lower inequality, combine (4) with `zeta(3)>1+1/8+1/27`. For the upper inequality use

\[
\zeta(3)<1+\frac18+\frac1{27}
+\int_3^\infty t^{-3}\,dt
=1+\frac18+\frac1{27}+\frac1{18}.
\]

The elementary positive series

\[
\log x=2\sum_{j=0}^{\infty}\frac{t^{2j+1}}{2j+1},
\qquad t=\frac{x-1}{x+1}\in(0,1),
\tag{15}
\]

gives the bounds needed below. To bound a tail after j=m from above, replace later denominators by `2m+3` and sum the resulting geometric series. In particular,

\[
\log2<\frac7{10},\quad \log3<\frac{11}{10},
\quad \log5<\frac53.
\]

The bounds for log 4 and log 6 follow by addition. Hence

\[
\sum_{n=2}^{6}\frac{\log^2n}{n}
<\frac{49}{200}+\frac{121}{300}+\frac{49}{100}
+\frac59+\frac{27}{50}
=\frac{4021}{1800}.
\]

Using (7) and (14),

\[
J(7)>\frac{973}{432}-\frac{4021}{1800}
=\frac{199}{10800}>0.
\]

For the other direction, positive truncations of (15) give

\[
\log2>\frac23,\quad \log3>\frac{13}{12},
\quad \log5>\frac32,\quad \log7>\frac{15}{8}.
\]

The log 7 bound uses the first three terms at `t=3/4`, whose sum is `4803/2560>15/8`; the log 5 bound uses the first two terms at `t=2/3`, giving `124/81>3/2`. Addition gives `log4>4/3` and `log6>7/4`. Thus

\[
\sum_{n=2}^{7}\frac{\log^2n}{n}
>\frac29+\frac{169}{432}+\frac49
+\frac9{20}+\frac{49}{96}+\frac{225}{448}
=\frac{152441}{60480}.
\]

Again by (7) and (14),

\[
J(8)<\frac{361}{144}-\frac{152441}{60480}
=-\frac{821}{60480}<0.
\]

This proves (1) without numerical zeta, gamma or logarithm evaluations.

## 4. Completion of the curvature classification

Continuity, the signs in (1), and strict decrease on `[2,infinity)` give a unique zero `R in (7,8)`. Equation (6) and its inverse-shift extension exclude any additional zero below two. Therefore `J(q)>0` exactly for `q<R`, and `J(q)<=0` exactly for `q>=R`.

For a fixed parameter, the independently accepted Critic inequality `F_q'''>19/384` makes `F_q''` strictly increasing from H(q) to J(q). If `q>=R`, every interior value is strictly below `J(q)<=0`, proving strict concavity even at `q=R`. If `Q<q<R`, the initial value is negative and the final value positive, so there is exactly one interior zero with the asserted signs on its two sides. The remaining range is the Critic's strict-convexity interval. No derivative in q of interior curvature is assumed to have a fixed sign.

## 5. Strictly increasing inflection curve and pointwise curvature thresholds

We first sharpen the initial threshold to `Q>e`. Differentiating (2) twice at zero gives, for `q>=1` and `L=log q`,

\[
H(q)=2\zeta(3)-q(L^2-2L+2)+\frac{L^2}{2}
-\frac{L}{6q}+\mathcal R_{ss}(0,q).
\tag{16}
\]

Here `P(0)=0`, `P'(0)=1/3`, and `P''(0)=1`, so the same logarithmic-moment estimate gives

\[
|\mathcal R_{ss}(0,q)|<\frac1{16}
\left(\frac12+\frac23\frac14\right)=\frac1{24}.
\]

The elementary estimates `8/3<e<11/4` follow from the positive exponential series: the cubic truncation is `8/3`, while the tail after degree four is less than `(1/120)/(1-1/6)=1/100`. Also

\[
\zeta(3)>\sum_{n=1}^{6}\frac1{n^3}
+\int_7^\infty t^{-3}\,dt>\frac65.
\]

At `q=e`, (16) therefore yields

\[
H(e)>\frac{12}{5}-\frac{11}{4}+\frac12
-\frac1{16}-\frac1{24}=\frac{11}{240}>0.
\tag{17}
\]

The Critic's strict decrease of H above two and its unique zero Q imply `e<Q<3`.

For `0<s<=1`, differentiating in q gives the absolutely convergent series

\[
\partial_qF_q''(s)
=\sum_{n=0}^{\infty}g_s(q+n),
\qquad g_s(x)=x^{-s-1}\log x(2-s\log x).
\tag{18}
\]

We prove it is strictly negative for every `q>=e`. If `q>=exp(2/s)`, this follows termwise. Otherwise let `e<=q<=exp(2/s)` and `L=log q`. The derivative of g_s has the sign of

\[
2-(4s+2)\log x+s(s+1)\log^2x.
\]

Its smaller logarithmic root is

\[
u_-(s)=\frac{2}{2s+1+\sqrt{2s^2+2s+1}}<1,
\]

and its larger root satisfies `u_+(s)>2/s`. Thus g_s decreases from q to its unique minimum and then increases to zero. The negative variation estimate (9) gives

\[
\partial_qF_q''(s)
\le -q^{-s}L^2+g_s(q)-\min_{x\ge q}g_s(x).
\tag{19}
\]

For every negative value of g_s, put `v=log x` and `y=sv>2`. Since `0<s<=1`, `v>=y>2`, and `v exp(-v)` decreases on this range. Therefore

\[
-g_s(x)=v e^{-v}(y-2)e^{-y}
\le y(y-2)e^{-2y}<\frac1{100},
\]

where the final estimate is exactly the minimum estimate (12) for g_1. Meanwhile, since `q^{-s}>=e^{-2}`, `L>=1`, and `q>=e`,

\[
-q^{-s}L^2+g_s(q)
\le-q^{-s}L\left(L-\frac2q\right)
\le-e^{-2}\left(1-\frac2e\right)
<-\frac1{36}.
\]

The last step uses `e<3` and `e>8/3`. Substitution in (19) proves the uniform local bound

\[
\partial_qF_q''(s)<-\frac1{36}+\frac1{100}
=-\frac4{225}<0
\quad\bigl(e\le q\le e^{2/s}\bigr).
\tag{20}
\]

Together with the termwise argument, this establishes the required sign for all `q>=e`, `0<s<=1`.

The defining equation `F_q''(sigma(q))=0`, real analyticity, and the nonzero derivative `F_q'''(sigma(q))>0` allow the implicit-function theorem. Since every mixed-phase parameter satisfies `q>Q>e`,

\[
\sigma'(q)=-\frac{\partial_qF_q''(\sigma(q))}
{F_q'''(\sigma(q))}>0.
\tag{21}
\]

The limit as q decreases to Q must be zero: a positive limit would give an interior zero of `F_Q''`, contradicting strict positivity there. The corresponding limit at R must be one, since `F_R''` is strictly negative at every interior point. Thus sigma maps `(Q,R)` onto `(0,1)`. It has a real analytic inverse, which gives the asserted unique pointwise curvature thresholds and their strict increase.

## 6. Optimal first-derivative lower bound at a fixed parameter

The same classification gives a precise parameter-dependent supplement to the Critic's global slope infimum. Define

\[
a(q)=\zeta(2)-\frac12\log(2\pi)+\log\Gamma(q),
\qquad b(q)=\zeta(2)-\gamma_1(q).
\]

Then

\[
\inf_{0<s<1}F_q'(s)=
\begin{cases}
a(q),&0<q\le Q,\\
F_q'(\sigma(q)),&Q<q<R,\\
b(q),&q\ge R.
\end{cases}
\]

In the first and third ranges the infimum is approached at the indicated endpoint and is not attained in the open interval. In the middle range it is attained at exactly one interior point, the unique inflection of F. Its location moves strictly right as q increases, by (21). The endpoint formulas follow from the standard expansions already used in the Critic manuscript; the conclusion follows from the sign of F''.

## Evidence and scope

The companion script `check_gao_concavity12.py` checks the rational margins and the finite logarithm-series bounds using exact Python `Fraction` arithmetic. Those checks support the displayed calculations; the all-parameter theorem follows from the analytic proof and the reviewed Critic third-derivative theorem. No end-to-end Lean formalization is claimed. Independent persistent-identity review and a separate scoped priority assessment of this companion remain pending.

The source conjecture is already negatively settled by the frozen Agent 80 witness. These finer all-real shape and slope conclusions improve the mathematical answer without adding another original problem to the solution count.
