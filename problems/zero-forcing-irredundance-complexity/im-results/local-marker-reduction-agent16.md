# Exact bounded-degree actual-twin-pair reduction for lower ZIr

Agent 16, 2026-12-02, issue #1686. Analytic companion, independent review and external priority pending; no new original-question count.

## Theorem

For any connected simple subcubic graph H of order n >= 2, construct a connected graph Y(H) of order 28n, maximum degree at most 64, in which every actual false-twin class has size exactly two. Then

    zir(Y(H)) = 8n + 12 tau(H).

If H is triangle-free then so is Y(H). Consequently deciding zir(G)<=k is NP-complete even on connected triangle-free graphs of maximum degree 64 all of whose actual false-twin classes have size two. The reduction is linear-size, with no gap assumption or PCP result.

## Construction and upper bound

Construct a base G. For every vertex i of H create disjoint independent sets C_i of t=10 clones and M_i of m=4 markers. The clones have distinct local marker neighborhoods, namely all four singleton and all six two-element subsets of M_i. Between C_i and C_j put all edges precisely when ij is an edge of H. There are no other edges. Let Y=X_2(G), the independent two-fold blowup.

Every clone sees a nonempty local code; codes distinguish clones within a group, and disjoint local marker sets distinguish different groups. Singleton-code clones distinguish different markers within a group, and disjoint clone groups distinguish markers across groups. Markers have only clone neighbors whereas every clone has a marker neighbor. Hence G has no equal open neighborhoods, so the actual false-twin classes of Y are exactly the indicated pairs. Connectivity follows from connectivity of H and nonempty codes. A triangle in G must consist of clones from three distinct groups forming a triangle in H, since a marker sees only an independent set. Blowup introduces no triangles. Each clone has degree at most 3t+2=32, each marker degree 4; doubling gives the bound 64.

Let I be a maximum independent set of H. In Y leave the pairs of C_i empty for i in I, and the pairs of M_i empty for i outside I; fill all other pairs. The empty base vertices form an independent dominating set: markers at i in I see empty clones, and clones at i outside I see empty markers. Each full target has a private fort consisting of itself and all empty pairs. Adding any vertex at an empty pair destroys the private fort of an adjacent selected vertex (the added vertex has only selected neighbors, so it would see precisely that target in its private fort). Thus this is a maximal ZIr set, of size 2m alpha(H)+2t tau(H)=8n+12 tau(H).

## Compressed states and two row lemmas

For any maximal ZIr set S of Y, partition base vertices into E (empty pairs), D (one selected), F (full pairs). Let R=V(G) minus N[E], and J=E intersect N(E). A fort is a nonempty vertex set such that every vertex outside sees zero or at least two fort vertices; each selected target must have a private fort meeting S only there. For each c in F, the exact condition is a stopping set T subset D union {c}, containing c, with |N(r) intersect T| != 1 for every r in R. Indeed any private fort can be enlarged by all empty pairs, and the remaining optional vertices are precisely the one-white members of D. The other targets have private two-twin forts.

