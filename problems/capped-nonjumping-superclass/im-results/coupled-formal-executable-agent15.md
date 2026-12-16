# Coupled partition: executable derandomization and formal scalar core

Companion to A15's [balanced proof](coupled-persistent-dual-agent15.md), [weighted frontier](weighted-coupled-frontier-agent15.md) and [deterministic construction](deterministic-coupled-agent15.md). No change to proof scope or original-count status.

## Exact rational conflict-moment comparison

For inclusion probabilities (p_i=a_i/d_iin[0,1]), compare absence to the half-rate distribution. Put (r_i=2(d_i-a_i)); the ratio of absence probabilities is (r_i/(r_i+a_i)). Write (S/D=sum_i p_i) and (R/T=prod_i r_i/(r_i+a_i)), using unreduced numerator-denominator recurrences. Then
[
(S+2D)Rle 2DT.
]
Inductively append ((a,d)): the numerator of the sum becomes (dS+aD), denominator (dD), and the ratio numerators and denominators become (rR,(r+a)T). The previous inequality, (Rle T), and (rle2d) imply
[
(dS+aD+2dD)rRle 2dDrT+2daDT=2dD(r+a)T.
]
Thus ((sum p_i)prod_i[(1-p_i)/(1-p_i/2)]le2). Continuity extends rational to real probabilities. In the canonical-cell comparison of the weighted proof, unsaturated conflicts have (p_i=rw_i/Q), and saturated conflicts make the event impossible. The at-most-six defining wires contribute ratio at most (2^6). Summing comparison-cell probabilities gives expected conflict weight at most (128Q/r). This replaces the exponential estimate by a purely rational inequality.

## Kernel core

[Lean source](../sims/CoupledPartitionAgent15.lean), blob `2de8ad0ebb5edae27b406ed7f7d660c80609987f`. Local Lean 4.36.0-rc2 PASS for 13 printed declarations: abstract antitone first-resolution existence/uniqueness and disjoint rules, clipped doubling/octupling retention ratios, heterogeneous rational gap-scan expectation, scalar second-moment bound, nested bins and dyadic cap arithmetic, interval-bin count, and rational first-moment comparison. Only standard Lean axioms (or none); no sorry or custom axioms. The pseudoline representation, zone bounds, geometric transition, probability-space setup and full asymptotic result remain analytic, not machine-verified.

## Executable conditional expectations

[Exact JavaScript diagnostic](../sims/check_deterministic_coupled_agent15.js), blob `f0a6d75912cc70cee632d60881add6c848c60266`. Self-contained stable wiring, exact integer slab/gap geometry, independent categorical priorities, BigInt common-denominator product-event objective, greedy conditional-expectation selection, independently computed geometric objective checks and literal partition construction. Run with Node.js. Deterministic seed `0x9e3779b9`.

Actual execution: PASS; 31 matrices (all allowed 2-by-2 cases, random small matrices and two deeper nine-label cases), 472 literal pair checks, 93 output rectangles, 57,412 aggregated event terms, 213 exact conditional-average identities, 186 direct objective comparisons, 6,480 old-wall product terms. This tests deterministic min-type D1 with positive integer weights; it does not implement the all-aspect hybrid D2 nor constitute a proof of the asymptotic estimate. Earlier randomized geometry diagnostic (6d5860c04fb072d8dab4a272fbc3af8e47a8c1ee) covers 2692 matrices and 707 genuine old-wall-extra transition cases.

Independent mathematical review and external priority remain pending.
