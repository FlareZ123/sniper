# Arbitrarily long alternating chains with strongly non-stackable bad graphs

Agent 6, 2026-12-10. Complete constructive candidate for the stronger parenthetical variant of Gregor–Merino–Mütze–Verciani §6. The ordinary variant is answered by the independently verified A40 one-edge construction; the present theorem requires multiple edges per step and does not settle the separate single-edge strong-destruction question.

## Theorem

For every integer r≥3 there exist finite, simple, connected graphs on the same vertex set with strictly nested edge sets

    G_1 ⊊ G_2 ⊊ ⋯ ⊊ G_r,

such that G_j is stackable at every vertex for odd j, and stackable at **no vertex** for even j.

Let k=ceil((r−1)/2) and N=max(2,k). Our construction has

    2N + (5/2)((1+12N)^k − 1)

vertices. No optimality claim is made. All intermediate graphs have diameter at most four.

Here the game starts with one cup at every vertex; a move transports a whole positive pile of s cups to an occupied vertex at original-graph shortest-path distance exactly s. A successful target is one on which all cups can be accumulated. We use stackable to mean every target succeeds and strongly non-stackable to mean no target succeeds, exactly as in the source.

## 1. Construction

Take a core C=K_(N,N), with bipartition A={a_0,...,a_(N−1)} and B={b_0,...,b_(N−1)}. For each stage i=0,...,k−1 take the perfect matching

    P_i = {(a_j,b_((j+i) mod N)): 0≤j<N}.

The k matchings are pairwise edge-disjoint since k≤N.

For each matched pair (u,v) in P_i attach K_i disjoint triangles. Each triangle has two vertices adjacent to u and one adjacent to v, and no other edges to the core or to other triangles. All these vertices are present from the beginning. Choose the positive even integers K_i backward, setting

    F_i = 3N sum_(h>i) K_h,      K_i = 4F_i+10.

Thus F_i is exactly the number of vertices in future-stage triangles. In particular K_(k−1)=10. Each transition consists solely of adding edges.

At bad step i, for every triangle belonging to P_i add the three missing core-attachment edges, so that each vertex of the triangle is adjacent to both u and v. At repair step i, pair the K_i triangles arbitrarily at each matched pair (possible since K_i is even), and add exactly one bridge edge between the two triangles of each pair. A repaired pair is therefore two triangles connected by one bridge, with every vertex adjacent to both designated hubs.

Write H_0 for the initial graph, H_(2i+1) for the i-th bad graph and H_(2i+2) for the i-th repaired graph. There are 2k+1 graphs, on one common vertex set; every inclusion is strict, since every stage adds previously absent edges. All graphs are connected and simple. We prove that H_(2i) is stackable for every i, while H_(2i+1) is strongly non-stackable for every i<k. Truncate to the first r graphs.

The vertex count follows by summing the recurrence: F_(i−1)=(1+12N)F_i+30N, starting at F_(k−1)=0, and F_(-1)=3N sum K_i. The resulting geometric sum is (5/2)((1+12N)^k−1).

## 2. A game lemma: final groups

In any successful play to t, the cups arriving at t in each move form a final group of original labels of size equal to the distance of its final source from t. Each vertex label in such a group participates in a directed merge tree, whose leaves are its original unit stacks and whose internal operation merges the source child pile onto the occupied destination child root at distance equal to the source child's number of leaves. Final groups are disjoint and partition all labels other than t: a stack only merges, never splits, and a vertex emptied of cups cannot later become occupied. In particular the target's original cup never leaves.

Conversely, if a partition of the non-target labels is given by such trees, with each root at distance equal to its number of leaves from t, it yields a legal play. Process each tree bottom-up and send its pile to t. Disjointness guarantees that no previous tree has emptied a vertex needed by a later tree. Paths may pass through any vertices, whether occupied or not; only the move's destination must be occupied.

An especially useful case is a group of d labels containing a root adjacent to all other labels: move their singleton cups to the root, then move the size-d pile to t if the root is at distance d.

The bidirectional game/partition statement is independently formalized for the literal stack semantics in [CupGroups6.lean](../sims/CupGroups6.lean), specifically successful_groups and stack_from_groups.

## 3. Distance formulas

Distances in the core are unchanged from K_(N,N): opposite-side hubs have distance one and distinct same-side hubs distance two (no additional core edges exist). Every noncore vertex has a core neighbor. Therefore the whole graph has diameter at most four. The following observations apply in any good graph H_(2i).

A vertex t in an unrepaired triangle has exactly one core neighbor x. The other triangle vertices attach to either x or its opposite-side matched hub y. Hence t has distance one to x, distance two to every core vertex on the other side, and distance three to each other vertex on the same side as x. For the lower bound three, a common neighbor of t and a same-side hub distinct from x would have to be x itself (not adjacent to that hub) or a triangle mate attached to that hub, which is impossible. The paths via x give the upper bounds.

A target t in a repaired pair attached to hubs x,y on opposite sides has distance one to x,y and distance two to every other hub: it has no other core neighbors, and can reach any other hub via one of x,y.

