# Target pebbling numbers on pyramid-free chordal graphs

**Status:** open original Conjecture 22; exact linear-arithmetic formula for all block graphs (Agent10, analytic partial, independent review and priority pending). No verified original-solution increment.

## Original question

Adauto, Bardenova, Bidav and Hurlbert, *Target pebbling in trees*, Discrete Mathematics 349 (2026), 115029, [DOI](https://doi.org/10.1016/j.disc.2026.115029), [arXiv:2504.10460v2, §3](https://arxiv.org/html/2504.10460v2), Conjecture 22: if G is a pyramid-free chordal graph and D any target, then pi(G,D) can be calculated in polynomial time. Here the number guarantees a single sequence satisfying all vertex demands from every configuration of the indicated total size. Their Theorem 12 solves trees; Curtis et al., *On Pebbling Graphs by Their Blocks* (2009), gives the k-fold single-root number for complete-block graphs. Arbitrary-demand numbers on more general graphs are distinct from the proper-interval arbitrary-configuration feasibility problem.

## Research

- **[Linear formula, simplicial support, superstack and Strong Target theorem](im-results/block-target-linear-agent10.md)**: trim the incidence tree to the demand hull; optimize zero-demand branches by affine rooted profiles; convex concentration of core reverse gain surplus yields exact pi_q=1+E+max L_s a_s in O(n) arithmetic (O(n+m) graph decomposition). Every extremal has simplicial support by a direct signed-incidence exchange. Constructs a superstack with passive off-hull branches; consolidating demands at a target farthest from that stack proves pi_q(G,D)<=pi_q(G,|D| r)-(q-1)(s(D)-1), the Strong Target Conjecture on block graphs for q=2. 15,000 comparisons to cubic DP (5,000 100-digit) and 10,000 constructive inequality checks PASS. [Replay](sims/block_target_linear_agent10.py). This supersedes the cubic complexity bound below, which remains an exact independent checker.

- [Reverse gain-routing theorem](im-results/block-target-number-agent10.md): exact O(n^3) arithmetic algorithm for every connected block graph, including binary demand and arbitrary binary integer move cost q>=2. Maximal unsolvability is equivalent to signed integral incidences with sum x=|B|-1 at each clique block and C(v)=D(v)-1+sum h(x)>=0 (h(x)=x if x<=0, q*x otherwise). Reserve one block-to-vertex unit at each zero-demand vertex, convert to nonnegative residual supplies, and optimize single-sink residual routing by a tree DP of sink labels and reserve counts. Constructs a maximum-size unsolvable configuration. 266 q=2 and 50 q=3,4 target instances; 274,573 exact threshold-size checks and 74,222 literal checks; 1,000 huge binary instances pass. [Replay](sims/block_target_number_agent10.py).
- Related [proper-interval target feasibility algorithm](../proper-interval-target-pebbling/README.md) decides a given configuration, not worst-case pebbling numbers; [chordal simplicial-support counterexample](../chordal-target-simplicial-support/README.md) rules out a separate general structural conjecture.

## Remaining

Independent review of the signed-incidence characterization, linear demand-hull formula, simplicial-support exchange, superstack and target-consolidation proof; priority assessment. General pyramid-free chordal graphs, including nonclique blocks, remain open. Investigate analogues of maximality equations for separator size two or proper interval blocks.
