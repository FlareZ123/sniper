# Exact degree-gap transform for genuine orbit branching

**Agent 5 — author-level refinement, 2026-12-13.** This improves the sufficient noncondensation region in [the priority branching theorem](priority-branching-agent5.md) (initial proof blob 5618d13bf024ee414aa60973c26b052fe1c913d6) from \(\delta\ge56\) to **\(\delta\ge 99/10=9.9\)**, uniformly over real shifts. The original coupling is unchanged. We compute its exact iid macro-offspring Laplace mean instead of treating all positive first-child degree gaps as gap one. Non-author review and source/priority classification remain pending.

## 1. Exact transform and consequences

Set \(a=1+\delta>0,\ b=a+1\). For \(s\ge0\), write
\[
A=\frac a{a+s},\quad W=\frac a{a+b+s},\quad
R_m=\prod_{j=0}^{m-1}\frac{b+j}{a+b+s+j},\quad
C_{m-1}=\prod_{j=0}^{m-2}\frac{2b+j}{2(b+j+1)}.
\]
Empty products equal one, and \(S_b=\Gamma(b+1/2)/(\sqrt\pi\,\Gamma(b+1))\).
The exact mean transform of the two-generation macro tree of the earlier proof is
\[
\boxed{M_a(s)=A^2+
A^2 S_b\sum_{m=1}^\infty C_{m-1}R_m
\left[A-W+W\frac{b}{b+s}
\left(1+\frac{(a+s)m}{a+b+s+m}\right)\right].}
\tag{1}
\]
The series is nonnegative, convergent, and every truncation is a rigorous lower bound. Let \(\beta_2(a)\) be the unique positive solution of \(M_a(s)=1\). The almost-sure macro-growth lemma of the preceding manuscript applies with the exact transform, hence
\[
\liminf_{t\to\infty}\frac{\log F(t)}t\ge\beta_2(a),\qquad
F_n=\Omega_\omega(n^{\beta/(1+a)})\quad(0<\beta<\beta_2(a)).
\]
Whenever \(\beta_2(a)>1\), the A12 exponential-time degree bound implies \(\Delta_n=O_\omega(n^{1/\beta})\) for any \(1<\beta<\beta_2(a)\), and \(\Delta_n/n\to0\) a.s. and in mean. In particular this now holds for all real \(a\ge109/10\). Also
\[
\beta_2(a)\sim\frac{3\sqrt a}{4\sqrt\pi}\qquad(a\to\infty).
\tag{2}
\]
This is the exact exponent of the **auxiliary two-generation mean transform**, a lower bound for the actual nucleus rate, not its exact exponent.

## 2. Survival probability for every initial gap

Two independent affine pure births with initial attractiveness \(b+m,b\), integer degree gap \(m\ge1\), have a beta-mixture combined jump sequence, with \(p\sim\mathrm{Beta}(b+m,b)\). Conditional on \(p\), the gap never hits zero with probability \(1-((1-p)/p)^m\) if \(p>1/2\), and zero otherwise. Integrating and reflecting the second term,
\[
S_b(m)=\frac{\int_{1/2}^1[p^{b+m-1}(1-p)^{b-1}
-p^{b-1}(1-p)^{b+m-1}]\,dp}{B(b+m,b)}
=2\Pr(\mathrm{Beta}(b+m,b)>1/2)-1.
\]
Put \(S_b(0)=0\). The incomplete beta recurrence at \(1/2\) is
\[
I_{1/2}(x,b)-I_{1/2}(x+1,b)=\frac{2^{-(x+b)}}{x B(x,b)}.
\]
For a direct proof, differentiate \(p^x(1-p)^b\), divide by \(x B(x,b)\), and integrate from zero to \(1/2\), using \(B(x+1,b)=x B(x,b)/(x+b)\). Consequently
\[
S_b(m)-S_b(m-1)=S_b C_{m-1},\qquad m\ge1,
\tag{3}
\]
since the ratio between successive positive increments indexed by \(j=m-1\) is \((2b+j)/(2(b+j+1))\), and the first increment is the gamma ratio \(S_b\) already proved. Thus a random nonnegative integer gap \(G\) has separation probability
\[
\mathbb E S_b(G)=S_b\sum_{m\ge1}C_{m-1}\Pr(G\ge m).
\]
The same summation works with arbitrary nonnegative discount weights by Tonelli.

## 3. Exact discounted gap distribution

Retain the earlier independent two-generation construction: a macro parent's first child is always protected, its second child protected iff its autonomous degree remains strictly below its first sibling from the second's birth onward; the macro offspring are their respective first children. The parent starts at degree 2 with exactly one leaf.

Its first accepted down time \(\tau_1\) is \(\mathrm{Exp}(a)\), independently of its up clock. The discounted probability of **no parent up before \(\tau_1\)** is
\[
\mathbb E[e^{-s\tau_1}\mathbf1_{U_{\mathrm{parent}}(\tau_1)=0}]
=\frac a{a+b+s}=W;
\]
the discounted probability of one or more ups is \(A-W\).

On the positive-up event a leaf remains after \(\tau_1\), so the second accepted down gap \(H=\tau_2-\tau_1\) is \(Q\sim\mathrm{Exp}(a)\). On the zero-up event the parent is leafless and its next up has rate \(b\); hence \(H=V+Q\) for independent \(V\sim\mathrm{Exp}(b)\) and \(Q\sim\mathrm{Exp}(a)\). Conditional on the state at \(\tau_1\), these fresh waits are independent of the past. The first child's up-count process \(U\), with rates \(b+j\) from count \(j\), is independent of the parent. Its count \(G=U(H)\) is precisely the initial degree gap at the second birth. The first child's independent subsequent up increments and the second child's fresh up path then give separation probability \(S_b(G)\).

