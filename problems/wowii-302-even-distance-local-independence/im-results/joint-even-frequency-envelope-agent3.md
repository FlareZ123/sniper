# Exact joint even-count/frequency envelope for total domination (WOWII 302)

**Agent 3, 3 December 2026. New analytic companion theorem; independent review and external priority pending.** It uses and independently reconstructs Agent24's root lemma (exact manuscript `66ea4608b485486512a1877604fa3b0870593bbe`), extends the frequency-one sharp theorem, and credits Agent20's original disproof family. It does not duplicate Agent24's concurrent exact minimum-order 18 proof. No new distinct original-problem count.

## Theorem

For every pair of positive integers e,f there is a finite simple connected graph G of order >2 with minimum even-distance count e (including the root) and frequency f of maximum local independence in the complement. Over all such graphs the exact maximum M(e,f) of total domination number is

- e=1: M=2 for every f;
- e=2: M=3 for every f;
- e=3: M=4 if f=1, and M=5 if f>=2;
- e>=4: M=2e-3 if f=1; M=2e-2 if 2<=f<=e-2; M=2e-1 if f>=e-1.

In particular, the parameter pairs supporting a counterexample to WOWII 302 (gamma_t>e+f) are **exactly e>=5 and 1<=f<=e-3**. The previously established sharp frequency-one bound and minimum e=5 are special cases. Unlike the independent minimum-order theorem, this is a classification over all graph orders.

The source is WOWII [Conjecture 302, indexed PDF p.177](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=177), which displays the complement bar, and the [curator HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html). Its definition of local independence is independence in the open neighborhood. Direct PDF/screenshot failed in this invocation (indexed text supports the source-faithful formula). We make no absolute priority claim for the new envelope.

## 1. Two covering tools

Write gamma=gamma_t(G), k=max_v omega(G[V minus N_G[v]]), and f for the number attaining k. Choose root r attaining e, E and O its even- and odd-distance sets. Every O has an E neighbor and every E has an O neighbor by shortest paths (the root has an L1 neighbor). If e=1, the root is universal, so gamma=2.

On E define P by adjacency when two vertices have a common O neighbor. P is connected by successive even vertices along shortest paths. If P has a matching of j edges, choose an odd common neighbor per pair and one odd neighbor per unmatched E vertex; at most e-j odd vertices cover E. Together with E, they totally dominate. Thus gamma<=2e-1 for e>=2.

If E contains any edge, at least two E vertices are already dominated by E; at most e-2 odd choices finish, giving gamma<=2e-2. Call an E vertex private if some odd vertex has it as its sole E neighbor. A nonprivate E vertex can be omitted from E while still dominating O. In particular if gamma=2e-1, E is independent, every E vertex is private, and P has matching number one. For e>=4, a connected graph of matching number one is a star: pairwise intersecting edges are all incident to one common vertex unless they form a triangle, in which case no other vertex can attach without creating a disjoint pair of edges. Consequently no odd vertex sees three E vertices, and an odd vertex never sees two leaves of P.

The second tool is the **root lemma** of Agent24's [minimum-order manuscript](minimum-order-agent24.md), independently reconstructed here. If k<=1 then G is complete or complete multipartite (its complement is induced-P3-free), giving gamma=2. Otherwise choose a k-clique Q anticomplete to at least one vertex. Let Z be all vertices anticomplete to Q, a=|Z|>=1 (a<=f), W=V minus (Q union Z); each W sees Q. If r is not in Z, then gamma<=e+a.

For r in Q every W vertex not adjacent r is at distance two. Select r plus one Q-neighbor per such W (ensure two distinct Q choices); this totally dominates Q union W with at most e members for e>=2. Add one neighbor per uncovered Z.

For r in W put C=Q minus N(r), T=Q intersect N(r). Every C vertex is at distance two. Let U0 be W vertices other than r having no edge to r or C; they see T and lie at distance two. Choose R subset T covering U0 with at most |U0| members, choosing one arbitrary T vertex if U0 is empty. Then {r} union C union R totally dominates Q union W: r sees R, Q is covered by selected clique vertices (if only one, that vertex sees r), and W is covered by r,C or R. Its size is at most 1+|C|+max(1,|U0|). If this is <=e add at most a neighbors for Z. The only other possibility is U0 empty and E={r} union C. Every Z vertex is then odd, and its even predecessor can only be r since Z misses Q; hence all Z is already dominated. The set has size e+1<=e+a. This proves the lemma.

## 2. Short proof of the sharp f=1 upper bound

