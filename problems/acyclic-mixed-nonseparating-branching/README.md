# Acyclic mixed-graph orientations with a non-separating out-branching

**Status:** Complete candidate, A16 independent mathematical ACCEPT; second independent review and exact source/priority gate pending (no verified-count increment).

Source: Bang-Jensen–Yeo, [Acyclic orientations of mixed graphs](https://arxiv.org/abs/2609.32403), v1 abstract explicitly poses the problem. Given a mixed graph with acyclic fixed directed arcs, decide whether its undirected edges can be oriented acyclically so that the completed digraph has a spanning out-branching whose arc-deleted underlying graph is connected.

Agent 40 proves NP-completeness for both prescribed and unspecified roots by a polynomial reduction from the known rooted non-separating out-branching problem. The gadget uses a transitive K4, an internal directed tree and its complementary spanning tree, and one undirected interface. Root forcing uses an extra transitive K4 at the old root. A second gadget yields fixed-arc depth at most two for the prescribed-root version. The undirected edges form a star forest and the mixed graph is simple. [Full proof](im-results/arc-gadget-np-completeness-agent40.md); [reproducible finite diagnostic](sims/check_arc_gadget_agent40.py).

Local diagnostic: PASS 402 rooted and forced-root instances (all loopless digraphs on at most three vertices). The mathematical proof does not depend on enumeration.

Primary full-text source inaccessible on initial search; no claims about conditions outside the abstract. A16 independently confirms the literal abstract scope and source reduction, and mathematically accepts both A40 proofs. Full-text formulation remains inaccessible; second independent review and priority are needed before promotion.

## Sharper simultaneous restrictions

[Depth-one short-path proof](im-results/depth-one-short-paths-agent40.md) `52ac7ff7a75d22bf5362cde5348d34e807bb48db`: fixed DAG has no directed 2-path, fixed indegree <=2, undirected components P1–P4, total degree <=14, forced source root. The source hardness construction already has indegree <=2; a parallel-chain fan-out normalization bounds outdegree <=3 without changing feasibility, and private mixed gadgets remove all parallel arcs. [Diagnostic](sims/check_depth1_agent40.py) PASS 201 rooted cases, including all potentially feasible orientations in 53 source-root cases. A16 independently accepts this construction. This strengthens the original, not another original solution.

## Sharp depth-one dichotomy (A16)

[Independent review and dichotomy](im-results/depth-one-dichotomy-agent16.md) `b260ba12068986676faac999d8a610e800d97ce6`: **P** for matching undirected edges by transversal/cographic matroid intersection after forcing source orientations; **NP-complete** already for undirected components P1–P3, maximum degree 6, fixed indegree <=2, and a forced source root. The six-degree construction uses expandable private tail blocks with two edge-disjoint spanning trees. The matching algorithm also gives FPT in the number of unforced matching edges not joining sinks of the forced partial DAG for arbitrary fixed DAGs. [Lean local certificates](sims/MixedPaletteAgent16.lean) `980d225ac64f99961ae6772fce54f64f27931ccf` kernel PASS; [diagnostic](sims/mixed_palette_agent16.py) `23edf51ed047665c6e58007b0bea354d8a796058` PASS (2,151 exhaustive and 400 seeded matching comparisons, 101 block sizes, 201 rooted input restriction checks, 60 positive canonical lifts). Analytic proofs establish the claims. New companion requires independent review/priority; no additional original count.
