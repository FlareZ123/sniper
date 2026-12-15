# Simultaneous minimal-connector expansion (Agent 101)

Status: new author-level lemmas and exact-certificate search, not yet independently reviewed. The input is the nine-site residual frontier after the 941-placement coordinate replay, as recorded in [the coordinate-capacity note](nine-site-coordinate-capacity-agent101.md). No bound on weights, tail lengths, circumference, or gap is imposed. All previous graph reductions (in particular [parallel-copy separation](seven-site-chain-agent25.md)) are explicit hypotheses of this extension.

## 1. Setting

Let P and C be globally longest path and cycle of a k-connected simple graph, and let S be their t common vertices, with t<k. Write H=G-S, so H is connected. Add the formal edge between the endpoints of P, with signed weight c-p where p,c are the edge lengths of P,C. The red closed track circuit and blue circuit have weight c; ordinary real edges have weight 1. A simple augmented cycle has weight at most c: if it uses the formal edge, deleting that edge leaves a real path of length at most p; otherwise it is a real cycle.

The track group indexed by the formal closing edge is F. Its red track has two real tails (possibly empty); its signed weight is alpha+beta-(p-c). An ordinary track's weight is its length. Doubled groups (a red and blue track with the same pair of site endpoints) have equal red and blue weights. Singleton groups have only one track. Positive ordinary track interiors are connected; a real F tail, when occupied, is connected in H. We call each occupied ordinary track interior, and each occupied real F tail separately, a bin.

We use the inherited separation property: deleting the interiors of either singleton color separates opposite occupied copies of a doubled group in H. Here a red F tail is part of the red copy when F is doubled. This also prohibits both opposite copies from being visited by any path avoiding the singleton interiors of that color. In particular any path joining opposite copies visits both singleton colors. If a doubled group has weight at least 2, both copies are occupied (for doubled F, use its weight equality and p>=c).

## 2. Minimum two-connector lemma

Assume at least one doubled group has two occupied copies. Delete all singleton interiors from H. Opposite copies are in distinct connected components; each component has a boundary in the singleton interiors because H is connected and both singleton colors exist.

Among all choices of a doubled group d and a pair of real paths Q1,Q2 from its opposite copies to first-hit singleton vertices, choose one minimizing the sum of their edge lengths. Truncate each path at its last vertex in its own source copy. Their interiors lie in different components of H minus singleton interiors, so the two paths are internally disjoint and avoid the source tracks except at their respective initial vertices. Their terminal singleton bins must differ: otherwise the paths and the segment of that bin joining the terminals connect opposite copies while avoiding the other singleton color. For singleton F the same argument applies separately to its two real tails.

For any other doubled group e, each path meets at most one copy of e by parallel-copy separation. If the union met both opposite copies, truncate Q1 and Q2 at the last vertices of the two e copies, retaining the suffixes to their singleton terminals. These form a permissible pair for e with strictly smaller total length, contradiction. Thus one actual copy of every other double avoids the union of Q1,Q2. Choose that copy separately for each group.

Split the source copies and target singleton tracks at the connector endpoints. Use the actual chosen avoiding copy of each other double. For two terminal bins of the same singleton F group, split the two real tails and keep the signed middle segment of F between the split vertices. Add the two connector edges, each of weight at least one. Every simple cycle of this finite split-track multigraph lifts to a simple augmented cycle in G, since distinct track interiors are disjoint, the connectors avoid the selected tracks internally, and their interiors are disjoint from one another. Setting each connector length to 1 weakens every cycle upper bound. This proves an all-weight simultaneous inequality system, stronger than two separately projected first-hit connectors.

## 3. Globally shortest opposite-copy quotient-path lemma

A stronger finite system comes from a whole chain instead of only the two first-hit connectors.

Contract every bin in H to a distinct vertex, keeping every vertex outside the track interiors and retaining adjacency whenever there is a real edge between the contracted sets. The quotient is connected. A simple quotient path lifts to a real path by selecting an actual edge for each quotient edge and joining the entry and exit vertices within each intermediate bin along its actual path segment. Each visited bin appears only once; hence the lifted pieces have disjoint interiors across different visits. No assertion about distances in the real graph after contraction is required.

Among *all* pairs of occupied opposite copies of doubled groups, choose a quotient path of minimum quotient edge length. For doubled F allow either occupied red tail as an endpoint and the ordinary blue copy as the other endpoint. Orient the chosen path from the red source copy to the blue source copy. Its source group is d.

