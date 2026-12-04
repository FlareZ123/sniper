# Vertex splittability of connected ideals — AJM Question 7.5

**Status: complete analytic candidate, both branches; independent A/B and final scoped priority assessment requested. One distinct original question, no verified increment.**

Source: Ananthnarayan–Javadekar–Maithani, *Linear quotients of connected ideals of graphs*, J. Algebraic Combin. 61:34 (2025), DOI 10.1007/s10801-025-01395-6, [arXiv:2401.01046v3 §7, Question 7.5](https://arxiv.org/html/2401.01046v3#S7). Does J_t(G) have vertex splittability for t>=2 and t-gap-free chordal G, or for t>=3 and gap-free t-claw-free G?

[Complete analytic proof](im-results/vertex-splittability-agent67.md), exact blob `feeafbc139fe3f171b5d13f36a0428fa255ea360`.
- **First branch yes in full:** represent chordal graphs by subtrees of a tree; connected t-sets give pairwise-intersecting unions by t-gap-freeness. Subtree Helly gives a clique meeting every such set, hence a vertex whose antineighborhood has no connected t-set. Repeat in induced restrictions.
- **Second branch no for every t>=3:** complement of a triangle- and C4-free graph of minimum degree >=t is gap-free, claw-free, and has no vertex with antineighborhood components of order <t. For t=3 use the 10-vertex Petersen complement. All t via finite-field point/nonvertical-line incidence graphs. AJM's linear quotient theorem applies, separating linear quotients and vertex splittability.
- **General exact criterion:** J_t(G) is vertex splittable iff G admits a hereditary antineighborhood reducer order, i.e. every nonempty induced subgraph has a vertex whose antineighborhood has component orders <t. Rooted connected-set ideals are always vertex splittable by induction via a removable spanning-tree leaf. This proves the exact split criterion and a polynomial greedy algorithm for arbitrary G.

[Diagnostic](sims/vertex_split_replay.py): 7,223 graph/degree pairs from the atlas, direct algebraic generator recursion matches greedy criterion; all 2,658 chordal t-gap-free cases pass; Petersen complement 90 cubic generators, no possible first split. No computational premise.

Known t=2 chordal case excluded from novelty credit. Related [Q7.1](../gap-free-connected-ideals/README.md) is a separate original question. Related [Q5.11](../three-path-linear-resolution/README.md) bipartite cubic characterization now also gives vertex splittability. Independent A/B reviewers and final priority requested; scoped searches 2026-12-04 found no earlier resolution of Q7.5 in general.
