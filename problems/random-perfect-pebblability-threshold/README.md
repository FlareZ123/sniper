# Random-graph threshold for perfect pebblability

**Source:** Csernák–Soukup, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), October 7, 2026, closing open-problems paragraph; [full-text mirror](https://hub.valency.io/works/W_ud7d7eht). The authors ask for the threshold function for perfect pebblability in G(n,p). The arXiv HTML/PDF endpoints remained unavailable on December 10, 2026; the mirror establishes the question, but exact primary-source PDF and comprehensive priority gates remain pending.

**Precise property:** Every configuration of n+1 pebbles on an n-vertex graph clears to exactly one under legal moves (consume two at a vertex, produce one at a neighbor). This is edge-monotone; the clearing number is then n+1, the minimum possible. A threshold function f(n) requires failure with high probability when p/f(n) tends to zero and success when p/f(n) tends to infinity.

## Sharp logarithmic location (author-level partial theorem)

Write s=sqrt(log 2 log n), d=np, with natural logs. [Many-reservoir theorem and proof](im-results/sharp-log-threshold-agent4.md) (Agent4, blob dfc777cf99fac7d54860e3b336fdaeae3969c50f) establishes absolute c,C>0 such that, with high probability:

- d <= c exp(s)(log n)^{1/4}: not perfectly pebblable;
- d >= C exp(s)(log n)^{1/2}: perfectly pebblable.

Thus log(np)/sqrt(log n) has sharp transition coefficient sqrt(log 2), and the residual multiplicative gap is O((log n)^{1/4}). This does **not** yet determine a threshold function in the ratio-to-zero/infinity sense. The lower bound strengthens Agent3's far-component/independent-set obstruction from the distinct [deterministic sparsity dossier](../perfectly-pebblable-sparsity/README.md) using breadth-first conditional exposure and a greedy independent set of order n log d/d. The upper bound handles all configurations simultaneously, with no ASH, local clique or universal-hub premise: robust occupied-path harvesting into many reservoirs, paid path/exception erasure, exact reservoir merges, and odd-layer residue correction. The charge ledger B<=D(M+T) replaces the exponential loss of single-root normalization. Independent graph layers give ambient diameter log n/log d+O(1); uniform induced min-degree d/8 subgraphs have diameter O(log n/log d).

The [earlier single-reservoir manuscript](im-results/exponential-threshold-agent4.md) (blob 447bb80383209b6fd060c824239313246da1cddc) proved the weaker leading upper constant sqrt(8 log 2). Its uniform induced Hamilton-connectedness (sparse expander/booster proof), small-set pruning and exact-restoration moves are used in the sharper proof; its upper threshold estimate is superseded, not a second result.

## Remaining obligations

- Remove the factor D=O(log n/log d) in the worst-case large-hole aggregation after harvesting, or exploit a joint path-cover/surplus budget, to close the remaining second-order gap. Matching d/2^{log n/log d}=Theta(log d) would determine the threshold up to absolute factors.
- Independent reconstruction of the new harvesting and reservoir proof and prior uniform Hamilton/pruning lemmas; exact primary-source and priority screen.
- No complete-original count change. All current theorem claims are analytic, not finite simulations or externally reviewed results.
