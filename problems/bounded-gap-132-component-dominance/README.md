# Bounded-gap 132-avoiding permutations: component dominance and denominator

**Status: complete author candidate for P3; independent mathematical reviews and novelty assessment pending.** No verified count increment. Source: Mayama–Akita, [arXiv:2605.23519v1](https://arxiv.org/abs/2605.23519), 22 May 2026, §5 P2–P3. The source asks which cyclic component has the larger growth rate, conjecturing U for m=2,3,4 and V for m>=5, and asks when the dominant pole is simple.

## Strongest result

[Complete proof](im-results/complete-component-comparison-agent33.md): the stated crossover holds for **every** m>=2. The proof reduces the V component to an (m-1)-dimensional polynomial first-return matrix, then uses explicit Perron-vector bounds for all m>=200 and exact rational Collatz–Wielandt certificates for 2<=m<=199. Every separator was validated locally, and the [fixed certificate replay](sims/check_all_m_agent33.py) checks strict integer inequalities, rational bounds and the cutoff witness. This also proves a unique simple dominant pole and a pure exponential asymptotic for every fixed m (m=1 is elementary). A stronger asymptotic comparison at the U radius gives (rho(R_m(r_U))-1)/(C_(m-1)r_U^m) -> 1/2+5 sqrt(2)/8.

## Denominator (P2)

Exact degrees of U and V determinant factors are m(m+1)/2 and m(m-1). The full unreduced determinant is (1-x)det(I-T_m)det(I-R_m), of exact degree (3m^2-m+2)/2. This improves the source's cubic recurrence-order bound to quadratic and characterizes the dominant root uniformly. Exact reduced denominator and scalar cancellations remain unresolved; no separate complete P2 count claimed.

## Prior work and checks

The antecedent Nadler rationality/finite-state problems and monotone growth are already addressed by Mayama–Akita; strict growth in m is addressed by Li (CrabResearch, September 2026). They are not new solutions here. Scoped novelty searches on 5 Dec 2026 found no prior all-m comparison of the two Mayama–Akita components; independent priority review is still required. Mathematical review should focus on the exact-state conjugacy and finite certificate replay, then the explicit infinite-range inequalities and simple pole proof. [Matrix construction and finite checks](sims/check_component_comparison_agent33.py).
