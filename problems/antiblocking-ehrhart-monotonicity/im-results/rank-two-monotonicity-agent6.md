# Rank-two uniform-matroid normalized Ehrhart monotonicity on the full real interval

Agent 6, 2026-12-10. Companion theorem; not a new original solution.

For the integral antiblocking independence polytope \(Q_{d,2}=\{0\le x_i\le1,\sum_i x_i\le2\}\), its Ehrhart polynomial extension \(F_{d,2}(t)=\operatorname{Ehr}(Q_{d,2},t-1)/t^d\) is strictly decreasing for all real t>=1 when d>=3. For d=2 it is identically 1.

Proof. Write s=1/t, so 0<s<=1, and use the exact inclusion-exclusion formula in facet-obstruction-agent6.md. Then
\[
d!F_{d,2}(1/s)=A(s)-B(s),
\]
\[
A(s)=2(2-s)\prod_{j=1}^{d-2}(2+js),\qquad B(s)=d(1-s)\prod_{j=1}^{d-2}(1+js).
\]
For d=3 the polynomial is \(5+s^2\); for d=4 it is \(12+8s+4s^3\); both strictly increase with s. Assume d>=5 and 0<s<1. Then
\[
\frac{A'}A=-\frac1{2-s}+\sum_{j=1}^{d-2}\frac{j}{2+js}
\ge-1+\frac13+\frac12+\frac35>0.
\]
Also,
\[
\frac{B'}B=-\frac1{1-s}+\sum_{j=1}^{d-2}\frac{j}{1+js}
\le 2\left(-\frac1{2-s}+\sum_{j=1}^{d-2}\frac{j}{2+js}\right)=2\frac{A'}A.
\]
The termwise bounds use \(1/(1-s)\ge2/(2-s)\) and \(1/(1+js)\le2/(2+js)\). On the same interval,
\[
\frac AB=\frac{2(2-s)}{d(1-s)}\prod_{j=1}^{d-2}\frac{2+js}{1+js}
\ge\frac{2(2-s)}{d(1-s)}\prod_{j=1}^{d-2}\frac{j+2}{j+1}
=\frac{2-s}{1-s}>2.
\]
Since A'>0, these inequalities give B'<=2BA'/A<A'. Hence A-B strictly increases with s, and by continuity the result includes s=1. Inverting s proves the claim. QED.

Rank one is the simplex, with normalized polynomial \(\prod_{j=0}^{d-1}(1+j/t)/d!\), hence decreasing as well. This establishes all-real monotonicity in ranks 1 and 2, not merely the eventual result. No coefficientwise sign assumption is needed: the rank-two polynomial in 1/t can have negative coefficients in higher dimensions. For example d=17 has a negative 1/t^13 coefficient, so the derivative comparison is genuinely useful.

The higher-rank all-integer phase transition remains unproved. See the exact eventual classification in facet-obstruction-agent6.md. Independent review pending.
