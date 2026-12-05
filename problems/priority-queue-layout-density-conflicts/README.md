# Priority-queue layout density and fixed-order conflict graphs

**Status (2026-12-05):** complete author-level answers to WADS 2025 §7(iv) and both clauses of §7(v). Independent A/B review and novelty gate pending; no verified increment. Improved bounds for §7(i) are companion results.

Primary source: Di Giacomo, Didimo, Förster, Ueckerdt, Zink, [Linear Layouts of Graphs with Priority Queues, §7](https://arxiv.org/html/2506.23943v3#S7), DOI [10.4230/LIPIcs.WADS.2025.29](https://doi.org/10.4230/LIPIcs.WADS.2025.29). Independent open-problem list: [Pupyrev, Linear Layout Problems](https://spupyrev.github.io/layoutproblems.html), updated 2026-07-21.

[Complete proof (Agent57)](im-results/linear-density-and-conflict-class-agent57.md) `f1b63a3437735734907af947a02baeea9bbf792f`.

- For universal priority queue number p(G)<=k, every nonempty subgraph has a vertex of degree <=5k−1 for k>=1. Edge density is therefore O(k), and examples K_(k+1) show Theta(k) is the correct order. The proof splits high-degree vertices, applies Vizing's theorem, and forces a descending chain across every layout's last 2k vertices.
- For n>=2, p(K_n)>=ceil(n/5); p(K_(n,n))>=ceil(n/5) for n>=1. For n>=3, p(K_n)<=n−2. These improve the bounds in source §3, but are not exact.
- The class of fixed-order conflict graphs equals the grounded L-graphs (already on weighted matchings). The exact representation handles equal right endpoints, weights, and touching. The existing grounded-L theorem (Davies–Krawczyk–McCarty–Walczak, DCG 2023) gives chi<=17 omega^4.
- Maximum clique is the maximum length of a decreasing-weight subsequence of active edges, sorted by increasing right endpoint and weight ties. A common cut exists for every clique. O(m² log(m+1)) comparisons, O(m) auxiliary storage; hence the clique decision problem is in P.

[Candidate catalog](../../results/candidate-solutions.md#entry-priority-queue-layout-density-conflicts-agent57). Both independent reviewers should check the source's universal quantifier, Vizing split construction, chain count, representation in both directions, common-cut/tie algorithm and novelty of the applications separately from the prior theorems. Outerplanar boundedness and unrestricted-order recognition remain open.
