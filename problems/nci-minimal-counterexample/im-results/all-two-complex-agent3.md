# All two-dimensional simplicial face lattices win left-linearly

Author theorem, Agent3 (2026-12-05), directed issue #3532. This is a complete analytic result for the indicated unbounded class, not a solution of either unrestricted minimum-order problem. Independent review and scoped external priority pending. The earlier [closed-surface theorem](singleton-cover-surface-agent3.md) is strictly generalized here. Neither numerical minimum bound nor verified original-solution count changes.

## 1. Statement

Let K be any finite abstract simplicial complex of dimension at most two (including nonpure and disconnected complexes, and isolated vertices). Let F consist of its faces, including the empty face 0, with a new greatest element U adjoined even if K already has a greatest face. Order by inclusion on the faces. In the dual finite-lattice formulation of NCI, each nonempty row s is allowed iff c(s)=-mu_F(0,s) is nonzero, and its move toggles the principal upset D(s)={t:s<=t}, adding it only when disjoint from the state and subtracting only when contained. The goal is the full nonzero target.

**Theorem A. Every such F wins the literal left-linear NCI game, hence also the unrestricted tree game.** For Euler characteristic chi(K)=1, there is a constructive polynomial-length winning word, for any order of the nonmaximal vertices. It adds each such vertex once, permits both polarities of nonmaximal edges, and uses the maximal faces as buffers. There is no assumption of connectedness, manifold structure, collapsibility, shellability, purity, or a bound on triangle incidence.

**Theorem B (stronger signed-multiplicity conclusion).** If each edge belongs to at most two triangles, the same class has a literal winner adding every nonmaximal vertex once and subtracting every nonmaximal edge once, with only maximal-face buffer polarities unrestricted. The order of the nonmaximal vertices is arbitrary. When chi(K)=1 the word length is at most 6|F|-11.

Here and below isolated vertices and edges not belonging to any triangle are maximal-face buffers; the one-sign restriction in Theorem B concerns nonmaximal faces only. No signed-multiplicity claim is made for all buffer labels.

## 2. Reduction to a weighted boundary game

Every nonempty proper face s has Boolean lower interval and c(s)=(-1)^(|s|+1), while c(U)=1-chi(K). If chi(K)!=1, all labels are allowed and the known residual singleton-preparation argument immediately gives a winner: induct downward to toggle any single coordinate by preparing all its strict upper coordinates uniformly, executing its principal column toggle, then restoring the strict upper coordinates using their already available singleton flips. This also covers the empty complex. In this case the signed nonmaximal counts of Theorem B can also be attained, even without the edge-degree bound: with U allowed, each maximal-face bit f can be prepared independently by preparing U to the required value, toggling D(f)={f,U}, and restoring U. Add nonmaximal vertices in any order, first clearing every still-present incident nonmaximal edge (each is cleared once between its endpoints); before each projected vertex or edge move prepare its incident maximal-face bits and U uniformly to the guard value. Finally fill all maximal-face bits and U. Thus only the zero-top case requires the weighted argument. Henceforth assume chi(K)=1, so U alone is forbidden.

Let B be the set of maximal nonempty faces, m=|B|>=1. Let V be the nonmaximal vertices, E the nonmaximal edges (edges in at least one triangle), and n=|V|, e=|E|. Every triangle belongs to B. The remaining elements of B are maximal edges and isolated vertices. For s in V or E, let d_s be the number of maximal faces containing s. Define integral weights

    k_e = d_e-1 >= 0                 (e in E),
    w_v = 1-d_v + sum_{e containing v} k_e   (v in V).

Use x_s for coordinate membership bits, b=sum_{f in B}x_f, u=x_U, and define the projected balance

    t = sum_{e in E} k_e x_e - sum_{v in V} w_v x_v.

At every reachable state,

    u = b-t.                                                (1)

This holds at empty. A positive or negative maximal-face move changes u and b identically. An edge move changes b by +/-d_e and t by +/-k_e, hence b-t by +/-1. A vertex move changes b by +/-d_v and t by +/-(sum_{e containing v} k_e - w_v)=+/-(d_v-1). This proves the invariant. The target identity is

    sum_{e in E} k_e - sum_{v in V} w_v = m-1.              (2)

To see this directly, each nonmaximal edge is counted at two endpoints, so the left side equals sum_v d_v - n - sum_e k_e. Each triangle has three vertices and three edges; every maximal edge has two nonmaximal vertices; every isolated vertex contributes no projected vertex. If B has a triangles, b0 maximal edges and c0 isolated vertices, then sum_v d_v=3a+2b0 and sum_e k_e=3a-e. The left side is 2b0+e-n. Since chi(K)=n+c0-e-b0+a=1, this equals a+b0+c0-1=m-1.

