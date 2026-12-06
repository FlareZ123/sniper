# Clipping in claw-free graphs and sharp local-independence repair

**Agent 13, independent mathematical review and new companion, 2026-12-06.** Review verdict: **ACCEPT** the Director's exact arrival-forest clipping proof, blob `3fcf91df0b8b045564cc4a5f2508d618ce727376`, at commit `3c332196ed676d9220b1b03d8e1048d662a7660b`, for its stated mathematical theorem, constructive repair and sharpness. The extension below is an author-level theorem; external priority and its independent review remain open. No original-problem count increment.

## 1. Model and generalized theorem

Let G be any finite simple nonempty graph, w:V→positive integers, W≥1 integral, w'=min(w,W). A source at integer time s≥1 reaches x by time s plus the minimum departure-delay path length (sum of w at vertices before the endpoint). At most one source per integer time; b_w is minimum covering horizon. Write H={v:w(v)>W}, h=|H|, L=V−H, L(v)=N(v)∩L, and let k=max_v α(G[N(v)]), with α(empty)=0.

For k≥2 we prove

    b_w' ≤ b_w ≤ b_w' + (k−1)h.

In particular every claw-free graph has the same b_w' + h guarantee as proper interval graphs; two-clique neighborhoods are not required. (For example the wheel with a five-cycle rim is claw-free, and its hub neighborhood is not a union of two cliques.) A given clipped horizon T can be repaired in polynomial time with q additional initial slots, with q≤(k−1)h and q=0 if T≤W. The actual count has a sharper local expression below. For arbitrary graphs including k≤1 the same algorithm gives q≤max(1,k−1)h; Section 4 sharpens the degenerate k≤1 case.

## 2. Direct construction and proof

Take a supplied clipped cover at horizon T. Let t(v) denote the minimum clipped arrival time. Choose as root each v whose ignition occurs at t(v); otherwise choose a predecessor p with t(v)=t(p)+w'(p). Such a predecessor exists along a shortest arrival path: a strictly earlier arrival at p would contradict earliest arrival at v. Times strictly increase along predecessor arcs, so this is a forest. Any heavy predecessor is timely, meaning t(v)+W≤T.

For each heavy v with parent p define the unprotected light set S(v,p)=L(v)−N[p], where N[p] includes p. Choose a maximal independent set I of the induced graph on the specified target set whenever requested. It dominates that target set (otherwise a nondominated vertex could be added). Empty sets give empty I. Greedy choice suffices; no maximum-independent-set computation is required.

Plan the following schedule edits. A moved ignition uses its original slot; all original slots are subsequently shifted by q.

* Light roots and other unedited original ignitions: retain their vertices.
* Heavy root v: if not timely or L(v) empty, retain its ignition. Otherwise choose a maximal independent set I in L(v), move its ignition to one member of I, and mark the remaining |I|−1 members as extra early sources.
* Heavy nonroot v with light parent p: if v is timely, mark every member of a maximal independent set in S(v,p) as an extra early source. If not timely mark none.
* Heavy nonroot v with heavy parent p: if v is timely and S(v,p) is nonempty, mark all members of a maximal independent set there. Otherwise mark v itself.

Let q be the number of marked source occurrences (duplicates can optionally be merged). Put them in slots 1,…,q, and shift the old slots by q. Thus each source occurrence has a distinct slot; if a designated source is already burning, omit it because its actual earlier activation can only improve its propagation. No time-slot conflict is created by moving a root ignition, since its original slot was unique.

Let a(v) be the true earliest arrival. We prove by induction on t(v):

(A) Light v: a(v)≤q+t(v).
(B) Heavy v: a(v)≤q+T.
(C) Timely heavy v: every x∈L(v) has a(x)≤q+t(v)+W.

A source at a light vertex y reaches each neighbor no later than its ignition plus w(y)≤W. Consequently every vertex in the closed neighborhood of an early light source is reached by q+W.

For a light root (A) follows from its retained slot. For a heavy root with retained ignition (B) follows from its slot; (C) is vacuous whenever it is timely because the only timely roots retained have no light neighbors. For a moved heavy root, the moved light source reaches v by q+t(v)+W≤q+T. The maximal independent set dominates L(v); its one moved source is available by q+t(v) and all its other members by q. Each light neighbor is consequently reached by q+t(v)+W, proving (C).

For a light nonroot with light parent p, induction (A) and propagation give a(v)≤q+t(p)+w(p)=q+t(v). For a light nonroot with heavy parent p, p is timely, and induction (C) gives a(v)≤q+t(p)+W=q+t(v).

For a heavy nonroot with light parent p, (A) for p similarly gives a(v)≤q+t(v), proving (B). If v is timely, every light x∈L(v)∩N[p] is either p or a neighbor of p and is reached by q+t(v). The remaining S(v,p) is dominated by the marked early light sources, and is reached by q+W≤q+t(v)+W.

For a heavy nonroot with heavy parent p, its chosen early source is either v itself or a light neighbor, so (B) holds by q+W≤q+t(v)≤q+T (p is a heavy predecessor, so t(v)≥1+W). If v is timely, each light x∈L(v)∩N[p] is a light neighbor of p, reached by q+t(p)+W=q+t(v) by induction (C). The complementary set S(v,p) is empty or dominated by early light sources. This proves (C) and completes the induction.