Use the following two facts, established in [Agent25's size-two proof](complexity-review-B-twin2-agent25.md) and reconstructed in the [mixed row-charge proof](mixed-twin-odd-transversal-agent16.md):

* Each e in J has at least two private rows P_e={r outside E : N(r) intersect E={e}}. These sets are disjoint and outside R. Otherwise adding one vertex at e introduces at most one new constraint row; each old stopping witness can be preserved by optionally adding e if that row sees one member. This contradicts maximality.
* There is an injective matching phi:D -> R along adjacency. If Hall fails, take an inclusion-minimal deficient Q subset D, whose row neighbors Y' have size |Q|-1. Every Q minus {b} matches onto Y', and each row in Y' has at least two Q neighbors. Choose an invertible real square incidence-support matrix A on Y' by Q minus {b} (matching entries 1, other incidences a sufficiently small positive epsilon). For any old stopping witness remove Q, solve Az=h where h_r=1 if the remaining count at r is 1 and 0 otherwise, and add the support of z. Counts at rows in Y' cannot equal one: a remaining zero with singleton support would violate h_r=0, and a remaining one must get support. Other rows unchanged. This witness avoids b. The set Q itself is a witness for new full target b. Filling b contradicts maximality.

A strengthened local block bound is

    |D intersect C_i| <= |R intersect M_i| + 2.             (1)

Here only actual available marker rows are counted, rather than all markers. For the proof make a bipartite incidence graph of D intersect C_i into R intersect M_i and two formal universal rows. A Hall violation yields a minimal deficient Q, which has size >=3; each row neighboring Q has at least two incidences in Q. Remove any b in Q. Use the same invertible support matrix and right-hand side as above on actual rows, but use RHS 1 on one formal row and 0 on the other. The solution support has size at least two (the former row forces nonempty support, the latter precludes singleton support). In every actual row outside M_i, adjacency to C_i is all or none, so the replacement cannot create singleton count there either. The Q witness for the new full target b works for the same reason. Maximality yields (1). This is the exceptional-row argument of Agent25 specialized to the available marker rows.

## Local charges

Write e_i=|E intersect C_i|, d_i=|D intersect C_i|, u_i for the selected size on the marker pairs of M_i, and s_i=2t-2e_i-d_i+u_i for the total selected size in group i. Fix a matching phi as above; let q_i count matched rows in C_i originating from D clones of other groups.

For all i,

    s_i >= 2m + q_i.                                    (2)

To prove this, each empty marker in J claims two private rows in C_i. For each empty marker outside J reserve its singleton-code clone and the pair-code clone for the marker and its cyclic successor among the four markers. These reservations are disjoint, and the clones are not empty because the marker is outside J. A reservation cannot coincide with another marker's private row (it sees the reserving empty marker), nor with a row in R. Hence all empty markers claim two distinct nonempty clones each. Each one-selected marker has a distinct matched row in C_i by phi; these rows are in R, disjoint from all empty marker charges. The q_i foreign matched rows are distinct from these too. Thus there are at least 2|E intersect M_i|+|D intersect M_i|+q_i selected clone vertices, which, upon adding u_i=2m-2|E intersect M_i|-|D intersect M_i|, proves (2).

Let I0={i:e_i>0 and e_j=0 for all neighbors j of i in H}. Let K={i:e_i>0} minus I0. Let Z={i:e_i=0 and e_j=0 for all neighbors j}. Put B=K union Z. Then I0 is independent and anticomplete to B. Any R clone row belongs to a group of I0 union Z: a neighboring empty clone blocks every clone row.

For i outside I0,

    s_i >= 2t-2.                                        (3)

If e_i=0 this is (1), since |R intersect M_i|<=u_i. Otherwise i belongs to K, and each D clone of group i can match only into its own markers: all clone rows in neighboring groups are blocked by its empty clone(s). If e_i>=2, each empty clone of i is in J because of a neighboring empty clone. Its two private rows must lie in M_i (every neighboring clone row sees at least two empty clones). These disjoint marker rows outside R are separate from the d_i matched marker rows, giving u_i>=2e_i+d_i, hence s_i>=2t. If e_i=1, use u_i>=d_i instead to obtain (3).

## Global lower bound

Let Q=N_H[B] and T=V(H) minus (I0 union Q); Q is disjoint from I0. Choose a maximum independent set I1 of H[B]. Then I0 union I1 is independent. By the random-order proof of the Caro–Wei bound, alpha(H[B]) >= sum_{i in B} 1/(1+deg_B(i)): keep vertices earlier than all their neighbors in a uniformly random ordering. As deg_H<=3,

    |Q| <= sum_{i in B}(4-deg_B(i))
         <= 6 sum_{i in B} 1/(1+deg_B(i))
         <= 6|I1|.

The middle inequality follows by checking degrees 0,1,2,3. Since t-m=6, (3) yields

    sum_{i in Q} s_i >= (2t-2)|Q|
       >= 2t(|Q|-|I1|)+2m|I1|.                         (4)

For i in T, e_i=0 and i has no neighbor in Z. Therefore any phi match from a D clone of i to a clone row goes into I0, since R clone rows are only in I0 or Z. Let f_i count those foreign matches. The others match into M_i, so d_i<=u_i+f_i, implying s_i>=2t-f_i. By injectivity, sum_{i in T} f_i <= sum_{i in I0} q_i. Together with (2),

    sum_{i in I0 union T} s_i >= 2m|I0|+2t|T|.           (5)

Combine (4) and (5), and use |I0 union I1|<=alpha(H) and t>m:

    |S| >= 2m|I0 union I1|+2t(n-|I0 union I1|)
        >= 2m alpha(H)+2t tau(H).

The upper bound is attained, proving the exact theorem.

More generally for input max degree Delta the same charge argument works for t-m >= floor((Delta+2)^2/4), provided local nonempty distinct codes distinguish markers and each marker has two disjoint reserved adjacent clones. This follows by maximizing (d+1)(Delta+1-d) for 0<=d<=Delta in the Caro–Wei step. The explicit subcubic construction above has no parameter search.

## Complexity and reproducibility

Vertex Cover is NP-complete on cubic planar 3-connected graphs of girth greater than three: Ryuhei Uehara, *NP-complete problems on a 3-connected cubic planar graph and their applications*, report no. 4, September 19, 1996, [primary PDF](https://www.jaist.ac.jp/~uehara/pdf/triangle.pdf), p.1 abstract and introduction (page image inspected 2026-12-02). Map (H,k) to (Y(H),8n+12k). Membership in NP follows from the polynomial zero-forcing closure private-fort and maximality tests, as in the original Q9.6 lower proof. Unlike the earlier global marker reduction, all markers here are local and the threshold is exact with bounded degree. This result is independent of the unresolved final published Q9.6 wording/priority gate; it is a companion strengthening of the lower complexity result, not a separately counted original problem.

Run [diagnostic](../sims/local_marker_reduction_agent16.py) alongside odd_transversal_agent16.py with Python 3 and NetworkX: 29 input graphs (connected subcubic Atlas graphs through order 5, paths/cycles and random cubic graphs), 87 maximal states, 3 actual-vertex maximality checks, 18 distinct risk profiles, PASS. Greedy randomized states are not exhaustive; the proof above is analytic for all graphs. Local tested checker blob b207d939d23b1ac982ffac76ab878b98e831d9e1. Independent review and priority pending.