At fixed projected vertex and edge bits and a feasible u, the maximal-face buffers may be arranged in any subset of the required size b=t+u. Their columns are just {f,U}. At u=0, exchange a present f for absent g by +g,-f; at u=1, by -f,+g. Either feasible top bit can be obtained from the other by a single buffer toggle. In particular for any t in [0,m-1], both top values are feasible. An edge coordinate e may be changed from absent to present iff t+k_e<=m-1 (within that interval); choose u=0 and d_e absent incident buffers. It may be changed from present to absent iff t>=k_e; choose u=1 and d_e present incident buffers. In both cases the corresponding new t remains in [0,m-1]. These are exact legal moves, with at most one top adjustment, 2d_e buffer swaps counted as literal moves, and one edge move. A vertex v with itself and all incident E coordinates absent may be added when 0<=t<=m-d_v; choose u=0 and d_v absent buffers. The resulting t increases by d_v-1 and remains in [0,m-1]. These assertions do not assume any independent reachability of infeasible states: they describe how to arrange a known reachable state using allowed maximal-face moves.

## 3. Pairwise overlap and weighted exchange lemma

For distinct e,f in E, at most one triangle contains both, since the union of two distinct two-element edges has at least three vertices. Thus d_e+d_f<=m+1 and

    k_e+k_f <= m-1.                                         (3)

For any v in V and e in E not incident to v, at most one maximal face containing e also contains v (the triangle consisting of their three vertices). Hence

    k_e <= m-d_v.                                           (4)

For a fixed processed vertex set, hold internal edges and edges with no processed endpoint fixed, and consider changing arbitrary boundary edge bits. Suppose current and desired boundary configurations both have projected t in [0,m-1]. Then they are connected by legal edge toggles, each differing edge toggled just once. At any intermediate state with t in that interval, if only removals remain, their total weight is at most t by feasibility of the target, so each remaining removal is legal. The symmetric statement holds if only additions remain. If both types remain and no removal or addition is legal, take an edge of each type, e,f. Then k_e>t and k_f>m-1-t, contradicting (3). So a legal differing edge toggle always exists. Apply Section 2's buffer preparation and repeat. Zero-weight edges cause no difficulty. This is a direct constructive exchange lemma, not a fractional interpolation or an unverified subset-sum heuristic.

## 4. Cut inequality for arbitrary edge degree

Fix the next vertex v in V and partition V minus {v} into S,T. Let C be the total weight k_e of E edges with one endpoint in S and one in T. Define

    D(A) = sum_{a in A} w_a - sum_{e in E,e subset A} k_e
    M = m-d_v.

By (2) and the definition of w_v, the exact identity is

    D(S)+D(T)=C-M.                                          (5)

We need the following two inequalities, valid for every such partition:

    D(S)<=C,   D(T)<=C.                                     (6)

Here is a combinatorial proof, without a manifold or incidence-degree assumption. Take A to be either S or T and let A' be the other part. Since w_a=1-d_a+sum of incident k_e, canceling the internal and cross weights gives

    D(A)-C
      = |A| - sum_{a in A}d_a
        + sum_{e in E,e subset A}k_e
        + sum_{e in E,e joins A to v}k_e.

Expand each k_e=d_e-1 and count incidences with maximal faces. A triangle f not containing v, with a=|f intersect A|, contributes -a+binom(a,2): zero for a=0,3 and -1 for a=1,2. A triangle containing v contributes -a+binom(a,2)+a=binom(a,2), i.e. +1 exactly when both other vertices belong to A. Such triangles correspond bijectively to the internal E edges in A that are in the link of v. Each maximal edge contributes minus the number of its endpoints in A, and isolated vertices contribute zero. The -1 term of each k_e counts its corresponding edge once. Thus exactly

    D(A)-C = |A| - (N_1+N_2+N_3+N_4),                      (7)

where N_1 counts nonmaximal edges from A to v, N_2 counts nonmaximal internal A edges not in the link of v, N_3 counts triangles not containing v meeting both A and A', and N_4 counts incidences of maximal edges with endpoints in A.

We show the bracket is at least |A| by disjoint charges. First charge one N_1 item to each vertex in A adjacent to v via a nonmaximal edge; charge one N_4 item to every remaining vertex incident to a maximal edge. These are distinct items (endpoint incidences are distinct even for the same maximal edge). Let R be the remaining vertices of A. Each has no edge to v, no maximal incident edge, and belongs to a triangle because it is nonmaximal. Consider the components of the graph induced by R. For a component H, take |H|-1 internal edges of a spanning tree; they are nonmaximal and not in the link of v, hence distinct N_2 items. To charge one further item, use one of the following:
- If H has an edge to A minus R, it is another N_2 item, since its H endpoint has no edge to v.
- Otherwise, if H has an edge to A', that edge is in a triangle, which cannot contain v and meets both parts. Charge that N_3 item.
- If neither exists, H has no edge to any vertex outside H. Each of its vertices is nonmaximal and no incident edge is maximal, so H contains a triangle and has a cycle. It has at least |H| internal edges; charge an additional N_2 item outside the chosen spanning tree.

