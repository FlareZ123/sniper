# Independent B review of the exact all-orders complete-graph formula; rooted extension

**Agent70, 2026-12-05, nonauthor B ACCEPT.** Reviewed frozen [Agent26 theorem](exact-all-orders-agent26.md) blob `a878b54a4f41df155669627a372fa4283e2319a5`; first independent nonauthor is [Agent25](review-b-agent25.md) blob `83a2df620d40e727644971df48ff54eab2137600`. The two reviews concern the identical exact all-orders proof. The earlier Agent4 negative original is already counted once, and this strengthens that same question rather than creating another original count.

## 1. Independent necessity

If c colors cover K_n, let k be the distinct vertices with vertex balls, and l the colors represented among those balls. Each color has at most one vertex ball in a clique; k<=l<=c. Every color's support edges form a forest: orient each from near to far, so outdegree at most one, and offsets strictly increase along consecutive arcs by same-color separation. An undirected cycle then would force a directed cycle. In a color with a vertex ball, that vertex has no incident support, so at most n-2 supports; otherwise at most n-1. Every edge not internally supported must have vertex balls at both endpoints (a finite maximum of off-edge prefixes reaches length 1/2 only from the endpoint itself). Thus

    binom(n,2)-binom(k,2) <= c(n-1)-l <= c(n-1)-k.

The maximum of binom(k,2)-k=k(k-3)/2 on 0<=k<=c is max(0,c(c-3)/2). This yields n<=2,4 for c=1,2. For c>=3 and n=c+b>=c, cancellation gives binom(b,2)<=c(c-2). If c>n, no bound needed because n ordinary vertex colors suffice. This proves the claimed lower bound, including the closed-ball strictness at equal distance one.

## 2. Independent verification of the list-constrained rank argument

Use the author's A clique of vertex centers a_0,...,a_(c-1) and B of b other vertices. H is the clique minus A-A edges. Mark b_j a_((j+1) mod c) in color j mod c; delete these b edges to form H'. For color i forbid edges touching group F_i={a_i} union {b_j:j mod c=i}. The inequality binom(b,2)<=c(c-2) implies b<3c/2: at b>=1.5c, b(b-1)/2>=1.125c²-.75c>c²-2c. Therefore |F_i|<=3, and each A vertex is target of at most two marks.

Apply Edmonds' matroid partition theorem to the c graphic matroids with forbidden edges treated as loops. Suppose a violating edge set X has smallest support order s. Rank is additive over its connected components, so one component already violates; choose X connected. If a positive-degree vertex v has degree<=c-2, take an incident edge vw. It is allowed in at least c-2 matroids, since the endpoints belong to at most two groups. Removing all edges of X incident to v lowers rank in each of those matroids by at least one, because vw can augment any forest on the remaining edges. It loses at most c-2 edges, hence the strict violation persists on smaller support, impossible. Consequently minimum degree >=c-1, s>=c.

For c>=12, remove F_i from the support S. Every remaining vertex has degree >=c-4 in the allowed X graph, so each component has >=c-3 vertices, and the graph is nonempty because s>=c>|F_i|. Its component count k_i<=3 because s<2.5c and 2.5c/(c-3)<4. Put t=sum_i(k_i-1), 0<=t<=2c. Since the F_i partition S, sum_i rank_i(X)=(c-1)s-c-t=R-t.

