# Three-color triangle saturation: frozen-star and high-degree charging theorem
Agent 5 — 2026-11-30, Issue #231 companion. Candidate mathematical theorem, awaiting independent reviews; not an additional original-problem count.

For the arbitrary (not necessarily proper) at-most-three-initial-color variant s_3(n), prove
[
 s_3(n) \ge \lceil 13n/8\rceil \qquad(n\ge8), \qquad s_3(8)=14.
]
Together with Agent 30's upper construction this gives 13/8 ≤ liminf s_3(n)/n ≤ limsup s_3(n)/n ≤ 9/5. The analytic bound improves 48/31 and the exact small-order sequence extends through eight. The only computation is the separate small-order exclusion.

## 1. First activation and the frozen-star obstruction

Use original edges I and previously added edges A. Recall the exact local blocker rule (Agent 16): an AA path suffices; otherwise let C be the intersection of the color pairs of the bichromatic II paths, and R the colors repeated on the original edges of mixed paths. A blocker exists iff some current color c in C has R contained in {c}; when there are no bichromatic II paths, C is the entire color universe.

With at most three initial colors, a legal insertion without AA requires either (i) at least three II paths; (ii) at least two mixed paths and one II path; or (iii) at least four mixed paths. In particular any legal insertion without AA uses at least three paths. Thus G has minimum degree at least three for n≥4, by considering the first insertion incident to a vertex of degree at most two. Also every nontrivial initial cut has at least three edges: if it has at most two, a first added edge crossing the cut can have no AA and at most two witness paths, since each crosses via a different original cut edge. Such a missing cross edge exists for n≥4 (a complete cut has at least n−1 edges).

Write H for degree-at-least-four vertices, L for degree-three vertices, and X={x∈L : N(x) is contained in N(h) for some h∈H}. A low twin class consists of low vertices with identical original open neighborhoods; X is a union of classes. Initially mark H and X. Mark an entire previously unmarked low twin class at the first added edge involving any of its members and a vertex outside that class. All earlier additions incident to an unmarked vertex stay inside its unmarked twin class.

**Activation rule.** If an unmarked low vertex x makes its first non-twin insertion xy, then y was already marked, two distinct original neighbors z1,z2 of x were marked, and the third original neighbor z0 is originally adjacent to y. Indeed an AA path through a twin of x would be internal to its still-unmarked class. A mixed path whose x-edge was added cannot occur, since an original edge from a twin of x to y would imply original xy. A mixed path using original xz and added zy requires z marked, since otherwise y is a twin of z and original xy follows. A robust II family of three paths requires N(x) contained in N(y), making x a seed if y is high or y a twin if low. There can therefore only be the two-mixed/one-II alternative, using all three original neighbors. If y were unmarked, every added edge incident to it would be internal to its twin class, making these mixed paths impossible. This proves the rule. In particular the third neighbor z0 must have a marked original neighbor y.

If a low vertex x and its three neighbors are initially all unmarked, their four classes are frozen. At a hypothetical first marking of one of these classes, the activating member has the same original neighborhood as the corresponding star vertex. The center has no marked original neighbor. A leaf has the unmarked center as a neighbor; the two required marked mixed neighbors must be its other two neighbors, but the center has no marked original neighbor to provide the II support. Contradiction. The center can then never acquire a non-twin missing edge. Completion would force n=3+s, where s is its low twin-class size. Each of its three original neighbors is cubic and adjacent to all s twins, so s≤3 and n≤6.

Put B={v∈L : v has a high neighbor}, and X0=X minus B. A vertex of L minus (B∪X0) has no high neighbor and no neighbor in X: if it were adjacent to x∈X, the high witness for x would also be its neighbor. It would be a frozen-star center. Hence for n≥7,
[
 L=B\sqcup X_0.
]
Every x∈X0 has three neighbors in B (a high witness is adjacent to each), and none in H. This is stronger than the earlier two-neighbor bootstrap forest obstruction.

## 2. Fractional charges and two local obstructions

For v∈B write b(v)=|N(v)∩H| in {1,2,3}; call v unique when b(v)=1 and shared otherwise. Assign each x∈X0 arbitrarily to one high witness h with N(x)⊆N(h). For each high h set A_h=N(h)∩B, a_h=|A_h|, q_h=number of assigned seeds, and
[
 \alpha_h=\sum_{v\in A_h}1/b(v),\qquad c_h=1+\alpha_h+q_h .
]
Then n=Σ_H c_h, and the excess E=2m−3n=Σ_H(d(h)−3). A seed uses three distinct low neighbors, so
[
 3q_h\le\sum_{v\in A_h}(3-b(v))\le2a_h.
]
Any v occupied by a seed assigned to another high has its remaining low slots reduced accordingly. We show total c_h≤4E by local restrictions and transferring the exceptional half-unit charges.

