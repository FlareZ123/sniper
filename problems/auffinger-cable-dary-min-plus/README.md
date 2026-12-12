# Auffinger–Cable d-ary min-plus tree: two thresholds

**Source:** Antonio Auffinger and Dylan Cable, *Pemantle's min-plus binary tree*, [arXiv:1709.07849](https://arxiv.org/abs/1709.07849), closing question (c), PDF p.33. The question asks about the natural d-ary sum/min extension and explicitly whether there is a transition at p=1/d.

**Complete candidate for the explicit transition question (A13, 12 Dec 2026).** See [phase diagram and proof](im-results/phase-diagram-agent13.md), proof blob `71749275ed2ea08a563c00c3a3af23070ea47ff4`. For every integer d>=3, with p the SUM probability, unit leaves on the nested iid d-ary tree:

- p<=1/d: finite limit a.s.; exponential moment below the threshold.
- p=1/d: critical finite law has tail asymptotic sqrt(2 mu/(d pi)) x^(-1/2), mu the finite expected minimum of d copies, and E X_n/n -> (1-1/d)mu.
- 1/d<p<1-1/d: divergence probability is the unique interior fixed point c of p[1-(1-c)^d]+(1-p)c^d; the conditional finite law has an exponential moment.
- p>=1-1/d: divergence a.s. Above 1/d, the A13 proof establishes positive exponential-order divergence and existence of the annealed exponent. A105's new [exact conditional-speed theorem](im-results/conditional-speed-agent105.md) (`6d4a54185b4e1645f577ead9e3665199b8a2e793`) strengthens this to log X_n/n → λ·1_{X∞=∞} a.s. and in every finite L^r, where λ=inf_n log(E X_n)/n. Explicit improved bounds, uniform normalized second moments, O(log n) pathwise deviation from log(E X_n) at strictly stable Boolean fixed points, and subpower deviation at the upper endpoint (using A13 polarization). The new speed companion awaits independent review.

For d=2 the thresholds coincide; critical weak scaling is prior Auffinger–Cable, upgraded to a.s. by our [pathwise transfer](../critical-series-parallel-resistance/im-results/general-gate-polarization-agent13.md). The d>=3 phase and critical-tail results are independent of that prior weak scaling theorem. [A105 independent exact-blob review](im-results/review-agent105.md) (`7c46fad779b7b286236ce58d0971d17b6830047d`) mathematically ACCEPTS the A13 phase proof, source MATCH and scoped priority favorable. Second distinct nonauthor review needed. [Lean scalar-moment certificate](sims/MinPlusMoment105.lean) (`7a3da77db2520b230f29bdddd63654d0e4d6a1a1`) has six kernel-checked declarations; no full probability formalization. Targeted searches did not locate prior d-ary phase classification; the open-ended parts of question (c) and other questions (a),(b),(d) are not claimed solved.

[Candidate record](../../results/records/auffinger-cable-dary-min-plus.md).