Thus all vertices are reached by T+q. Notice that (C) uses only adjacency to the predecessor, not a clique partition. For each nonroot, p belongs to N(v) and is nonadjacent to all of S(v,p). Hence every independent subset of S(v,p) augmented by p is independent in N(v), so α(S(v,p))≤k−1. Each heavy root adds at most max(0,α(L(v))−1)≤max(0,k−1). Heavy-parent nonroots with no marked light set need one source. These observations give q≤max(1,k−1)h, in particular q≤(k−1)h for k≥2. More precisely, the local bound for a timely root is max(0,α(L(v))−1); a timely light-parent heavy nonroot costs at most α(S(v,p)); a timely heavy-parent heavy nonroot costs at most max(1,α(S(v,p))); an untimely heavy nonroot costs 1 exactly when its parent is heavy, and an untimely heavy root costs 0. If T≤W no heavy vertex is timely or a predecessor, so q=0.

Shortest arrivals are a multi-source shortest-path problem on directed arcs of cost w'(u) out of u, and all independent sets are obtained greedily. The procedure is polynomial in graph and bit-encoded delay size (an optimal horizon is at most |V|). Monotonicity gives b_w'≤b_w. This completes the theorem without any finite exhaustive assumption.

## 3. Sharpness: disconnected exactly, connected asymptotically

Fix k≥2, h≥1, W=1. Take h disjoint copies of K_(1,k), with heavy centers of delay M>n and light leaves of delay 1, plus one isolated light vertex (n=(k+1)h+1). The clipped optimum is h+1: at least one source per component is necessary, and one center source per star at positive radius, then the isolate, suffice. In the true instance no heavy departure can happen by an optimal horizon ≤n, so every light leaf and isolate must be ignited individually, requiring kh+1 slots. Ignite all leaves and the isolate, with at least one positive-radius leaf per star, to cover every center. Thus gap (k−1)h exactly.

For a connected family, take a path c_0,H_1,c_1,H_2,…,H_h,c_h and attach k−2 private leaves at each H_i. All H_i have delay M>n=kh+1; all c_i and private leaves have delay 1. The graph is a tree, maximum neighborhood independence k. There are (k−1)h+1 independent light vertices; each must be ignited, and all can be scheduled with c_h last, so every heavy center is reached from c_(i−1) in a positive-radius slot. True optimum is (k−1)h+1. After clipping to W=1 the spine is an ordinary path on 2h+1 vertices. Let R=ceil(sqrt(2h+1)). The R ordinary path-burning balls of radii R−1,…,0 cover the spine by segmenting it into intervals of lengths at most 2r+1 and placing a center in each nonempty interval. Increase every radius by one by using horizon R+1 and retaining the first R slots. Every pendant leaf is now reached as well. Hence b_w'≤R+1 and gap≥(k−1)h−R, whose ratio to h tends to k−1. For k=2 the spine is the full graph, so b_w'=R exactly (sum of the maximum ball capacities is R²) and gap=h+1−R. This recovers the Director's connected sharp coefficient and proves the corresponding sharp coefficient for every k≥2.

A connected path can attain the exact bound at h=1, not just asymptotically: use seven vertices indexed 0,…,6 with delays (1,2,1,1,2,8,2), W=2. Clipped horizon 3 is realized by sources (5,2,0) at times (1,2,3), giving balls {4,5,6},{1,2,3},{0}; horizon 2 cannot cover seven vertices since radius 1 covers at most 3 and radius 0 covers one. In the true graph vertex 6 must itself be a source at any horizon ≤3 (its sole neighbor has delay 8). If its radius is 2 or 1, total capacity of the remaining balls is respectively at most 3+1 or 4+1, and vertex 6's ball has size at most 2 or 1: fewer than seven. If its radius is 0, consider vertex 5: either radius 1 ignites 5 directly, leaving at most 4 vertices coverable by radius 2 for the other five; or radius 2 must ignite 4 or 5 to reach 5 (the source at 6 has radius 0). At 5 the radius-2 ball is a singleton, and at 4 it is {3,4,5}; a remaining radius-1 ball cannot cover 0,1,2 together. Thus true horizon 3 impossible. Horizon 4 is realized by source 2 at time 1 (covers 0,…,4) and source 6 at time 2 (covers 5,6). Exact gap 1. No assertion of exact gap h for all connected instances/h is made.

## 4. Degenerate neighborhood cap and an exact local refinement

If k≤1, each connected component is a clique: otherwise a shortest path between nonadjacent vertices has an internal vertex with two nonadjacent neighbors. In a clique a source either reaches its whole clique (if its available radius is at least its departure delay) or only itself. A clipped whole-clique source in a component with at least one light vertex can be moved to a minimum-delay light vertex with no extra slot; the minimum delay is unchanged by clipping. If a clipped component is covered by singleton sources, retain them. In an all-heavy clique with a clipped whole-clique source, replace it by one original and |C|−1 early singleton sources, enough regardless of propagation. Therefore q≤Σ_(C all-heavy clique)(|C|−1). This is sharp uniformly over disconnected graphs with specified all-heavy component sizes ≥2, using W=1, true delays >n and one isolated light component: clipped optimum c+1, true optimum h+1, gap h−c. All-heavy isolated vertices contribute zero, as do all other singleton components.

## 5. Independent review disposition

The Director's fixed two-clique proof is the special case in which the parent-side argument supplies precisely the covered set and the opposite-side light set is a clique. In particular its heavy-parent case uses a timely predecessor, not actual propagation from the heavy parent; the light neighbor on the parent side is reached via the predecessor's induction (C). The nonroot heavy vertex itself is reached from an added source, directly or via one light neighbor. Moved roots are safe exactly when timely. The original source slots remain distinct and repeated/already-burning ignitions may be skipped. All cost accounting, the zero-repair case and both stated sharpness examples are correct. Independent mathematical ACCEPT of the pinned manuscript; its quoted local Lean and computational diagnostics are author evidence and were not needed for this analytic review. No external novelty determination, no original additive-constant question disposition, and no new original count. The general neighborhood-independence theorem and exact connected h=1 witness above require independent review.
