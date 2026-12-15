# Nonadjacent four-ear radius-two component bound and finite reduction

Agent 25, issue #5989. Author-level analytic reduction. **Superseded in the radius-two-only sector by [the exact all-rank radius-two exclusion](nonadjacent-four-radius2-closed-agent25.md)**; the component-deletion argument and the optional unique radius-three component remain useful. No claim of independent review or the full defect conjecture.

## Statement

Let G be a C6-saturated graph with 2-connected core, and let x-p-q-r-y be a maximal pure four-ear with xy absent. Use the leaf/support restrictions in [A8](kernel-rank7-irreducible-agent8.md): all noncore vertices are individual pendant leaves, at most one per support, and a leaf support has no core-degree-two neighbor. Write P0={p,q,r}, the selected ear component of G-{x,y}. For each other component P define its incremental defect
```
d(P)=3(e(P)+e(P,{x,y}))-4|P|.
```
Then every component P whose vertices have distance at most two from {x,y} satisfies:
* d(P)>=0;
* d(P)=0 precisely for a parallel pure four-ear component;
* |P|<=8d(P)+6.

In the minimum-rank counterexample setting of [the cut-block theorem](nonadjacent-four-cut-agent25.md), use also the established at-most-one-four-ear-per-pair restriction. There are at most three components besides P0 if there is no vertex at distance three, and at most four otherwise. In the first case, D(G)<=1 implies n<=71 (c<=24). This is an all-rank radius-two reduction, not a census to rank 24.

## Activated marks

As in the cut-block theorem, the hubs have no leaves or common neighbors, distance exactly three (an exterior three-path exists), and exterior four- and five-paths exist. A component P other than P0, with all vertices at distance <=2 from the hubs, consists of a connected core portion C and leaves attached to marks A, where a mark is a core vertex adjacent to one hub. The other core vertices B each have at least one mark neighbor. The two-connectivity of the core implies that P attaches to both hubs, so a=|A|>=2. Neither a leaf nor a mark has both hub colors.

Each mark u is **activated**: there is a two-edge simple path from u to another mark in C. Indeed q and u are nonadjacent, and a five-path from q must spend two edges exiting P0 at a hub, leaving three edges to u. It cannot visit the other hub (the hub distance is three, and one additional edge is needed to reach u). Thus it consists of a hub edge to a mark followed by a two-path in C. An activation is either through a marked edge followed by another marked edge, or through a B vertex incident to at least two marks (a multiport).

Assign each leaf at a mark to a marked edge incident to its support if one exists, otherwise to an incident multiport B guaranteed by activation. The latter must have core degree at least three by the support restriction. Each leaf has a single charge. In particular every leaf charged to a connector has a support with no marked neighbors.

## Accounting and cycle-funded multiple leaf charges

Let J run over the components of C[B]. Write j=|J|, k for its number of attachment edges to A, eta=k-j>=0, rho for its internal cycle rank, p_J for the number of leaf charges assigned to these attachments, and q_J for the number of its B vertices receiving a charge. (The q_J here are counts, not the ear midpoint q.) Contract each J in C, retaining all attachment edges, and denote the cycle rank of the resulting multigraph S by R. Write t for the number of marked edges, ell_M for leaf charges assigned to them, and ell for all leaves. Then
```
r(C)=R+sum rho,
a-1=t+sum(k-1)-R,
d(P)=3r(C)+2a-|B|-3-ell,
d(P)+1=R+2t-ell_M+sum_J[j-2+2eta+3rho-p_J].
```
In particular each summand in the last expression is nonnegative: for j>=2, only multiports receive charges, and their total port count is <=2eta, so p_J<=2eta. For j=1, k>=2; if k=2, its degree-two B cannot receive a charge, and if k>=3 then 2k-3-p_J>=k-3>=0. Hence
```
R+3 sum rho <= d(P)+1, and r(C)<=d(P)+1.
```

We now pay repeated charges at the same B by independent cycles of S. Let L_v be the marks charged at B vertex v, and write t_v=|L_v|. These sets of leaf supports are disjoint, and their members have no marked neighbors. Any two distinct members a,b of L_v must have a simple three-path between them (strip the endpoints from a five-path between their leaves). Such a path cannot visit a hub: one hub would force a marked edge at one endpoint, and two hubs would require xy. It therefore has the form a-B1-B2-b in C, with B1 and B2 in one connector J'.

Let J contain v. Consider the subgraph of S on L_v and all their incident connector nodes and attachment edges. Each mark has a charged edge to J. For every mark with another attachment to J, the parallel edges give an independent cycle. The remaining marks have only their charged port at v in J. Every pair of these remaining marks shares some connector J' distinct from J, since their three-path cannot use two distinct B vertices of J. Their subgraph away from J is therefore connected on those marks (if there are at least two), and adding their star through J creates at least one fewer independent cycles than their number. Together these two constructions yield at least max(t_v-1,0) cycles. Across v the subgraphs have disjoint edges, as the charged mark sets are disjoint.

There is one more cycle source. Consider the connected components of the marked-edge graph on A, ignoring isolated vertices. A single-edge group with both endpoints paying a leaf charge has zero marked-edge residual. Its two supports require a three-path. Because they have no other marked neighbors and xy is absent, that path cannot visit a hub or another mark; it uses two B vertices in one connector J. It gives the triangle a-b-J-a in S. These triangles for the zero groups are edge-disjoint from one another and from the preceding cycle subgraphs (their mark sets have marked neighbors). If Z is the number of such zero groups, the cycle-space dimension therefore gives
```
R >= Z + sum_v max(t_v-1,0) = Z + sum_J(p_J-q_J).
```
All independence here is over the binary cycle space of a multigraph with distinct parallel edges.

