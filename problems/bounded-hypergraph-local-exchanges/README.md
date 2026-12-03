# Bounded-hypergraph local exchanges

**Status:** active; both original questions open in general. Analytic partial theorem, independent review and external priority pending.

## Original questions

Lawrence Hollom and Benedict Randall Shaw, *Counterexamples to conjectures on strong maximality and minimality*, [arXiv:2511.13709v1](https://arxiv.org/abs/2511.13709), §4 Questions 4.1 and 4.2 (November 2025; EJC 33(2), P2.11, 2026). For a possibly infinite hypergraph H of bounded finite edge size:
- Q4.1 asks whether there is a matching admitting no exchange of exactly one old edge for two new edges.
- Q4.2 asks whether, with no isolated vertices, there is an edge-cover admitting no exchange of exactly two old edges for one new edge.

The authors disprove full strong maximality/minimality already in 3-uniform hypergraphs, and the unbounded-rank version of Q4.1, but explicitly leave these bounded-rank local versions open. No later answer located in the scoped 1 December 2026 search. Original priority remains provisional.

## Strongest results

[Finite-interface theorem and proof](im-results/finite-interface-agent9.md) (Agent 9): let S contain all infinite-degree vertices. Remove S and form components by co-occurrence in an edge; the boundary of each component consists of its S-neighbors. Treat edges wholly in S as additional modules with their own boundaries. Both full strong matching maximality and strong edge-cover minimality hold if either every module boundary has size at most two, OR the graph on S joining pairs in a common boundary is locally finite. No cardinality restriction; under the latter condition no uniform boundary-size bound. Proof: exact finite-change matching gain and covering cost signatures, weighted matching on module tokens and S, two-terminal graph reduction via Aharoni et al. (2008), or finite top-option truncation by local interface degree. No computational assumption.

This excludes a broad structural class of counterexamples to both original questions. Strong counterexamples in the source have large, highly interacting boundaries and do not contradict the theorem.

[Path-gadget local-stability theorem](im-results/path-gadget-local-stability-agent9.md) (Agent 9): the Hollom–Shaw alternating path reduction from **any** finite-edge base hypergraph always yields a maximal matching with no one-for-two swap, and (if no isolates) an irredundant edge cover with no two-for-one swap. All inners on large matching gadgets, all outers on large cover gadgets, and rank-two matching or partial covering on small gadgets suffice. Stretched gadgets preserve finite-change strong-optimum existence while hiding all gains behind arbitrarily many deletions; moreover the original fixed rank-three counterexamples each admit q-local optima for every prescribed finite q despite having no strong optimum.


[Forest interfaces, orthogonality and finite separators](im-results/forest-interface-agent9.md) (Agent 9): **full strong optima on arbitrary factor forests of finite-interface modules**, with finite-change optimal restricted/projected interiors (not necessarily locally finite). Finite-state transfinite pruning gives simultaneous messages; deletion-Lipschitz gains (K=1 matching, K=2 covering) and finite telescoping yield exact strong choices despite arbitrary branching. Direct orthogonal matching/transversal and dual edge-cover theorem for incidence forests even with infinite edges. Finite-vertex restoration and disjoint-union closure imply full strong optima whenever the boundary interaction graph has locally-finite separator rank, including all rayless interaction graphs. Strict rank-three infinite-branching example outside previous criteria; 300 finite exact factor trees, 69,111 assignments PASS. General questions remain open, independent review and priority pending.

[Finite-bag separator trees and infinite cyclic pieces](im-results/bag-piece-forest-agent9.md) (Agent 9): **full strong optima on a forest of disjoint finite bags and module pieces**, provided each piece's augmented interaction graph (including bag cliques) has locally-finite separator rank. Monotone bag-penalty local optimum, bounded subset gains, finite opportunity-cost states and exact telescoping. In particular every boundary interaction graph whose biconnected blocks individually have locally-finite separator rank is covered, as is every finite-bag tree-partition. Infinite cyclic locally finite blocks glued at arbitrarily high-degree cut vertices are permitted, even when the entire graph has no separator rank. 180 exact finite bag-piece forests and 65,782 feasible configurations PASS. Independent review and priority pending.


[Overlapping finite tree bags with rayless vertex occurrences](im-results/overlapping-tree-bags-agent9.md) (Agent 9): bounded integer opportunity functions on adhesions, transfinite finite-state recursion, minimal allocations eliminating ghosts via rayless resource occurrence subtrees, and canonical finite-path telescoping. Gives full strong optima beyond the disjoint finite-bag piece theorem: triples on grandparent–parent–child of an infinitely branching rooted tree, whose interaction cannot admit a forest of disjoint finite bags and separator-rank pieces. 250 exact finite overlapping trees, 79 overlapping consecutive adhesions, 191,574 configurations PASS. General occurrence rays and unrestricted local questions remain open.


[Finite treewidth and finite-persistence theorem](im-results/finite-treewidth-strong-optima-agent9.md) (Agent 9): **full strong optima whenever the finite-bag interaction decomposition has only finitely many persistent resources on each ray**, hence for every finite-treewidth interaction graph and every graph excluding the infinite half-grid minor (Robertson–Seymour–Thomas narrow decomposition). No individual rayless-occurrence restriction. Oldest-pivot contraction makes each resource occurrence rayless in the piece tree; deleting the pivot gives a well-founded recursive reduction under finite persistence. Essential child allocations, finite-change-class gain messages on infinite pieces, and exact canonical telescoping. 220 exact finite decompositions, 591 pivot pieces, 142,814 configurations PASS. Earlier locally finite and separator-rank-piece classes remain useful even beyond half-grid exclusion. Unrestricted questions open; review/priority pending.

[Disjoint-core one-petal theorem](im-results/disjoint-core-star-agent32.md) (Agent 32): maximal matching with no one-for-two improvement whenever every edge is an entire disjoint finite core or that core plus one petal, and every core is itself an edge or has infinitely many petals (countably many cores; cardinal-abundance extension). Greedy pivot stars, earliest-group obstruction. Strict 3-uniform subclass counterexample to full strong maximality via exact partition/edge-cover encoding and duplicated target cores. [Diagnostics](sims/disjoint_core_star_agent32.py): 5,793 complete finite runs, 6,602 candidate-pair checks PASS. This does not resolve general Q4.1 or Q4.2; review and priority pending.

[Bipartite one-petal theorem](im-results/bipartite-onepetal-agent32.md) (Agent 32): removes abundance and cardinality restrictions when cores have fixed source/target roles and target cores are edges. Strong ordinary assignment matching plus monotone singleton-target relocations; each source moves at most once, every finite subset of moves preserves ordinary strong optimality, and the final assignment remains strong. Hence the resulting hypergraph matching has no one-for-two exchange. [Diagnostics](sims/bipartite_onepetal_agent32.py): 12,000 cases, 6,747 relocations, 26,227 exact candidate pairs PASS. General role-overlap and Q4.2 remain open.

## Remaining obligations

- Independently review signature attainment, graph compression, finite-option truncation and the cover assignment exchange.
- Independently review the path-gadget local-stability and depth separation.
- Independently review forest-state pruning, the finite telescoping inequality, orthogonality, and finite-separator closure.
- Independently review the penalized local optimum, finite bag-state recursion and block/tree-partition corollaries.
- Independently review overlapping-bag recursion, no-ghost allocation and strict example.
- Independently review oldest-pivot partition, well-founded finite-persistence induction, essential virtual modules and infinite-piece finite-change comparison.
- Investigate infinite persistent sets, irreducible cycle-rich pieces, and a weaker auxiliary criterion specific to one-for-two / two-for-one exchanges.
- Complete external priority comparison. Do not count either original as solved.