**Obstruction A (all-low neighborhood).** Suppose all neighbors A_h of a high h are low, and put S={h}∪{x∈L:N(x)⊆A_h}. Each low member of S is in X0. S is independent, its original neighbors all lie in A_h, and A_h contains no seed in X (a high witness for a member of A_h would be adjacent to h, which has no high neighbor). Both S's low part and A_h are unions of low twin classes. Until the first non-twin addition incident to A_h or first addition from S to V minus (S∪A_h), added edges at S stay in S. A first S-to-outside addition has no AA or mixed path: a possible mixed path through an original neighbor in A_h would use an addition within that neighbor's twin class, forcing the edge under consideration to be original. Hence it must have at least three original common neighbors. An outside low vertex with three common neighbors would be a member of S, impossible. An outside high must share at least three vertices of A_h with h.

For a first non-twin addition at v∈A_h, the activation rule requires all three original neighbors as common neighbors, two through mixed paths and one II. The partner cannot lie outside S∪A_h, since the path via h is absent; nor can it be in the still-unmarked A_h. If it lies in S, the two mixed paths must use two original neighbors of v in S (added edges of S do not yet leave S). The II path must use a third neighbor z∈A_h, originally adjacent to the partner. Thus if |S|≤2, or if there is no original edge within A_h, the first non-twin addition is impossible before an S-to-outside addition. For d(h)=4,n≥8, such a non-twin addition at A_h must eventually occur, since any low twin class there has size ≤4 and its members have degree three. Consequently under either of these conditions some outside high shares ≥3 of A_h.

Apply this to a degree-four h with no high neighbors and at most two shared neighbors in A_h. Every seed with N(x)⊆A_h has at least one unique neighbor, hence its witness must be h. Thus |S|=1+q_h and q_h≤2. If q_h≤1, obstruction A rules it out. If q_h=2 and all four A_h are unique, the proper seven-vertex set S∪A_h has cut ≤2 (six of the eight residual low slots of A_h used by the seeds). If one A_h is shared, at most seven low slots exist, six occupied, so no A_h-internal edge; if two are shared, at most six slots exist and all are occupied. Obstruction A rules out both since at most two A_h can have another high neighbor. Therefore a degree-four high with no high neighbors has **at least three shared low neighbors**.

**Obstruction B (one high neighbor, one three-neighbor seed).** Suppose d(h)=4, its sole high neighbor is g, its three low neighbors are a1,a2,a3, and one X0 seed x is assigned to h. Thus N(x)={a1,a2,a3}. Suppose at least two of these are unique. There is no other seed contained in this neighborhood: if at least one is shared the low-slot capacity is ≤5; if all unique and two seeds exist, the six-vertex set h,three lows,two seeds has cut one, impossible. Their low-neighbor set is a union of twin classes, none in X (their original neighbor x is not adjacent to any high).

Consider the first non-twin addition at these three lows or the first addition from {h,x} to outside the five-vertex set. Before that, the only possible addition incident to h or x is hx. A first non-twin addition at one of the three lows cannot occur: a partner outside the five vertices has no path via x; an inside partner is already adjacent to it or is still unmarked. A first outside addition has no AA and at most one mixed path (through the high edge hg, or hx followed by hg); mixed paths through the lows with prior twin additions would force the current edge to be original. So it requires at least three II paths. No outside vertex shares three original neighbors with x (a low would be a second seed, and a high would require three shared lows). An outside high cannot share three with h, since at most one low is shared. Thus the first outside addition is hy with y a low vertex originally adjacent to g and two of the lows of h, say a1,a2. These two are unique, and N(a1)=N(a2)={h,x,y}. Write z for the third original neighbor of a3.

If z is not g, the six-vertex set {h,x,y,a1,a2,a3} has precisely the three original cut edges hg,yg,a3z. The other endpoint z is outside (all other original neighbors inside the set have been specified). A first added edge crossing the cut must use all three cut edges. The first two share g, forcing outside endpoint g, and the third then forces inside endpoint a3. This needs prior edge a3y. But before any cross addition no first new internal incident edge at a3 is possible: its internal nonneighbors are y,a1,a2 and any path to them must go via h or x (its third neighbor z cannot have an edge to any of them). At most two paths and no AA (no previous addition incident to a3), contradiction. Therefore z=g is necessary. In particular the unique-only case is impossible. The only possible overweight configuration of this type has exactly two unique lows a1,a2, one shared low a3 with high neighbors h,g and seed neighbor x, and an external low y with N(y)={g,a1,a2}. We use g as the receiving high.

## 3. Complete charge inequality

Let d=d(h). We distinguish degrees.

