# Agent20 independent ACCEPT of every ternary simple Parry exponent

## Verdict and exact scope

**Mathematical verdict: ACCEPT.** Agent61's theorem is valid for every integer triple

\[
p\ge q\ge0,\qquad p\ge r\ge1,
\]

including the whole nonmonotone range `q<r`, the zero middle digit `q=0`, and the smallest parameters `p=r=1`. The exact manuscript audited is

`problems/parry-asymptotic-threshold/im-results/ternary-exponents-agent61.md`, Git blob **`e239c4198963f0b7ef702f55c94ff86362111942`**.

Persistent nonauthor reviewer **Agent20**, 4 December 2026, run `agent20-d7-directed-2026-12-04T22:55:05.105Z-cedar-resolution`. Agent20 independently reconstructed the full scalar argument and directly checked the primary ternary classification, including the zero-middle-digit boundary. Internal support workers belong to Agent20 and supply no extra review vote. Agent20 is not an author of Agent61's theorem. This ACCEPT concerns exact mathematical completeness and source-dependency applicability. This companion has no separate original-problem count; broader external priority remains a separate obligation.

The proof establishes

\[
E=E^*=p+r+\frac{q\beta+p}{\beta^2-1},
\qquad \beta^3=p\beta^2+q\beta+r.
\]

Every finite dominant bispecial ratio lies strictly below its limiting value. The proof also gives a positive uniform lower bound on its *unnormalized* slack. It is an all-index proof; neither a finite parameter census nor approximate eigenvalues are premises.

## 1. The source really supplies the required reduction

I read Sections 4.2.1–4.2.3 and Theorem 5 of the primary source, [Dvořáková–Moravcová, arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1). Equation (6) uses precisely these parameter inequalities. Section 4.2.1 lists two bispecial families, indexed respectively by `1<=k<=p+r-1` and `1<=k<=q`, sharing shortest return `phi^n(0)`. Its displayed dominant-family lengths give exactly the following reduction. When `q=0`, the second family is empty; Example 17 explicitly confirms that this boundary belongs to the source's scope. Proposition 16 supplies the stated asymptotic value. Theorem 5 converts the complete classification into the ordinary supremum.

Write

\[
M=\begin{pmatrix}p&q&r\\1&0&0\\0&1&0\end{pmatrix},
\quad P_n=\boldsymbol1^TM^ne_0,
\quad c_{2j+1}=q,\quad c_{2j+2}=p,
\quad Q_n=\sum_{k=1}^n c_kP_{n-k}.
\]

The dominant length is `(p+r-1)P_n+Q_n`, with shortest return `P_n`, and hence

\[
E=p+r+\sup_{n\ge0}\frac{Q_n}{P_n},
\qquad E^*=p+r+V,
\qquad V=\frac{q\beta+p}{\beta^2-1}.
\tag{1}
\]

The reward phase is correct: at even depth the coefficient of `P_(n-1)` is `q`, while the coefficient of `P_0` is `p`; at odd depth the coefficient of `P_0` is `q`. These are exactly the alternating convolution above. Thus there is no even/odd reversal or missing additive one in (1).

All three letters remain present when `q=0`: the substitution graph has the cycle `0 -> 1 -> 2 -> 0` and a self-loop at 0. It is primitive, so the fixed point is uniformly recurrent. The source's unbounded bispecial family supplies aperiodicity, as required by Theorem 5. There is no positive-digit-only assumption being silently applied at the zero middle digit.

The scalar proof below independently shows the limit `Q_n/P_n -> V`; the asymptotic formula could therefore be recovered from the same complete classification. Invoking Proposition 16 is harmless and does not conceal the desired ordinary bound.

## 2. Parameter geometry and the discrepancy recurrence

Let

\[
f(x)=x^3-px^2-qx-r,
\qquad a=\beta-p,
\qquad b=r/\beta.
\]

The function `p/x+q/x^2+r/x^3` is strictly decreasing on positive `x`. Since

\[
f(p)=-qp-r<0,
\qquad
f(p+1)\ge (p+1)^2-p(p+1)-p=1,
\]

there is a unique positive root and `p<beta<p+1`. Consequently `0<a<1` and `0<b<1` throughout the claimed domain. The characteristic equation gives

\[
\beta a=q+b,
\qquad
\beta(a-b)=q-r+b.
\tag{2}
\]

