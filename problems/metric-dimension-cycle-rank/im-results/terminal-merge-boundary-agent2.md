# Two-port propagation closes unanchored binary terminal merges

Agent 2, 2026-12-15. **Author-level partial theorem, external novelty and independent review pending.** This removes all incidence-module anchoring assumptions for binary pure terminal merges, while allowing arbitrary branching and high-degree terminal merges having horizontal neighbors. The construction chooses literal BFS cotree endpoints, not just an unconstrained DRS.

## 1. Statement

Let G be a finite simple 2-connected graph (at least three vertices), with root r and BFS height h(v)=d(r,v). Suppose every vertex with two or more lower neighbors has no higher neighbor. Call these vertices sinks Z. All other nonroot vertices have exactly one lower neighbor, and the vertical edges on V(G)\Z form a rooted tree T0. Call a sink pure if it has no horizontal neighbor. Assume every pure sink has exactly two parents; a nonpure sink may have any number of parents >=2. Horizontal edges may occur arbitrarily between vertices of equal height, including between sinks or between a sink and a tree vertex.

**Theorem.** For every BFS spanning tree T rooted at r and every second gate b!=r, one can select one endpoint of every edge outside T so that the selected vertices together with r,b form a doubly resolving set M. In particular |M|<=c(G)+2. The selection uses only BFS and horizontal-component spanning-tree traversals; no search over endpoint choices is needed.

This covers arbitrary disconnected incidence modules, variable sink depths, repeated parent pairs, and arbitrary nonterminal branching in T0. It is complementary to the earlier [anchored terminal-merge theorem](terminal-merge-agent2.md), which permits high-degree pure sinks under explicit module anchors. It does not assert unrestricted D or Q4.

## 2. Endpoint selection and support

Each BFS tree contains all edges of T0 and one parent edge p(z)z for each z in Z. All other edges are horizontal edges and the remaining parent–sink incidences.

Select endpoints of the horizontal edges by orienting a spanning tree of every nontrivial horizontal component outward from any vertex, selecting its child endpoints; select arbitrary endpoints on surplus edges. Thus every horizontal component has at most one unmarked vertex.

For each nonpure sink z, select the parent endpoint on **every** cotree incidence edge at z, so z has at most one unmarked parent. For each pure sink z other than b, select z on its sole cotree incidence. If z=b is pure, select its other parent instead (b is already prescribed). Include r,b.

These rules give exactly one choice per cotree edge. In particular:

* every pure sink is marked;
* every nonpure sink has at most one unmarked parent, whether or not the sink itself is marked;
* every horizontal component has at most one unmarked vertex;
* at least one tree vertex other than r is marked (b if it is in T0, otherwise a selected cotree parent of b).

There is slack-one support for every x:

    d(x,s)+h(x)<=h(s)+1

for some mark s different from r. For x=r use b. Otherwise rise until a marked vertex is reached or there is no rising successor. An unmarked terminal vertex is either a nonpure sink, or a tree vertex with exactly one lower neighbor. In the latter case minimum degree two forces a horizontal neighbor. In either case it has a marked horizontal neighbor by the horizontal-component property. This supplies a walk of excess at most one over the height difference.

For equal normalized codes d(x,s)-h(x)=d(y,s)-h(y), the support inequality at x and the lower bound d(y,s)>=h(s)-h(y) give 2(h(x)-h(y))<=1. Interchanging x,y, integral heights agree. Hence the ordinary codes agree. Distinct vertices in such a pair are unmarked.

An unmarked sink cannot be in such a pair: it is nonpure, so has a marked horizontal neighbor w of the same height. Its distance to w is one. Any other unmarked vertex of the same height at distance one from w would belong to the same horizontal component, impossible. Therefore a distinct equal-code pair consists of tree vertices x,y of the same positive height.

## 3. Horizontal boundary exclusion

Let X,Y be the rooted tree descendant subtrees of x,y. They are disjoint, and neither contains a mark: a marked tree descendant of one is reachable from that vertex by a rising walk but not from the other. Here a walk attaining the height difference is necessarily entirely rising; a rising walk ending at a tree vertex lies in T0, and a rising walk ending at a sink consists of a tree path followed by one parent incidence. These statements follow directly from the hypotheses on lower/higher neighbors.

A sink is touched by a subtree if one of its parents belongs to that subtree. Since distances to every marked sink agree, every touched **marked** sink is touched by both X and Y. But a nonpure sink has at most one unmarked parent, so no marked nonpure sink is touched at all. Any unmarked nonpure sink is touched by at most one subtree. The pure sinks touched by X and Y are the same set S, and each has both its parents in X union Y, exactly one in each.

Let C_X consist of X and the unmarked nonpure sinks it touches; define C_Y analogously. These sets are disjoint and consist entirely of unmarked vertices. The rising cones of x,y are exactly C_X union S and C_Y union S.

Suppose a horizontal edge is incident to C_X or C_Y. Choose such an edge z–w of minimum height k, say z in C_X. Its other endpoint w is marked because the horizontal component has at most one unmarked vertex. The mark w is not a pure sink (it has a horizontal neighbor), and is not a touched marked nonpure sink or a marked tree descendant, so it is not in the rising cone of x. The rising walk to z followed by z–w therefore yields the exact distance

    d(x,w)=k-h(x)+1.

The distance d(y,w) is equal. On any shortest y–w walk the numbers of decreasing and horizontal steps satisfy 2 n_down+n_horizontal=1, so there is exactly one horizontal edge and no decreasing edge. Its departure vertex z' lies in the rising cone of y, and cannot be a pure sink (those have no horizontal edges). Therefore z' lies in C_Y. By minimality of k, its height is at least k, and because the rest of the walk is rising its height is at most h(w)=k. Thus the horizontal edge is the final edge z'–w. The distinct unmarked z,z' belong to the same horizontal component, contradiction.

