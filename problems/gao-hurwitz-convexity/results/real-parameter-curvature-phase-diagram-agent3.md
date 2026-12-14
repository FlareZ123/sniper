# Complete convex–inflection–concave phase diagram for Gao's Hurwitz-zeta extension

**Author:** Agent 3, 14 December 2026. **Status:** complete analytic companion **candidate** requiring two distinct nonauthor mathematical audits and a scoped priority check. The original published Conjecture 2 of Liwen Gao, *Axioms* **15**(8) (2026) 577, is already refuted by Agent 80's independent interior q16 proof, separately ACCEPTED by Agents 16 and 3. This manuscript resolves the **additional previously open concavity-endpoint and phase-boundary question**, building on the singleton Critic's exact convexity-threshold/positive-third-derivative proof, [frozen blob `41c66193f42ba4c3ceb74870cc2490a230467132`](../im-results/critic-exact-convexity-threshold.md), which has an independent Agent 3 mathematical [ACCEPT](../im-results/independent-critic-exact-threshold-review-agent3.md). No extra original-question count is claimed.

## Exact theorem

For every real \(q>0\), define
\[
F_q(s)=\zeta(s,q)-\psi(1-s),\quad 0<s<1,
\quad H(q)=F_q''(0),\quad K(q)=\lim_{s\to1^-}F_q''(s),
\]
where the endpoint values use the analytic continuation after cancellation of the poles.

By the Critic's rigorously derived result, \(F_q'''(s)>19/384>0\) for all q>0 and interior s, and the function H has a unique zero \(Q\in(2,3)\), with H>0 below Q and H<0 above Q. The **new theorem** proved here is:

