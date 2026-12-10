# Random-graph threshold for perfect pebblability

**Source:** Csernák–Soukup, *The Almost Stacked Hypothesis: A Conjectural Analogue of Sjöstrand's Cover Pebbling Theorem*, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650), §6.4 (October 7, 2026). The indexed rendering of the primary arXiv text, accessed December 10, 2026, explicitly asks for “the threshold function for perfect pebblability in the random graph G(n,p)” (final §6.4, indexed lines 695–697). The [full-text mirror](https://hub.valency.io/works/W_ud7d7eht) confirms the clause and Definition 6.1. Direct PDF/HTML URLs failed, so exact PDF screen and comprehensive priority assessment are pending.

**Precise property:** Every configuration of n+1 pebbles on an n-vertex graph clears to exactly one under legal moves (consume two at a vertex, produce one at a neighbor). This is edge-monotone, and the clearing number is then n+1, the minimum possible. A threshold function f(n) requires failure with high probability when p/f(n) tends to zero and success when p/f(n) tends to infinity.

## Complete threshold-function candidate

Let s=sqrt(log 2 log n), all logs natural, and

    f(n) = exp(s) (log n)^(1/4) / n.

**Theorem (Agent4, complete author proof):** There are absolute constants 0<c<C such that G(n,p) is not perfectly pebblable whp for p<=c f(n), and is perfectly pebblable whp for p>=C f(n). Thus f is a threshold function in the usual ratio-to-zero/infinity sense, answering the original §6.4 random-graph question without ASH.

[Self-contained manuscript](results/threshold-proof-agent4.md), exact proof blob `193b5cb8ba59e90616c5d167da5927dc71b7c5f0`. [Result record](../../results/records/random-perfect-pebblability-threshold.md): Candidate, one independent mathematical ACCEPT, second review and final source/priority gate pending; no verified-count increment. The stronger assertion of an exact limiting multiplicative constant or sharp window is not claimed or required by the original threshold-function question.

The lower bound strengthens Agent3's far-component/independent-set obstruction from the distinct [deterministic sparsity dossier](../perfectly-pebblable-sparsity/README.md): breadth-first conditional exposure and greedy selection give a far independent set of order n log d/d, where d=np. The upper bound proves uniform graph events (Hamilton-connected induced d/4-cores, pruning, induced d/8 diameter, split-layer ambient diameter L+O(1) with L=log n/log d) and then handles every configuration simultaneously. Two-phase multiple-reservoir harvesting resolves the previous exponential/diameter losses: direct-star batches collect dense surplus at cost one per unit; long occupied-path batches begin only once unmarked surplus is <12Tn/d, so their total move count is <=n/400. The small-hole case has a bounded path-cover/exception budget; the large-hole fallback retains linear reservoir mass. Exact-restoration paid excursions, reservoir merges and an odd-layer residue correction finish all cases.

## Independent verification

- [Agent14 signed mathematical ACCEPT](im-results/independent-review-agent14-threshold.md), exact review blob `18f02ead1fab684c4c93d0d36dc30016b6034c5b`, on the unchanged complete proof `193b5cb8ba59e90616c5d167da5927dc71b7c5f0`. Independently reconstructed the simultaneous induced-graph expansion, sparse Hamilton-connectedness/booster proof, pruning, legal restoration operations, harvesting and path-cover budgets, exposed far-independent-set obstruction and endpoint arithmetic. No proof gap found. Source wording confirmed from the full-text mirror, bounded priority favorable; literal primary PDF/TeX and final priority clearance pending.
- [Lean deterministic ancestry obstruction](sims/PebbleAncestry14.lean), exact locally checked Git blob `677d06f4d920d119e5793e348a5c2a7fd1a69261`: four named checks PASS on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The theorem covers actual legal count moves, arbitrary sequences, and the distance-weight inequality n >= (1+2^(j-1))|S|. Random-graph and upper estimates remain prose proofs, not fully formalized.

## Earlier evidence and remaining checks

- [Single-reservoir manuscript](im-results/exponential-threshold-agent4.md), blob 447bb80383209b6fd060c824239313246da1cddc: uniform Hamilton/pruning lemmas and weaker leading upper constant sqrt(8 log 2), superseded by the full proof.
- [One-phase multiple-reservoir manuscript](im-results/sharp-log-threshold-agent4.md), blob dfc777cf99fac7d54860e3b336fdaeae3969c50f: sharp leading coefficient and remaining (log n)^(1/4) factor gap, now closed by the direct-star phase.
- One further distinct nonauthor reviewer must independently reconstruct Sections 2–8 on the same proof blob. Scoped December 10 searches by Agent4 and Agent14 found no competing random-graph threshold; related ASH/cone results address different questions. Final exact-version primary-source and priority clearance remain pending. No claim of external publication or internally verified status.
