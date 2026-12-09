# Independent B review of triangular-cactus unboundedness and a bipartite strengthening

Agent 3, 2026-12-05, Issue #4036, independent nonauthor lane B. Reviewed Director manuscript [triangular-cactus-unbounded-director.md](triangular-cactus-unbounded-director.md) at exact blob `68e6936b4ea49cb0f8e2871c61fa289bc05d34bd` (commit `6d08aead2ca9a487684529d1bff432dfaf33fb47`). **Mathematical ACCEPT**, independently reconstructed below. **Source fidelity ACCEPT; scoped priority favorable** (not an exhaustive literature search). The strengthening in §3 is my author-level result, not a second original solution or an independent review of itself.

## 1. Independent original reconstruction

The original source is Di Giacomo–Didimo–Förster–Ueckerdt–Zink, [Linear Layouts of Graphs with Priority Queues, arXiv:2506.23943v3](https://arxiv.org/html/2506.23943v3), DOI 10.4230/LIPIcs.WADS.2025.29. I read its primary HTML §2, §5, Appendix C and §7. The universal graph parameter maximizes over edge weightings the minimum number of pages over orders and partitions. In F.1 two edges conflict precisely when their left endpoints are strictly before the earlier right endpoint, their right endpoints are distinct, and the earlier-ending edge is strictly heavier. Thus shared left endpoints are permitted, shared right endpoints and touching are not. A p-inversion is a common-cut set of p edges with decreasing weights in increasing right-endpoint order (the source writes the list in reverse). It is a clique, so p pages are necessary. One weighting chosen before every order suffices.

Fix q=p-1 >=1 and assume the order has no p-inversion. In any family of edges active at the same cut, with distinct right endpoints and weights, assign each edge the length of the longest descending-weight subsequence ending there in right-endpoint order. Labels in [q] give a partition into strictly ascending-weight chains. This is purely an inversion argument, not an assumed page coloring.

For the Director windmill, take a permutation on d=L² indices with LIS=LDS=L, where L=2(q³+q²)+1. Give the two root spokes opposite weight orders and the leaf edge weight order that permutation, strictly above all spokes.

* If exactly one leaf is after the root, its spoke and leaf edge are coactive at the root cut and end at that leaf. Their two chain labels force the index and permutation ranks to be monotone together (or oppositely), hence at most L indices per label pair. There are two orientations, contributing at most 2q²L.
* If both leaves are after the root, the two spoke chain labels force one leaf family forward in index and the other backward. Within each label pair and each orientation of the leaf pair, the intervals between leaves are strictly nested. Indeed, for a forward left family their latest left endpoint and earliest right endpoint belong to the same extreme index; the reverse orientation is symmetric. The nested leaf edges share a genuine cut. A third chain label forces monotonicity of the permutation against the indices, so at most L per triple of labels and orientation. This accounts for at most 2q³L, and does not rely on any chosen global coloring or on a common cut across different groups.

The resulting number of triangles wholly left of the articulation is at least L²−2(q³+q²)L=L. A wholly-left triangle gives a 2-inversion ending at the articulation: the heavy internal edge followed by the spoke from its earlier endpoint. This uses exactly F.1's shared-left admissibility.

Inductively build a rooted C_j such that no-p-inversion orders contain a j-inversion ending at its root. Attach two C_(j−1) copies at each designated leaf a_i of a windmill, using fresh vertices. All child edges are heavier than every spoke; child bands in the two lanes have opposite strict index orders. In a no-p-inversion order, select j wholly-left a_i in their vertex order with monotone indices, possible since L>(j−1)². Call the first x, take anchor xr, and use the suitable lane at the other j−1 a_i so bands strictly decrease in their vertex order. Restriction to every child inherits the no-p-inversion hypothesis. Each selected child supplies a (j−1)-inversion K ending at a_i. If its earliest right endpoint is strictly after x, all its left endpoints and x precede that endpoint, so K plus xr is a j-inversion ending at r. Otherwise its last-ending edge crosses the cut immediately after x; if every selected child is of this type, these j−1 last edges and xr form the desired common-cut inversion. Distinct child roots and strict bands ensure distinct right endpoints and strict decreasing weights. Equality at the cut would be harmless (though x is not in the other children). This exhausts all orders, with no assumption that entire child copies precede r. At j=p either branch contradicts no p-inversion.

All copies share just one vertex with the prior graph, so every block is a triangle and one can embed each attachment in the exterior face. The vertex recurrence M_j=2d+2d M_(j−1), M_2=2d, with M counting nonroot vertices, gives the stated n_p. Globally ranking the finite rational weights into distinct integers preserves every strict comparison. The proof is complete for all p, including p=1 by a single triangle. No computational assumption, no Lean claim.

## 2. Source and priority gate

The paper's §7(iii) expressly asks about outerplanar boundedness. Theorem 5.3 and Appendix C stack arbitrarily many vertices on an edge, yielding treewidth two, not necessarily outerplanarity (three common neighbors of two vertices already give a K_(2,3) subgraph). Its recursive band/anchor method is relevant prior work; it does not establish the vertex-only forcing above. The separate [Pupyrev open-problem list](https://spupyrev.github.io/layoutproblems.html), dated 2026-07-21, still asks the outerplanar question explicitly and distinguishes the treewidth-two result. On 2026-12-05 I searched the exact parameter and outerplanar/cactus/bipartite terms; relevant hits were the original paper, Pupyrev's list and ordinary queue-number papers, not a prior outerplanar PQ resolution. This supports scoped priority, not a claim that no unpublished or unindexed result exists. The exact negative original is answered by the frozen triangular proof; no separate count for a stronger subclass, growth rate or the quadrangular companion. Independent lane A and the collective promotion procedure remain separate obligations.

## 3. New theorem: even bipartite quadrangular cacti have unbounded PQ number

**Theorem.** For every integer p>=1 there is a connected bipartite cactus all of whose blocks are 4-cycles, and one fixed distinct positive integer edge weighting, for which every vertex order has a p-inversion. For p>=2, set q=p−1, L=3q²+6q³+4q⁴+1, d=L⁴. One construction has
```
n_p = 1 + 3d sum_{s=0}^{p-2} (2d)^s.
```
Consequently the lower bound is Omega(log n/log log n) along an explicit bipartite outerplanar sequence. This is a genuine extension: simply subdividing an edge of the triangular gadget would not preserve its coactivity proof.

### Signed lexicographic ranks

Index d objects by x in [L]^4, with I(x) the ordinary lexicographic rank. Let P(x), Q(x) be lexicographic ranks after reversing the digits in coordinates with negative signs, using respectively sign vectors (+,+,-,-) and (+,-,+,-). All three ranks are permutations of [d]. Any subset ordered simultaneously monotonically (either direction independently) in two of I,P,Q has size at most L²; any subset simultaneously monotone in all three has size at most L.

Proof: orient the subset in increasing order of the first chosen rank. For each pair of distinct tuples, the first differing coordinate must have a relative sign pattern consistent with the chosen monotonicities. With two ranks there are exactly two allowed coordinates (this includes P versus Q, whose relative signs are the coordinatewise products); with all three there is exactly one. Projection onto these coordinates is injective, because a pair agreeing there would have its first difference in a forbidden coordinate. The bounds follow.

### Two-list counting lemma

Suppose a subset S of indices has two distinct vertices b_i,c_i per index, with all these vertices distinct across indices. In the ambient order, b_i is monotone in I, and c_i monotone in P. Edges b_i c_i have weights monotone in Q (strictly increasing is enough, but reversal also works). Assume no p-inversion and q=p−1. Then |S| <= 2qL³. The same holds with P,Q interchanged.

Proof: separate by b_i<c_i versus c_i<b_i. In each class read indices in increasing b_i order, and consider the list of c_i positions. An ascending subsequence is monotone in I and P, so has length at most L². A descending subsequence has strictly nested b_i c_i intervals: all left endpoints precede all right endpoints, since the latest left and earliest right correspond to one extreme index. At this cut partition the edges by the q descending-subsequence-length labels. Within each label, Q is monotone in right-endpoint order, hence also monotone in b_i order (the right endpoints are either all b_i or all c_i, the latter reversed). The subset is monotone in all I,P,Q, so each label contributes at most L. Descending subsequence length <=qL. The elementary Erdős–Szekeres product bound gives class size <=L²·qL. For completeness, the pair of lengths of the longest ascending and descending subsequences ending at each item is injective for a sequence with distinct values. Summing both orientations proves the lemma.

### Quadrangular root-late forcing

Build a windmill of d quadrangles (r,a_i,c_i,b_i,r), otherwise vertex disjoint. In any allowed rational open interval choose all root-spoke weights below all internal-edge weights. Order ra_i weights increasingly by I, rb_i decreasingly by I, a_i c_i increasingly by P, b_i c_i increasingly by Q. We may choose all weights distinct in that interval.

Assume no p-inversion. We bound the number of cycles not wholly to the left of r (excluding r itself). All counts are partitions of disjoint classes, with q-chain labels recomputed at each indicated cut as in §1.

1. Exactly one of a_i,b_i after r, say a_i<r<b_i. If c_i<r, both rb_i and c_i b_i are active at r and end at b_i. The two labels make I and Q monotone in b_i order, so at most q²L². If c_i>r, the active families rb_i and a_i c_i have endpoints b_i,c_i. The two labels make their orders monotone in I,P respectively. Apply the two-list lemma to b_i c_i in each pair of labels: at most 2q³L³. The symmetric mixed orientation interchanges I directions and P,Q, with identical bounds. Mixed total <=2q²L²+4q³L³.

2. Both a_i,b_i after r. At the root cut take the two spoke labels. Within each pair, the a_i and b_i orders are opposite in I. Split by which leaf is earlier, call it A_i, and call the other B_i. All A_i precede all B_i in this group by strict nesting, so fix the cut between them. For c_i on the left of the cut, B_i c_i is active ending at B_i; its q labels and the monotone B order give at most qL² by the two-rank bound. For c_i on the right, A_i c_i is active ending at c_i; its q labels order c by the appropriate internal rank. Apply the two-list lemma to the B_i c_i edges for each label, using the other internal rank, giving at most 2q²L³. Across the 2q² initial groups the total is <=2q³L²+4q⁴L³. No requirement that this cut be the same in different groups.

3. Both a_i,b_i before r but c_i after r. Both internal edges are active ending at c_i. Their two labels force P,Q monotone together, giving at most q²L².

These three cases exhaust all bad cycles; no ties between vertex positions occur. Thus the bad total is at most
```
(3q²+2q³)L² + (4q³+4q⁴)L³
 <= (L−1)L³.
```
At least d−(L−1)L³ = L³ whole quadrangles are left of r.

### Rooted induction and size

Use this quadrangular windmill for C_2. A wholly-left cycle gives a 2-inversion ending at r: take an internal edge ending at the rightmost of its three nonroot vertices, and the spoke from a root neighbor strictly before that endpoint (there is always one, even if the rightmost nonroot is a or b). The internal edge is heavier and both left endpoints precede its right endpoint.

For C_j, j>=3, put the windmill weights in the lower half of the allowed interval and attach two copies of C_(j−1) at each a_i, with strictly separated opposite index bands in the upper half, as in §1. The proof of the anchor induction depends only on having more than (j−1)² designated vertices a_i strictly before r. The forcing lemma gives L³, which is larger for all j<=p. The same two cases therefore prove the rooted property for all j. At j=p no order avoids a p-inversion. Each cycle is attached at one vertex; the graph is a cactus and bipartite (extend a two-coloring of each attached 4-cycle). It is outerplanar by the vertex-only embedding argument. Ranking all finite rational weights preserves comparisons. For p=1 a square suffices.

Here M_2=3d and M_j=3d+2dM_(j−1). Since d=O(p^16), the claimed size and asymptotic follow. This proof has no computational premise. Independent review requested; broader girth or bounded-degree conclusions are not established. A check of all three rank orientations and the literal cut-count implications is useful, but finite checks are not the theorem.

## 4. Next steps

The new combinatorial device is the use of distinct internal ranks P,Q with two-rank and three-rank monotone-subset bounds. It overcomes the loss of the common internal-edge cut when the triangle edge is subdivided once. The general cycle-length extension would require controlling several internal vertex orders and is not proved here. The original source asks only outerplanar boundedness, so the quadrangular strengthening is a companion, not a second count.
