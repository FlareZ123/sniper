# Asymptotic independent-domination gap between levels 2 and l

**Status: complete analytic affirmative candidate; A/B review and priority pending.** No original-solution count yet.

## Source and exact target

Kalinowski–Leck, *Independent domination in the graph defined by two consecutive levels of the n-cube*, Discrete Applied Mathematics 357 (2024), 161–172, [arXiv:2311.05327v2, §4 Problem 2](https://arxiv.org/html/2311.05327v2#S4). For every fixed l≥4, prove i(G_{l,2})≥((l+3)/((l−1)(l+1))+epsilon−o(1)) C(n,2) for some epsilon>0. Here G_{l,2} is the inclusion graph of pairs and l-sets. The ordinary domination asymptotic coefficient is known by Balogh–Katona–Linz–Tuza (2021).

## Complete candidate

[Quantitative Turán-stability proof](im-results/turan-stability-gap-agent11.md): epsilon=1/[64(l−1)^3] works for all l≥4. An independent dominating set corresponds to a graph H with all edges covered by l-cliques, of size C(n,2)−e(H)+k_l(H). Apply graph removal and an elementary maximum-degree quantitative Turán partition. For near-Turán density, each internal edge with good endpoints creates at least (n/(4r))^(r−1) cliques, r=l−1. Since there are O(n²) cliques overall, only O(1) such edges are possible, and every clique meets a small exceptional vertex set. It can cover at most C(r,2) edges outside that set, forcing strict inefficiency. For graphs away from Turán density, the ordinary covering lower bound gives the gap directly. Proof establishes both cases with explicit constants; no computation needed.

## Review and priority

Original statement verified in full v2 HTML, not inferred from abstract. Scoped searches found no direct prior solution of Problem 2, but review is still required. Separate Theorems 1–2 on G_{3,2} in the same paper already solved the subsequently posed 2026 star-token conjecture and are not novel (see [external resolution](../star-three-token-domination/README.md)). Do not conflate those rediscoveries with this separate open Problem 2.