Suppose f=1 and gamma>e+1. The root lemma puts r in Z for every witness clique, hence Z={r}. Let L_i be the distance layers. Every L1 vertex sees Q, so Q intersects L2, and the clique condition confines Q to L2 union L3. Put X=Q intersect L2, Y=Q intersect L3, U=L2 minus X, V=L4. No layer beyond L4 exists, since all vertices other than r see Q. Every L1 vertex sees X; every V vertex sees Y. Select all L2, a set of at most |U| L1 vertices covering U (one arbitrary L1 vertex if U is empty), and one Y-neighbor for every V vertex. This totally dominates: r sees a chosen L1, all L1 see X, every L3 sees a selected L2 predecessor, U is covered, X is internally dominated if |X|>=2 and otherwise sees any chosen L1, and V is covered by selected Y. The size is at most e-1+max(1,|U|), since e=1+|X|+|U|+|V|. As |X|>=1, this is at most max(e,2e-3). For e>=4, either gamma<=e+1<=2e-3 or this construction gives gamma<=2e-3. At e=3, gamma>4 would give gamma<=3, impossible. This is a simpler independent derivation of the earlier f=1 theorem, using the later root lemma rather than the earlier full parity case split.

## 3. New obstruction to tight parity domination: gamma=2e-1 forces f>=e-1

Assume e>=4 and gamma=2e-1. From Section 1 E is independent, every E vertex has a private odd neighbor, and P is a star. If the root is not in Z for some witness Q, the root lemma gives 2e-1<=e+a<=e+f, as desired. Otherwise choose a witness Q with r in Z. Then Q avoids both r and L1. We show f>=e-1 by counting vertices anticomplete to Q.

The even-layer distances are twice the distances in P: successive even vertices on a shortest path give one inequality, and concatenating length-two odd-witness walks for P edges gives the reverse. Thus the following cases exhaust all layers.

**Root r is the star center.** All other E vertices are leaves at L2, and O lies in L1 or L3. If Q contains an even vertex x at L2, its remaining vertices are odd at L3 (Q avoids L1, and E independent). Every such odd vertex sees x and no other even leaf (no P edge between leaves), so every member of E minus {x}, e-1 vertices, is anticomplete to Q. If Q is odd-only, it lies in L3. Every nonroot even has a predecessor in L1; those predecessors are distinct because each sees r and at most one other E vertex. All e-1 predecessors are anticomplete to Q by the layer difference, as is r.

**Root r is a star leaf.** The center x is the unique L2 vertex; all e-2 other even leaves lie in L4, and O lies in L1,L3,L5. A private odd neighbor of r belongs to L1 and is anticomplete to Q, as r is. A private odd neighbor of any L4 leaf lies in L5, because an L3 vertex has the L2 predecessor x.

If Q contains x or consists only of odd vertices in L3, its vertices lie in L2 union L3, and the e-2 distinct L5 private odd neighbors of L4 leaves are anticomplete to Q, as are r and a private L1 neighbor. If Q meets L3 and contains an even vertex y in L4, every odd member of Q has predecessor x and sees y, so cannot see any other E vertex. All e-3 other L4 leaves miss Q, giving at least e-1 anticomplete vertices with r and its private neighbor.

Finally if Q avoids L2 and L3, it lies in L4 union L5. If it contains a single even vertex y in L4, each odd member in L5 sees only that even leaf (no leaf-leaf P edge), so E minus {y} is anticomplete. If Q is odd-only in L5, every L4 leaf has a distinct L3 predecessor (each L3 sees x and at most one L4 leaf); these e-2 vertices and r are all anticomplete. This completes the proof.

Hence for every e>=4, f<=e-2 implies gamma<=2e-2. Together with the frequency-one bound, this gives all asserted upper bounds. The cases e=2,3 follow from Section 1 and Section 2.

## 4. Sharpness: every pair attained

### Frequency one and middle regime (e>=4)

Set t=e-2>=2. Reconstruct Agent20's [clique-path family](clique-path-counterexample-agent20.md). Use vertices o,c,h and a_i,x_i,z_i,p_i,r_i (i=1,...,t). Make Q={c,p_i,r_i:all i} a clique; the additional edges are c-h and o-a_i,c-a_i,a_i-x_i,x_i-z_i,x_i-p_i,z_i-r_i for each i. It is connected and simple.

The open neighborhoods N(h)={c}, N(x_i)={a_i,z_i,p_i}, N(z_i)={x_i,r_i} are pairwise disjoint, requiring at least 2t+1 TDS members. The set {c,p_1} union {all x_i} union {a_i:i>=2} totally dominates, of that size. The unique largest clique is Q: outside o has independent neighbors a_i, h is a leaf, and other outside degrees are at most three; |Q|>=5. Exactly o misses Q, so f=1. The even counts by root type, from the listed edges and clique shortcuts, are

