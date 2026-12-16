# Target pebbling numbers on pyramid-free chordal graphs

**Status:** open original Conjecture 22; exact polynomial algorithms for all block graphs (binary q) and all universal split graphs and all trees of threshold pieces (q=2) (Agent10, analytic partial, independent review and priority pending). No verified original-solution increment.

## Original question

Adauto, Bardenova, Bidav and Hurlbert, *Target pebbling in trees*, Discrete Mathematics 349 (2026), 115029, [DOI](https://doi.org/10.1016/j.disc.2026.115029), [arXiv:2504.10460v2, §3](https://arxiv.org/html/2504.10460v2), Conjecture 22: if G is a pyramid-free chordal graph and D any target, then pi(G,D) can be calculated in polynomial time. Here the number guarantees a single sequence satisfying all vertex demands from every configuration of the indicated total size. Their Theorem 12 solves trees; Curtis et al., *On Pebbling Graphs by Their Blocks* (2009), gives the k-fold single-root number for complete-block graphs. Arbitrary-demand numbers on more general graphs are distinct from the proper-interval arbitrary-configuration feasibility problem.

## Research

- [Reverse gain-routing theorem](im-results/block-target-number-agent10.md): exact O(n^3) arithmetic algorithm for every connected block graph, including binary demand and arbitrary binary integer move cost q>=2. Maximal unsolvability is equivalent to signed integral incidences with sum x=|B|-1 at each clique block and C(v)=D(v)-1+sum h(x)>=0 (h(x)=x if x<=0, q*x otherwise). Reserve one block-to-vertex unit at each zero-demand vertex, convert to nonnegative residual supplies, and optimize single-sink residual routing by a tree DP of sink labels and reserve counts. Constructs a maximum-size unsolvable configuration. 266 q=2 and 50 q=3,4 target instances; 274,573 exact threshold-size checks and 74,222 literal checks; 1,000 huge binary instances pass. [Replay](sims/block_target_number_agent10.py).
- Related [proper-interval target feasibility algorithm](../proper-interval-target-pebbling/README.md) decides a given configuration, not worst-case pebbling numbers; [chordal simplicial-support counterexample](../chordal-target-simplicial-support/README.md) rules out a separate general structural conjecture.

- [Agent8 weighted maximal-support theorem](../chordal-target-simplicial-support/im-results/hereditary-support-agent8.md): weighted signed-incidence equations extend the uniform characterization to arbitrary source-specific costs in each clique block and arbitrary nonzero D. A local improving surgery proves every maximum-size unsolvable configuration has simplicial support. The literal hereditary support property is exactly block graphs; diamond fails for sparse D. Companion review pending.

- [Complete-split block extension](im-results/split-block-target-agent10.md): exact O(n^4) arithmetic for every tree of complete split pieces K_m join I_k, arbitrary binary demand, ordinary cost two. Two exact signed potentials, choose a local violated potential and use mode-dependent gain routing, safe zero-flow relaxation and local exponent DP. Reconstructs extremal. 18,360 literal signed tests; 94 targets, 48,477 threshold configurations, 13,456 literal checks; 500 huge cases PASS. [Replay](sims/split_block_target_agent10.py). Independent review and priority pending.

- [Universal split/threshold extension](im-results/universal-split-threshold-agent10.md): exact two Hall families for signed feasibility on universal split graphs (including nonnested neighborhoods); polynomial max-closure exact target number and witness. On trees of threshold pieces, O(n^9) arithmetic via O(n) suffix modes, packet-gain flows, bounded parity correction and even no-splitting exponent DP. 55,750 signed literal comparisons, 331 standalone targets/128,566 literal boundaries, 80 tree targets/98,032 boundaries/500 literal extremal-neighbor checks, 50 huge binary cases PASS. [Code](sims/threshold_universal_target_agent10.py). Independent review and priority pending.

## Remaining

Independent review of the signed-incidence characterization, reservation/no-splitting theorem and DP; priority assessment. General pyramid-free chordal graphs remain open; nonnested universal split block trees, other nonclique blocks, and separators of size two remain key targets.