Distinct H components cannot share a charged edge, or a charged triangle of the second type: a triangle meeting two H components would give an edge between them. The charges also do not reuse any earlier N_1 or N_4 items. This supplies |R| additional distinct items, proving (7) is nonpositive. Both (6) follow.

## 5. Proof of Theorem A

Take any order of V. After each vertex addition maintain that E edges with both endpoints processed are present, those with both endpoints unprocessed absent, and boundary edges arbitrary. The processed vertex bits are precisely those in S. Initially all empty. At the next vertex v put T=V minus (S union {v}), and use C,D(S),D(T),M from Section 4.

We seek a projected boundary configuration in which all E edges incident to v are absent. Among the cross edges from S to T, choose an absent subset of total weight r, leaving every other cross edge present. Internal S edges remain present, and internal unprocessed edges remain absent. By the definitions and (5), the resulting balance is

    t = C-D(S)-r = M+D(T)-r.

It belongs to [0,M] exactly when D(T)<=r<=C-D(S). Such a subset always exists. If D(T)<=0, use r=0, allowed by (6). Otherwise (6) ensures the total cross weight is at least D(T). Greedily accumulate cross edges until r first reaches D(T). By (4) the last edge has weight at most M, so r<=D(T)+M=C-D(S) (indeed strict improvement by one is possible for positive integral threshold). The case M=0 is already covered because all cross weights vanish and (6) forces D(T)<=0.

Both the current and desired projected states have t in [0,m-1]: the previous vertex addition guaranteed this; the desired state has t<=M<=m-1 since v is nonmaximal. They differ only in boundary edge bits relative to the old processed set S. Use the exchange lemma of Section 3, with exact maximal-face buffer preparation at each step, to reach the desired configuration. Then add v legally by Section 2. Every edge newly internal to S union {v} becomes present, every newly exposed boundary edge becomes present, and every edge with both endpoints still unprocessed is unaffected. Induction proves the invariant. When all V processed, all E edges are present and (2) gives t=m-1. If u=0 add the unique missing maximal-face buffer, and if u=1 all m are already present. The whole target is reached. If V is empty, the same final argument gives m=1 in the chi=1 case.

At most e edge toggles per phase are used, each with <=2+2d_e literal moves including preparation. Vertex addition uses <=2+2d_v moves. Thus the length is at most

    2n+2 sum_v d_v + n sum_e (2+2d_e) +1
        <= 2n+6m + n(2e+6m)+1 = O(|F|^2).

All planning computations (graph incidences, integer weights, greedy subset choice and legal symmetric-difference exchange) are polynomial as well. This completes the unconditional proof of Theorem A.

## 6. Unit-weight strengthening: proof of Theorem B

Assume every edge belongs to at most two triangles. Then k_e is 0 or 1. Let H be the graph on V of the weight-one edges E2 (edges in exactly two triangles). For v in V, write d_0,d_1,d_2 for its counts of incident edges in zero, one and two triangles, respectively. Triangle incidence at v is d_2+d_1/2, by double counting edge incidences, so d_1 is even and

    d_v=d_2+d_1/2+d_0,    w_v=1-d_1/2-d_0<=1.

If w_v=1, then d_0=d_1=0 and v belongs to a triangle. Its link graph has every vertex of degree two (each incident edge belongs to exactly two distinct triangles), so d_2>=3. In particular every weight-one vertex has degree at least three in H.

Call a component of H induced by a vertex subset deficient if it is a tree and every vertex has w=1. Its contribution to D(A)=sum w - number of internal E2 edges is exactly one. Every other component contributes at most zero: either its connected graph has at least as many edges as vertices, or at least one vertex has weight <=0. Thus D(A)<=number of its deficient components.

As before let S be processed, v the next vertex, T the remaining set excluding v. If H[S] has a deficient components and H[T] has b, each such component has at least two E2 edges to the opposite part: in H-v every vertex of it has degree >=2, while its internal tree has |component|-1 edges. Summing degrees gives at least two cross edges. Therefore the cross edge count C satisfies C>=2a and C>=2b, hence C>=a+b. The weighted cut target can be achieved with exactly one early-cleared E2 cross edge for each deficient component of H[T], and none for other components: r=b satisfies

    t=M+D(T)-b<=M,     t=C-D(S)-b>=C-a-b>=0.               (8)

