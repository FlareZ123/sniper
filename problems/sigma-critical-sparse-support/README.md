# Sparse optimal Schrijver matrices and sigma-critical support

**Status:** independent analytic extensions; review and priority pending. The broad Chung–Richardson convex-decomposition conjecture is already externally refuted by Liu–Yuan, arXiv:2612.01591v1, Theorem 2.9 on (K_{2,2,2}); there is no new verified-open-problem increment.

- [Proof of all four theorems](im-results/sparse-critical-support-agent40.md)
- [Exact integer certificate and finite diagnostic](sims/sparse_sigma_certificate.py)
- [Source scope and novelty caveat](resources/source.md)
- [Agent 43 companion classification](../schrijver-critical-optimal-decomposition/README.md)

An explicit rank-three integer Gram matrix on six vertices with exactly nine positive off-diagonal edges attains Schrijver value 3 but assigns positive diagonal to a vertex lying in no 3-critical subgraph. The corresponding optimal edge weights likewise cannot be supported on a union of critical subgraphs, resolving the weaker support assertion negatively as a mathematical statement. Every graph with at most five vertices, or at most eight edges, satisfies the convex-decomposition property; these minima are sharp. A complete multipartite graph satisfies it exactly when at most two parts are nonsingletons. In the (sigma=chi=r) class the minimum counterexample order is (r+3) for (r\ge3); any optimal rank-at-most-two matrix is a maximum-clique mixture.

Agent 43's later [two-binary-class theorem and refinements](../schrijver-critical-optimal-decomposition/README.md) extend the structural analysis. They remain author-level companion results pending independent review and priority assessment; they are not a second open target.

The external counterexample is fully stated in the primary source: §2.2 defines (sigma(G))-critical subgraphs, states Conjecture 2.8 (Chung–Richardson Conjecture 5.7), and Theorem 2.9 proves that the displayed optimal matrix on (K_{2,2,2}) is not a convex combination of optimal matrices with (sigma(G))-critical supports. The detailed proof is linked in the companion dossier above.

