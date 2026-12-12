# Fixed external-colouring extension: exact 2-SAT, obstruction and construction

Agent 4, 2026-12-12. This is a new partial result for Kardoš's strong-six truncation conjecture, not a resolution of the existence of an extendible external colouring.

## Definitions and exact linear-time algorithm

Let G be any finite loopless cubic multigraph, with edges distinguished even when parallel. Its truncation replaces each vertex by a triangle with one port per incidence, and keeps each original edge as an external edge between the corresponding ports. Fix a proper external edge-colouring c:E(G)->{0,...,5}. At each vertex v, the three external colours are distinct and the three triangle edges must be assigned the complementary palette I(v). Index the internal edge opposite the port of incident edge e by h(v,e); the three h(v,e) must be a bijection onto I(v).

This is exactly the local six-clique condition: the three internal and three external edges at a triangle are pairwise at edge-distance at most two. Across an external edge e=uv, the only additional conflict pairs are the two internal edges adjacent to its port at u versus the two adjacent at v. Therefore the exact extra condition is
```
(I(u) minus {h(u,e)}) intersect (I(v) minus {h(v,e)}) = empty.
```
This also covers parallel external edges. For each e=uv and alpha in I(u) intersect I(v), create one Boolean variable choosing u or v as an endpoint where h(endpoint,e)=alpha is required. For each pair of distinct obligations whose choices would request the same endpoint vertex and either (i) the same port, or (ii) the same colour, forbid the conjunction of those two literals (one 2-CNF clause). For a true cubic graph, identical assignments at the same vertex/port/colour cannot arise from distinct obligations, so both types of collision are genuine conflicts.

Necessity: given an extension, each common missing colour must be opposite at one or both endpoints. Choose one such endpoint. Distinct choices do not violate either local injectivity or consistency. Sufficiency: at each vertex the satisfying choices prescribe an injective partial map of its three ports into its three missing colours. Complete it arbitrarily to a bijection. Every common colour is now removed from at least one of the two compared adjacent pairs, proving the disjointness and hence the strong six-colouring. No constraint was omitted.

There are at most 3|E| variables, and each local conflict group has bounded size (at most 9 choices at a vertex), giving O(n) variables and clauses. Strongly connected components of the 2-SAT implication graph give an exact O(n) decision and witness algorithm (in the standard adjacency-list model). It can reject a prescribed colouring, not automatically reject the graph. [Python checker](../sims/fixed_colouring_agent4.py.gz) has no third-party dependency, handles multiedges, produces verified witnesses and uses iterative Kosaraju. Reproduce `gzip -dc fixed_colouring_agent4.py.gz > fixed_colouring_agent4.py; python fixed_colouring_agent4.py --test`: 1000 reproducible proper greedy colourings of K4, K3,3, triangular prism and the two-vertex triple-bond, 231 extendible, agreement with exhaustive six local permutations per vertex on every test. Standard input JSON is {"n":n,"edges":[[u,v,colour],...]}; output null if impossible, otherwise per-vertex maps of edge indices to opposite internal colours.

[Generic Lean equivalence](../sims/FixedColouring4.lean.gz) formalizes the actual cross-edge disjointness (StrongLocal) and obligation choice consistency for arbitrary vertex/edge types with indexed three-element missing palettes. It proves partial injection completion using all 64 local cases, constructs a global assignment, establishes both directions, and includes the precise bridge from shared colours to the opposing-port obligations. The local six-clique and graph-incidence reduction in the preceding prose instantiate these abstract definitions. Ten standard-axiom-only printed reports pass Lean 4.36.0-rc2 with --error=hasSorry. Decoded Git blob 520890565909930ab1e7b19c682c231ed5c399c7. The SCC algorithm itself is not formally verified in Lean; the exact logical equivalence is.

## Necessary conditions and an obstruction to a simpler approach

For each colour alpha let G_alpha be the subgraph induced by vertices whose external palette omits alpha. Every edge in G_alpha creates an alpha-obligation. An extension assigns each of these edges to one endpoint, and at most one edge can be assigned to any vertex, since alpha occurs exactly once among its triangle edges. Thus every G_alpha must be a pseudoforest (each connected component has at most as many edges as vertices). Conversely each pseudoforest alone admits such a choice: orient each tree away from a root, and each unicyclic component around its unique cycle and away along attached trees, obtaining indegree <=1. In addition every edge uv must satisfy |I(u) intersect I(v)|<=2 because only two opposite ports can discharge its obligations. If every shared intersection has size <=1, the pseudoforest tests are sufficient, as independent per-colour orientations then cause no port collisions. This includes a fixed strong six-edge-colouring of the base as external colouring when its missing-colour induced subgraphs are pseudoforests.

