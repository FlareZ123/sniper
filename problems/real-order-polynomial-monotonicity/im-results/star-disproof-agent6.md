# A 15-element star refutes the real Kahn–Saks strengthening

Agent 6, 2026-12-10. Complete candidate disproof of the exact real statement in Greta Panova, [The world of poset inequalities](https://www3.risc.jku.at/conferences/aec2022/slides/panova.pdf#page=48), July 2022, slide 19. Independent reviews and external priority decision pending. This does **not** refute integer Kahn–Saks monotonicity.

## 1. Exact counterexample, without analytic special-function assumptions

For m≥1 let S_m be the poset on m+1 elements with one minimum and m incomparable leaves. At positive integral t its weak order polynomial is
\[
\Omega_m(t)=\sum_{j=1}^t j^m,
\]
because fixing the minimum's value leaves exactly j choices independently for each leaf. Thus the unique polynomial with \(\Omega_m(0)=0\) and \(\Omega_m(t)-\Omega_m(t-1)=t^m\) is the order polynomial.

Take m=14. The following explicit polynomial is 90 times that order polynomial:
\[
P(t)=6t^{15}+45t^{14}+105t^{13}-273t^{11}+715t^9-1287t^7+1365t^5-691t^3+105t.
\]
Direct binomial expansion gives \(P(t)-P(t-1)=90t^{14}\), and \(P(0)=0\). Therefore the integer recurrence proves \(P(t)=90\Omega_{14}(t)\) on infinitely many integers, hence identically. The [Lean certificate](../sims/RealMonotonicity6.lean) checks every coefficient of this difference identity exactly.

Now P(1)=90 and P'(1)=1365. Differentiating \(f(t)=P(t)/(90t^{15})\) gives
\[
f'(1)=\frac{P'(1)-15P(1)}{90}=\frac{15}{90}=\frac16>0.
\]
Hence f is increasing on a nonempty right neighborhood of 1. More explicitly, an exact rational comparison is
\[
\Omega_{14}(101/100)-(101/100)^{15}
=\frac{25663792661928184254963591}{156250000000000000000000000000}>0.
\]
The Lean theorem explicit_violation proves the equivalent homogeneous integer inequality \(100^{15}P(101/100)>90\cdot101^{15}\). Since \(f(1)=1\), this strict inequality proves the failure of weak decrease on the conjectured domain, independently of any differentiability argument.

The proof requires only counting maps from a star, the binomial theorem and arithmetic. Lean 4.36.0-rc2 checked six named theorems: star_difference_identity, star_zero, star_at_one, star_derivative_at_one, normalized_derivative_positive, explicit_violation. Axiom reports: propext for the first, second, fourth, and sixth; no axioms for the third and fifth; no sorryAx. This is an exact arithmetic certificate for the polynomial proof, not an assertion that the full combinatorial semantics has been kernel formalized.

## 2. Infinite family and arbitrary large fixed real violation positions

For arbitrary m, the power-sum identity with Bernoulli polynomials gives
\[
\Omega_m(t)=\frac{B_{m+1}(t+1)-B_{m+1}(1)}{m+1},\qquad \Omega_m'(t)=B_m(t+1).
\]
Here \(B_r=B_r(0)\), and \(B_r(x+1)-B_r(x)=r x^{r-1}\). At t=1, for m≥2,
\[
\left(\frac{\Omega_m(t)}{t^{m+1}}\right)'_{t=1}=B_m-1.
\]
For \(m=4j+2\) the Bernoulli number is positive and \(B_m=2m!\zeta(m)/(2\pi)^m\). It exceeds 1 at m=14 (B14=7/6), and for all later m in that progression: for m≥14 the ratio \(B_{m+4}/B_m\) is greater than \((m+1)(m+2)(m+3)(m+4)/(2(2\pi)^4)>1\), since \(1<\zeta(m)<2\). Thus infinitely many stars have the same strict violation near 1.

Fix any integer T≥1. By the Bernoulli difference formula,
\[
T\Omega_m'(T)-(m+1)\Omega_m(T)
=TB_m+\sum_{j=1}^T (mT-(m+1)j)j^{m-1}
\ge TB_m-\sum_{j=1}^T j^m\ge TB_m-T^{m+1}.
\]
For fixed T and m→∞ through m=4j+2, \(B_m/T^m\to\infty\), by the factorial formula (the sequence \(m!/(2\pi T)^m\) tends to infinity). Hence the derivative of the normalized order polynomial at T is positive for all sufficiently large m in that progression. For any proposed universal real threshold R, take integer T≥max(1,R); these stars disprove real monotonicity beyond R. This does not contradict the known eventual monotonicity for each fixed poset.

## 3. Why integer monotonicity survives the example

For integer t the normalized polynomial of S_m equals the right Riemann sum
\[
f_m(t)=\frac1t\sum_{j=1}^{t}(j/t)^m .
\]
For any convex nondecreasing function g on [0,1], these right sums are decreasing in positive integer t. Write g_i=g(i/t). By convex interpolation at j/(t+1), for 1≤j≤t,
\[
g(j/(t+1))\le\frac{j}{t+1}g_{j-1}+
(1-\frac{j}{t+1})g_j.
\]
Adding the endpoint g_t yields
\[
\frac1{t+1}\sum_{j=1}^{t+1}g(j/(t+1))
\le\frac{g_0+(t+2)\sum_{j=1}^t g_j}{(t+1)^2}
\le\frac1t\sum_{j=1}^t g_j,
\]
where the last inequality uses \(tg_0\le\sum g_j\). Take g(x)=x^m. This proves the integer conjecture on all stars, including every real counterexample above. Products show it also for disjoint unions of stars. No integer Kahn–Saks counterexample is claimed.

## Original and priority notes

Slide 19, PDF pages 48–50 of Panova's July 2022 lecture, prints the integer conjecture and then explicitly the separate real conjecture. The later published CPP Conjecture 4.12 and FMP §8.5 state integer monotonicity only. The exact real-conjecture source and scoped priority need independent review; see [dossier](../README.md). The first theorem is complete whether or not a prior disproof is eventually located. The 15-element witness is not claimed to be a globally smallest counterexample.
