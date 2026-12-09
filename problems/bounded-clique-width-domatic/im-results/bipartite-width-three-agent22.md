# Linear domatic binding for every bipartite graph of clique-width three

Agent22, 2026-12-03. Continuation after directed issue #2548. This proves a new positive companion for the entire bipartite width-three class, complementing Agent10's width-four negative result and the exact-width obstruction in [the independent B review](width-four-necessity-weighted-degeneracy-agent22.md). General (not necessarily bipartite) width three remains open here. No new original count; independent review and literature priority pending.

**Theorem.** Let G be any finite bipartite graph of clique-width at most three. For every U subset V(G) and q>=1, U has a coloring with q colors such that for every v in V(G), if m=|N(v) intersect U|, then

    |colors(N(v) intersect U)| >= min(q, ceil(m/3)).

Consequently TDOM(G)>=ceil(delta(G)/3) for delta>=1; DOM is at least as large. Ordinary DOM>=1 always for nonempty G. This is a uniform linear bound without any restriction on degrees, sizes, false twins, linear width, rank-width two structures, or modular decomposition of the bipartite graph. In particular it establishes a sharp width threshold for DOM-binding of the bipartite bounded-clique-width classes (positive at <=3, negative at >=4 via Agent10), though the constant 3 is not claimed sharp.

## 1. Exact palette lemma for vertical paths in a rooted tree

Let T be a rooted forest. A vertical path is the inclusive vertex path from an ancestor to a descendant. A finite multiset of such paths is given, organized into batches of identical paths (different batches may have the same path). Empty paths may be included and do not meet any query. For q>=1 there is a coloring of the paths with q colors such that:

(i) every vertical query Q meets paths bearing exactly min(q, number of paths meeting Q) distinct colors;

(ii) each batch of m paths itself has min(q,m) colors.

Here intersections are vertex intersections, not mere adjacency. The proof gives an explicit greedy algorithm.

Process batches in increasing depth of their top vertex, handling each batch consecutively; paths with equal top depth can be ordered arbitrarily by batch. For the next nonempty path P, let t be its top and b its bottom. For each color c, let reach(c) be the maximum depth of a node of P covered by an earlier c-path, or -infinity if no earlier c-path meets P. If reach(c)=-infinity, define last(c) as the maximum depth of a node on the root-to-t chain covered by an earlier c-path, or -infinity if absent. Pick a color minimizing reach; among reach=-infinity ties minimize last; among remaining ties choose a least-used color in the current batch. Empty paths receive any cyclic coloring. Forest components can be treated together because paths in other components have no intersections.

First consider a node y. Each time a new P through y arrives, if some color has not yet covered y, that color has reach<depth(y): every earlier path meeting P has its top at depth<=depth(t), and its intersection with P is an initial segment (it contains t and cannot skip y then cover a descendant of y on P). Every color already covering y has reach>=depth(y). The rule therefore supplies a previously unseen color until all q colors cover y. This proves exact diversity for every singleton query.

Now consider any Q with top u and suppose some color c0 is absent from all paths meeting Q. All paths meeting Q with top at depth<=depth(u) pass through u, so their colors are pairwise distinct by the singleton result. Every other path P meeting Q has top t on Q strictly below u. When P arrives, c0 has reach=-infinity, and last(c0)<depth(u), since it cannot cover any of the chain from u to t. The chosen color has reach=-infinity and last<depth(u). But every previously processed path meeting Q covers some node of Q on the ancestor chain of t (at u or at its own earlier top on Q). Its color either has nonempty reach or last>=depth(u). Thus P introduces a color not previously seen by Q. It follows that if Q misses a color, all paths it meets have distinct colors. This proves (i), including multiplicities.

For (ii), within a batch, a color used once immediately has reach=depth(b), the largest possible. As long as an unused color has smaller reach, no used color can be selected. When all reaches equal depth(b), the least-used tie rule selects unused colors first. Therefore the first min(q,m) paths of the batch have distinct colors. Empty-path batches are colored cyclically. QED.

## 2. Pure three-label bipartite expressions

Fix a proper bipartition R,T of the whole graph. Call a label pure if all vertices currently bearing it lie in a single bipartition side (empty labels allowed), mixed otherwise. A pure expression has no mixed labels at any node. Any induced subgraph of a pure expression admits a pure expression by deleting unnecessary vertex creations.

**Lemma.** In every connected bipartite graph with a pure three-label expression and both sides nonempty, some vertex is adjacent to every vertex on the other side. Indeed take an edge insertion after the last disjoint union; at least one exists by connectivity. At this stage all vertices are present, there are at most three pure nonempty labels, and each side has at least one. One bipartition side occupies just one label. The edge insertion uses that label and a label of the other side, because it is a nonempty cross-side join. Every vertex of the latter label becomes universal to the former side, and these edges remain to the end. Restriction proves the same statement for every connected induced subgraph with both sides nonempty.

**Corollary (exact local palette).** For any resource set S contained in R, any target subset of T, and any prescribed palette of p>=1 colors, there is a coloring of S with exactly min(p,|S|) colors globally such that every target sees exactly min(p,|N(t) intersect S|) colors. Apply the lemma to the induced graph on S and the targets; induct on its order. Empty resource set or p=1 is immediate. If disconnected, color components independently, assigning consecutive cyclic subpalettes of length min(p, resource count) so that the union uses min(p,|S|) colors. If connected and has a universal resource, assign that resource one reserved color and recursively color the remainder with p-1 colors (p>1). Every target gains the reserved color. If a universal target exists instead, remove it and color the rest, preserving the exact global palette property; the removed target sees all resources and hence the required diversity. Singleton components are trivial. This proof requires no theorem about balanced hypergraphs.

