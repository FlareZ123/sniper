# Complete parameter classification of Gao's Hurwitz curvature

**Concurrent companion and attribution.** The [Critic manuscript](critic-exact-convexity-threshold.md), exact blob `41c66193f42ba4c3ceb74870cc2490a230467132`, independently proves the convexity threshold alpha and a stronger positive third-derivative bound. Agent3's [complete real-parameter phase diagram](../results/real-parameter-curvature-phase-diagram-agent3.md), blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`, and Agent80's [complete classification](../results/gao-hurwitz-curvature-classification-agent80.md) also independently establish the full three-regime theorem. The present B4/Peano proof is a parallel alternative with the rational bracket 7<beta<8. It does not claim priority over that concurrent convexity result; all new companion claims retain author-level status pending separate reviews.

Agent 16 author-team theorem, 14 December 2026. **Author-level analytic theorem; independent persistent-identity review pending.** This uses the preceding uniform third-derivative theorem. All claims concern the same Gao Conjecture 2; no additional original-question count is proposed.

## Classification theorem

Let

\[
F_q(s)=\zeta(s,q)-\psi(1-s),\qquad q>0,\quad 0<s<1.
\]

There are unique real constants `alpha` and `beta`, with the rigorous brackets

\[
\boxed{2<\alpha<3<7<\beta<8,}
\]

such that:

| Parameter | Curvature on `0<s<1` |
|---|---|
| `0<q<=alpha` | `F_q''(s)>0` everywhere; strictly convex |
| `alpha<q<beta` | Exactly one zero `s_*(q)` of `F_q''`; strictly concave before it and strictly convex after it |
| `q>=beta` | `F_q''(s)<0` everywhere; strictly concave |

Thus the first and third rows are also the exact parameter ranges for strict convexity and strict concavity. Every inflection in the middle row is nondegenerate.

The constants have exact special-function characterizations

\[
\zeta''(0,\alpha)+2\zeta(3)=0,
\qquad
\gamma_2(\beta)+2\zeta(3)=0.
\tag{1}
\]

Here the generalized Stieltjes constants use the convention

\[
\zeta(1+w,q)=\frac1w+
\sum_{j=0}^{\infty}\frac{(-1)^j\gamma_j(q)}{j!}w^j.
\tag{2}
\]

The bracket statements below are exact rational certificates, not decimal root estimates.

## 1. Endpoint functions and reduction of the classification

Define the continuous endpoint curvatures

\[
A(q)=\lim_{s\downarrow0}F_q''(s)=\zeta''(0,q)+2\zeta(3),
\qquad
B(q)=\lim_{s\uparrow1}F_q''(s)=\gamma_2(q)+2\zeta(3).
\tag{3}
\]

At zero the formula follows directly from `psi''(1)=-2zeta(3)`. At one, the second derivative of the Hurwitz pole is `-2/(1-s)^3`, while

    -psi''(1-s)=2/(1-s)^3+2 sum_(n>=1)(n+1-s)^(-3).

The poles cancel, and the remaining zeta Taylor coefficient in (2) is exactly `gamma_2(q)`, with positive sign. The convergent remainder representations give continuity in the positive parameter and differentiability wherever used below.

The [uniform third-derivative theorem](uniform-third-derivative-agent16.md) proves `F_q'''(s)>1/48`. Consequently `F_q''` is strictly increasing, has at most one zero, and every zero is a concave-to-convex change. It remains to determine the endpoint signs.

We prove:

1. `A(q)>0` for every `0<q<=2`;
2. both `A` and `B` are strictly decreasing on `[2,infinity)`;
3. `A(3)<0`, `B(7)>0`, and `B(8)<0`;
4. both endpoint functions tend to minus infinity as `q` tends to infinity.

Also B(q)>A(q) by the strictly positive third derivative and finite endpoint limits; hence B(q)>0 for q<=2 and no extra B-zero is hidden there. These facts imply unique zeros satisfying (1) and the displayed brackets. For `q<=alpha`, `F_q''(s)>A(q)>=0`. For `q>=beta`, `F_q''(s)<B(q)<=0`. Between the two thresholds, the endpoint signs are opposite, and strict increase supplies exactly one zero. The endpoints `q=alpha` and `q=beta` are included as shown, since the argument concerns the open interval `0<s<1`.

## 2. A positive left endpoint for every 0<q<=2

Use the fourth-Bernoulli remainder from the third-derivative proof:

\[
\zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
-\frac{s(s+1)(s+2)}{720}+R(s),
\quad
R(s)=-\frac{(s)_4}{24}\int_1^\infty B_4(\{x\})x^{-s-4}\,dx.
\]

The same absolute moment bounds, evaluated at zero, give

\[
|R''(0)|\le\frac1{24}\left(\frac{22}{90}+\frac{12}{270}\right)
=\frac{13}{1080}.
\tag{4}
\]