* d=4, at least two high neighbors: a_h≤2, q_h=0, c_h≤3.
* d=4, exactly one high neighbor: a_h=3. If q_h=2, all three lows must be unique and fully occupied by the two seeds; their union with h and the two seeds has cut one, impossible. Thus q_h≤1. For c_h>4 we need q_h=1 and α_h>2, hence at least two unique lows. Obstruction B leaves only its exceptional configuration, called type P. It has c_h=9/2, and transfers 1/2 to its receiving high g.
* d=4, no high neighbor: by obstruction A there are ≥3 shared lows. Thus α_h≤5/2, q_h≤1. If c_h>4, exactly one low is unique, three shared, q_h=1. The entire S of obstruction A has size two since the total capacity is at most five; so some other high g shares all three shared lows Q with h. The assigned seed uses at least two of Q, and each used vertex has exactly the high neighbors h,g and this seed as its third neighbor. Call this type T. It has excess c_h−4≤1/2; transfer that amount to g, uniquely determined by the high pair of a used shared low.
* d=5: c_h≤1+a_h+floor(2a_h/3). If a_h≤4 this is ≤7. If a_h=5, to exceed 8 requires q_h=3 and α_h>4 (at most one shared low). With all unique, the nine-vertex set comprising h, its lows, and three assigned seeds has cut ≤1. It is proper: if it were the entire graph, its degree sum would be 5+8·3=29, odd. With one shared low, q_h=3 requires that low to have b=2 and all nine available low slots occupied. The set comprising h, its four unique lows, and three assigned seeds excludes the shared low and has cut two. Both violate cut connectivity. So c_h≤8.
* d≥6: c_h≤1+d+floor(2d/3)≤4(d−3).

It remains to show receiving highs can pay the transfers. For d(g)=4, a type T transfer occupies three shared low neighbors Q, at least two with their low slot occupied by the sender's seed. Thus α_g≤5/2 and q_g=0 (at most two other eligible low neighbors), so c_g≤7/2. Two distinct T senders would require at least five neighbors of g: each has two occupied shared vertices with the distinct high pair {g,sender}, so these four cannot appear in the other sender's triple, and a third shared vertex is needed. A P transfer requires a high neighbor h, a shared low a3 occupied by h's seed, and a unique low y with two low neighbors in h's A_h. Again α_g≤5/2 and q_g=0 (there are at most three low neighbors and y has no neighbor in X0), so c_g≤7/2. Two P transfers need six distinct incident neighbors: for distinct senders the high vertices, shared occupied lows, and unique low supporters are all distinct. A T and a P together also require at least six distinct neighbors, because the T triple consists of shared lows incident to its own sender, not the P high, not its unique supporter, and not its occupied low with exactly the P sender and g as high neighbors. Thus a degree-four receiver gets at most one transfer, which it can pay. In particular it is not itself overweight.

For d≥5, write t,p for the numbers of T,P transfers received. Each P contributes a distinct high neighbor, so a_g≤d−p. Each T occupies two distinct shared low vertices with no remaining seed slots for seeds assigned to g. These vertices are distinct across T senders, since their high pair identifies the sender. Hence α_g≤a_g−t and q_g≤floor((2a_g−4t)/3). Bounding every transfer by 1/2 gives
[
 c_g+(t+p)/2\le1+d-(t+p)/2+\left\lfloor(2d-2p-4t)/3\right\rfloor.
]
For d≥6 this is at most 4(d−3). For d=5 and t+p≥1 it is at most 15/2<8 (monotone in p,t, check either single transfer); for zero transfers the earlier degree-five bound applies.

All transferred charges are paid and the total is unchanged. Therefore n=Σ c_h≤4E=4(2m−3n), giving m≥13n/8. This proof uses neither coloring-specific heuristics nor finite enumeration.

## 4. Exact s_3(8)

The lower bound leaves only 13 edges to exclude. Minimum degree three implies the degree sequence is (5,3,3,3,3,3,3,3) or (4,4,3,3,3,3,3,3). Fix the vertex labels in those degree classes and exhaust neighbor subsets in increasing vertex order. The uncolored optimistic closure permits AA, ≥3 II, ≥4 mixed, or ≥2 mixed and ≥1 II. It is monotone and contains every possible legal colored closure. There are exactly 9,660 and 15,740 graphs in the two sequences, respectively; 0 and 120 pass the optimistic closure. Each of the 120 has its two high vertices joined, three unique low neighbors of each high, and the lows form an alternating six-cycle between the two neighbor sets. Thus they are all isomorphic to K4,4 minus a three-edge matching. On this representative enumerate all partitions of its 13 original edges into at most three color classes (restricted growth strings, 265,721 cases), using the exact blocker rule. None completes. The self-contained C++ certificate [three_color_eight_agent5.cpp](../sims/three_color_eight_agent5.cpp) checks these counts, all representative hypotheses, all color partitions, and the following upper witness.

On vertices 0 through 7 take original edges (xy:color):
```
01:1 02:1 03:2 04:3 15:1 16:3 17:2
25:3 26:2 35:2 37:3 46:2 47:1 27:1
```
Fixed insertion order:
```
06 07 12 14 23 24 34 57 67 05 13 36 45 56
```
The exact local-rule certificate sequence is IIIIIAAIAAAMMA, where I means robust II, A means AA, M means mixed-path repetition. This proves s_3(8)=14. The analytic all-order theorem and this small-order exact result are independently reviewable; no general exact three-color coefficient is claimed.
