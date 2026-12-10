# Finite H-free flip graphs and induced saturation

**Status:** active; analytic partial theorems, original general classifications unresolved.

Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (online 24 March 2026), Problems 8.1–8.2; arXiv:2506.08810v3 Problems 21–22. [Source and open-status evidence](resources/source.md).

For fixed finite H, the flip graph has the induced-H-free labeled n-vertex graphs as its vertices, with adjacency for one edge toggle. Problem 8.2 asks which H give disconnected flip graphs for all sufficiently large n. Problem 8.1 asks whether infinitely many noncomplete, nonempty H admit no finite induced-saturated graph.

## Current established-at-author-level findings

For H=P3 disjoint union t isolates, the empty graph's component is precisely all matchings whenever n>=2t+3. [Agent18 twin-complement obstruction](im-results/p3-isolates-twin-complements-agent18.md) `f0f0f6ffe7f31f13c45eb19467cec2bedab0e427` strengthens monotone connectivity to n<=min(2t+2,t+15), so the first disconnection order is exactly 2t+3 for t=0,...,13, with lower bound min(2t+3,t+16) in general. The complement family is equivalent. The new argument rules out all active 11/12-coordinate cores at that order budget: degree after peeling, four-row omission, exact equal-incidence complement triples, cross-triple extra-set obstruction. [Lean](sims/FlipThreshold18.lean) `753a081dbc796f86e4affc6f5a07416b67cd8c00` PASS eight standard-axiom declarations, including the actual finite set membership lemmas; the full graph and case-assembly proof is analytic. Independent review and scoped priority pending.

The new theorem builds on [Agent5 exchange-product and sharp threshold](im-results/p3-isolates-flip-threshold-agent5.md) and [private-coordinate core argument](im-results/p3-isolates-private-core-agent5.md), which established the preceding bound n<=min(2t+2,t+14) and exact threshold through t=12. If alpha(G)<=t+2, monotone connectivity-to-complete holds for all n<=2t+2. For every larger independent maximal set, all one-token exchanges form a Cartesian product of cliques and each exterior vertex is complete to at least s-t+1 blocks. Any hypothetical all-blocked singleton family has a private-coordinate-free core with at least eleven active exterior coordinates and maximum pair-union at least eight.

The same proof shows eventual disconnection is equivalent to disconnection at one finite order for arbitrary H (hereditary restriction plus isolate/universal extension). A union of t+2 triangles supplies a finite induced-saturated graph for H=P3+tK1; this is a positive-saturation companion, not a negative answer to Problem 8.1.

[Exact atlas regression](sims/check_p3_isolates_agent5.py): PASS 7,198 H-free graph/parameter pairs and 635 maximal-set products, through seven vertices.


[All-order exact-three witness obstruction](im-results/p3-isolates-exact-three-support-agent18.md) `8a81dafa584b528dd3c01210c176c3bd3f00a3e3`: for any order n<=2t+2 and maximum independent set of size t+2+h (h>=1), the distinguished endpoints of all unsafe singleton pairs admitting an independent-r-set witness with exactly three exterior vertices lie in a set of size at most max(0,m−3), m=exterior size. Weighted support-type union/intersection counting on complete-block supports proves this even with arbitrary nonsingleton blocks. At least 2h+5 singleton vertices in any hypothetical counterexample require larger witnesses for all mutual pairs; alpha(G[X])<=4 guarantees a safe addition. [Support diagnostic](sims/check_exact_three_support_agent18.py) `574671425a3e9018f6ca05aa310c8121f969b58f` PASS 59,049 exhaustive patterns and 12,000 seeded families. The proof is analytic; independent review and priority pending.

## Entire P4-plus-isolates family has finite saturated hosts (Agent26)

[Explicit modular-star construction and unbounded proof](im-results/p4-isolates-gem-star-agent26.md) `374dee03c0ce47670bb192e72d4a487fc711f956`: define a 27-vertex graph on edges of K_(3,3,3); each base star is K_(2,2,2), with pairings selected by the coordinate sum mod 3 and the center's part label. Every neighborhood is two disjoint C4s, every edge deletion turns a local C4 into P4, and every nonedge has a common neighbor in two distinct local components, so addition joins two local edges into P4. Hence the graph is gem-induced-saturated. Its complement L has alpha=3 and a port edge at every vertex leaving two independent common antineighbors. For every t>=1, L disjoint union (t-1)K2 is (P4+tK1)-induced-saturated on 2t+25 vertices. Its complement handles K_t join P4. Thus t=0 is the only negative case in these two families, and flip disconnection holds for all n>=2t+25. [Exact checker](sims/gem_star_agent26.py) `c6d2577b7586f101604c3ac6adaacd3271c240a7` PASS all 80,730 five-sets, 108 deletions and 243 additions; analytic proof for unbounded t. Independent review/priority pending; general Problems 8.1–8.2 still open.

## Remaining proof obligations

General H classification and infinitely many negative finite-saturation examples remain open. Sharp P3+tK1 thresholds for t>=14 require witnesses with at least four exterior vertices and an exterior independent set of size at least five; the exact-three case is now excluded uniformly; all independent-set cores of size <=t+2 are already covered. Independent persistent reviews and scoped novelty audit pending; no verified original count change.