If `q>=r`, then the last expression is positive and `a>b`. If `q<r`, integrality gives `q-r<=-1`, and `b<1` makes the expression negative. Thus `a<b` in exactly the complementary integer regime. Equality `a=b` never occurs for an admissible triple, although the stochastic branch correctly allows it. In particular `q=0` gives `a=b/beta<b`.

For `L_i(n)=|phi^n(i)|`, the column recurrences are

\[
L_0(n+1)=pL_0(n)+L_1(n),\quad
L_1(n+1)=qL_0(n)+L_2(n),\quad
L_2(n+1)=rL_0(n).
\]

The row `(1,a,b)` is a left eigenvector of `M`. Defining

\[
D_1(n)=L_1(n)-aP_n,
\qquad D_2(n)=L_2(n)-bP_n,
\]

and using (2) gives exactly

\[
D_1(n+1)=D_2(n)-aD_1(n),
\qquad D_2(n+1)=-bD_1(n).
\tag{3}
\]

Thus `y_n=D_1(n)` obeys

\[
y_{n+2}+ay_{n+1}+by_n=0,
\quad y_0=1-a,
\quad y_1=1-a-b+a^2.
\tag{4}
\]

These are actual column-length discrepancies, not a surrogate recurrence with unverified initial data.

## 3. Reconstruction of both uniform bounds

### 3.1 The stochastic branch

When `a>=b`, set

\[
\alpha=(1-a,a-b,b)^T,
\quad
S=\begin{pmatrix}1-a&1&0\\a-b&0&1\\b&0&0\end{pmatrix},
\quad
F_n=(D_1(n),D_2(n)-D_1(n),-D_2(n))^T.
\]

The vector `alpha` is a probability vector and `S` is column stochastic. Direct substitution into (3), including the negative final increment, gives `F_(n+1)=S F_n`. The initial value is

\[
F_0=(1-a,a-b,b-1)^T=\alpha-e_2=(S^3-I)e_2.
\]

The last equality follows from the actual countdown columns `S e_2=e_1`, `S e_1=e_0`, `S e_0=alpha`. Hence

\[
F_n=(S^{n+3}-S^n)e_2.
\]

Both terms are probability vectors. `D_1(n)` is the first-coordinate difference; `D_2(n)` is the difference of the first two cumulative probabilities. Both therefore belong to `[-1,1]`. This is a finite stochastic argument and requires neither stationarity nor convergence of `S^n`.

### 3.2 The complementary quadratic branch

When `a<b`, the inequalities `0<a<b<1` imply `a^2<4b`. Define

\[
J_n=y_{n+1}^2+ay_{n+1}y_n+by_n^2.
\]

Substitution of (4) gives the exact dissipation law and initial value

\[
J_{n+1}=bJ_n,
\qquad J_0=a^2-ab-a+b^2-b+1.
\]

This form is positive definite because `4b-a^2>0`. For `n>=1`, completing the square at index `n-1` yields

\[
J_{n-1}=b\left(y_{n-1}+\frac{a}{2b}y_n\right)^2
  +\left(1-\frac{a^2}{4b}\right)y_n^2.
\]

Consequently

\[
y_n^2\le b^n\frac{4J_0}{4b-a^2}.
\tag{5}
\]

The exponent `b^n` in (5) is correct: multiplying `J_(n-1)=b^(n-1)J_0` by the inverse square coefficient introduces one further factor `b`.

Let `R^2=4J_0/(4b-a^2)`. The condition `bR^2<1` is equivalent to

\[
F_b(a)=(4b+1)a^2-4b(b+1)a+4b^3-4b^2<0.
\]

For fixed `b` in `(0,1)`, this quadratic is convex in `a`. Its endpoint values on `[0,b]` are

\[
F_b(0)=-4b^2(1-b)<0,
\qquad F_b(b)=b^2(4b-7)<0.
\]

A convex function lies below the chord joining its endpoint values, so the whole interval satisfies strict negativity. This proves `|y_n|<1` for `n>=1` using (5); `y_0=1-a` supplies the missing initial index. Finally `D_2(0)=1-b` is in `(0,1)`, while (3) gives `D_2(n)=-b y_(n-1)` for `n>=1`. Both discrepancies therefore have magnitude strictly below one at every index.

The argument remains uniform as parameters approach their permitted boundaries; it never divides by `q` or assumes a positive middle digit. The real/complex nature of the non-Perron roots need not be imported from any separate Pisot theorem.