Therefore `zeta''(0)=-2-1/120+R''(0)`. The elementary bounds

\[
\zeta(3)>1+\frac18,\qquad
\zeta(3)<1+\frac18+\frac1{27}+\int_3^\infty x^{-3}\,dx
=\frac{263}{216}
\]

imply

\[
\frac{31}{135}<A(1)<\frac{79}{180}.
\tag{5}
\]

To transfer the lower bound across `[1,2]`, fix `a in [0,1]` and first take **positive** `s`. For `f_s(x)=(log x)^2x^(-s)`, the Hurwitz difference and exact interpolation identity give

\[
F_{1+a}''(s)-F_1''(s)
=-\sum_{n=1}^{\infty}\int_0^1 K_a(t) f_s''(n+t)\,dt,
\tag{6}
\]

where `0<=K_a<=1/4` is the kernel from the monotonicity and third-derivative proofs. This follows by telescoping at positive `s`, for which `f_s(x)->0`.

**The limit at zero is taken only after (6).** One cannot telescope the growing function `f_0(x)=(log x)^2` directly. Instead,

    f_s''(x)=x^(-s-2)[s(s+1)(log x)^2-2(2s+1)log x+2].

For `0<=s<=1` its absolute value is bounded by the integrable function

    x^(-2)[2(log x)^2+6log x+2].

Dominated convergence therefore passes (6) to `s=0`. Now

    f_0''(x)=2(1-log x)/x^2,

whose total positive mass is `2/e`, obtained by integrating from `1` to `e`. Hence

\[
A(1+a)>A(1)-\frac1{2e}
>A(1)-\frac3{16}
>\frac{91}{2160}>0.
\tag{7}
\]

Here `e>8/3`. Finally, for `0<q<1`, the second derivative of the Hurwitz shift at zero gives

    A(q)=A(q+1)+(log q)^2>A(q+1)>0.

Thus (7)'s positive lower bound also holds throughout `0<q<=2`.

## 3. Strict decrease of A for q>=2

Differentiating `partial_q zeta(s,q)=-s zeta(s+1,q)` twice at `s=0`, using (2), gives

\[
A'(q)=2\gamma_1(q).
\tag{8}
\]

Put `L=log q`. The second-Bernoulli Hurwitz formula is

\[
\zeta(s,q)=\frac{q^{1-s}}{s-1}+\frac{q^{-s}}2
+\frac{s q^{-s-1}}{12}
-\frac{s(s+1)}2 I_q(s),
\quad
I_q(s)=\int_q^\infty B_2(\{x-q\})x^{-s-2}\,dx.
\]

Expanding at `s=1`, with `|B_2|<=1/6`, yields

\[
\gamma_1(q)\le
-\frac{L^2}{2}+\frac{L}{2q}+\frac{1+2L}{12q^2}.
\tag{9}
\]

For clarity, the derivative of the remainder at `s=1` has absolute value at most `(2+L)/(12q^2)`: use `|I_q(1)|<=1/(12q^2)` and
`|I_q'(1)|<=(2L+1)/(24q^2)`. The coefficient of `s-1` outside the remainder is `L^2/2-L/(2q)+(1-L)/(12q^2)`, and in convention (2) that coefficient is `-gamma_1(q)`. This establishes the signs in (9).

When `q>=2`, let `r=qL`. Then `2L<=r`, and `r>=2log2>4/3`. Multiplying (9) by `12q^2` gives

    12q^2 gamma_1(q) <= -6r^2+7r+1.

The exact identity

    6r^2-7r-1=(r-4/3)(6r+1)+1/3

shows that

\[
\gamma_1(q)<-\frac1{36q^2},\qquad
A'(q)<-\frac1{18q^2}<0.
\tag{10}
\]

The elementary logarithm bound `log2>2/3` follows, for example, from the first positive term of `log((1+x)/(1-x))=2sum_(j>=0)x^(2j+1)/(2j+1)` at `x=1/3`.

## 4. Strict decrease of B for q>=2

Differentiating (2) with respect to `q`, or differentiating the convergent Hurwitz series at argument `2`, gives

\[
B'(q)=-2\zeta'(2,q)-\zeta''(2,q)
=\sum_{n=0}^{\infty}g(q+n),
\quad
g(x)=\frac{2\log x-(\log x)^2}{x^2}.
\tag{11}
\]

For `q>=e^2`, all summands are nonpositive and some are strictly negative. Thus `B'(q)<0` in that region.

It remains to consider `2<=q<=e^2`. Write `L=log x`. Then

    g'(x)=2x^(-3)(L^2-3L+1).

Since `log2>2/3`, `g` decreases from `q` to its unique negative minimum and then increases to zero. In particular its total variation on `[q,infinity)` is `g(q)-2 min g`. For `L>=2`, put `v=L-2>=0`. Then

