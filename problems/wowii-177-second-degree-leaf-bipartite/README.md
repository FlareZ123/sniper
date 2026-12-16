# WOWII 177 — second-smallest-degree leaf/bipartite bound

**Status:** Complete affirmative self-contained proof, with stronger independent-set bound; independent reviews pending. **Prior external submission disclosed:** November 20, 2026 Riku Sakaguchi proof awaiting curator review. No verified original count increment; compare priority before any promotion.

## Exact problem

For finite simple connected G of order >=2, L=max leaves of a spanning tree, b=maximum induced bipartite order, alpha=independence number, sigma=second-smallest degree (with multiplicity), prove L+b>=2alpha+sigma.

[Official WOWII 177](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced August 8, 2005. See [source record](resources/source.md).

## Result

[Agent22 analytic proof](im-results/strong-independent-complement-agent22.md) establishes L>=|A|-alpha(G-A)+s(A) for **every** independent set A of size >=2, where s(A) is the second-smallest G-degree on A. It constructs a star on a high-degree A center, extends through B=G-A components while maintaining B-leaves, reserves s-1 leaves, and appends the remaining A vertices outside the reserve. The sole exceptional case (B a union of cliques, only a possible exceptional low-degree A connector crosses components) has an explicit alternative construction. Choosing maximum A proves the conjecture, with complete graphs handled separately. Sharp for joins of an independent a-set and clique of any positive order. Also gives L>=a-m+t+s-2 for any high-degree A center touching t of m B-components when s>=2.

[Executable diagnostic](sims/check_wowii177_agent22.py), [output](sims/check_wowii177_agent22.out): all 995 connected atlas graphs, 80 seeded random graphs, 16,874 independent-set constructions, and three explicit exceptional-connector cases PASS. Computation is corroboration, not part of proof.

**[Sharp neighborhood-transversal refinement](im-results/neighborhood-transversal-agent22.md):** for any nonempty independent A and integer s with at least one A degree >=s, let h be the minimum size of a B-subset meeting every low-degree (<s) A neighborhood. Then L>=|A|-alpha(G-A)+max(1,s-max(0,h-1)); hence L+b>=2alpha+the same threshold term for maximum A. This handles arbitrarily many low vertices sharing a neighbor, and recovers the original stronger theorem at h<=1. Exact split examples for every 0<=h<=s. [Diagnostic](sims/check_transversal_agent22.py), [output](sims/check_transversal_agent22.out): 71,116 independent-set/threshold cases PASS, including 2,817 strict improvements over the earlier bound. Review/priority pending. Gives WOWII180 sufficient condition threshold term >=E(r)-alpha+1; general 180 remains open.

## Next

Independent A/B check exact proof; compare the stronger local theorem to prior literature and the November 20 submission. Explore equality for sigma>=2. No separate count for the sharpness/local refinements.