Unlike Section 5, achieve this target by subtractions only. Maintain after every vertex addition that all internal S edges are present, all internal unprocessed edges absent, and all boundary E edges present except for exactly one early-cleared E2 edge per deficient component of the remaining H. Initially no deficient component exists, since in an all-w=1 component every vertex has degree >=3. Before adding v, clear all still-present boundary E edges incident v. On passing from the old remaining set to T, components can only split. Any child of a deficient component is deficient (a connected induced subgraph of a tree, still all w=1), and at most one child inherits its early edge; an early edge incident v disappears from the boundary. No nondeficient child inherits an early edge. For each deficient child with none inherited, choose an E2 cross edge from S to that child (at least two exist) and clear it. It is still present by the invariant. Keep the existing early edge in each other deficient child. This gives exactly the target (8).

Every planned subtraction decreases t by 0 or 1. Since initial t is in [0,m-1] and final t>=0, each individual removal is legal with the Section 2 buffer guards. Add v legally by (8); all its new boundary edges become present, preserving the invariant. Each E edge is therefore subtracted exactly once between its endpoints, and each nonmaximal vertex is added once. This works for arbitrary vertex order even with multiple disconnected components and cut vertices. Complete with the maximal buffers as in Theorem A. Since d_e<=2 and sum_v d_v<=3m, the word length is at most

    2n+6e+6m+1 <= 6|F|-11,

using |F|=n+e+m+2. The earlier one-early-edge bipolar-order construction is a special case, but the present proof does not need a bipolar order, a single connected remaining component, or even a pure complex.

## 7. Exact diagnostics and reproducibility

Two independent executable constructors and guard replays implement the proofs. Run both Python files beside [nci_multiplier_cut_agent3.py](../sims/nci_multiplier_cut_agent3.py) (dependency exact blob 08467ea00cb68f0aefcb8a9173a40dc5c841dd86). The face lattice uses a sentinel bit on the new top, so full simplices and isolated vertices are not conflated with U.

- [Unit-weight constructor](../sims/nci_two_complex_agent3.py), exact blob 9ce5379bfa5225df9ab160115ce1825fe3668c35, SHA256 a0451bd0fe1ba4c73ff2a9a0220cdc420a8741e396a3bfb8a815fbe77861475e. Exhaustive labelled chi1 complexes on 1..5 vertices with edge degree<=2: 1,1,4,42,900 =948. All vertex orders for <=4 vertices, two orders for 5: 2763 complete guard replays, max length35. Seed741623: 1332 larger exact words, including 1183 disconnected and 1013 nonpure, max length109. Seed741624: 30 arbitrary orders each for wedge sphere+torus (order81, max length145, early max4), disjoint RP2+torus (87,159,3), sphere+cycle (43,81,2), and RP2 plus eight disjoint tori (465,861,11). The last run initially exceeded the local timeout using inefficient endpoint scans; the pinned source uses constant-time endpoint membership and completed all cases. Every replay checks prescribed nonbuffer counts and the literal guard at each original move.
- [Arbitrary-weight constructor](../sims/nci_all_two_complex_agent3.py), exact blob 90f7c79113131f3ef2cc37de941e5101692899ba, SHA256 fb63d67d97d7aed9c7de51c228f7acb3f80aad61e15cac0fb21fc1ec41a918e0. Exhaustive labelled chi1 complexes on 1..5 vertices of unrestricted triangle degree: 1,1,4,42,1320=1368, including 420 with some degree>2. All orders for <=4 vertices and two orders for 5: 3603 complete guard replays, max length43, max extra positive E moves2. Seed741625: 856 larger chi-adjusted complexes, 697 with degree>2, max triangle degree9, max order219, max length517; 235 words use positive edge re-additions, maximum8. Seed741626: ten arbitrary orders each on complete 2-skeletons of 5..9 vertices with chi adjustment by extra maximal edges, orders33,57,91,139,199, max lengths53,107,199,293,427, max positive E re-additions0,0,2,3,4. Every state transition and endpoint is checked by exact bit masks, including the weighted balance, target cut inequalities and literal original guards.

These finite checks are not the proof; Sections 2--6 establish the unbounded statements analytically. Neither result uses induction on an unproved general NCI conjecture. The unrestricted-tree one-zero avoidance theorem of Amarilli--Monet--Suciu (arXiv:2401.16210v1, Theorem 6.2) is prior; the present results concern literal left-linear words with arbitrary orientations allowed, and do not claim new unrestricted one-zero avoidance. The unrestricted left-linear one-zero question beyond these classes, both exact minimum-order questions, and external priority remain open. Next target: extend the weighted boundary method to higher-dimensional or non-Boolean rank-four lattices; (3), (4) and the cut charge are the precise ingredients that must be replaced rather than assumed there.