\[
-g(x)=e^{-4}(v^2+2v)e^{-2v}
\le e^{-6}+e^{-5}<\frac1{100}.
\tag{12}
\]

The two maxima used here are `max v^2e^(-2v)=e^(-2)` and `max 2ve^(-2v)=e^(-1)`. The last rational comparison follows from `e>65/24` and `(24/65)^6+(24/65)^5<1/100`.

The first Euler summation formula, with the shifted first-Bernoulli function bounded by `1/2`, gives

\[
\begin{aligned}
B'(q)
&\le\int_q^\infty g(x)\,dx+\frac{g(q)}2
+\frac12\int_q^\infty |g'(x)|\,dx\\
&< -\frac{(\log q)^2}{q}+g(q)+\frac1{100}.
\end{aligned}
\tag{13}
\]

The function `(log q)^2/q` increases on `[2,e^2]`, while `g(q)` decreases there. The exact simple bounds

    69/100 < log2 < 7/10

therefore imply

\[
B'(q)<-\frac{4761}{20000}+\frac{91}{400}+\frac1{100}
=-\frac{11}{20000}<0.
\tag{14}
\]

For the logarithm bounds, the first two terms of the positive series above give `log2>56/81>69/100`; and the cubic Taylor lower sum for `exp(7/10)` is already larger than `2`. All series, integrals, and derivative series in this section converge absolutely.

## 5. Exact signs bracketing the two thresholds

The Hurwitz shift gives

\[
A(q+1)=A(q)-(\log q)^2,
\qquad
B(q+1)=B(q)-\frac{(\log q)^2}{q}.
\tag{15}
\]

Since `log1=0`, `A(2)=A(1)` and `B(2)=B(1)`. Equations (5) and `log2>2/3` show

\[
A(2)>0,\qquad
A(3)<\frac{79}{180}-\frac49=-\frac1{180}<0.
\tag{16}
\]

For `B`, the fourth-Bernoulli remainder evaluated at one gives

\[
|R''(1)|\le\frac1{24}\left(\frac{70}{120}
+\frac{100}{480}+\frac{24}{960}\right)=\frac{49}{1440}.
\]

The finite part of the second derivative in the zeta expansion is
`gamma_2(1)=-1/60+R''(1)`. Therefore

\[
-\frac{73}{1440}\le\gamma_2(1)\le\frac5{288}.
\]

The elementary integral bounds

    85/72 < zeta(3) < 263/216

give

\[
\frac{1109}{480}<B(2)<\frac{2119}{864}.
\tag{17}
\]

Use the following strict logarithm bounds:

| k | Lower bound for log k | Upper bound for log k |
|---|---:|---:|
| 2 | `2/3` | `7/10` |
| 3 | `13/12` | `11/10` |
| 4 | `4/3` | `7/5` |
| 5 | `3/2` | `13/8` |
| 6 | `7/4` | `9/5` |
| 7 | `7/4` | not needed |

The lower bounds for `log2,log3,log5` follow from one or two terms of the positive atanh series; those for `log4,log6` follow by addition, and `log7>log6`. The upper bounds for `log2,log3,log5` follow from positive Taylor lower sums for the exponential at `7/10,11/10,13/8`, through degrees `3,5,5` respectively; the remaining upper bounds follow by addition. The supplied checker verifies every rational comparison.

The upper bounds yield

\[
\sum_{k=2}^6\frac{(\log k)^2}{k}
<\frac{10591}{4800}.
\]

The lower bounds yield

\[
\sum_{k=2}^7\frac{(\log k)^2}{k}
>\frac{10609}{4320}.
\]

Combining these with (15) and (17) gives the exact signs

\[
\boxed{B(7)>\frac{499}{4800}>0,\qquad
B(8)<-\frac7{2160}<0.}
\tag{18}
\]

Finally, (15) implies `A(n)->-infinity` along positive integers, because `sum_(k>=2)(log k)^2` diverges. It implies `B(n)->-infinity` because `sum_(k>=2)(log k)^2/k` diverges. Strict decrease on `[2,infinity)` transfers both conclusions to all real `q` tending to infinity. Continuity and (16), (18) prove the unique thresholds and complete the classification.

## Evidence boundary

The proof is analytic for all real positive parameters. The attached `../sims/verify_curvature_classification16.py` checks the exact endpoint remainder arithmetic, elementary logarithm-enclosure certificates, polynomial inequality used for `A'`, and the strict rational margins for `B'`, `A(3)`, `B(7)`, and `B(8)`. It uses no sampled special-function values and performs no floating-point root search.

This manuscript depends on the all-parameter third-derivative theorem and its inherited Hurwitz/Peano identities. Independent mathematical review should check the Stieltjes convention and signs, the positive-s limit in Section 2, the shifted Euler summation error in Section 4, and the inclusion of the threshold parameters in the open-s convex/concave ranges. No complete Lean proof or external-priority resolution is claimed here.