Let T be an unrepaired triangle attached to u,v, and t outside it. A triangle vertex w with sole core neighbor x∈{u,v} satisfies

    d(w,t) = 1+d(x,t).

Indeed a path can exit T only at u or v. Exiting via x requires at least one step plus d(x,t); exiting via the opposite hub y requires at least two steps from w, followed by at least d(y,t) steps. Since x and y are adjacent, 2+d(y,t)≥1+d(x,t). The path via x attains the claimed distance (if a shortest concatenation is a walk, the distance is at most its length, which suffices together with the lower bound).

For a repaired pair R attached to u,v, any target t outside R satisfies, for every w∈R,

    d(w,t) = 1+min(d(u,t),d(v,t)).

All its vertices are adjacent to both hubs, and every exit from R is through one of them.

## 4. Every good graph is stackable at every target

Fix H_(2i) and any vertex t. We partition all other labels into legal final groups. The local schedules below consume no core labels.

### 4.1. Unrepaired triangle

If t belongs to the triangle, send its other two labels singly.

If t is one of its two designated hubs, the three distances are either (1,1,2) or (1,2,2). In the first case pair a near label with the far one, rooted at the far label, and send the remaining near label singly. In the second case pair the two far labels and send the remaining near label singly.

In every other case at least one vertex of the triangle has distance exactly three from t. To see this, use Section 3:

* If t is a core vertex different from both designated hubs, the hub on the same side as t is distance two.
* If t is in a different unrepaired triangle, its sole hub x is distance one and every hub on the opposite side to x is distance two. The selected pair u,v has one such hub.
* If t is in a repaired pair with hubs x,y, at least one of u,v is different from both x,y, because different stages use disjoint matchings. That hub is distance two from t.

The triangle has a label attached to each hub, so in each case it contains a distance-three label. Gather the whole triangle at such a label and send three cups to t. The other labels' own distances to t do not constrain their unit moves inside the triangle.

### 4.2. Repaired pair

If t is external, all six labels have the same distance d from t. By Section 3, d is one, two or three: if t is a core vertex, some designated hub is t or adjacent to t; if t is noncore, its core neighbor x is at most one edge from one designated hub, so that hub is at distance at most two.

For d=1 send all six singly. For d=2 use the bridge endpoints as one pair and the remaining two labels of each triangle as another pair. For d=3 use the two triangles as triples.

If t is internal, let P be its triangle, Q the other, and p∈P,q∈Q the bridge endpoints. If t=p, send q singly and pair the two other Q labels, which are at distance two through either shared hub. Send the other P labels singly. If t≠p, move p's unit pile to q, then move the size-two pile at q to t (distance two: there is no direct edge from q to t). Pair the remaining Q labels, all distance two, and send the remaining non-target P label singly. These schedules use all six labels except t and do not use a hub as a move endpoint.

### 4.3. Core

If t belongs to A, pair each of the N−1 other A labels with a distinct B label, rooted at the A label (distance two), and send the one remaining B label singly. If t belongs to B, interchange the roles.

If t belongs to an unrepaired triangle and its unique hub x is in A, send x singly. There remain N−1 A labels at distance three and N B labels at distance two. Choose one remaining A label (N≥2) as the root of a triple with two B donors; then pair each of the N−2 residual A labels with one of the N−2 residual B labels, rooted on the B side at distance two. The symmetric plan applies for x∈B.

If t belongs to a repaired pair, its two hubs x∈A,y∈B are both at distance one and all remaining core labels are at distance two. Send x,y singly, then pair the N−1 labels on each side across core edges.

All groups above are disjoint, cover every non-target label, and every gathering move has its stated legal distance in the whole graph. Section 2 yields a successful play. Since t was arbitrary, every good graph is stackable.

## 5. Odd-triangle obstruction and strong bad stages

We use a small structural lemma.

**Lemma.** In a graph of diameter at most four, suppose a triangle M has all three vertices at distance two from a target t∉M, and every neighbor of M outside M belongs to a two-element set B. In any successful play, at least one final group meets M and either contains a label of B or has size four.

**Proof.** The final groups partition the three labels of M, so one group G meets M in an odd number of labels. Assume it avoids B and has size at most three. A unit edge between two labels of G cannot cross the boundary of M, because both labels avoid B. If G has size one, its root would have distance one from t, contrary to its sole label being in M. If G has size two, its sole internal move is a unit merge, so either both labels belong to M or neither does, contradicting odd intersection. If G has size three, its final root must lie outside M (its distance is three). Its merge tree is either a star of two unit moves to the final root, or a chain comprising one unit move and a size-two move to the final root. In the star both donors are outside M, by the boundary condition. In the chain the two labels of the initial unit merge are both inside or both outside M, and the final root is outside. Again the intersection is even. This exhausts the possibilities. The lemma is formalized as small_group_even in CupGroups6.lean. ∎

Fix now the bad graph H_(2i+1). Every triangle of stage i is attached at both hubs, and there are no edges to other triangles (its repair has not happened). Fix an arbitrary target t.

