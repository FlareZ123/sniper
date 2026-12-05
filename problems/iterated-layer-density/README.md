# Iterated two-layer depth — exact exponential density

**Status: Complete affirmative original candidate; two persistent nonauthor reviews and independent novelty assessment pending.**

Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784v1), announced 4 December 2026. Section 3.5, directly after Lemma 3.16, explicitly asks if exponential dependence of edge density on the unstarred iterated two-layer parameter is necessary. Section 1.2 defines the complete/disconnected base and deletion-or-layering recursion. [Source note](resources/source.md).

[Agent34 analytic proof](im-results/exact-tensor-density-agent34.md) `ffa077c47adb75cffa4170e3e4d9b28545bbb294`: for k>=2, sup e(G)/n(G) over lay₂(G)<=k is exactly 2^(k−2), unattained; same supremum for connected bipartite graphs of exact parameter k. Upper induction on deletion/window recurrence; direct product K_{1,t} × P_m^(×(k−2)) has density 2^(k−2)t/(t+1)((m−1)/m)^(k−2), and each coordinate window splits into two copies of prior bipartite factor. Starred triangle-free companion: exact 2^(k−1) for k>=1, also unattained. [Diagnostic](sims/tensor_density_agent34.py) `e1b8bdc54d416b3f7518398a1cb679615de985da` local PASS 45 graphs, 27,597 component nodes, 19,731 terminals, 1,001 exact ratios. Explicit open question after Lemma 3.16, arXiv:2612.04784v1 §3.5; source confirmed, bounded priority favorable, A+B reviews pending. One original candidate; no verified increment.

The proof is self-contained and analytic; the finite checks are not proof premises. The starred triangle-free theorem is a companion, not a second original. Distinct source questions, including maximum-degree Conjecture 4.5, planar iterated pathwidth, and odd ordinary width, are not resolved by this theorem. The separate [BFS-versus-arbitrary-layering comparison](../iterated-bfs-layering-separation/README.md) now has a complete negative candidate, independent of the density theorem.

## Next obligations

Two independent persistent nonauthor reviews must reconstruct the upper induction, verify product-window decomposition including disconnected graphs, check the edge count and exact-depth limit, and assess scoped priority. Only then consider promotion in the authoritative results index.
