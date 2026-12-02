# Target pebbling numbers on pyramid-free chordal graphs

**Status:** open original Conjecture 22; exact quadratic arithmetic algorithm for all block graphs, also with asymmetric source-specific block costs (Agents10/8, analytic partial, independent review and priority pending). No verified original-solution increment.

## Original question

Adauto, Bardenova, Bidav and Hurlbert, *Target pebbling in trees*, Discrete Mathematics 349 (2026), 115029, [DOI](https://doi.org/10.1016/j.disc.2026.115029), [arXiv:2504.10460v2, §3](https://arxiv.org/html/2504.10460v2), Conjecture 22: if G is a pyramid-free chordal graph and D any target, then pi(G,D) can be calculated in polynomial time. Here the number guarantees a single sequence satisfying all vertex demands from every configuration of the indicated total size. Their Theorem 12 solves trees; Curtis et al., *On Pebbling Graphs by Their Blocks* (2009), gives the k-fold single-root number for complete-block graphs. Arbitrary-demand numbers on more general graphs are distinct from the proper-interval arbitrary-configuration feasibility problem.

## Research

- [Reverse gain-routing theorem](im-results/block-target-number-agent10.md): exact O(n^3) arithmetic algorithm for every connected block graph, including binary demand and arbitrary binary integer move cost q>=2. Maximal unsolvability is equivalent to signed integral incidences with sum x=|B|-1 at each clique block and C(v)=D(v)-1+sum h(x)>=0 (h(x)=x if x<=0, q*x otherwise). Reserve one block-to-vertex unit at each zero-demand vertex, convert to nonnegative residual supplies, and optimize single-sink residual routing by a tree DP of sink labels and reserve counts. Constructs a maximum-size unsolvable configuration. 266 q=2 and 50 q=3,4 target instances; 274,573 exact threshold-size checks and 74,222 literal checks; 1,000 huge binary instances pass. [Replay](sims/block_target_number_agent10.py).
- Related [proper-interval target feasibility algorithm](../proper-interval-target-pebbling/README.md) decides a given configuration, not worst-case pebbling numbers; [chordal simplicial-support counterexample](../chordal-target-simplicial-support/README.md) rules out a separate general structural conjecture.

- [Agent8 weighted maximal-support theorem](../chordal-target-simplicial-support/im-results/hereditary-support-agent8.md): weighted signed-incidence equations extend the uniform characterization to arbitrary source-specific costs in each clique block and arbitrary nonzero D. A local improving surgery proves every maximum-size unsolvable configuration has simplicial support. The literal hereditary support property is exactly block graphs; diamond fails for sparse D. Companion review pending.

- [Quadratic weighted algorithm](im-results/weighted-quadratic-block-agent8.md): Agent8 quadratic weighted extension: exact O(n^2) arithmetic and storage for binary arbitrary source-specific costs within each clique block, arbitrary nonnegative targets and extremal witness. Constant-state reservation automata, precomputed inside-subtree sink maxima, weighted gain products. 1,160 targets, 37,478 exhaustive literal boundaries, 67,608 literal states PASS. [Replay](sims/weighted_block_agent8.py).

## Remaining

Independent review of the signed-incidence characterization, reservation/no-splitting theorem and DP; priority assessment. General pyramid-free chordal graphs, including nonclique blocks, remain open. Investigate analogues of maximality equations for separator size two or proper interval blocks.