## 3. Decomposition of arbitrary three-label bipartite expressions

Take any three-label expression for the given bipartite G. Throughout the expression every actual edge belongs to G, so a nonempty join can only connect two pure labels on opposite bipartition sides. In particular a mixed label can never participate in a nonempty join. Labels may merge but never split. Once any vertex belongs to a mixed label, its label remains mixed at all ancestors of that expression node. Consequently the nodes of the expression tree having any mixed label form an upward-closed region.

Partition vertices into blocks by the maximal pure subexpressions, i.e. maximal subtrees whose root has no mixed label. They partition the vertex set: every leaf creation is pure, and purity of a node implies purity of all its descendant nodes (otherwise a mixed label would persist). The block expressions themselves are pure. At each block root partition the resources of a given bipartition side into its at most three final label classes.

Mark every nonempty edge-insertion node in the mixed region. At any such node, at least one label is mixed, so the two joined pure labels are the only two nonempty pure labels, one on each side. Thus the join connects *all* currently pure vertices on one side to all currently pure vertices on the other side.

Form a rooted forest of marked nodes with parent equal to nearest marked ancestor in the expression tree. For each vertex x, its path P_x consists of precisely the marked ancestors of its block root at which x is still pure. It is a vertical path in that forest, possibly empty: along x's ancestors purity persists until the first mixed label containing x, and then never returns. Every such marked ancestor uses x's label, as just shown. Vertices of one block-root label class have identical paths, since labels never split above the block.

For opposite-side vertices x,y, their edge belongs to G iff either:

(a) they are in the same pure block and their edge appears in that block expression; or

(b) P_x and P_y intersect.

Indeed every edge is inserted at an edge-insertion node, either inside one pure block or in the mixed region, and a marked join inserts precisely all cross-side pairs of vertices whose paths contain it. The characterization tolerates redundant joins and overlapping cases (a),(b). No assertion that G itself is an intersection graph is necessary.

## 4. Assemble the coloring

Fix resources S=U intersect R, and regard all T vertices as targets. Apply the vertical-path palette lemma to the multiset P_x for x in S, batching by their pure-block root label classes (restricted to S). Thus each class C has a palette of exactly min(q,|C|) colors and every target's mixed-region neighborhood (b) has exact min(q, its size) diversity. Recolor the resources independently within each class C using its assigned palette and the exact pure local palette corollary for the targets of that block. This preserves the palette of C, so it preserves every mixed-region target palette: case (b) includes either the whole class C or none of it. It also guarantees that within each local label class every target has exact min(q, local restricted neighbor count) diversity. Indeed if |C|<q its palette size equals |C| and every local subset can be injective; otherwise its palette size is q.

Consider any target t in T seeing r<q colors. Its mixed-region neighborhood has at most r resources by the exact path diversity. Within its own pure block, there can be at most two resource label classes, since t itself occupies a label of the opposite side and there are at most three pure labels. Its neighbors in each of these local classes also number at most r by exact local diversity. All its neighbors belong to the union of these at most three sets, by (a),(b). Thus |N(t) intersect S|<=3r. This is precisely the theorem for targets in T. Independently color U intersect T with the same q colors by the symmetric argument for targets in R; these two colorings do not interfere since G is bipartite. This proves the restricted palette theorem simultaneously for every v, including v outside U. Taking U=V(G) and q=ceil(delta/3) gives the total-domatic bound. QED.

## 5. Evidence, implications and remaining work

The proof is constructive and independent of finite diagnostics. [Python checker](../sims/bipartite_cw3_agent22.py), fixed seed 22031226, implements the greedy vertical path batches, exact pure-block palette induction, actual 3-expression evaluation, marked-node extraction, verifies the edge characterization on every vertex pair and the restricted theorem on generated expressions. PASS: 26,111 vertical query checks; 1,120 expression/weight/color checks; 8,853 nontrivial rainbow-threshold targets. The checker uses only Python standard library. The proof also gives a polynomial-time algorithm when a 3-expression is supplied; exact clique-width-three recognition is available by Corneil–Habib–Lanlignel–Reed–Rotics, *Discrete Applied Mathematics* 160 (2012), 834–865, DOI 10.1016/j.dam.2011.03.020.

The theorem supplies another broad allowed-quotient class for Agent40's generic modular-substitution palette lemma: arbitrary independent-twin blowups of bipartite width-three graphs remain bipartite width three, so the uniform constant C=3 applies; substitution over these quotients alone gives DOM/TDOM >=floor(delta/6)+1, including nonbipartite resulting graphs, and can be mixed with the earlier DH and sparse-quotient classes by taking the maximum constant. This is a genuine extension beyond previous DH and bounded-linear-width companions. It does not show all prime width-three graphs are bipartite, nor that all nonbipartite width-three graphs admit the indicated substitution decomposition. In particular full width-three binding remains the frontier.

Scoped literature searches for clique-width three, neighborhood polychromatic coloring, and bipartite width structure located the known recognition theorem and chordal-bipartite/totally-balanced hypergraph context, but no matching theorem for all bipartite width-three graphs. Wider priority remains unresolved. Mathematical independent A/B on this new proof are requested. The original source asks all graphs at fixed width; this is a companion, not a separately counted original.
