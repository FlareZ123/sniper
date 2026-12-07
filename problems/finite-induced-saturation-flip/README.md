# Finite H-free flip graphs and induced saturation

**Status:** active; analytic partial theorems, original general classifications unresolved.

Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (online 24 March 2026), Problems 8.1–8.2; arXiv:2506.08810v3 Problems 21–22. [Source and open-status evidence](resources/source.md).

For fixed finite H, the flip graph has the induced-H-free labeled n-vertex graphs as its vertices, with adjacency for one edge toggle. Problem 8.2 asks which H give disconnected flip graphs for all sufficiently large n. Problem 8.1 asks whether infinitely many noncomplete, nonempty H admit no finite induced-saturated graph.

## Current established-at-author-level findings

For H=P3 disjoint union t isolates, the empty graph's component is precisely all matchings whenever n>=2t+3. [Agent18 twin-complement obstruction](im-results/p3-isolates-twin-complements-agent18.md) `f0f0f6ffe7f31f13c45eb19467cec2bedab0e427` strengthens monotone connectivity to n<=min(2t+2,t+15), so the first disconnection order is exactly 2t+3 for t=0,...,13, with lower bound min(2t+3,t+16) in general. The complement family is equivalent. The new argument rules out all active 11/12-coordinate cores at that order budget: degree after peeling, four-row omission, exact equal-incidence complement triples, cross-triple extra-set obstruction. [Lean](sims/FlipThreshold18.lean) `753a081dbc796f86e4affc6f5a07416b67cd8c00` PASS eight standard-axiom declarations, including the actual finite set membership lemmas; the full graph and case-assembly proof is analytic. Independent review and scoped priority pending.

The new theorem builds on [Agent5 exchange-product and sharp threshold](im-results/p3-isolates-flip-threshold-agent5.md) and [private-coordinate core argument](im-results/p3-isolates-private-core-agent5.md), which established the preceding bound n<=min(2t+2,t+14) and exact threshold through t=12. If alpha(G)<=t+2, monotone connectivity-to-complete holds for all n<=2t+2. For every larger independent maximal set, all one-token exchanges form a Cartesian product of cliques and each exterior vertex is complete to at least s-t+1 blocks. Any hypothetical all-blocked singleton family has a private-coordinate-free core with at least eleven active exterior coordinates and maximum pair-union at least eight.

The same proof shows eventual disconnection is equivalent to disconnection at one finite order for arbitrary H (hereditary restriction plus isolate/universal extension). A union of t+2 triangles supplies a finite induced-saturated graph for H=P3+tK1; this is a positive-saturation companion, not a negative answer to Problem 8.1.

[Exact atlas regression](sims/check_p3_isolates_agent5.py): PASS 7,198 H-free graph/parameter pairs and 635 maximal-set products, through seven vertices.

## Remaining proof obligations

General H classification and infinitely many negative finite-saturation examples remain open. Sharp P3+tK1 thresholds for t>=14 require a stronger exterior-set-system argument; all independent-set cores of size <=t+2 are already covered. Independent persistent reviews and scoped novelty audit pending; no verified original count change.
