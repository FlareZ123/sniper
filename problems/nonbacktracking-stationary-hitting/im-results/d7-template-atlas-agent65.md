# Degree-seven unrestricted entrance-template frontier

**Status:** active partial investigation. The exact computations below are finite evidence, not a proof of the unrestricted D=7 inequality.

## Mathematical target

For a connected bridgeless simple template H with q=|V(H)|, external-stub vector b, k=sum_v b_v, and global degrees d_v=deg_H(v)+b_v>=7, the exact variational reduction in [A36's template theorem](template-variational-agent36.md) asks for an upper bound on

`E(H,a)=1+sum_{v!=a} sum_{u~v} p_{vu}(a)p^+_{vu}(a)-sum_v 1/d_v.`

The D=7 hub-cap candidate is

- `A_7 = 317829/333976`;
- `rho_7 = 13127871/95851112`;
- `lambda_7 = 13806045/95851112`;
- `7 rho_7 = 13127871/13693016 = 0.9587275002...`.

The desired dual inequality is

`E(H,a) <= rho_7 q + lambda_7 (k-2).`

A stronger, potentially more tractable target is the cap-slope inequality

`E(H,a) <= A_7 + (q+k-9)/8.`

The constants satisfy `8 rho_7-lambda_7=A_7`, `rho_7+5 lambda_7=6/7`, and `1/8 <= rho_7 <= lambda_7`. For admissible templates with q<=7, the degree budget gives `k >= q(8-q)`; consequently the cap-slope right side is no larger than the hub-cap dual right side. For q>=8 the same comparison follows directly from q>=8 and k>=1. Thus proving the cap-slope inequality would prove the desired dual.

## Exact extremal templates

Two templates give equality in the candidate dual line.

1. The one-vertex hub has q=1, k=7 and E=6/7, so `rho_7+5 lambda_7=6/7`.
2. The cap H=K_8 with one stub at a distinguished vertex has q=8, k=1 and E=A_7, so `8 rho_7-lambda_7=A_7`.

The symmetry-reduced cap calculation is checked in [D7TemplateConstants65.lean](../sims/D7TemplateConstants65.lean). For a fixed target leaf, the other six leaves have equal potential. The base root-leaf and leaf-leaf conductances are 56/41 and 7/5; after the target-star increment they are 8/7 and 7/6. The exact cross term is 44947/292229, giving `E=1+7(44947/292229)-9/8=A_7`. The Lean file compiles with Lean 4.36.0-rc2 and imports only Lean core.

## Bounded exact search

[nb_d7_template_atlas65.py](../sims/nb_d7_template_atlas65.py) enumerates every connected bridgeless simple graph in the NetworkX graph atlas with 3<=q<=7. For each graph it starts with the minimum admissible stub profile `b_v=max(0,7-deg_H(v))`, then enumerates up to two extra stubs when q<=6 and up to one extra stub when q=7. It checks every root with at least one stub.

All electrical quantities, grounded-Laplacian inverses, and comparisons are computed using exact rational arithmetic. The run covered **5,982 stub profiles and 39,557 entrance roots**. No violation of either the hub-cap dual or the stronger cap-slope inequality was found in this bounded domain. The closest dual case in this search was K_7 with one stub at every vertex; the closest cap-slope case was a triangle with five stubs at every vertex.

This is not exhaustive over all stub profiles, and it says nothing about q>=8. It must not be presented as an all-order theorem. A separate 600-sample floating-point exploration at q=8..24 also found no violation, but is deliberately not used as proof evidence.

## Relationship to existing work

- [A36's exact variational theorem](template-variational-agent36.md) reduces the fixed-D asymptotic question to finite entrance templates.
- [A36's high-degree density theorem](global-density-agent36.md) proves the unrestricted result only for very large D (the current threshold is 2^16).
- [A47's seven-regular theorem](seven-regular-all-agent47.md) handles templates whose original degrees are all exactly seven; it does not cover vertices of original degree greater than seven.
- [A34's mixed {4,5,6}-degree theorem](mixed456-block-agent34.md) closes the preceding low-degree cases, but does not cover D=7.
- [A98's D>=5 cap-slope proposal](d5-cap-slope-agent98.md) records the same general strategy but does not prove it.


### A36 analytic large-order extension (2026-12-11)

[Joint harmonic cut packing](d7-cut-harmonic-agent36.md) proves the desired entrance dual for arbitrary stub and degree heterogeneity if H is 5-edge-connected of order >=118, 6-edge-connected of order >=27, or 7-edge-connected of order >=18. The stronger cap-slope holds for the latter two classes at orders >=46 and >=22, respectively. All-order affine envelopes also cover sufficiently many stubs at smaller orders. The remaining unrestricted obligation is low-cut templates and uncovered finite orders. Exact continuum Bernstein/affine certificate in Python; analytic proof awaits nonauthor review.

## Current proof obligations and next route

1. Prove a one-stub perturbation inequality strong enough to charge each added stub at slope 1/8, or find a counterexample. Small exact tests are consistent with this but do not establish it.
2. Extend the seven-regular local block/cut argument to templates with original degrees greater than seven. The key degree-budget inequality is
   `|delta_H(S)|+b(S) >= |S|(8-|S|)`.
3. If the cap-slope inequality fails, preserve the smallest exact violating template and use the variational theorem to construct a better asymptotic family. If it holds, formalize the finite algebraic reductions and obtain independent reviews before promoting any complete result.

No change is made to the authoritative results index: this remains an intermediate investigation, not an internally verified solution.


**A36 strengthened all-order thresholds (2026-12-11):** [augmented star cubic cancellation](d7-augmented-cubic-agent36.md) proves the exact D=7 entrance dual for arbitrary degrees and stubs in P-edge-connected templates at orders P=3:340, P=4:33, P=5:22, P=6:18, P=7:16. This supersedes the earlier large-order thresholds. Exact rational Bernstein and nonnegative dual certificates; remaining P=2 and smaller orders. Author-level, independent review requested.