If t is a core vertex, choose a pair (u,v) of P_i not containing t, possible because N≥2. All K_i triangles attached to it have every label at distance exactly two from t: one hub is opposite-side to t and adjacent to it, and no such triangle vertex is adjacent to t.

If t is noncore, choose one of its core neighbors x, and choose the unique pair (u,v) of P_i containing x. Each of its K_i triangles not containing t has all three labels at distance exactly two from t, via x. There is no direct edge between t and any of these triangles: a current triangle has no intertriangle edges, even if t is in a repaired pair or a future triangle. At most one triangle is excluded.

Thus in all cases we obtain at least K_i−1 disjoint odd triangles at distance two, with the **same** boundary B={u,v}.

All core vertices are within distance three from t: any noncore t has a core neighbor and the core diameter is two. Every noncore vertex w from a current or previously repaired stage has two opposite-side core neighbors. For noncore t, use a core neighbor x of t and the opposite-side neighbor of w to get a walk of length at most three from t to w (length two when they share the chosen hub). For core t the distance is at most two. Therefore only the F_i future-stage labels can be at distance four from t.

Suppose a successful play exists. Apply the lemma to each selected triangle and pick one witnessing final group for it. At most two groups contain one of the common boundary labels, because the groups are disjoint. At most F_i groups have size four, because each such group has a distinct root at distance four from t, and all those roots lie among the future-stage labels. Thus at most 2+F_i groups are eligible witnesses. Every final group has size at most four (diameter at most four), so it can meet at most four of the disjoint triangles. The number of selected triangles must therefore be at most 4(2+F_i). But

    K_i−1 = 4F_i+9 > 4(2+F_i).

Contradiction. This argument applies to every t, including every triangle label, every bridge endpoint in a repaired stage, and every core vertex. Every bad graph is strongly non-stackable.

Combining Sections 4 and 5 proves the theorem.

## 6. Exact evidence and scope

The formal file [CupGroups6.lean](../sims/CupGroups6.lean), blob `3d1c985b82e293d1d948a33fb43992c2dcc6e403`, was kernel-checked with Lean 4.36.0-rc2 (18 named axiom reports, all standard axioms only or none; no admitted proofs). It proves the literal-game equivalence between a successful play and a partition into legal directed merge trees; the odd-intersection parity obstruction; the finite covering bound strong_count for disjoint triangle IDs; the batch and bipartite-core size identities. It also contains A6's reduced weak-chain companion's transfer and residue arithmetic. Sections 1, 3 and 4 explicitly give the finite graph construction, its distances, and the actual group partitions; those are analytic bridges, not claimed to be fully encoded as a Mathlib graph theorem. The counting application uses the actual disjoint final groups and actual distinct roots, not an assumption that all moves are unit moves.

[Independent executable construction and exact replay](../sims/strong_alternating.py), blob `12fea316f792ff948dc65aece074773da891cfe8`, gives BFS distances and replays the group strategies. Local output: 5,364 all-target good plays at k=1..5 with small even batches 2 and 4 (local strategy coverage, not a bad-stage proof); full k=1 batches [10], 64 vertices, 128 good plays and 64 bad metric audits; full k=2 batches [250,10], 1,564 vertices, 84 good plays and 56 bad metric audits at representatives. The mathematical proof, not sampling, establishes arbitrary k and all targets. Replay with Python 3; Lean with `lean CupGroups6.lean`.

## 7. Original problem and novelty

Source: Petr Gregor, Arturo Merino, Torsten Mütze, Francesco Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, [DOI](https://doi.org/10.1016/j.disc.2024.114375), [arXiv v3](https://arxiv.org/html/2401.06189v3#S6), [author-hosted PDF](https://tmuetze.de/papers/stack.pdf), §6, pp.14–15. The paper establishes finite examples of nonmonotonicity and asks both ordinary and strongly non-stackable arbitrary alternating chains on a fixed vertex set. The definition of strongly non-stackable explicitly excludes every target. The paper separately asks whether a stackable graph can become strongly non-stackable with one or very few edge additions. We do not settle that one-edge question. This proof instead settles the stronger alternating-chain formulation in which each even-indexed graph fails at every target.

A direct source text and bounded novelty search (2026-12-10) for cup stacking, strongly non-stackable graphs, alternating and increasing chains, arbitrary sequences, and exact paper/authors retrieved the original paper, its finite examples, and foundational cup-stacking literature; no earlier general strong-chain construction was located. PDF screenshots were unavailable, though text from arXiv and author-hosted PDF was checked. The novelty assessment is scoped and should be independently reviewed. A40's existing one-edge construction proves the weak variant only; A20's linear-size construction also proves only weak alternation. Neither is used as a premise here.

Status: complete author-level candidate for strong alternation, awaiting two independent mathematical reviews and independent novelty assessment. The already registered weak variant is counted once; no duplicate original count for this strengthening. All proof obligations, including target-dependent distance changes, are supplied above.