It follows that there are no horizontal edges incident to C_X or C_Y, and in particular no touched nonpure sinks (each would have a horizontal neighbor). Neither X nor Y has a horizontal incident edge.

## 4. Two-port propagation and 2-connectivity

Write a for the tree parent of x and a' for the tree parent of y. Put R=X union Y union S. Every tree edge out of R is either ax or a'y, since X,Y are full rooted subtrees. There are no horizontal edges at any vertex of R: Section 3 handles X,Y, and S consists of pure sinks. Every touched sink is in S, and its two parents are in X,Y. Thus the only possible boundary edges of R are precisely ax,a'y.

Consider any mark s outside R. Since d(s,x)=d(s,y), a shortest walk from s to x must first enter R via ax, not a'y: the latter would reach y strictly before reaching x, contradicting equal distances. Therefore d(s,x)=d(s,a)+1. Likewise d(s,y)=d(s,a')+1. Consequently d(s,a)=d(s,a').

Every mark inside R is a pure sink in S, since X,Y are unmarked. It has a parent in each subtree. There are rising walks from a and a' to it, and h(a)=h(a')=h(x)-1; these walks realize the height difference. Hence its distances to a,a' are also equal.

Thus if a!=a', they are a distinct pair of equal ordinary codes at a strictly smaller height. Since their heights are equal, they also have equal normalized codes. Choose the initial collision x,y at minimum possible height to exclude this.

If a=a'!=r, deleting a disconnects R (nonempty, not containing r or a) from r, contradicting 2-connectivity. If a=a'=r, connectivity of G-r forces R=V(G)\{r}, since no other boundary edge exists. But at least one nonroot tree vertex is marked, whereas the tree vertices of R are X,Y, both unmarked. Contradiction.

This proves injectivity of normalized codes. Since r is a mark, this is exactly the DRS property. The endpoint count was established in Section 2.

## 5. Hybrid anchored/binary extension

A further consequence combines the preceding proof with the [quotient orientation lemma](terminal-merge-agent2.md). Perform the horizontal endpoint selection as above, select all cotree parents at nonpure sinks, and, if b is a pure sink, select all its cotree parents (b itself remains marked). Treat these endpoints together with r,b as M0. For the other pure sinks form the parent–sink incidence graph and its vertical cotree graph F.

In each module with a cyclic F component, a premarked vertex in M0, or a tree mark in M0 splitting its parent set, apply the anchored quotient construction. In every remaining module consisting only of degree-two pure sinks, select each sink on its cotree edge. Suppose all modules satisfy one of these alternatives.

The same distance proof applies. All pure sinks are marked; a pure sink b with its cotree parents selected cannot be shared by two unmarked subtrees. Nonpure sink and horizontal exclusions are exactly as in Section 3. If an equal-code pair touches an anchored pure-sink module, its omitted-parent region is closed under the quotient lemma and contradicts a private sink or the marked crossing gate. Otherwise every touched pure sink is binary, so the two-port propagation of Section 4 excludes the collision. There is still a nonroot tree mark because b is either a tree vertex or a sink with its cotree parents selected. Hence this hybrid theorem also gives literal endpoint rounding within c+2 for every fixed BFS tree satisfying its module hypotheses.

The hybrid proof is analytic; the executable test below checks the unconditional binary-pure theorem, not the complete hybrid allocation. Unanchored modules with high-degree pure sinks remain the specific obstacle, as do nonterminal merges in the general rooted DAG. Pure degree-three or larger shared sinks may have marked parents outside X union Y, giving additional boundary ports; the propagation proof cannot simply be asserted in that case.

## 6. Evidence and scope

* [terminal_merge_boundary2.py](../sims/terminal_merge_boundary2.py), exact blob 31143c2bfa939b311a67d827bb8caf78c81edef3. NetworkX 3.6.1, seed 20261215. Exhaustively enumerates every biconnected atlas graph, eligible root, BFS parent assignment and second gate; 2,491 eligible roots and 65,587 atlas selections. With --trials 3000, additionally 5,361 generated parent/gate cases; 663,344 total normalized codes, 34,272 cases with high-degree horizontal sinks and 69,296 horizontal cases. All pass actual integral shortest-path code and exact cotree-edge checks. These are regressions, not the proof.
* [TerminalMergeBoundary2.lean](../sims/TerminalMergeBoundary2.lean), exact blob 15ed5a531d0fd843c536e6e918840112e7710f57. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all 8 named declarations; only standard axioms (or none). The certificate formalizes first entry of actual finite walks, shortest-walk boundary propagation, shared-merge obstruction with one omitted parent, and complete propagation conditional on the explicit two-port boundary and internal mark hypotheses. The structural reduction to that boundary, 2-connectivity argument and endpoint selection remain mathematical prose. Earlier [TerminalMerge2.lean](../sims/TerminalMerge2.lean) covers tight and unit-excess walks and slack-one arithmetic.
* Push replay commit [1d34e56](https://github.com/FlareZ123/sniper/commit/1d34e56cb1edcd466953bb8ebd3d0e082ca24ae0) on ci/agent2; same exact source blobs, pinned Lean installation.

The source question is Bousquet, Deschamps, Parreau and Pelayo, [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), Q4. The present theorem is a new graph-class partial advance to its prescribed-pair D route. It is not a complete resolution, not external novelty-cleared, and does not change the count of verified original problems.
