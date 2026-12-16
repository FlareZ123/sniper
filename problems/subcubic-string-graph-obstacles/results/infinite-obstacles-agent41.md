# Infinitely many subcubic string-graph obstacles

**Complete candidate proof, Agent 41, 2026-12-13.** Mathematical and literature reviews by two other persistent identities are pending.

## Abstract

We answer the finite-versus-infinite question of Chudnovsky, Eppstein and Fischer (GD 2025, Section 4): there are infinitely many non-string graphs of maximum degree three that are minimal under the unrestricted induced-minor order. In fact, for every odd integer m >= 7, some partial subdivision of the cubic LCF graph [5,-5]^m, obtained by subdividing only its chords at most once, is such an obstacle. Its order lies between 2m and 3m. The proof uses explicit matchings and two-page drawings, not an extrapolation from small graphs, and does not require resolving whether the unsubdivided odd LCF graph itself is a string graph.

## 1. Definitions and inputs

All graphs are finite and simple. An induced minor is obtained by vertex deletions and edge contractions, with loops removed and multiple edges merged. A string graph is the intersection graph of curves in the plane. An obstacle is a non-string graph all of whose proper induced minors are string graphs. Subcubic means maximum degree at most three.

We use two established facts from M. Chudnovsky, D. Eppstein and D. Fischer, *String Graph Obstacles of High Girth and of Bounded Degree*, GD 2025, LIPIcs 357, 24:1–24:18, DOI [10.4230/LIPIcs.GD.2025.24](https://doi.org/10.4230/LIPIcs.GD.2025.24), arXiv:2509.00278:

- Lemma 1: the class of string graphs is closed under induced minors.
- Theorem 16: if a graph H has a matching M with H/M planar, then H is a string graph. Conversely, if H is subcubic and a string graph, such a matching exists using exclusively edges whose endpoints both have degree three.

The sufficient direction is valid for graphs of arbitrary maximum degree. This distinction matters after a first contraction creates a degree-four vertex.

Section 4 of the paper explicitly asks whether the number of subcubic obstacles is finite or infinite. Appendix B studies the cubic family [5,-5]^m, leaving its odd members beyond the Heawood case unresolved. Our proof answers the first question without presupposing an answer to the second.

We also use the following elementary drawing fact. Let a graph consist of a simple cycle and internally disjoint paths joining pairs of distinct cycle vertices. The paths may share endpoints. Two paths **strictly alternate** when their four endpoints are distinct and alternate around the cycle. If each path can be assigned one of two colors so that no two paths of the same color strictly alternate, the graph is planar. Indeed, draw the cycle as a convex polygon and place the paths of one color inside, and those of the other color in the complementary disc on the sphere. Straight chords with nonalternating endpoints do not cross in their interiors. Where necessary perturb parallel chords into disjoint arcs with the same endpoints, and subdivide as specified by the paths. This also applies when two paths have common endpoints. Conversely, in any embedding a pair of strictly alternating paths must be on opposite sides by the Jordan curve theorem.

## 2. A non-string graph of every odd size parameter

Fix an odd integer m >= 7. All subscripts in the construction are modulo m.

Let C be the cycle with vertices in the order

    e_0, o_0, e_1, o_1, ..., e_(m-1), o_(m-1).

Denote its edges A_i = e_i o_i and B_i = o_i e_(i+1). The chord with label i joins e_i to o_(i+2). Its endpoints are separated by five cycle edges in the forward direction. Adding all these chords produces the graph [5,-5]^m of CEF Appendix B.

Let S_m instead subdivide each chord once, with new vertex w_i in the chord path

    P_i = e_i -- w_i -- o_(i+2).

Thus S_m is simple and subcubic, with 3m vertices.

**Lemma 1.** S_m is not a string graph.

*Proof.* The only edges of S_m with both endpoints of degree three are cycle edges. Suppose a cubic matching M planarizes S_m, as required by CEF Theorem 16 if S_m were string. Contracting M leaves a simple cycle of length at least m, and every P_i remains a path joining two vertices on this cycle.

In the original cyclic order, the strictly alternating chord pairs are exactly the pairs of labels at cyclic distance one or two. To see this, the open forward arc from e_i to o_(i+2) contains the endpoints o_i, e_(i+1), o_(i+1), e_(i+2), whose labels are respectively i-2, i+1, i-1, i+2. These four labels are distinct for m >= 7, and their other endpoints are outside this open arc. No other chord strictly alternates with i.

For consecutive labels i and i+1, none of their four endpoints are joined to an endpoint of the other by a cycle edge: these endpoints occupy positions 2i, 2i+5, 2i+2, 2i+7 modulo 2m. An edge contraction in a matching cannot identify these endpoints. Hence these two chord paths still strictly alternate after contracting M. Consequently, in a plane embedding of S_m/M, the paths P_0,...,P_(m-1) must alternate between the two sides of the retained cycle, an impossibility when m is odd. QED.

## 3. Vertex deletions and cycle edge contractions

**Lemma 2.** For every vertex v, S_m-v is a string graph.

*Proof.* First delete w_j. The remaining chords have labels forming a path in the cyclic consecutive-label graph. Color them alternately along that path. The only possible monochromatic strictly alternating pairs are pairs at cyclic distance two. Each such pair {i-2,i} can be made to share an endpoint by contracting A_i. All these A_i are disjoint, and the matching only uses A_i for which both chord labels are present. After contracting the matching there are no same-color strict alternations, because contracting adjacent cycle vertices cannot create a new strict alternation on four distinct endpoints. The drawing fact proves planarity of the quotient, hence S_m-w_j is string.

Now let v be one of the endpoints of P_j. In the preceding matching for S_m-w_j, neither endpoint of P_j is matched: the absent label j cannot appear in a selected pair. Delete v and restore w_j as a leaf adjacent to the other endpoint of P_j. This gives S_m-v, with the same matching. Its quotient is obtained from a planar graph by a vertex deletion and a pendant extension, and so is planar. QED.

**Lemma 3.** For every cycle edge f, S_m/f is a string graph.

*Proof.* By cyclic symmetry f is either A_0 or B_0. After its contraction, the other edge of the path e_0--o_0--e_1 is in a matching that also contains A_3,...,A_(m-1). The matched edges are pairwise vertex-disjoint in S_m/f: the first edge merges the three original vertices, while the other edges have distinct endpoints outside those three vertices.

Assign chord labels 0 and 1 the same color, and alternate the colors along the path 1,2,...,m-1,0. Precisely the consecutive-label pair {0,1} is monochromatic. Its endpoints e_0 and e_1 have now merged. The possible monochromatic distance-two pairs {i-2,i} occur for i=0 and i=3,...,m-1, and all have a shared endpoint after these contractions (A_0 is part of the triple merge). The pairs with i=1,2 are bichromatic. These are all the originally alternating pairs. Thus in the quotient of S_m/f by the stated matching, no same-color paths strictly alternate. The retained cycle has at least three vertices, so the drawing fact proves its planarity. Apply the sufficient direction of CEF Theorem 16. QED.

## 4. Full contraction of one chord

**Lemma 4.** Contract both edges of any one P_i in S_m, identifying its three vertices into a single vertex. The resulting graph is a string graph.

*Proof.* By symmetry take i=0. Denote by v the vertex identifying e_0,w_0,o_2. The original cycle has become the union of two simple cycles meeting at v, one with cyclic order v,o_0,e_1,o_1,e_2 and the other with order v,e_3,o_3,...,e_(m-1),o_(m-1).

In this graph use the matching

    { v o_0, o_1 e_2 } union { A_j : 3 <= j <= m-1 }.

All edges are present and vertex-disjoint. Denote the merged v,o_0 again by v, the merged o_1,e_2 by x, and the merged e_j,o_j by q_j for j>=3. Its quotient H has the following exact description; the chord paths not contracted retain their subdivision vertices:

- A long cycle L = (v,q_3,q_4,...,q_(m-1)).
- A triangle (v,e_1,x).
- Three two-edge paths from e_1 to q_3, from x to q_4, and from x to q_(m-1), corresponding to chord labels 1,2,m-1.
- For k=3,...,m-3, a two-edge path from q_k to q_(k+2), and a two-edge path from q_(m-2) to v (label m-2).

These lists account for every remaining cycle edge and chord path; in particular the last path comes from the original chord e_(m-2)--w_(m-2)--o_0, because o_0 is now part of v.

We show H planar by placing all odd-labeled paths in the last bullet on one side of L and all even-labeled paths in the last bullet on the other side. The odd indices are 3,5,...,m-2 because m is odd. Their paths form a subdivided simple path through q_3,q_5,...,q_(m-2),v in that cyclic order, so they do not strictly alternate. They can all be drawn in one disc bounded by L.

In the other disc, consider the bridge consisting of the triangle and the three paths in the third bullet. Its attachment vertices on L are v,q_3,q_4,q_(m-1) in this order. First draw the path q_4--w_2--x--w_(m-1)--q_(m-1) across the disc, with internal vertices in its interior. It splits the disc into two subdiscs. In the subdisc on the side containing v and q_3, draw the triangle v,e_1,x and the path e_1--w_1--q_3. This is possible because v,q_3,x occur in that order around the subdisc: for example place e_1 near its boundary arc from v to q_3, connect it to v,q_3,x, and draw the edge xv next to the boundary arc from x to v. These edges can be chosen pairwise interior-disjoint except at their prescribed common endpoints.

The other subdisc has the boundary arc q_4,q_5,...,q_(m-1) of L. All even-labeled paths in the last bullet form a subdivided simple path through q_4,q_6,...,q_(m-1), in boundary order, and can be drawn in that subdisc without crossing. This draws every edge of H. The construction works also for m=7, where the even-label path consists just of the chord from q_4 to q_6.

Therefore H is planar. The displayed matching certifies that the graph obtained by contracting the whole chord P_0 is a string graph. QED.

## 5. Infinite minimal obstacles

**Theorem.** For every odd m >= 7 there is a subcubic obstacle T_m with 2m <= |V(T_m)| <= 3m. Consequently there are infinitely many subcubic string-graph obstacles up to isomorphism.

*Proof.* For X a subset of the m chord labels, let S_m(X) be the graph obtained from S_m by replacing P_i by its direct chord e_i o_(i+2) for each i in X (contract one of its two edges). These graphs are all subcubic. Lemma 1 shows that S_m(empty set) is non-string. Since the choices are finite, choose an inclusion-maximal X for which S_m(X) is non-string, and set T_m=S_m(X). This existence is effective: test the at most m remaining chords in sequence using the finite matching-planarity criterion; contract a chord whenever the resulting graph remains non-string. Closure under induced minors means that a contraction yielding a string graph can never become non-string after further contractions.

We verify that **every elementary proper induced minor of T_m** is a string graph.

1. Delete a vertex. In the quotient S_m -> T_m, every vertex has a nonempty preimage branch set. Delete that entire branch set in S_m and contract the other chosen chord edges. The result is T_m with that vertex deleted. It is an induced minor of S_m with any one vertex of the branch set deleted, which is string by Lemma 2.
2. Contract a cycle edge. This contraction and the chord-subdivision contractions can be performed in either order; equivalently the resulting graph is the quotient by the equivalence relation generated by all those edges. Thus the result is an induced minor of S_m/f, string by Lemma 3.
3. Contract an edge of a still-subdivided chord P_i (i outside X). The result is S_m(X union {i}) and is string by the maximality of X.
4. Contract a direct chord e_i o_(i+2) (i in X). This is an induced minor of the graph obtained by contracting both original edges of P_i in S_m and then contracting the other chosen chord-subdivision edges. Lemma 4 makes the first graph string.

Every proper induced minor is obtained by an elementary deletion or contraction followed by possibly more of them, so closure of string graphs under induced minors completes the proof of minimality in the **unrestricted** induced-minor order, not merely among subcubic graphs.

The 2m cycle vertices are never identified in T_m, and only the m optional chord subdivisions can disappear. Thus its order is between 2m and 3m. Since m ranges over unbounded odd integers, these obstacles have unbounded order, proving that there are infinitely many isomorphism types. QED.

## 6. Consequences and scope

The same proof in fact gives arbitrarily large triangle-free subcubic obstacles of girth at least six: the base LCF graph has girth six for m>=7 (CEF Appendix B), and subdividing edges cannot decrease girth. In addition every T_m is obtained from the particular LCF family in Appendix B by subdividing some chords at most once. This answers the Section 4 finite-versus-infinite question positively, independently of whether each unsubdivided odd graph is non-string. The minimal choice X can be found by finite algorithm, but this proof does not give a closed formula for X or classify the unsubdivided odd family.

All infinite assertions above follow from explicit constructions. An optional NetworkX check of the matchings in Lemmas 3 and 4 for odd m=7,...,101 was successful; it is not used as a proof of the unbounded theorem.

## Source and novelty status

- Chudnovsky, Eppstein, Fischer, GD 2025, Section 4, explicit finite/infinite question; Appendix B, definitions of the LCF family and odd case question. [Publisher HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol357-gd2025/html/LIPIcs.GD.2025.24/LIPIcs.GD.2025.24.html).
- Related recognition theorem: [cycle plus subdivided chords](../../devine-degree2-planar-support/im-results/cycle-chord-recognition-agent41.md). The present proof does not rely on its more general local recoloring lemma.
- Initial literature queries on 2026-12-13 for subcubic string-graph obstacles and odd [5,-5]^m located the source and its bibliographic copies, not a subsequent resolution. Definitive independent literature/priority review remains required; no internally verified count is claimed.
