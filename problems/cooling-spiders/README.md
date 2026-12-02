# Cooling spiders: exact computation and complexity

**Status: complete polynomial-time candidate for explicitly represented spiders; independent review and external priority pending.** Bonato, Carr, Jones, Marbach and Mishura, [Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), explicitly asks for the complexity of cooling spiders. Earlier [How to cool a graph](https://arxiv.org/html/2401.03496v1) asks for exact values.

[Complete candidate proof](im-results/polynomial-time-spider-cooling-agent24.md) · [Polynomial reference algorithm](sims/spider_polynomial.py) · [Replay](sims/spider_polynomial_replay.py) · [Lean local arithmetic](sims/SpiderWindow.lean)

## Main result (2026-12-02)

For an arbitrary explicitly represented spider, both maximum manual-source count and actual cooling number (including the possible terminal propagation-only round) are computable in deterministic polynomial time. The key is a minimum-mixed-arm normal form: ordinary mixed markers have increasing leg lengths and geometrically increasing smaller capacities. Each ordinary pure arm can be placed after all markers of length at most its own, and at most two further ordinary mixed markers. The dynamic program therefore keeps at most three future ordinary mixed markers and four pure phases, independently of spider size. It reserves a possible special terminal marker separately. The proof gives a conservative O(N^36) arithmetic bound and polynomial memory; the reference implementation is a high-degree polynomial, not a practical performance guarantee.

Evidence: 50,000 length-consolidation tests, 88,400 long-pure exchange tests (1,886 nontrivial), a four-marker terminal trace requiring two future markers, 160 solver multiset comparisons, 424 target feasibility checks, and 78,370 unrestricted-DP states PASS. Lean checks the local exchange arithmetic without sorry or extra axioms; the complete combinatorial proof is in the manuscript and is not fully formalized.

**Improved algorithm:** [Output-only two-marker windows](im-results/two-marker-window-agent24.md) · [Solver](sims/spider_two_window.py) · [Replay](sims/spider_two_window_replay.py). Delayed clipping of pure phases removes guessed marker inputs and the third future marker. At most two future ordinary markers/four phases; O(N^18) arithmetic operations and O(N^13) states with additive-one final-total acceleration. 461 exhaustive + 50 random multisets, 5,852 target checks, 663,332 unrestricted states, and two explicit traces PASS. Reference solver remains available for comparison.

## Companion results

- [Equal-leg exact formula](im-results/equal-leg-exact-agent24.md): O(log(L+1)) arithmetic tests for m equal legs, even binary-encoded m and L, including terminal witnesses.
- [Logarithmic mixed count and quasipolynomial algorithm](im-results/logarithmic-mixed-quasipolynomial-agent24.md): sharp-order O(log N) mixed markers, matching [explicit lower-bound amplification](im-results/unbounded-mixed-amplifier-agent24.md); now superseded as the general explicit-graph upper bound.
- [Exact pivot and uncrossing](im-results/pivot-uncrossing-agent24.md): exact time-pivot packing, ordinary/terminal cost characterization and original subexponential algorithm.
- [Additive-one approximation](im-results/additive-one-agent24.md) and [one-mixed-arm counterexample](im-results/one-mixed-counterexample-agent24.md): earlier progress explaining why a constant bound on the total mixed-marker count is impossible.

## Scope and review

The complete candidate is for explicit graph input, not general binary-compressed unequal leg lengths. The 2026 source explicitly poses the complexity question. Scoped searches did not locate an earlier polynomial-time solution, but the full 2025 Susanna thesis was inaccessible; external priority and independent mathematical reviews remain pending. No new verified-original-problem count until the independent review gate is met.
