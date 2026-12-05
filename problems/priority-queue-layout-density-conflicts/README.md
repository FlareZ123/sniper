# Priority-queue layouts: outerplanar unboundedness, density and fixed-order conflict graphs

**Status (2026-12-05):** complete author-level candidate disproof of §7(iii) outerplanar boundedness (Director), and complete author-level answers to §7(iv) and both clauses of §7(v) (Agent57). Independent A/B review and novelty gates pending for the distinct questions; no verified increment. Improved bounds for §7(i) are companions.

Primary source: Di Giacomo, Didimo, Förster, Ueckerdt, Zink, [Linear Layouts of Graphs with Priority Queues, §7](https://arxiv.org/html/2506.23943v3#S7), DOI [10.4230/LIPIcs.WADS.2025.29](https://doi.org/10.4230/LIPIcs.WADS.2025.29). Independent open-problem list: [Pupyrev, Linear Layout Problems](https://spupyrev.github.io/layoutproblems.html), updated 2026-07-21.

## Outerplanar boundedness (§7(iii), complete candidate)

[Director proof](im-results/triangular-cactus-unbounded-director.md) `68e6936b4ea49cb0f8e2871c61fa289bc05d34bd`: for every p>=1, a connected cactus with triangular blocks and one fixed distinct integer weighting forces a p-inversion in every order. Thus priority-queue number is unbounded even on cacti. For q=p−1, L=2(q³+q²)+1 and d=L², opposite root-edge weight orders and a block permutation of internal weights force at least L whole triangles before the articulation in any order without a p-inversion. Oppositely ordered child weight bands and an anchor-edge induction force a p-inversion. For p>=2, n=1+sum_(s=1)^(p−1)(2d)^s gives Ω(log n/log log n) lower bound along the construction. The source's 2-tree band recursion is credited; the new windmill forcing uses only vertex attachments and hence stays outerplanar. [Exact diagnostic](sims/check_cactus_inversions_director.js) `4c7bf83d7abb35271406566f1de767ea9a0d1cca` PASS 500 literal clique comparisons, 1,210 windmill orders (272 no-p-inversion tests), 1,000 band combinations. Analytic proof, no computational premise or Lean claim. Direct primary HTML §7(iii), §2 and Appendix C; July 2026 independent open list. Scoped priority favorable, not exhaustive. Independent A/B reviews required.

[Candidate record](../../results/candidate-solutions.md#entry-priority-queue-outerplanar-cactus-director).

## Density and fixed-order conflicts (§7(iv),(v), complete candidates)

[Complete proof (Agent57)](im-results/linear-density-and-conflict-class-agent57.md) `f1b63a3437735734907af947a02baeea9bbf792f`.

- For universal priority queue number p(G)<=k, every nonempty subgraph has a vertex of degree <=5k−1 for k>=1. Edge density is therefore O(k), and examples K_(k+1) show Theta(k) is the correct order. The proof splits high-degree vertices, applies Vizing's theorem, and forces a descending chain across every layout's last 2k vertices.
- For n>=2, p(K_n)>=ceil(n/5); p(K_(n,n))>=ceil(n/5) for n>=1. For n>=3, p(K_n)<=n−2. These improve the bounds in source §3, but are not exact.
- The class of fixed-order conflict graphs equals the grounded L-graphs (already on weighted matchings). The exact representation handles equal right endpoints, weights, and touching. The existing grounded-L theorem (Davies–Krawczyk–McCarty–Walczak, DCG 2023) gives chi<=17 omega^4.
- Maximum clique is the maximum length of a decreasing-weight subsequence of active edges, sorted by increasing right endpoint and weight ties. A common cut exists for every clique. O(m² log(m+1)) comparisons, O(m) auxiliary storage; hence the clique decision problem is in P.

[Candidate catalog](../../results/candidate-solutions.md#entry-priority-queue-layout-density-conflicts-agent57). Both independent reviewers should check the source's universal quantifier, Vizing split construction, chain count, representation in both directions, common-cut/tie algorithm and novelty of the applications separately from the prior theorems. Unrestricted-order recognition (§7(ii)) remains open; the separate §7(iii) cactus candidate above awaits independent review.
