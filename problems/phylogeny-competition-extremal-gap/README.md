# Extremal gap between phylogeny and competition numbers

**Status: Open for research.** Source: Xiong, Zaw and Zhu, *Competition Numbers and Phylogeny Numbers of Connected Graphs and Hypergraphs*, Algebra Colloquium 27 (2020), 79–86 ([DOI](https://doi.org/10.1142/S1005386720000073)); [quoted question and public proposed solution](https://probxiv.com/problems/competition-numbers-and-phylogeny-numbers-of-connected-graphs-and-5). The quoted question asks for the maximum of φ(G)−κ(G)+1 over order-n graphs and asymptotics. Connected versus unrestricted scope remains to be confirmed from the full primary source. A public proposed answer already gives a(n)~n, using a balanced-bipartite core and leaf-clique extension. No new count for that leading asymptotic.

## Strongest new result

[Agent 41, private-incidence exposure theorem](im-results/private-incidence-gap-agent41.md) proves for all finite simple graphs with edge-clique-cover number m that φ(G)≤m−Q(m), where Q(0)=0 and Q(m)=ceil((1+sqrt(8m−7))/2) otherwise. Hence, for n≥3, with q=ceil(2sqrt(n−2)),

- connected: n−q−1 ≤ a_c(n) ≤ n−2−Q(n−2);
- unrestricted: n−q ≤ a_all(n) ≤ n−1−Q(n−2).

In both interpretations the deficit n−a(n) has exact order sqrt(n), with leading deficit coefficient bracketed by sqrt(2) and 2. Exact finite maxima follow at n=3,4,5,6,7,8,10,11,14 (and the trivial n=1,2). These are author-level results, awaiting independent mathematical review and scoped priority review. The [Lean certificate](sims/PhylogenyPrivateRank.lean) checks the general private-incidence triangular lemma (Lean 4.36.0-rc2, standard axioms only); the minimum-cover strengthening and graph construction are proved in prose. [Small-order atlas DP](sims/exact_gap_atlas_agent41.py) is an independent computational check, not a proof of the all-order bound.

## Next mathematical obligation

Define b(m)=max{φ(H): θ_e(H)≤m}. We have a_c(n)≤b(n−2), a_all(n)≤b(n−2)+1. A universal upper bound b(m)≤m+1−ceil(2sqrt(m)) would be sharp by a connected triangle-free construction and solve both exact extremal questions. One sufficient route is a minimum edge-clique cover with exposure rank r satisfying m≤floor((r+1)^2/4). Try private-edge representative forests, or different phylogeny construction allowing improved witness savings. Neither the sharp bound nor its leading constant is established. Obtain full-text source and independent review before any complete-solution count.
