# Mahonian finite-testing bounds (Babson–Steingrimsson Q27)

**Status: complete negative original candidate, independent A/B and priority reviews pending; no verified increment.**

Source: Babson–Steingrimsson, [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), Question 27, [indexed p.31](https://borowiecki.dev/pdf/2612.05763#page=31), asks if a strict nonnegative integer open d-expression with Mahonian distribution at every n<=2d-1 is necessarily Mahonian. The source defines strict as at least one positive length-d coefficient (indexed p.29).

## Complete candidate

[A17 analytic counterexample](im-results/delayed-cycle-counterexample-agent17.md): for k>=3 set B=3k, L=k!(2k-2)!/2^(k-1)-1, D=15k+2. Explicit strict nonnegative integral open D-expression passes every distribution test through order 3L but fails at B(L+4)+1. Instance k=3: D=47, all n<=105 pass (proposed bound 93), failure by n=352. All coefficients are specified by local order comparisons, with contiguous coefficients 0/1/2 and positive one-dash coefficients at length D. Orientation fibers of disjoint high-pair markers have a type-cyclic dependency graph: below the cycle threshold each map is bijective, while every directed cycle causes a strict generating-polynomial defect at any q in (0,1), of the same sign on every fiber. A zigzag sequence of typed macroblocks realizes the cycle. No large exhaustive test or numerical approximation is used.

Consequently any universal finite-testing bound for the strict nonnegative open class grows at least exp(Omega(d log d)) along d=15k+2. The correct Mahonian mean holds for every length; the defect is in distribution.

[Exact witness/checker](sims/check_delayed_cycles.py): k=3 witness order 352, 117 marker pairs, 35 edges and one 35-cycle. PASS witness, nonnegative coefficients, fiber invariance, and exact small graph histogram identities. This checks the explicit construction, not the analytic universal short-test proof.

## Other questions from the source

Distinct from [Q7 higher-growth integrality](../vincular-pattern-integrality/README.md) (already internally verified) and [Q30 signed length-three positive representation](../mahonian-positive-representations/README.md) (complete affirmative candidate with independent review pending). Q31-33 remain open here.

## Review obligations

Independently verify the marker-fiber invariance, exact nonnegative expression, graph bijection and same-sign generating-polynomial defect, explicit witness, primary question/strictness scope, and literature priority. Two independent mathematical reviews required before incrementing the verified original count.