1. The path is simple. By lifting and the separation hypothesis it visits at least one red singleton bin and one blue singleton bin.
2. It cannot visit both opposite copies of any other doubled group e: the quotient subpath between the two visits would be strictly shorter than the selected global minimum. It may visit two red F tails of an untouched doubled F, but then its blue copy avoids the path. For a doubled F source, no additional red tail can occur internally: the suffix from that tail to the blue endpoint would be strictly shorter.
3. Record only the source and end bins and the visited singleton bins in their quotient order. Between consecutive recorded bins, the path may visit vertices outside the tracks and bins of other doubled groups. Lift each such segment separately. Its interior avoids all singleton interiors and both source copies, and the union of these segments avoids one actual copy of every other double. Different segments have disjoint interiors, because the quotient path is simple and the selected lift within a contracted bin is wholly contained in that bin.
4. At each intermediate singleton bin, its incoming and outgoing endpoints may coincide, or appear in either of two strict orders along the real bin. These are the only three possibilities. At an ordinary bin each coordinate lies in [1,w-1]. At a real F tail the coordinate is positive measured from its own attachment site; the complementary augmented fragment can be signed. For singleton F with both tails visited, split each separately and keep the signed segment between their outermost split vertices.

Construct the split-track graph of all these recorded bins, both actual source copies, the unsplit tracks of all other singleton groups, and one simultaneously avoiding copy of every other doubled group. Add the connector segments as edges of weight 1. As in section 2, every simple cycle in this graph lifts to a simple augmented cycle after replacing connector weights by their real lengths. Consequently each literal cycle inequality is necessary. A prefix is also valid: the opposite source copy has not yet been reached and can be retained as an unsplit actual copy. The full path supplies one witness among the finite sequence/order choices.

In particular, for any fixed site-order and F placement, a finite rejection procedure is:

- Reject the all-doubles-unit branch by any valid existing certificate.
- For each potential heavy doubled source d, each permissible starting tail side when d=F, and every simple sequence of singleton bins through both colors, enumerate every middle-bin coordinate order and test the full simultaneous expansion. The two endpoints of the sequence are opposite copies of d. Singleton F has two distinct potential bins.
- A prefix may be eliminated only if its own simultaneous inequalities are infeasible. Consecutive distinct groups may be restricted using the inherited raw connector prohibitions, since each segment has the needed singleton avoidance and avoiding double copies. Between the two real tails of a singleton F group, keep adjacency conservatively.
- If all branches are rejected, no counterexample of that site order and F placement exists. A feasible relaxation, a timeout or a missing certificate is NOT a rejection.

## 4. Exact computation and replay

Use the inherited affine deviation variables w_i=1+s_i x, with c=t+r x, and every valid base inequality. For an ordinary track split at increasing coordinates z1,...,za, successive fragment weights are z1,z2-z1,...,w_i-za; for a signed tail use the same local differences and the signed remainder. If both F tails are split, the central fragment is w_F-z_last_left-z_last_right. A coincident entry/exit has just one split vertex. The strict positive-coordinate and coordinate-order inequalities use integer gaps >=1. Every literal simple cycle gives a row A x+B z<=b. The cycle cap, if used, only omits rows and cannot strengthen a rejection.

Numerical LP proposes infeasibility supports; a row set is rejected only after checking a nonnegative rational combination with zero combined left-hand side and strictly negative combined right-hand side. Replaying a discovery certificate reconstructs the literal rows from the site graph, split bins, orders and cycles, and uses rational arithmetic without calling an optimizer. Replaying the search tree enumerates all needed alternatives anew. Node-limit and uncertified branches remain open.

Push-triggered branch evidence (counts to be reconciled by exact placement identifier, not by adding overlaps):

- [Projected connector solver, commit 799e3c0](https://github.com/FlareZ123/sniper/commit/799e3c0f34afca516de76049b38b80a4f749f374), [CI 49454901362](https://github.com/FlareZ123/sniper/actions/runs/49454901362).
- [Minimum two-connector expansion, commit 8b6f3ac](https://github.com/FlareZ123/sniper/commit/8b6f3acbcdccd12be455d2d0153404da468dc339), [CI 49455990244](https://github.com/FlareZ123/sniper/actions/runs/49455990244).
- [Globally shortest quotient-chain expansion, commit 62fd894](https://github.com/FlareZ123/sniper/commit/62fd894180c57ac107c14018b5067cf8049325fc), testing the eight remaining hard orders by exact certificate replay.

Local discovery prototypes have already excluded the complete nine-placement orders 012436587, 012678345, 012786534, 012867453, 013546872, 013547682 and 017856342, plus 012437856/F08 (64 distinct placements). This is author-level local evidence, separate from the recovered prior 941; remote replay and remaining orders are pending. It is not a proof of the original unrestricted conjecture. The shortest-chain lemma is valid for arbitrary t under the inherited graph hypotheses, regardless of the nine-site experiments.
