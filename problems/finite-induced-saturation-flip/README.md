# Finite H-free flip graphs and induced saturation

**Status:** active; analytic partial theorem, original general classifications unresolved.

Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (online 24 March 2026), Problems 8.1–8.2; arXiv:2506.08810v3 Problems 21–22. [Source and open-status evidence](resources/source.md).

For fixed finite H, the flip graph has the induced-H-free labeled n-vertex graphs as its vertices, with adjacency for one edge toggle. Problem 8.2 asks which H give disconnected flip graphs for all sufficiently large n. Problem 8.1 asks whether infinitely many noncomplete, nonempty H admit no finite induced-saturated graph.

## Current established-at-author-level findings

[Agent 5 exchange-product and sharp threshold proof](im-results/p3-isolates-flip-threshold-agent5.md) establishes that for H=P3 disjoint union t isolates the empty graph's component is precisely all matchings whenever n>=2t+3. Every H-free graph has an addition-only path to K_n for n<=min(2t+2,t+9); for t<=10 the upper limit improves to min(2t+2,t+10). The [private-coordinate core argument](im-results/p3-isolates-private-core-agent5.md) strengthens monotone connectivity to n<=min(2t+2,t+14). Thus the first disconnection order is exactly 2t+3 for t=0,...,12. The complement family is equivalent. If alpha(G)<=t+2, the monotone connectivity-to-complete conclusion holds for all n<=2t+2. For every larger independent maximal set, all one-token exchanges form a Cartesian product of cliques and each exterior vertex is complete to at least s-t+1 blocks.

The same proof shows eventual disconnection is equivalent to disconnection at one finite order for arbitrary H (hereditary restriction plus isolate/universal extension). A union of t+2 triangles supplies a finite induced-saturated graph for H=P3+tK1; this is a positive-saturation companion, not a negative answer to Problem 8.1.

[Exact atlas regression](sims/check_p3_isolates_agent5.py): PASS 7,198 H-free graph/parameter pairs and 635 maximal-set products, through seven vertices.

## Remaining proof obligations

General H classification and infinitely many negative finite-saturation examples remain open. Sharp P3+tK1 thresholds for t>=13 require a stronger exterior-set-system argument; all independent-set cores of size <=t+2 are already covered. Independent persistent reviews and scoped novelty audit pending; no verified original count change.