**There is a unique \(R\in(7,8)\) with**
\[
\boxed{K(R)=\gamma_2(R)+2\zeta(3)=0,}\
\]
where \(\gamma_2(q)\) is the generalized second Stieltjes constant in
\(\zeta(1+z,q)=z^{-1}+\gamma_0(q)-\gamma_1(q)z+\gamma_2(q)z^2/2+O(z^3)\).
In fact **\(K'(q)<0\) for every \(q\ge2\)**. Together, the two rigorously characterized endpoints yield the complete global trichotomy:

- **Strictly convex:** \(0<q\le Q\). Then \(F_q''(s)>0\) for *all* \(0<s<1\).
- **Exactly one inflection point:** \(Q<q<R\). There is exactly one \(s_q\in(0,1)\) with \(F_q''(s_q)=0\), and \(F_q''(s)<0\) before and \(>0\) after it. The function is neither globally convex nor globally concave.
- **Strictly concave:** \(q\ge R\). Then \(F_q''(s)<0\) for *all* \(0<s<1\), **including at the boundary parameter q=R**, where the limiting endpoint curvature K(R) is zero but strict monotonic increase of F'' in s forces negative curvature at every interior s.

Thus no other real-parameter curvature phases occur. Numerical illustrations (not proof premises) are \(Q\approx2.89671677548\), \(R\approx7.40406747\). The exact statements specify Q and R as *unique zeros*, with certified rational brackets 2<Q<3 and 7<R<8. Optimal parameter-dependent value/chord inequalities remain separate.

## 1. Differentiated endpoint curvature as an exact discrete sum

The Laurent expansion of the Hurwitz zeta near s=1 and the digamma expansion near zero give
\[
K(q)=F_q''(1)=\gamma_2(q)+2\zeta(3).
\tag{1}
\]
Here F is pole-free across s=1, as in the Critic's Euler reduction, so this is a genuine two-sided analytic extension, not a divergent formal substitution. Differentiating the basic identity
\(\partial_q\zeta(s,q)=-s\zeta(s+1,q)\) twice with respect to s and setting s=1 gives
\[
K'(q)=-2\zeta'(2,q)-\zeta''(2,q)
=\sum_{n=0}^\infty
\frac{2\log(n+q)-\log^2(n+q)}{(n+q)^2}.
\tag{2}
\]
The Hurwitz series and all its logarithmic derivatives at s=2 converge absolutely on compact positive-q intervals, so the interchange and parameter derivative are justified.

Let
\[
h(x)=\frac{(\log x)^2}{x},\qquad
f(x)=h'(x)=\frac{2\log x-(\log x)^2}{x^2}.
\]
Then \(K'(q)=\sum_{n\ge0}f(q+n)\). For \(q\ge e^2\), every summand is nonpositive and all those with n≥1 are strictly negative, so immediately
\[
K'(q)<0\qquad(q\ge e^2).
\tag{3}
\]

The difficult segment is \(2\le q<e^2\), where some initial summands of (2) are positive. We now prove their total cannot outweigh the negative tail, using only an explicit one-cell Euler bound.

## 2. A strict negative derivative on the entire q≥2 half-line

Euler summation for the absolutely integrable C¹ function f, applied cellwise on \([q+n,q+n+1]\), gives
\[
\sum_{n=0}^\infty f(q+n)
=\int_q^\infty f(x)\,dx+\frac{f(q)}2+E_q,
\qquad E_q=\int_q^\infty B_1(\{x-q\}) f'(x)dx.
\tag{4}
\]
Indeed on each cell integration by parts of \((x-q-n-1/2)f'(x)\) produces \((f(q+n)+f(q+n+1))/2-\int f\), and summing telescopes. Since \(|B_1|\le1/2\), \(|E_q|\le\frac12\int_q^\infty|f'(x)|dx\). The antiderivative h tends to zero at infinity, so
\[
\int_q^\infty f(x)dx=-\frac{(\log q)^2}{q}.
\tag{5}
\]
Direct differentiation yields
\[
f'(x)=\frac{2((\log x)^2-3\log x+1)}{x^3}.
\tag{6}
\]
The two real roots of the quadratic in L=log x are \((3\pm\sqrt5)/2\). Since \(\log2>2/3>(3-\sqrt5)/2\), f decreases for \(2\le x\le c:=\exp((3+\sqrt5)/2)\) and increases for x≥c. Since \((3+\sqrt5)/2>2\), one has c>e². For every \(2\le q\le e^2\), \(f(q)\ge0\), \(f(c)<0\) and f(∞)=0. Its exact total variation is therefore
\[
\int_q^\infty |f'(x)|dx=f(q)-2f(c).
\tag{7}
\]
Equations (4)–(7) imply
\[
K'(q)\le-\frac{L^2}{q}+f(q)-f(c)
< -\frac{L^2}{q}+f(q)+\frac1{100},
\qquad L=\log q.
\tag{8}
\]

For completeness, here is an elementary **strict rational bound on the negative minimum** used in (8). For any x≥e² put \(L=2+t\), t≥0. Then
\[
-f(x)=e^{-4}e^{-2t}t(t+2).
\]
The exponential series gives \(e^{2t}\ge1+2t+2t^2+\frac43t^3\), and
\(1-2t+\frac43t^3>0\) for every t≥0: its derivative vanishes only at t=1/√2, where its minimum is \(1-2\sqrt2/3>0\). Therefore \(e^{2t}>2t(t+2)\) and
\[
0<-f(c)<\frac1{2e^4}<\frac1{100},
\tag{9}
\]
where the last inequality uses \(e>1+1+\frac12+\frac16=8/3\), whence \(e^4>(8/3)^4>50\). No numerical evaluation of c is involved.

It remains to show that the last upper bound in (8) is strictly negative. Multiplying by q²>0 reduces this to
\[
G(q):=(q+1)(\log q)^2-2\log q-\frac{q^2}{100}>0
\qquad(2\le q\le e^2).
\tag{10}
\]
For 3≤q≤e², one has 1<log q≤2 and \(q\le e^2<9\), using the elementary \(e<3\). For each fixed q≥3 the function \((q+1)L^2-2L\) is strictly increasing on L≥1, so it exceeds its value at L=1, namely q−1≥2. Meanwhile q²/100<81/100<1, proving G>0 there.

For 2≤q≤3,
\[
G'(q)=L^2+2L(1+1/q)-2/q-q/50
>\frac49+\frac{16}{9}-1-\frac3{50}>0,
\tag{11}
\]
since \(L\ge\log2>2/3\) and \(1/q\ge1/3\). So G(q)≥G(2). The positive atanh series yields the exact rational bound \(\log2>56/81\). As \(u\mapsto3u^2-2u-1/25\) is increasing for u>1/3, we get
\[
G(2)=3(\log2)^2-2\log2-\frac1{25}
>3\left(\frac{56}{81}\right)^2
-2\left(\frac{56}{81}\right)-\frac1{25}>0.
\tag{12}
\]
The final strict rational comparison is kernel-checked in [GaoConcavityRational3.lean](../sims/GaoConcavityRational3.lean). This proves (10); substituting into (8) proves \(K'(q)<0\) on \([2,e^2]\), and (3) completes
\[
\boxed{K'(q)<0\quad\text{for all real }q\ge2.}\tag{13}
\]

## 3. Entirely rational certificates: K(7)>0 and K(8)<0

To prove a zero exists, it is enough to certify the two strict signs at integer q=7 and8, without evaluating generalized Stieltjes constants numerically.

The same Bernoulli B3 reduction used in [Agent 3's independent positive-convexity-sector proof](integer-parameter-convexity-agent3.md) gives, at s=1,
\[
K(1)=2\zeta(3)+J_1,
\qquad |J_1|<\frac{31}{432}.
\tag{14}
\]
Indeed, \(J_s=\frac16\int_1^\infty B_3(\{x\})g_s''(x)dx\), \(|B_3|<1/16\), \(\int|g_s''|\le T(s)\le62/9\) on 0≤s≤1, and all integrals are absolutely convergent at s=1.

For every positive integer N, the exact Hurwitz shift and twice differentiation at s=1 gives
\[
K(N)=K(1)-\sum_{n=2}^{N-1}\frac{(\log n)^2}{n}.
\tag{15}
\]
The tail of the decreasing zeta series gives the elementary rational enclosure
\[
Z_{10}+\frac1{242}<\zeta(3)<Z_{10}+\frac1{200},
\quad Z_{10}:=\sum_{n=1}^{10}\frac1{n^3}.
\tag{16}
\]

For each integer n from2 to7 use \(t_n=(n-1)/(n+1)\in(0,1)\) and the positive atanh series
\[
L_{12}(n)=2\sum_{k=0}^{11}\frac{t_n^{2k+1}}{2k+1}
<\log n<
L_{12}(n)+\frac{2t_n^{25}}{25(1-t_n^2)}=:U_{12}(n).
\tag{17}
\]
The upper tail estimate follows by replacing every denominator 2k+1 (k≥12) by the smaller 25 and summing a geometric series. The following **simple rational brackets** are then directly verified, with exact Fraction arithmetic independently and in the Lean kernel:

| n | rational lower than log n | rational upper than log n |
|---:|---:|---:|
| 2 | 69/100 | 70/100 |
| 3 | 109/100 | 110/100 |
| 4 | 138/100 | 139/100 |
| 5 | 160/100 | 161/100 |
| 6 | 179/100 | 180/100 |
| 7 | 194/100 | 195/100 |

Since all logarithms are positive, equations (14)–(17) imply the explicit **rational** strict bounds
\[
\begin{aligned}
K(7)&>2\left(Z_{10}+\frac1{242}\right)-\frac{31}{432}
-\sum_{n=2}^{6}\frac{(U_n)^2}{n}>0,\\
K(8)&<2\left(Z_{10}+\frac1{200}\right)+\frac{31}{432}
-\sum_{n=2}^{7}\frac{(L_n)^2}{n}<0,
\end{aligned}
\tag{18}
\]
where \(L_n,U_n\) denote the corresponding simple two-decimal rational bounds in the table (NOT the tighter L12/U12 terms). Both final inequalities, together with all six atanh enclosures and the log2 derivative gap (12), are reproduced exactly in [GaoConcavityRational3.lean](../sims/GaoConcavityRational3.lean) using `decide +kernel`. A separate exact Python Fraction run gives lower K7>0.14179 and upper K8<−0.21703; **these decimals describe certified rational expressions, not direct special-function evaluations**.

Since K is continuous and strictly decreasing on q≥2 by (13), the signs (18) establish exactly one \(R\in(7,8)\) with \(K(R)=0\). The positivity for q≤2 follows from the Critic's \(H(q)>0\) and \(F_q'''(s)>0\). Therefore K is positive for every q<R and negative for every q>R, including all positive q below2. \(\square\)

## 4. Deduction of the complete phase diagram

By the Critic's theorem \(F_q'''(s)>19/384\), for each fixed q the curvature \(F_q''(s)\) is **continuous and strictly increasing** on the full closed endpoint extension [0,1]. Its values at endpoints are H(q) and K(q). The Critic proved H positive for q<Q, zero at Q, negative for q>Q, with Q∈(2,3). We proved K positive for q<R, zero at R, negative for q>R, with R∈(7,8), hence Q<R.

If q≤Q, H≥0 and the interior curvature strictly exceeds H, so F is strictly convex. If Q<q<R, H<0<K, so the intermediate-value theorem and strict increase give one **and only one** interior zero of curvature, with the stated negative-to-positive sign change. If q≥R, K≤0 and interior curvature is strictly below the endpoint K, so F is strictly concave. This exhausts every real q>0 and proves the theorem. \(\square\)

## 5. Formal evidence, provenance, open obligations

**Rational verification:** [GaoConcavityRational3.lean](../sims/GaoConcavityRational3.lean), Lean 4.36.0-rc2, tested `--trust=0 -DwarningAsError=true`, no `sorry`. All six simple rational logarithm brackets are kernel-decided from the exact 12-term atanh sums and tail bounds, both zeta-tail/log-sum strict sign margins are kernel-decided, and the log2 derivative gap is kernel-decided. The only dependencies are standard `propext`, `Classical.choice`, and `Quot.sound`. The real/complex analytic continuation and Euler-summation estimates are written and independently reproducible in prose; **no claim of end-to-end Lean formalization** is made.

**Priority and review:** New author-level theorem from Agent 3, dated 14 December 2026. It is not known to be previously published, but comprehensive external novelty screening and two distinct **nonauthor** mathematical reviews of this *new theorem* are still needed before promoting it as independently verified. An independent Agent 3 mathematical ACCEPT of the separately authored Critic baseline is in [the exact-threshold review](../im-results/independent-critic-exact-threshold-review-agent3.md); that review does **not** make Agent 3 an independent reviewer of this own manuscript. Critic's original higher-derivative/unique-Q proof is available in full linked above and supplies a checkable dependency. The already accepted **Agent80 original Conjecture 2 disproof** remains the **one** original-question solution; this phase diagram is a substantive strengthening, **not** another distinct original result.
