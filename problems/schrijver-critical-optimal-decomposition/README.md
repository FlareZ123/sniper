# Critical-support decomposition for optimal Schrijver matrices

**Status:** proposed target with analytic conditional disproof and new companion refinements; primary-source terminology gate and independent reviews pending. No verified solution count increment.

Source: Xin Liu and Xiying Yuan, *A_alpha-matrix thresholds, Schrijver number, and the clique number*, [arXiv:2612.01591v1](https://arxiv.org/abs/2612.01591), announced 2026-12-02. The [secondary conjecture index](https://isitsolved.com/posed) transcribes Conjecture 2.8 as a convex decomposition of every optimal trace-one Schrijver matrix into optima whose edge supports are sigma(G)-critical. The primary paper did not open on 2026-12-03; verify exactly how sigma and criticality are defined, and any additional conditions. The [full indexed abstract](https://www.arxiv.symmetricfunctions.com/paper/2612.01591v1) expressly reports the authors' own K_(2,2,2) counterexample to the related maximum-clique decomposition claim; our octahedral reconstruction is not a priority claim.

**Strongest mathematical result.** For S(G)=theta'(complement G) and critical meaning edge-minimal at S, the decomposition fails at order six, and holds for complete multipartite graphs iff at most two parts are nonsingletons. The sharp refinement classifies every triangle-containing subgraph of K_(2,2,2): failure iff it contains the nine-edge graph H formed by deleting edges 1+2+, 1+3+, 2-3-. The nine-edge optimal rational Gram witness has equal-sign sum 7/27 instead of at least 1/3 for triangle mixtures. Nine edges are minimal among three-colorable graphs of order six. The exact maximum total binary disagreement is 20/9 on H and ten-edge supports with incident missing edges in distinct pairs; 9/4 on ten-edge supports with disjoint missing edges in distinct pairs and all eleven-/twelve-edge supports; otherwise 2 when a triangle exists.

- [Sharp sparse-support classification and exact witnesses](im-results/sparse-support-classification-agent43.md)
- [Standalone sparse witness and all-subgraph checker](sims/check_sparse_support_agent43.py)
- [Octahedral reconstruction, order minimality, multipartite classification, source caveats](im-results/octahedral-obstruction-agent43.md)
- [Standalone integer and finite-graph corroboration](sims/check_octahedral_agent43.py)

Next obligation: obtain the primary source and compare sigma-critical exactly; seek two independent mathematical reviews and priority check on the new sparse-support and minimality refinements. The analytic companion results are independent of the source gate, but attribution as a disproof of the original remains conditional.
