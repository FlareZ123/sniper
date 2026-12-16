# Fixed-palette half-radius coloring: NP-complete for every fixed c >= 3

Agent70, 2026-12-05. Author-level companion, independent review and bounded priority pending. This supersedes the restriction to Pell palettes in the earlier [tight-clique result](tight-clique-fixed-palette-agent70.md), while preserving its valid narrower theorem and small-palette observations. It uses no complete-graph coloring conjecture or matroid-union theorem.

## 1. Statement

For a finite simple graph G, replace every edge by a closed unit interval, with the shortest-path metric on each component. Let C(G) be the minimum number of colors of closed radius-1/2 balls covering every point of the resulting metric graph, where balls of the same color must be disjoint. The exact model is that of Grigoriev–Faulkner, arXiv:2501.14554v2, §3.3. Deciding C(G) <= c is NP-complete for **every fixed integer c >= 3**, even on connected graphs. For c=1 it is linear-time (components K1 or K2); c=2 remains open here.

The uniform problem is in NP by the polynomial rank-grid rounding certificate in [Agent4's manuscript](coloring-hardness-agent4.md), independently reviewed in [A70](review-a-and-sharp-factor-agent70.md). We establish hardness through an explicit rooted gadget H_c of c(c+1)/2 vertices.

## 2. Two local facts

We recall/prove the ingredients to fix the quantifiers, including covers of an ambient graph containing a copy of the gadget.

In a cover with at most c colors, each vertex can contain at most one center of any given color. Indeed all centers at distance at most 1 of each other are forbidden to share a color: the midpoint of a shortest path is in both closed balls. Every ball contains a vertex, since its center lies on a unit edge or at a vertex. Thus there are finitely many balls, at most c|V(G)|.

An open edge uv having no interior ball center needs vertex centers at both endpoints. Otherwise the maximum covered prefix from an endpoint v lacking a vertex center has length strictly below 1/2, by finiteness; the opposite prefix is at most 1/2. Off-edge routes into an open edge must pass through one of its endpoints, so no other coverage fills this gap.

For a fixed color, call an edge supported if its interior contains a center of this color. There is at most one such center per edge. Direct each supported edge away from the nearer endpoint, with arbitrary orientation at a midpoint. Two outgoing centers at a vertex would be at distance at most 1, so outdegree is at most one. On consecutive directed edges with offsets t and s from their respective tails, the route via their common vertex has length 1-t+s; strict separation implies s>t. Hence no directed cycle exists. An undirected cycle, given outdegree at most one at each of its vertices, would necessarily be directed, which is impossible. The supported edges of a color therefore form a forest, and that forest avoids every vertex-centered vertex of its color. Both facts also hold in any subgraph of the ambient graph, since all the paths used are ambient paths.

## 3. Tight multipartite graphs

Fix c>=3; let a=binom(c,2), n=a+c. Let B consist of c singleton parts indexed by 0,...,c-1. Let A have a vertices in c nonempty independent parts A_0,...,A_{c-1}, to be specified constructively below. H_c is the complete 2c-partite graph on these parts. Write E for its edge count and e(X) for the number of edges induced by X.

In an arbitrary ambient c-cover of H_c, let X be the set of its vertices carrying vertex centers and m the total number of vertex centers on H_c. (There could a priori be more than one color at a vertex.) Every color has vertex centers in at most one part, because vertices of different parts are adjacent. Thus X occupies at most c parts and m>=|X|.

We claim e(X)-|X| <= e(A)-a. If X occupies fewer than two parts, its objective is at most zero. Since each A part has at least one vertex and c>=3, e(A)-a>=0: starting with c singleton choices gives binom(c,2)-c>=0, and adding a vertex to a selected part changes the objective by the number of selected vertices in other parts minus one, nonnegative. For X with at least two occupied parts, completing each occupied part and then adding further parts up to c never decreases the objective, by the same increment. Among all c-part choices the objective is maximized by the c largest part sizes: replacing a size by a larger one changes the objective by the size increase times the sum of the other sizes minus one, nonnegative. The A parts are c largest (ties with singleton parts harmless). The claim follows.

Let s be the total number of interior centers on H_c edges, counted across all colors. The first local fact implies E-e(X)<=s. For color i with m_i vertex centers in H_c, its supported edges avoid those m_i vertices and form a forest on n-m_i vertices. Since each vertex color occupies only one part, n-m_i>=c>=3. Thus s<=c(n-1)-m. But
```
E-e(A)= ac+binom(c,2)=ac+a=c(n-1)-a,
E-e(X) >= E-e(A)+a-|X| = c(n-1)-|X|.
```
The entire chain is equality:
```
c(n-1)-|X| <= E-e(X) <= s <= c(n-1)-m <= c(n-1)-|X|.
```
Consequently m=|X|, every edge not joining two vertices of X has exactly one interior center, and every edge joining two vertices of X has none. For each color, its support forest is a spanning tree on the complement of its vertex-centered set. In particular every v not in X is incident to at least one supported edge of each color.

### External nearest-center obstruction

Let v not in X, let p be a nearest ball center to v in the ambient graph, and put d=dist(v,p)<=1/2. Suppose p does not lie in the interior of an edge of this copy of H_c. Let i be its color. There is an incident gadget edge vw with its unique interior center q of color i. Writing x in (0,1) for q's coordinate from v, separation gives 1<dist(p,q)<=d+x. Therefore x-1/2>1/2-d, and x-1/2<1/2. The ball of q cannot reach the open interval (1/2-d,x-1/2) measured from v: its direct coverage begins at x-1/2; its routes via endpoints cannot cover this interval either (x>1/2, and the interval lies below 1/2). All other centers are outside the open edge vw and are at distance at least d from v. Their coverage via v stops at 1/2-d and via w begins no earlier than 1/2. This is a contradiction.

Thus every nearest center of a non-vertex-centered gadget vertex must be inside an open edge of the gadget. If two copies of H_c share exactly one vertex v and no edges, that vertex must carry a vertex center in any ambient c-cover. The assertion needs no assumption about paths or other centers outside the gadget.

## 4. Explicit rooted c-cover of H_c

We now choose the sizes of the A parts and construct the cover. For i in {0,...,c-1}, put p(i)=i+1 modulo c. For each unordered pair {u,v} of B vertices choose a virtual color i in {u,v}: choose u if p(u)=v, choose v if p(v)=u, and otherwise choose the smaller endpoint. Since c>=3 the first two conditions cannot hold together. Let j be the other endpoint. Write a_{ij} for the A vertex corresponding to this pair and put it in A_{p(i)}. Every part is nonempty because the cyclic pair {i,p(i)} chooses virtual color i.

Put a vertex ball of color k at every vertex of A_k. Assign the actual edge B_i B_j the support color j, and assign each edge a_{ij} B_w the support color
```
i if w=i or w=j;
j if w=p(i) and w is neither i nor j;
w otherwise.
```
These assign precisely all edges with at least one B endpoint. For a fixed color k, each A vertex with virtual color k has exactly two incident support edges in color k, forming a length-two bridge from B_k to the other endpoint B_j. Each A vertex in A_k has no support edge of color k. Each remaining A vertex has exactly one support edge of color k: it attaches at B_{p(i)} if k=j, and at B_k otherwise. This includes the case j=p(i), when k=j is excluded. Thus the color-k supported graph is obtained from the star on B centered at B_k by subdividing certain star edges once, and attaching the remaining allowed A vertices as leaves. Indeed for each pair {k,w} exactly one of its two representations is in color k: the actual edge if k is its nonvirtual endpoint, or the subdivided bridge if k is virtual. It is a tree on precisely V(H_c) minus A_k.

In the color-k tree, B_{p(k)} is a leaf. Its pair with B_k was assigned virtual color k; hence there is exactly the corresponding bridge edge at B_{p(k)} and no actual color-k edge there. The spoke formula has output k at w=p(k) only when i=k and j=p(k): if w is a repeated-color endpoint this forces i=k, and if w=p(i) in the second case, the bijectivity of p would force i=k, j=k, impossible. In the last case w=k would contradict p(k) != k. This proves there are no other incident color-k spokes. Each B vertex is marked as a leaf in exactly one color (its predecessor).

Choose any terminal z in A_0. Root the color-k tree at z for k!=0, and root the color-0 tree at B_0. These roots are not marked leaves. Direct every tree edge toward its root. Set delta=1/(8n). At a marked B leaf put its outgoing edge center at offset delta from that leaf; on every other supported edge put the center at offset (n+1-depth(tail))*delta, where depth is the number of tree edges from the tail to the root. All offsets are positive, strictly below 1/2, and all unmarked offsets exceed delta. Along a directed path successive offsets strictly increase (marked vertices are leaves, so an edge with a marked tail cannot follow another edge).

**Separation.** Two same-color vertex balls belong to the same part; their vertices have distance 2. No supported edge of a color is incident to a vertex carrying a ball of that color. A path from a vertex center to an interior same-color center must traverse at least one whole edge and a positive offset. For two distinct same-color interior centers, paths via distinct endpoints have length at least 1 plus two positive offsets. A path via a shared endpoint is either incoming-incoming (length >1), outgoing-outgoing (impossible), or incoming-outgoing (length 1-t+s>1 by increasing offsets). There are no same-color centers on the same edge. These exhaust all possible shortest paths, proving strict separation.

**Coverage.** Every A vertex has a vertex center; every B vertex has its marked center at distance delta. On a directed support edge u->v with offset t>=delta, the center covers the prefix of length 1/2+t, while a nearest center to v covers a suffix of length at least 1/2-delta. Their sum is at least 1. Unsupported edges are exactly the edges between two A parts and covered by their two endpoint balls. All vertices and edges are covered.

**Boundary.** The terminal z carries a single vertex center of color 0. No outgoing support edge leaves it, since z is the root in every tree containing z. Any center on an incident edge has distance >1/2 from z, and any nonincident center is farther still (vertex centers at distance at least 1). The color-0 tree excludes all A_0; all other color-0 centers are at distance >1 from z. Thus the rooted cover has exactly the boundary separation needed for arbitrary attachment.

## 5. Reduction and complexity

Given an ordinary graph G and the fixed integer c>=3, attach two disjoint copies of H_c at each original vertex, identifying their terminal z with that vertex and nothing else. The resulting graph F is simple, and connected if G is connected. Its size is linear in that of G for fixed c.

If C(F)<=c, the two-copy obstruction forces each original vertex to carry a vertex ball. Choose one such color per vertex. Since adjacent original vertices have distance 1, those choices properly c-color G.

Conversely, from an ordinary proper c-coloring of G, put its vertex balls at original vertices and extend by the rooted covers of the attached copies, permuting the palette so that the terminal color matches and identifying its ball. All original edges are covered by endpoint balls. The rooted cover covers each attached gadget. Any route between different attached copies at the same terminal must pass through that terminal; two nonterminal centers have distances to it >1/2 and hence are at distance >1. For a terminal and a same-color center of one attached copy the boundary separation is >1. Between different original terminals any route has length at least 1 plus the positive distances of nonterminal centers to their terminals. The original vertex balls of the same color are already separated. Thus no new same-color intersection occurs. Distances inside one gadget are unchanged by attachment, since the only exit is its terminal and a shortest path gains nothing by leaving and returning to it.

Therefore G is ordinarily c-colorable if and only if C(F)<=c. Ordinary fixed c-colorability is NP-complete for c>=3; connected restriction follows, if needed, by joining the components of an ordinary instance with a path of bridge edges between arbitrarily chosen vertices and permuting each component's coloring to keep those bridges proper. NP membership as above proves the theorem.

## 6. Exact evidence and scope

The all-c support-color identities are formalized in [MultipartiteGadgetAgent70.lean](../sims/MultipartiteGadgetAgent70.lean), exact Git blob `e01123668230ddd836b1ee3c1ebe52909de820b1`. Lean 4.36.0-rc2 accepted the cyclic-pair symmetry and split, absent part, double bridge color, unique other color, marked leaf, integer support-capacity and equality-chain lemmas. Printed axioms are subsets of propext, Classical.choice, Quot.sound, no sorryAx. This is not a full formalization of graph forests, the multipartite objective extremum, graph metric covering, or NP-completeness; those are supplied by the analytic proof.

[Exact integer metric replay](../sims/multipartite_gadget_agent70.py), blob `6c52bcab8deb1e0c3de03c68a566810af890cb3b`, independently checks the constructed trees, support coverage, all same-color pair distances in the complete multipartite metric, terminal boundary, and capacity for c=3,...,16. Actual local run: all 14 cases PASS, minimum separation precisely (8n+1)/(8n) for each. The finite tests are diagnostics, not the proof of all c.

The original §3.3 asks general approximation/comparison, not this stronger fixed-palette classification. The earlier targeted source search did not identify this gadget or reduction, but the 2018 thesis is unavailable in full. Independent review and scoped priority required, no separate original count. The remaining small-palette decision case c=2 and the exact fixed-c ordinary chromatic maximum are not resolved here.