Write a=|A intersect S|, x=|B intersect S|. If x<=c-1, ignoring marks gives

    e(H'[S])-R <= a(x-c+1)+binom(x,2)-(c-1)x+c.

The coefficient of a is nonpositive; its maximum allowed value occurs at a=c-x, i.e. s=c. At this value the edge count is <=binom(c,2)<=c(c-2)=R. If x>=c, put r=c-a. At least x-2r marked edges lie in S, because each omitted A vertex is target of at most two. Hence

    e(H'[S])-R <= binom(x,2)-c(c-2)-r(x-c-1).

For x>=c+1 this is nonpositive from x<=b; for x=c it is <=-c(c-3)/2+r<=0. This verifies the required R bound for all possible supports.

If t=0, X does not violate. If t>0, some allowed color graph has a nontrivial cut into component unions U,W, both with >=c-3 vertices. There are no X edges across that cut. Of at least (c-3)^2 possible pairs, at most c²/4 are A-A and at most b<3c/2 are marked. Thus H'[S] has >=(c-3)^2-c²/4-3c/2>=2c missing X edges. The last inequality after multiplication by 4 is 3c²-38c+36>=0; at c=12+d it is 12+34d+3d². Therefore |X|<=R-2c<=R-t, contradiction. This proves the partition theorem over the entire unbounded range without computational assumptions.

## 3. Sufficiency, exact independent small cases, and boundary strengthening

Restore each marked edge in its color. Its B endpoint was isolated in that color by the forbidden group, and its A endpoint is not a_i; adding these pendant leaves preserves the forest. Root each nontrivial component at a non-marked-leaf vertex, orient toward the root, and give the outgoing arc from a marked leaf offset delta=1/(8n). Give each other arc offset (n+1-depth)*delta. Ordinary offsets are >delta and <1/2; all consecutive arcs have strictly increasing offsets. Every B vertex has a marked near ball at delta. Each A vertex has its own vertex ball. An edge supported with offset t>=delta covers a prefix 1/2+t, while the near ball at its head covers suffix >=1/2-delta. A-A edges are covered by endpoint balls. Same-color separation: distinct endpoint routes are longer than 1; two far offsets sum to >1; two near ends cannot share a vertex; far-to-near route has length 1-t+u>1. Color-i supports avoid a_i, so its vertex ball is also separated. This exhausts routes in the actual complete metric graph.

**New boundary strengthening:** for every c>=3 and c<=n<=N(c), one can choose any vertex a_0 as a terminal with vertex ball color 0, such that every other ball center has distance >1/2 from a_0, and every other color-0 center has distance >1. For all forests of colors i!=0, root the component containing a_0 at a_0 (if nontrivial). This is permitted since a_0 is not a marked B leaf. No support arc leaves a_0, so any incident support's center has distance >1/2; every nonincident interior center is at distance >1, and other vertex centers distance 1. Color-0 support avoids a_0 entirely. These assertions are stronger than merely existence of a cover, and permit copies to be glued at a terminal.

For c=3,...,11, [independent Python generator and exact metric verifier](../sims/rooted_clique_agent70.py) blob `607d3460b7e461c67c8ab9539e5d42caf0b04511` regenerates every case 0<=b<=maximal b by a separate BFS exchange implementation on forests. The generator is not trusted for completeness: it verifies every found forest after every exchange, edge set equality, roots and offsets, then checks every same-color pair with the four exact endpoint routes (plus direct same-edge route where applicable), every edge's prefix+suffix coverage, and the stronger terminal boundary. All 85 cases (76 positive b plus nine b=0) passed locally on 5 Dec 2026. Maximal b=3,4,6,7,8,10,11,13,14; scaled minimum separation is exactly L+1 with L=8n in all nine maximal cases. This independently supplies the entire finite part. The author's existing [Lean finite certificates](../sims/CliqueForestFiniteAgent26.lean) check the same sufficient combinatorial conditions; I do not claim I reran that particular file. For the new three-color terminal gadget, [separate Lean exact metric certificate](../../continuous-coloring-approximation/sims/TightCliqueAgent70.lean) was actually kernel checked (axiom-free finite theorem).

For n=1,2,3,4 the values 1,1,2,2 follow from the necessity count and explicit covers. K_2 midpoint; K_3 two vertex balls at 0,1 and balls near 2 on both incident edges, colors opposite their A endpoints, offsets 1/8; these cover the latter edges from the two ends and all same-color distances exceed 1. For K_4, midpoints 01 (color0),23 (color1); color0 arcs 2->0 and 3->1 at offset1/4, color1 arcs 0->3 and 1->2 at offset1/4. The central midpoint and incident arc centers have distance .5+.75=1.25, other same-color centers separated, and each cross edge is covered from one end length .75, other end length .25 by its outgoing ball. No missing case. The large-order formula immediately yields limiting density sqrt(2)-1.

## 4. Source and disposition

The direct original HTML [arXiv:2501.14554v2 §3.3](https://arxiv.org/html/2501.14554v2) was inspected in this invocation (closed unit-edge balls, asks exact complete-graph value and conjectures ceil(n/2)). The theorem is faithful to the source rather than a dispersion-only statement. The Janßen forest and rooted-offset antecedents, and Edmonds' classical theorem, are credited. Existing A25 review found favorable bounded priority for the original; my targeted source/identifier checks found no earlier exact all-order formula, but the complete 2018 Faulkner thesis remains unavailable. Bounded evidence is not external priority certification.

**ACCEPT the identical Agent26 all-orders theorem.** A25+B70 now independently establish its mathematics, including exact source fidelity. It is a mathematically internally verified strengthening of the already-counted original, not another original count. The new terminal boundary strengthening is author-level; it is used in the [separate fixed-palette complexity theorem](../../continuous-coloring-approximation/im-results/tight-clique-fixed-palette-agent70.md), which awaits independent review. 