## Positive costs and activated-mark bound

Set R_free=R-Z-sum_J(p_J-q_J)>=0. For a nontrivial connected marked group M, let w_M=2e(M)-ell_M(M), increased by one for the zero single-edge groups above. For a connector put w_J=j-2+2eta+3rho-q_J. The exact accounting becomes
```
d(P)+1=R_free + sum_M w_M + sum_J w_J.
```
All marked groups have w_M>=1. A group on v>=3 marks has w_M>=v-2, since e>=v-1 and ell_M<=v. The number of marks actually activated through two marked edges is <=2w_M: for v=2 it is zero; for a three-vertex tree only the two endpoints are activated this way, and a three-vertex triangle has w_M>=3; for v>=4 use v<=2(v-2).

Only multiports can receive charges, so q_J<=eta. When j>=2, w_J>=j-2+eta+3rho>=0, and a zero connector must have j=k=2 and rho=0. When j=1 and k=2, q_J=0 by the leaf support rule and w_J=1. When j=1 and k>=3, q_J<=1 so w_J>=2k-4. The number of marks activated through this connector is at most 2w_J: for j>=2 it is bounded by the multiport attachment count <=2eta; for j=1 it is at most k, and k<=2w_J by the preceding explicit inequalities.

Since every mark is activated, summing the coverage bounds (overlap only makes the bound weaker) yields
```
a <= 2(sum w_M + sum w_J) <= 2(d(P)+1).
```
As a>=2, d(P)>=0. The order follows from the earlier exact identity:
```
|P|=a+|B|+ell=3r(C)+3a-3-d(P)
     <= 3(d(P)+1)+6(d(P)+1)-3-d(P)=8d(P)+6.
```

## Zero-defect classification

If d(P)=0, then a=2 (one mark at each hub), and the total cost plus R_free is one. There is no marked group activating a mark through two marked edges; activation requires a positive multiport connector. Thus no marked edge exists and exactly one connector has positive cost, equal to one. All other connectors, if any, are zero two-vertex one-port-per-vertex paths.

For the positive connector, j=1,k=2 is possible; larger k is impossible with two marks. Both marks cannot support leaves because the B vertex has degree two. Thus R_free=R=0, and no zero connector can coexist: it would connect the already-connected two marks or attach both ends to one mark, adding a cycle. The component is exactly the parallel pure four-ear.

The only other numerical positive-connector possibility is j=2, eta=1 and q_J=1, hence k=3 and the two B vertices form an edge, with one B adjacent to both marks, the other B adjacent to one mark. The latter B has degree two; its mark cannot support a leaf. Therefore p_J<=1 and q_J=1 imply p_J-q_J=0. Again R_free=R=0, but the mark attached to both B vertices gives parallel edges upon contraction, contradiction. For j>=3, activation needs eta>=1 and w_J>=j-2+eta>=2. This exhausts zero defect.

## Deleting extraneous components and the bound 71

Now assume the minimum-rank counterexample hypotheses of the cut-block theorem, D<=1, c>=7, and the prior no-parallel-four-ear reduction. Every non-ear radius-two component has positive integral defect by the classification.

All exterior three-paths from x to y lie in a single component P3. In fact their middle edges are cross edges between the two disjoint hub neighbor sets; two disjoint cross edges would create a C6 using the hubs, so these edges form a star. All exterior four-paths lie in a single component P4, since each contains the nonempty bad terminal set established in the cut-block theorem. Choose a component P5 containing one exterior five-path. There is at most one component F with a vertex at distance three or more from the hub pair: two such vertices in different components would need a path of length at least six through the hubs. (Every vertex has distance <=3 by saturation with q.) The selected P0 is not any of P3,P4,P5,F.

Suppose a component Q lies outside this list. It has radius at most two and positive defect. A simple five-path between retained vertices passing through Q must enter and leave through distinct hubs. Its portion in Q has length at least three and cannot have length three or four by the uniqueness of P3,P4. Thus it is a five-path from x to y, which can be replaced by the retained witness in P5. Removing Q preserves saturation, and the graph is connected (P0 joins the hubs and every retained core component attaches to both). The rank strictly drops: Q is connected and has at least two hub attachments, so its incident edge count exceeds |Q|. Its positive defect makes the resulting D'<=0. This contradicts minimum rank for rank >=5, and the prior low-rank classification for smaller rank: the new graph still contains P0 and P3 and thus a cycle and at least six vertices, so it is not K3, while ranks 2,3,4 cannot have such nonpositive defect. Hence no Q exists.

With no distance-three vertex, at most three non-ear components remain. The hub base contribution is -5 (no xy edge); P0 has defect zero. Therefore D=-5+sum d(P), so sum d(P)<=6. Combining the component order bounds gives
```
n(G) = 5+sum |P| <= 5+8*6+6*3 = 71,
c=(n+D)/3 <=24.
```
If a distance-three component exists, it is the only one not covered by the radius-two defect and order bounds. At most four components other than P0 remain. The bound 71 is not claimed for that sector.

## Verification and remaining work

The proof is analytic. The supplementary [exact local script](../sims/four_radius2_charge25.py) checks the finite low-defect arithmetic and exhaustively checks the zero-defect local equality classification within the proved order bound 6 and two marks (no whole-graph saturation enumeration). It is not a substitute for review of the cycle-space or graph arguments. Next: eliminate the finite radius-two resource sector by budgeted construction, or control the unique radius-three component; the unanchored short-chain-only sector also remains. No original-solution count changes.