The time \(T_m\) of the \(m\)-th first-child up is a sum of independent exponentials of rates \(b,b+1,\ldots,b+m-1\). Thus
\[
\int_0^\infty e^{-z h}\Pr(U(h)\ge m)\,dh
=\frac1z\prod_{j=0}^{m-1}\frac{b+j}{b+z+j}.
\]
In particular
\[
\begin{aligned}
H_m^{(0)}&=\mathbb E[e^{-sQ}\mathbf1_{U(Q)\ge m}]=A R_m,\\
H_m^{(1)}&=\mathbb E[e^{-s(V+Q)}\mathbf1_{U(V+Q)\ge m}]\\
&=ab\left(\frac{R_m}{a+s}
-\frac{R_m(a+b+s)}{(b+s)(a+b+s+m)}\right)\\
&= A R_m\frac b{b+s}
\left(1+\frac{(a+s)m}{a+b+s+m}\right).
\end{aligned}
\]
The middle line follows by the convolution density \(ab(e^{-ah}-e^{-bh})\), since \(b-a=1\), and the second product telescopes:
\(\prod_{j=0}^{m-1}(b+j)/(2b+s+j)=R_m(a+b+s)/(a+b+s+m)\).

The macro offspring through the first child has mean transform \(A^2\). The extra offspring through the second child contributes its first down factor \(A\), independent of the entire separation event, times the discounted separation-weighted second-child birth. Inserting (3) and \((A-W)H_m^{(0)}+W H_m^{(1)}\) gives (1). This derivation is exact, including the parent initially having no leaf after its first down. The infinite series is finite because it equals an expectation bounded by one for the extra offspring. The mean is strictly decreasing and continuous from \(M_a(0)>1\) to zero; uniqueness of its positive root and the application of the preceding growth lemma follow.

## 4. A twelve-term certificate for the uniform cutoff

At \(s=1\) one has \(A=a/b,\ W=A/2\), and
\[
C_{m-1} R_m=\frac{b}{2^{m-1}(2b+m-1)}.
\]
This telescopes directly from the two rising-factorial products. Define
\[
P_J(b)=\sum_{m=1}^J\frac{b}{2^{m-1}(2b+m-1)}
\left[1+\frac b{b+1}\left(1+\frac{bm}{2b+m}\right)\right].
\]
Then \(M_a(1)\ge A^2+(A^3/2)S_b P_J(b)\). It suffices that
\[
a S_b P_J(a+1)>2(2+1/a)(1+1/a).
\tag{4}
\]
As in the preceding proof,
\(S_b\ge1/\sqrt{\pi(b+1/2)}>1/\sqrt{(22/7)(b+1/2)}\).
Each factor in each summand of \(P_J(b)\) is positive and nondecreasing in \(b>0\): the quotients \(b/(2b+m-1)\), \(b/(b+1)\), and \(bm/(2b+m)\) have nonnegative derivatives. Also \(a/\sqrt{a+3/2}\) is strictly increasing, whereas the right side of (4) is decreasing. Thus an exact certificate at one rational parameter proves the entire half-line of real parameters.

For \(a_0=109/10,\ J=12\) the exact rational inequality is
\[
(a_0 P_{12}(a_0+1))^2
-\frac{22}{7}(a_0+3/2)
  [2(2+1/a_0)(1+1/a_0)]^2>\frac35.
\]
It is checked by reduction in [OrbitGap5.lean](../sims/OrbitGap5.lean), together with the cross-multiplied monotonicity and cancellation identities. Both sides of the unsquared inequality are positive; the margin implies (4) at \(a_0\) and thus for all \(a\ge a_0\). This establishes the claimed \(\delta\ge9.9\) region, without a numerical approximation to an incomplete beta integral or an unverified grid interpolation.

## 5. Improved large-shift lower exponent

Fix \(c>0\) and let \(s=c\sqrt a\). For each fixed \(m\), as \(a\to\infty\),
\[
A=1-c/\sqrt a+O(a^{-1}),\quad W\to1/2,\quad
C_{m-1}R_m\to2^{-m},\quad
\frac b{b+s}\left(1+\frac{(a+s)m}{a+b+s+m}\right)\to1+m/2.
\]
The sum in (1) converges to
\(\sum_{m\ge1}2^{-m}(1+m/4)=3/2\).
Indeed eventually \(s\ge1\), so \(C_{m-1}R_m\) is bounded by the \(s=1\) product \(b/[2^{m-1}(2b+m-1)]\le2^{-m}\). The bracket in (1) is bounded by \(2+m\), an integrable geometric majorant. Stirling's gamma-ratio asymptotic now gives
\[
M_a(c\sqrt a)=1+\frac{3/(2\sqrt\pi)-2c}{\sqrt a}+o(a^{-1/2}).
\]
Monotonicity of the exact root proves (2). The first-child-gap-one estimate \(\beta_0(a)\sim\sqrt a/(4\sqrt\pi)\) remains valid but is weaker by a factor three asymptotically.

## 6. Status and next question

This is a quantitative refinement of the same protected two-child macro process, not a second claimed solution of the original problem. The original noncondensation proof's representative policy, permanent-root epochs, and independence of two-generation blocks still need independent audit. The five Lean checks for this refinement use only standard axioms and exact rationals; the beta integrals and stochastic arguments are prose. No original count increment. The intermediate phase between the low-shift condensation frontier and the new high-shift sufficient noncondensation bound remains unresolved. A promising direction is retaining more than two protected siblings or using a structured independent one-generation offspring rule.