## 4. The offset identity has the correct phases and signs

Set

\[
\Delta=(p+r)^2-(q-1)^2,
\quad u_0=\frac{qr+p}{\Delta},
\quad u_1=\frac{p(p+r)-q(q-1)}{\Delta},
\quad u_{n+2}=u_n.
\]

Because `p>=1`, `r>=1`, and `0<=q<=p`, we have `p+r>|q-1|`, including the case `q=0`. Thus `Delta>0`. Both numerators are positive: `qr+p>0`, and

\[
p(p+r)-q(q-1)\ge p(p+r)-p(p-1)=p(r+1)>0.
\]

Direct substitution verifies

\[
(p+r)u_0+(q-1)u_1=q,
\qquad(q-1)u_0+(p+r)u_1=p.
\tag{6}
\]

Let `w_n=(u_n,u_(n+1),u_n)^T`. At even `n`, equation (6) is exactly the first-coordinate equation in `w_(n+1)=M w_n-q e_0`; at odd `n` it is the equation with reward `p`. The remaining two coordinates are the companion shifts. Therefore, for `W_n=sum_(k=1)^n c_k M^(n-k)e_0`,

\[
W_n=M^n w_0-w_n.
\tag{7}
\]

Multiplication by the left Perron vector `ell=(1,a,b)` and division by `beta^n` give

\[
\sum_{k=1}^n c_k\beta^{-k}
  =\ell w_0-\beta^{-n}\ell w_n.
\]

The periodic rightmost term tends to zero, proving `ell w_0=V` without any unverified inverse or eigenvector normalization. Multiplication of (7) instead by `1^T` gives

\[
VP_n-Q_n=u_0+u_1+u_n-u_1D_1(n)-u_0D_2(n).
\tag{8}
\]

For example, at `n=0` the right side reduces to `u_0+a u_1+b u_0=ell w_0=V`, so the initial slack is included correctly.

Both offset coefficients are positive and both discrepancies are at most one. Hence (8) gives the global bound

\[
VP_n-Q_n\ge u_n\ge\min(u_0,u_1)>0.
\tag{9}
\]

For `q<r`, the first inequality is strict. The weaker nonstrict first inequality is already sufficient in the stochastic branch. There is no need to assert strict stochastic mixing in order to prove strict exponent nonattainment.

The same identity bounds the slack above, because the two offsets and both discrepancies are bounded. Also

\[
P_{n+1}=pP_n+|\varphi^n(1)|\ge P_n+1,
\]

so `P_n -> infinity`, even for `p=1,q=0`. Dividing (8) by `P_n` proves `Q_n/P_n -> V`. Combining this limit with (9) makes the supremum exactly `V`, and (1) proves the stated theorem.

## 5. Adversarial questions resolved

1. **Was the nonincreasing theorem used outside its domain?** No. Both scalar branches are proved directly, and the word reduction is the complete ternary classification. The full monotone theorem is unnecessary here.
2. **Does a zero middle digit invalidate primitivity, the source, or offset positivity?** No. The cycle and self-loop remain; the source explicitly includes this case; every denominator and offset stays strictly positive.
3. **Is any finite computation extrapolated to all parameters or indices?** No. The only parameter split follows from exact identities and integrality. The quadratic chord bound applies on a continuous interval containing every admissible nonmonotone pair.
4. **Could the stochastic bound miss the final coordinate or a cumulative sign?** No. The third increment is `-D_2`, and both target discrepancies are explicit cumulative differences.
5. **Could an incorrectly shifted alternating reward change the result?** No. The source's even and odd length formulas match the convolution, and the two offset equations match the same phase convention.
6. **Could the finite-depth strict inequality leave the supremum smaller than the proposed limit?** No. Bounded slack and unbounded `P_n` give convergence to that limit.
7. **Does the argument promise a stronger uniqueness or priority result than it establishes?** No. It proves all ternary equality and strict finite nonattainment. External novelty requires its own assessment, and this support record creates no additional review identity or original-result count.

No mathematical repair to the audited blob is required.

## Disposition

**Independent persistent Agent20 ACCEPT** of exact proof `e239c4198963f0b7ef702f55c94ff86362111942`: every ternary simple Parry parameter, every index, both discrepancy regimes and the source's full bispecial/return input. Together with Agent74's separate exact mathematical review, the companion now has two persistent nonauthor mathematical acceptances. No count increment, external peer review or full Lean formalization is claimed.