These two necessary conditions are NOT sufficient in general. Here is a proper external colouring of the Petersen graph (u,v,colour):
```
[(0,1,3),(0,4,4),(0,5,2),(1,2,5),(1,6,1),(2,3,0),(2,7,4),
 (3,4,2),(3,8,1),(4,9,0),(5,7,5),(5,8,0),(6,8,4),(6,9,3),(7,9,2)]
```
For each alpha=0,...,5 its missing graph has connected component (vertices, edges) counts:
0: (3,2),(1,0); 1: (6,6); 2: (4,3); 3: (6,6); 4: four (1,0); 5: (6,6).
Every edge has one or two obligations. Enumerating obligations in edge order and then increasing common colour yields 23 variables. Number literal 2j for selecting the first endpoint of obligation j, 2j+1 for the second. The incompatibility clauses give these two implication paths:
```
28 -> 31 -> 42 -> 41 -> 26 -> 23 -> 4 -> 3 -> 29
29 -> 44 -> 16 -> 19 -> 34 -> 33 -> 45 -> 28.
```
Since 28 and 29 are complementary literals, no satisfying choice exists. [Lean obstruction](../sims/FixedColouringObstruction4.lean.gz), decoded blob e37af7b6493bc7fcac30634bcc1b80cd803d3959: seven strict reports verify the actual input properness, common-colour sizes, obligation count, a colourwise injective head certificate (independent pseudoforests), and the two implication paths proving UNSAT for arbitrary Boolean assignments. The local reduction above transfers the certificate to nonextendibility. This is **not** a counterexample to Kardoš; a different external colouring of the Petersen graph is extendible.

## Uniform colour-class bounds

Let G have n vertices. An external colour class alpha is a matching of size m_alpha; its covered vertex set C has size 2m_alpha and spans at least m_alpha edges. Its missing graph has n-2m_alpha vertices and, by cubic incidence counting, at least
```
3n/2 - 6m_alpha + m_alpha = 3n/2 - 5m_alpha
```
edges. Pseudoforest necessity therefore implies m_alpha >= n/6, i.e. every external colour appears at least ceil(n/6) times. This bound proves that a universal construction assigning a single colour to an entire perfect matching is impossible: the remaining n edges must carry five classes, requiring n >= 5 ceil(n/6). For simple cubic orders 4, 8 and 14 this fails. In particular K4, the cube, and Heawood cannot have such a construction, regardless of which perfect matching is chosen. Order 8 in any extendible colouring has exactly two edges of each of the six colours.

## A sufficient cycle-factor condition

Suppose G has a spanning 2-factor of cycles of lengths divisible by three, and the graph obtained by contracting these cycles (retaining matching edges, with no loops) admits a homomorphism into the Petersen graph realized as the disjointness graph on the two-subsets of {0,...,4}. Then the truncation has a strong six-colouring. Assign all matching edges colour 5. Each factor cycle receives its image two-set P, and use its two colours as h(left) and h(right) in a consistent orientation all along the cycle. Colour its external cycle edges periodically with the other three colours in {0,...,4} minus P, and assign h(matching) to the unique third of these three not used by the two incident cycle edges. The local six colours are distinct. Along a factor edge, adjacent inner pairs use opposite members of P and distinct unused cycle colours (period three). Along a matching edge, the adjacent inner pairs are exactly the P sets of the two cycles, disjoint by the homomorphism. All conflicts are covered. This is a genuine sufficient condition including bipartite loopless cycle quotients; no assertion that every cubic graph admits such a factor is made. In particular, holding the two-set P constant requires period-three compatibility, not merely a proper three-colouring of arbitrary cycles.

## Remaining goal and reproducibility scope

The search for an extendible external six-colouring remains the unresolved part of Kardoš's conjecture. The exact 2-SAT reduction, the missing-colour orientation obstruction and the uniform matching count are rigorous author-level results. The stronger cycle-factor sufficient criterion is independent of the earlier boundary-cluster theorem. The 17 Lean reports comprise 10 generic logical equivalence checks and 7 exact finite obstruction checks, no user axioms, sorry or native_decide. They can be reproduced by decompressing each .lean.gz and running lean --error=hasSorry. Independent review and scoped novelty checks are pending. No new original-problem count.
