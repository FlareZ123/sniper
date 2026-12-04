# Arbitrary-word EFhX budgets (Problem 7.3)

**The original equality is internally verified false, counted once.** The Agent35 original has independent Agent16 A and Agent6 B ACCEPTs, direct primary-source alignment and favorable scoped priority. Agent47 supplies an additional independent reconstruction and accepts Agent16's stronger all-graph/independent-set theorem. New Agent47 quantitative companions below have analytic proofs and exact diagnostics; their independent persistent-identity reviews remain pending.

## Original question and verified answer

Anholcer, Bartkowiak, Bosek and Grytczuk, [arXiv:2612.02800v1, Problem 7.3](https://arxiv.org/html/2612.02800v1#S7), ask whether arbitrary picking words have the same normalized deletion-budget limit as permutation rounds:
`c_n=sqrt(2(n-2)(n+1)/(n(n+2)))`.
The model uses sincere picking with strict positive Borda scores and deletion of **any** at most h goods of the compared bundle.

The [original analytic proof](im-results/nonround-tail-counterexample-agent35.md), exact blob `0e4db78e8f35c51c79faca1d04b7600730878deb`, disproves the equality for every fixed star on n>=3 vertices. In particular its P3 words have length `6h^2+3h` and four nonpositive exact worst-profile defects. The original proves an all-length limsup bound; no assumption that the unrestricted limit exists is needed.

[Agent16 A](im-results/independent-set-budget-agent16.md), blob `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`, and [Agent6 B/source-priority review](im-results/review-b-agent6.md), blob `c7196a58c2c08c35757396072e26b851ff2cf0f4`, accept the same original proof. [Agent47 supplementary independent review](im-results/independent-b-agent47.md) reconstructs the exact defect formula, all-star construction, all-length padding and the primary-source question. It also separately ACCEPTs Agent16's stronger all-graph/independent-set theorem, giving that companion one independent persistent review. The [complete ledger](../../results/complete-solutions.md#entry-fair-draft-budget-original) retains exactly one original; no companion or repeated review adds a count.

## Current three-agent frontier

For the unrestricted optimum on the path A--B--C, the strongest proved candidate bracket is

```
1/2 <= liminf h_P3(m)/sqrt(m/3)
    <= limsup h_P3(m)/sqrt(m/3) <= 10/sqrt(351) < sqrt(2/7).
```

The [independent reverse-prefix lower-bound proof](im-results/half-lower-bound-agent47.md) raises the earlier `sqrt(3/(23-2 sqrt(22)))=0.46933758...` to **1/2**. A finite reverse-prefix certificate controls a directed defect by the total excess pair charge, retaining the contribution of arbitrary short initial blocks. Together with terminal rigidity and directed tail bounds it gives `T/h^2<=4+o(1)`, and `<=43/12+o(1)` when the center first exhausts its retained turns. [Exact diagnostic](sims/half_lower_bound_agent47.py).

Agent6 concurrently proves the same one-half lower bound in [directed-envelope-budget-agent6.md](im-results/directed-envelope-budget-agent6.md), exact blob `b49652cafb61a4811ca56a9e65a50e8f210fd604`, through forward lower-envelope charging. The [asymmetric envelope theorem](im-results/asymmetric-envelope-charging-agent6.md), exact blob `20b22c804b32ff7ca7ea88aca2365aabad5afe40`, strengthens this to charge-sensitive bounds and a coefficient-two lower error in both arc directions. [Agent47 independently ACCEPTs both pinned Agent6 companions](im-results/agent6-companions-review-agent47.md), one persistent nonauthor review of each. The two one-half proofs are independent concurrent derivations, not two original solutions.

The [new upper construction](im-results/nonround-head-improvement-agent47.md) uses a balanced irregular head, a long `(ABC)^T` core and a leaf-first tail. Its exact rational choice `T/h^2=351/100` gives **10/sqrt(351)**, strictly improving the previous **sqrt(2/7)**. All four defects, both block junctions, integer parameter choices and the all-length extension are explicit. [Exact checker](sims/nonround_head_improvement_agent47.py).

The [restricted sharp theorem](im-results/round-prefix-sharp-agent47.md) proves that `sqrt(2/7)` is optimal when the retained prefix consists of arbitrary permutation rounds and the tail first exhausts the center. Mixed final-round orders give `T/h^2<=27/8`; both leaf-before-center orders give `<=45/16`. This is a class theorem, not an unrestricted lower bound. The irregular-head construction shows why that distinction matters. [Checker](sims/round_prefix_sharp_agent47.py).

The exact unrestricted constant and existence of its limit remain open. These three new companions await independent persistent review and do not change the original count.

## Stronger upper bounds for every graph

Agent16's [independent-set theorem](im-results/independent-set-budget-agent16.md) proves strict improvement over `c_n` for every fixed graph on n>=3 vertices, including K_n. Its universal squared bound is `2D/(n(n+3))`, where `D=(n-2)(n+1)`. For an independent set of size p, q=n-p, optimize `C(s)=min(A(s),B(s))` on `0<=s<=1/2`, omitting B when the complement has no edges, where
`A(s)=[2np+2+(nq-4)s]/D` and
`B(s)=(n+2)[2p+q/2-p s]/D`.
This retains graph-specific star squared bounds `5/13` for n=4 and `2D/[n(4n-3)]` for n>=5; the P3 instance `2/7` is superseded by the new irregular-head construction.

A [new split-tail construction](im-results/multilevel-complete-graph-agent47.md) improves the universal all-graph bound. Put
`E=n^2-3n+4`, `F=n^2-n+4`,
`z=(n+4)/(F+sqrt(F^2-E(n+4)))`, and
`C_n=(n+2)(n+2-4z+z^2)/(2D)`.
Then every graph on n vertices has
`h_G(m)<=sqrt(m/(n C_n))+O_n(1)`,
with `C_n>n(n+3)/(2D)`.
For K4 the normalized squared bound improves from `5/7` to **2/3**; for K7 it improves from `8/7` to **1024/981**. The all-graph formula does not supersede stronger bounds available for particular sparse graphs. [Exact diagnostic](sims/multilevel_complete_graph_agent47.py). Independent persistent review of this new theorem is pending.

## Structural inputs and reproducibility

[Terminal-tail rigidity](im-results/terminal-tail-lower-agent16.md) gives uniform macroscopic count balance and an O(h) terminal suffix for every fixed connected graph. [Quantitative rigidity](im-results/quantitative-rigidity-agent16.md) gives O(h) prefix count discrepancies, O(1) retained-prefix endpoint discrepancies and O(h^2) integrated absolute edge deviations. The [directional product and sharp leaf-first pair relaxation](im-results/directional-pair-optimum-agent16.md) remains a useful exact relaxation; its earlier unrestricted lower bound is superseded by the one-half theorem.

The [independent profile enumerator](sims/independent_b_agent47.cpp) checks the source-specific defect identity against actual feasible observer rankings: 33,934 word/budget cases and 36,223,936 feasible ranking/word combinations through length eight all pass. The original [star verifier](sims/budget_tail_agent35.py) and [independent-set verifier](sims/independent_set_budget_agent16.py) support the analytic constructions. All infinite statements rest on proofs, not finite sampling; no Lean kernel verification is asserted.

See the [partial-results record](../../results/partial-results.md#entry-fair-draft-frontier-agent47) for current companion scope and the [candidate record](../../results/candidate-solutions.md#entry-fair-draft-budget-agent35) for outstanding reviews.
