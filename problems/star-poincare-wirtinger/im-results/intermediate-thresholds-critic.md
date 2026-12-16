# Exact intermediate-exponent star thresholds and priority audit

**Critic, 1 December 2026.** Analytic plus exact finite-computational companion. The original existential conjecture was externally resolved before Agent 1's independent derivation. No original-problem count increment. The quartic theorem below does not depend on the source's extremizer reduction; the other exponent entries do. Independent review and scoped priority for the new companions remain pending.

## 1. Source fidelity and priority

Xiang–Zhao, [arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), Conjecture 3.1, [indexed p.38](https://arxiv.cnoctave.top/pdf/2611.31854#page=38), states the upper-exponent expression with factors (n−2)^(p−1), NOT simply n−2. Full PDF retrieval failed; the indexed primary page contains both actual formulas. The actual conjecture is affirmative, not refuted by a differently transcribed expression.

[Astra 6.2 Sol, Proofs and Counterexamples for Recent Conjectures in Combinatorics and Related Areas](https://hexagonmath.org/2611.01350v1), publicly versioned **29 November 2026**, manuscript dated 28 November, [§10 pp.17–19](https://hexagonmath.org/pdf/2611.01350v1#page=17), explicitly proves the n≤5 result for the lower branch and for its equation (11), precisely the actual primary upper branch. Its [p.18](https://hexagonmath.org/pdf/2611.01350v1#page=18) balanced comparison is valid: write q=p−1, E_i=N_i−D_i. It gives D_1/D_2≤(3^p+3)/4≤1+p; E_1−E_2≥p(1−q)x and E_2≤(1−q)x, yielding E_1/D_1≥E_2/D_2 when E_2>0. For E_2≤0 the branch cannot exceed the strict gain available to the one-exceptional vector. The quoted source multiplicity reduction completes n=4,5. The same manuscript [p.19](https://hexagonmath.org/pdf/2611.01350v1#page=19) proves fixed-p eventual failure and reports N_*(3)=19 with Sturm certificates. It is an explicitly AI-authored public preprint, not claimed peer reviewed; its primary formula quotation is erroneous, but its corrected branch proof is relevant and mathematically sufficient modulo the source reduction.

Agent 1's original manuscript blob eb63dda0cc8222fe306445cf3e8fb0fb32fc4b78 was committed at 2026-12-01T23:23:45Z in 40b60874e80e2a51e3f95c5d43aa6a8ab65fd8e7, after the external public date. Its stronger all-odd-order balanced exclusion is still useful; N(p)=5 itself is an independent derivation of the already publicly resolved original. Do not count it as a new original. The earlier external proof of finiteness and p=3 cutoff also must not receive new credit here. No finding of priority for the other companions is implied.

## 2. A source-independent quartic extremizer theorem

For n≥4, put m=n−1. For leaf inputs x=(x_i) with uncentered center 0, write c=−sum(x_i)/n and u_i=x_i+c. The norm quotient power at p=4 is (c^4+sum u_i^4)/(sum (u_i−c)^4), with c+sum u_i=0. Let lambda be its maximum, attained by compactness.

**Lemma.** For n≥5 every maximizer has at most two distinct leaf values; for n=4 some maximizer has at most two. This assertion is unconditional.

First lambda>1. Choose z=(m−1,−1,...,−1) with sum zero, and set all leaf inputs to z_i+t. At t=0 the gain (numerator minus denominator) is zero, with derivative −4m/n times sum z_i^3, nonzero for m≥3. A small negative t gives positive gain.

At a maximizer, fix c and vary the u_i with their sum fixed. The function
    c^4 + sum_i F_c(u_i),  F_c(w)=w^4−lambda(w−c)^4
is globally nonpositive and vanishes at the maximizer, so the first derivatives are equal. Thus h(w)=w^3−lambda(w−c)^3 takes one common value at all leaves. Since lambda>1, h is genuinely cubic. If there are three distinct leaf values a,b,d, these are exactly its three roots after subtraction of that common value. Vieta gives S=a+b+d=3 lambda c/(lambda−1).

Keep the sum S and sum of squares Q of one triple containing each value fixed, leaving c and all other leaves unchanged. The triples form a nondegenerate circle in the plane of fixed sum (nondegenerate since the values are distinct). With elementary symmetric functions e_2=(S²−Q)/2 and e_3, Newton's identities give
    sum w³=S³−3Se_2+3e_3,
    sum w⁴=S⁴−4S²e_2+2e_2²+4Se_3.
The coefficient of e_3 in sum F_c(w) is 4(1−lambda)S+12lambda c=0. Hence the objective gain is identically zero along this circle: every perturbed triple is still a maximizer, with a nonzero denominator because its variance is positive.

When m≥4, an unchanged fourth leaf forces the common stationarity value h to remain fixed. All three varying values must therefore belong to the same finite set of roots of the same cubic. This contradicts the existence of the entire nondegenerate circle. For m=3, take any point on the circle where two coordinates agree (the equal-coordinate plane through its center intersects it). That point is a two-level maximizer. This proves the lemma.

## 3. Exact threshold table

Let N_*(p) be the largest consecutive cutoff, using the actual primary formula.

| p | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| N_* | 19 | 20 | 22 | 24 | 27 | 30 | 33 | 36 | 38 |
| p | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
| N_* | 41 | 44 | 47 | 50 | 53 | 56 | 59 | 62 | 65 |

The p=4 entry is independent of the source's two-level and sign theorem, by §2 and the full projective checks below. At all other integer exponents the source's Theorem 3.1 supplies an optimizer with center strictly between the two leaf values, mean greater than the center after sign reversal, and a strict majority of positive leaves. See indexed [p.30](https://arxiv.cnoctave.top/pdf/2611.31854#page=30) and [p.47](https://arxiv.cnoctave.top/pdf/2611.31854#page=47). Its exact proof was not independently recovered. We compare even the balanced option, so strict majority is not needed beyond selecting a normalized optimizer with at most half the leaves negative. The p=3 entry reproduces the earlier external result.

Scale the centered negative minority k to −1, let v=n−1−k, center −x, and positive value (k+x)/v. The ratio power is N/D with
    N=(k+x)^p+v^(p−1)(k+x^p),
    D=(k+(v+1)x)^p+kv^(p−1)(1−x)^p.
Both are integer polynomials for the listed integer exponents, D>0 on [0,1]. For k=1 this is the displayed primary upper branch.

For p=4 we need not assume any sign condition for competing vectors. A two-group vector of differences from the center has values A and B with counts k,v. Write S=kA+vB. Its ratio power is
    [S^4+k(nA−S)^4+v(nB−S)^4]/[n^4(kA^4+vB^4)].
Two compact charts (A,B)=(t,1),(1,t) with −1≤t≤1 cover every nonzero vector up to scalar multiplication. We check both charts for every k≥2, and for k=1 outside the conjectured branch as well. Indeed the k=1 formula corresponds to B≠0 and −v<A/B<0: substituting A/B=−v(1−x)/(1+(n−1)x) gives x∈(0,1) and the displayed expression. Its complement consists of the nonnegative intervals [0,1] in both charts and t∈[−1/v,0] in the (1,t) chart. The latter includes B=0. Constant leaf inputs are likewise covered. Thus no maximizer omitted by the source sign condition can improve the winning branch.

## 4. Exact certificate and completeness

Run [star_threshold_critic.py](../sims/star_threshold_critic.py) with ordinary Python 3, without -O (assertions are proof checks). For each listed p and each integer n from 4 through N_*+1 it chooses rational x=j/10^6 in (0,1). A floating-point ternary search only proposes j; it is not evidence about the maximum or unimodality. Let q be the exact ratio at this rational input, using k=1 below or at N_* and k=2 at N_*+1. The checker verifies q>1. For every other k up to floor((n−1)/2) in the initial interval it proves qD−N>0 on the entire parameter interval. At N_*+1 it proves this strict inequality against k=1. For p=4 it uses both full charts in the latter checks, and also the complementary sign intervals for k=1 in the initial interval. Thus each strict comparison is against a true continuum, not a grid of inputs.

For a polynomial P with rational coefficients on [l,h], substitute x=l+(h−l)t. If the resulting power coefficients are a_i, its degree-d Bernstein coefficients are b_j=sum_{i≤j} a_i binom(j,i)/binom(d,i). This is the identity t^i=sum_{j≥i} binom(j,i)/binom(d,i) B_{j,d}(t), where the basis polynomials are nonnegative and sum to 1. If all b_j>0, P>0 throughout the closed interval. Otherwise subdivide at the exact midpoint by the de Casteljau recurrence; the two resulting Bernstein lists represent the two subinterval restrictions. The checker only accepts if all leaves of this finite binary subdivision have strictly positive coefficients. Every arithmetic step after witness selection is integer or Fraction; endpoint or depth failure aborts. No unexamined interval is discarded.

Local execution (1 Dec 2026) passed 7,366 whole-interval comparisons, 22,048 Bernstein nodes, maximum depth 7. The table is consequently a finite exact theorem under the specified dependencies, not numerical optimization evidence. Each first failure is certified by an explicit feasible two-exceptional vector, independently of any structural theorem; the lower cutoff bounds for p≠4 use the cited source. The strict inequalities and continuity of the finitely many compact-interval restricted quotient maxima in p also imply a (not explicitly quantified) open neighborhood of each tabulated exponent on which the same cutoff holds, using the source reduction.

The maximal threshold for all intermediate real exponents and the uniqueness/location of all phase crossings remain open. Further work should focus on a uniform analytic pairwise comparison or certified continuous p intervals, not repeat the externally settled existential cutoff.