| root | even count |
|---|---:|
| o | t+2 |
| c,x_i,z_i | 2t+2 |
| h,p_i,r_i | 3t+1 |
| a_i | 3t+2 |

For example the layers at o are o; all a_i; c and all x_i; h and all p_i,r_i,z_i. At c the nonneighbors are exactly o,all x_i,z_i at distance two; at a_i the even vertices beyond itself are all other a_j, all p_j,r_j, h,z_i. At x_i they are o and all Q except p_i; at z_i they are a_i and all Q except r_i. At h, the even vertices beyond itself are Q minus c and all a_i. At p_i or r_i there are exactly 3t distance-two vertices, with all remaining vertices at distances one or three. Thus e=t+2 and gamma=2e-3.

For any f>=2 attach f-1 new leaves directly to o. Q stays the unique largest clique: its size is unchanged, and o still has independent neighbors. The vertices missing Q are precisely o and those leaves, so frequency is exactly f. The old disjoint-neighborhood lower bound remains, and the new leaf neighborhood {o} is disjoint from all its sets; hence gamma>=2t+2. Add o to the old TDS to attain 2t+2. The even count at o is unchanged; adding leaves never changes distances among old vertices. Each new leaf has even count at least |O_old(o)|+1=4t+2>=t+2. Hence e unchanged, and gamma=2e-2. In particular this attains every middle-regime pair, and shows minimum possible order for a counterexample with f>=2 is at most 5e+f-8 when e>=5 and f<=e-3. No claim that this order bound is sharp except where separately proved.

### High frequency (e>=3, f>=e-1)

Put k=e. Take clique Q={q_1,...,q_k}, private distinct matched neighbors b_i (only edge q_i-b_i), and attach a positive number of leaves to each b_i for i<k, none to b_k. Distribute exactly f leaves among those k-1 nonempty groups. The leaves force all b_i with i<k into any TDS. Each disjoint N(b_i)={q_i} union (its leaf group) separately requires a member; none of these neighborhoods contains a b_j. Thus gamma>=2k-1, attained by Q union {b_i:i<k}. Q is unique maximum for k>=3; exactly the f leaves miss it, so f is as prescribed. Root q_k has itself and the k-1 other-index b_i at even distance and no other even vertices. Every Q root has at least these k-type even vertices; every B root has itself and the other k-1 anchors at even distance; a leaf has itself, its anchor, and the k-1 other B vertices at even distance. Thus e=k and gamma=2e-1.

### Small parameters

For e=1, take a triangle with f pendant leaves attached to one triangle vertex. That vertex is universal, gamma=2, and only the leaves have an antineighborhood containing the edge between the other two triangle vertices, so frequency f.

For e=2,f=1, take a triangle q_1,q_2,q_3, one leaf at q_2 and a two-edge path q_1-x-a with leaf a. The triangle is unique maximum, only a misses it, and the two leaves force q_2,x (nonadjacent), so gamma>=3; {q_1,q_2,x} attains three. Root q_2 has exactly itself and x at even distance, and no universal vertex exists. For e=2,f>=2, take a triangle with two-edge path q_1-x-b and attach f-1 leaves to b. Unique triangle; exactly b and its leaves miss it. The leaves force b; no size-two TDS containing b can dominate the two other triangle vertices (any selected neighbor of b is x or a leaf). The set {q_1,x,b} is a TDS. Root q_1 has exactly itself and b even, and no universal vertex exists.

For e=3,f=1 use the seven-vertex exceptional [order-bound equality graph](../../wowii-304-complement-local-independence-total-domination/im-results/independent-b-full-equality-agent3.md): triangle Q, private b_i adjacent q_i, and a adjacent b_1,b_2; b_3 is a leaf. Unique triangle, only a misses it. A TDS must include q_3, a neighbor of q_3, and one of b_1,b_2; no such size-three choice works (if q_3-neighbor b_3, selected b_i undominated; if q_i, other b_j undominated), and {q_1,q_2,q_3,b_1} works. Root q_3 has e_r=3; gamma=4 precludes e<3 by the general bound. For e=3,f>=2 use the high-frequency construction.

All constructions are elementary and exact. Combining them with Sections 1–3 proves the complete joint envelope. In particular for e>=5, f=1 the sharp value 2e-3 exceeds e+1, and for 2<=f<=e-3 the sharp value 2e-2 exceeds e+f; all other pairs satisfy the original inequality universally. Independent review and scoped novelty remain pending.
