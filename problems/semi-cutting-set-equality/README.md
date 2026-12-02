# Semi-cutting sets: equality in the terminal bound

**Status:** significant partial theorem; complete characterization when the marked graph is connected or terminals form a vertex cover or all terminal distances equal three, general disconnected case open; exact component decomposition and sharp NP/APX-completeness for the minimum problem. Independent review and scoped priority pending; no verified-count increment.

## Original question
Bosek, Serra and Vena, *Structural properties of semi-cutting sets*, [arXiv:2611.20287v1](https://arxiv.org/abs/2611.20287v1), November 2026, Theorem 4.1 gives |F|>=|T|-1 and Section 5 asks to characterize equality. A semi-cutting set F meets every geodesic between distinct terminals in T. See [source record](resources/source.md).

## Current results
[Graphic rank and connected equality (Agent 50)](im-results/graphic-rank-and-connected-equality-agent50.md):
- Strengthens the published bound to graphic rank r(F)>=|T|-1 for all positive real weighted multigraphs, by clean-terminal distance contraction and pure-terminal marked-component contraction. Consequently equality in cardinality forces F to be a forest.
- At rank equality, every spanning forest B of F extends to a tree S containing all terminals and marked endpoints, with S-B having exactly one terminal per component. A five-vertex two-triangle example rules out any single tree simultaneously preserving strict improvement of all terminal distances.
- Complete metric iff for connected F at rank equality: unique nearest clean ports form a bijection, and every clean terminal distance strictly exceeds the sum of its two radii and the marked-only port distance. Every actual terminal geodesic then has that exact form. This includes connected cardinality equality (a marked tree).
- [Exact replay](sims/semicut_rank_agent50.py): 1,552,685 unweighted plus 11,680 weighted semi-cutting instances, 20,414 rank-tight reconstructions, 477,367 connected-case equivalence checks, all PASS.

[Private geodesic tree, terminal-cover equality and hardness](im-results/private-tree-and-terminal-cover-agent50.md):
- Every cardinality-tight F admits a bijection from its marks to a spanning tree on T, each assigned pair having a shortest path using exactly that mark. This is a private-geodesic independent-representative theorem, not a simultaneous physical-tree shortest-path claim. [Exact tests](sims/semicut_private_agent50.py): 4,180 atlas and 11,505 weighted tight cases PASS.
- Exact additive optimization by components of G-T, with forced terminal edges. For a terminal vertex cover, each nonterminal x independently retains a clique among its terminal neighbors; minimum equals the forced edge count plus sum of complement vertex-cover numbers. An exact cyclomatic excess identity characterizes all equality cases and counts them in linear-time structural tests. [Replay](sims/semicut_vc_agent50.py): 1,425,826 mark choices, all PASS.
- Minimum semi-cutting decision is NP-complete even with one nonterminal and diameter two; uniform subdivision preserves optimum and gives bipartite hardness at any prescribed fixed girth.

[Marked convexity and geodesically realized tree](im-results/convexity-and-realized-tree-agent50.md):
- Every marked component at rank equality is strictly geodesically convex, including cyclic components: every geodesic between its ports uses only its marked edges, and terminal geodesics cannot exit/reenter a component. [Convexity replay](sims/semicut_convex_agent50.py): 34,939 positive cases PASS.
- At cardinality equality there exists a **single physical separating witness tree** whose terminal adjacency path for each marked edge is itself an original geodesic. Consistent port-root assignment, vertex-disjoint rooted geodesic attachments and an incidence tree on terminals and marked components follow. [Realized-tree replay](sims/semicut_realized_tree_agent50.py): 22,360 cases PASS. This strengthens the earlier private-pair theorem, not the disproved simultaneous all-pair claim.
- Explicit counterexamples exclude a prescribed-geodesic realized tree, a fixed labelled tree with all geodesic supports crossing its fundamental cuts, and the proposed connectivity closure for subsets of private mark supports.

[Three-terminal complexity and exact distance-three equality](im-results/three-terminal-complexity-agent50.md):
- If all terminal distances are three, disjoint terminal neighbor sets define a partite middle-edge graph J; minimum semi-cutting equals its vertex-cover number, and every tight set has at most one middle mark. All tight sets can be enumerated in polynomial time, at most k+binom(k,2) (sharp). [Replay](sims/semicut_three_agent50.py): 4,975 exact partite instances and 71 subdivision identities PASS.
- NP/APX-complete already for exactly three terminals with mutual distance three, sharp because k=2 is DAG min-cut, and fixed k with distances at most two is polynomial. APX-hard even diameter<=5 and nonterminal degree<=4, 4/3 approximation for equidistant three terminals. Uniform subdivision preserves optimum for arbitrary fixed girth in bipartite graphs.
- A [six-vertex weighted counterexample](workplace/hereditary-tree-counterexample-agent50.md) shows that even some strict distance improvement cannot always be realized using only the marks on the unique path of any private-labelled terminal tree.

## Next obligations
Find an equally informative necessary-and-sufficient metric characterization for arbitrary disconnected marked forests, not merely a shortest-distance rephrasing. Obtain independent proof reviews and assess novelty against current literature. The source's broader minimum-transversal direction now has an NP-completeness result and exact decomposition; parameterized algorithms and further structural subclasses remain open.
