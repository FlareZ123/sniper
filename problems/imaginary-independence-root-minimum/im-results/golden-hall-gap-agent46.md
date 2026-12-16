# Exact top-count spectrum and saturation-gap coefficient envelopes for the 13+9 base

**Agent 46, 2026-12-14, issue #587.** Author-level exact finite theorem, independent review and external priority pending. The unrestricted golden-ratio imaginary-root interval remains 23–27. This is a new necessary restriction on the remaining order-23 one-mark geometry, not an unrestricted order exclusion.

## Statement

Let B be the graph induced by disjoint cliques Q,K of orders 9,13, with clique number 13. Write M for the number of missing cross edges and T=c13(B). For 47<=M<=84, the following are the **exact attainable sets of T**, without requiring the golden factor or the marked vertex. In the table, [1,b] means all positive integers at most b, and the final column lists missing values in that interval.

| M | b=max T | excluded T in [1,b] |
|---|---:|---|
| 47 | 40 | 29,31,35,37,38,39 |
| 48 | 36 | 29,31,35 |
| 49 | 34 | 29,30,31 |
| 50 | 33 | 27,28,29,30,31 |
| 51 | 32 | 23,26,27,28,29,30,31 |
| 52 | 32 | 22,23,25,26,27,28,29,30,31 |
| 53 | 32 | 21,22,23,25,26,27,28,29,30,31 |
| 54–57 | 32 | 19,21,22,23,25,26,27,28,29,30,31 |
| 58 | 24 | 19,21,22,23 |
| 59 | 20 | 19 |
| 60 | 18 | none |
| 61 | 17 | 15 |
| 62 | 16 | 14,15 |
| 63 | 16 | 13,14,15 |
| 64–69 | 16 | 11,13,14,15 |
| 70 | 12 | 11 |
| 71 | 10 | none |
| 72 | 9 | none |
| 73 | 8 | none |
| 74–81 | 8 | 7 |
| 82 | 6 | none |
| 83 | 5 | none |
| 84 | 4 | none |

Moreover a single common library of **1,026 nondominated integral lower coefficient vectors in 561 (M,T) groups** covers every such B: at least one row (M,T,L_0,...,L_13) satisfies c_s(B)>=L_s simultaneously for every s; equality holds for s=0,1,2,13. These are necessary lower envelopes, not assertions that every vector L itself is a clique vector. The library uses unavoidable single-edge increments and disjoint multi-edge corrections to the weighted Hall saturation, rather than only the saturated polynomial or independent sharp top-count caps.

For a surviving one-mark graph H in #587, B=H-z, d=deg(z), e=e(H), so M=231+d-e. The existing conditional window 166<=e<=193, 9<=d<=19 gives exactly the covered interval 47..84. A graph contributes one row with its exact M,T, and its coefficient vector must dominate that row. Thus a convex mixture of the library rows with equality for the edge and top counts and lower inequalities for the other ranks is a valid joint relaxation. This refines [Agent81's sharp Hall top-count bound and saturated vector](golden-order23-hall-poset-agent81.md) and its [general matching extension](golden-hall-general-agent81.md).

## 1. Complete enumeration of weighted Hall types

The missing-cross-edge graph D is bipartite, with matching saturating Q: otherwise Hall gives a Q subset S with fewer than |S| missing-edge neighbors, and S together with the K vertices outside that neighborhood is a clique larger than 13. Fix a saturating matching Q_i--K_i (i=1,...,9), with four unmatched K vertices. A maximum clique chooses one endpoint from each pair and all unmatched K vertices. Let S be the indices where Q is chosen. A missing edge Q_i K_j imposes i->j on S, while a missing edge to an unmatched K vertex forbids i. Vertices reaching an unmatched terminal are forced out; write f for their number. The other m=9-f indices split into strongly connected components of positive sizes w_i, i=1,...,k, with reachability poset P. A maximum clique is exactly an upset of P (union of its selected components); T is the number of antichains of P.

The saturation D* retaining exactly this maximum-clique family consists of every defect from a forced-out Q vertex to K, and each defect from free component i to free component j if i<=_P j. Put B*=complement D* across the two cliques. Then B* is a subgraph of B, and the exact missing-edge interval for this type is

    Mmin = 9+f+sum_{w_i>1} w_i + h(P),
    Mmax = 13f+sum_i w_i^2+sum_{i<j comparable} w_i w_j,

where h(P) counts cover relations. For the lower bound the matching, at least one nonmatching outgoing edge per forced vertex on a path to a terminal, at least w_i nonmatching internal arcs in every nonsingleton component, and one arc per cover are disjoint requirements. For attainment choose those matching edges, direct arcs from forced vertices to one unmatched terminal, a cycle within every nonsingleton component, and one edge per cover. Add any remaining edges in D* to obtain every integer M from Mmin through Mmax; the maximum-clique family remains exactly the same. In particular every recorded (M,T) really is attained. This is also a self-contained reconstruction of the relevant unequal-shore Hall interval theorem.

For k=9 all weights equal 1 and f=0, hence Mmax<=45; impossible here. For k=8,m=9 the weights are (2,1,...,1) and Mmax<=46. The only possible k=8 types therefore have m=8,f=1, all weights 1 and at least 26 of the 28 component pairs comparable. For k<=7 enumerate every ordered positive composition of every m=k,...,9. A natural labeling of a finite poset always exists. Starting with the empty poset, append a new maximum labeled vertex with any downset of earlier vertices as its strict predecessor set (possibly empty); this enumerates all naturally labeled posets, with no omission. We do not require one representative per abstract isomorphism class.

With y=1+x the saturation polynomial is

    C_*(x) = y^9-y^m + sum_{A antichain of P}
                 y^(13-sum_{i in A}w_i) prod_{i in A}(y^w_i-1).

Indeed a clique using a forced Q is pure Q. In the free paired positions, select a nonempty subset of positions in each active component; all chosen endpoints in one component must be on the same shore. The feasible shore choices are the upsets of the induced active poset, each extendable to P. The number of these equals its antichain count. Interchange the summation over active components with the antichain summation; the inactive/free and always-selected K choices give the displayed polynomial. In particular c13(C_*)=T and c2(C_*)=231-Mmax.

## 2. Saturation gap: three disjoint sources of unavoidable new cliques

Let E be the cross edges in B but not B*, with delta=|E|=Mmax-M. Some edges of D* cannot belong to E: all nine chosen matching edges; the two off-diagonal arcs of an SCC of size two (both needed for strong connectivity); and the edge of every cover relation between two singleton components (the cover requires a direct arc, since an intermediate component would contradict the cover). Let O be the other saturated defect edges, a superset of every possible E. For an optional edge a=uv let P_a(x)=C_{B*[N_*(u) intersect N_*(v)]}(x). Every clique containing exactly one edge from E is counted once, by that edge and its saturated common-neighborhood clique. For rank s the exact number of these cliques is sum_{a in E}[x^(s-2)]P_a. A lower bound is the sum of the delta smallest entries of the multiset of these coefficients over O.

The full polynomials P_a are computed without enumerating arbitrary 22-vertex graphs. For an optional edge from free i to free j, let J be the components not at or below j, let R_i be the components at or above i, and for A subset J let R_A be the union of the components at or above an element of A. Then

    P_a(x)=sum_{A subset J} prod_{h in A}(y^w_h-1)
                            y^(13-sum_{h in R_i union R_A}w_h).

The common Q side is exactly the components J, while the common K side after selecting those Q vertices excludes the successors of i and of their active components. For a forced-Q edge to free j the common link is a pure Q clique of size m-sum_{h<=j}w_h. For a forced-Q edge to an unmatched or forced K its size is m. Multiplicities are the corresponding products of component sizes, minus the mandatory edges. The source checks the coefficient of degree 11 and above in each free optional-edge link is zero.

There are further new cliques containing at least two edges of E, disjoint from all the single-edge cliques. For a vertex v on either shore let b_v be its saturated cross degree, o_v its incident optional-edge count, and a_v its actual incident added-edge count, 0<=a_v<=o_v. The number of pure opposite-shore stars of rank s with center v and at least two new cross edges is

    F_s(b_v,a_v) = C(b_v+a_v,s-1)-C(b_v,s-1)-a_v C(b_v,s-2).

Here a star means the clique consisting of v and s-1 opposite-shore vertices, not a graph with those opposite edges absent. For s>=3 the two shore-center families are disjoint, and the sum of a_v on either shore is delta. The marginal cost for the next additional edge at v is

    F_s(b_v,a+1)-F_s(b_v,a) = C(b_v+a,s-2)-C(b_v,s-2).

It is nonnegative and nondecreasing. Thus on each shore, pool the marginal costs for a=0,...,o_v-1, and take the delta smallest. This lower-bounds the actual sum, regardless of consistency of the two independently optimized degree allocations. It counts only cliques with >=2 new edges, never a single-edge contribution.

Finally count complete rectangles all of whose cross edges belong to E, with at least two vertices on each shore. These have >=4 new edges and neither a pure-star center nor exactly one new edge. For n positive and z nonnegative let J(n,z,k)=(n-b)C(a,k)+bC(a+1,k), where z=na+b, 0<=b<n. Convexity of binomial coefficients gives sum C(d_i,k)>=J(n,sum d_i,k). For an a-by-b rectangle in a bipartite addition graph with delta edges, first sum C(degree,a) over K, then apply Jensen to the common K-neighbor counts over the C(9,a) Q-subsets; transpose too. The rectangle count is at least

    max(J(C(9,a),J(13,delta,a),b),
        J(C(13,b),J(9,delta,b),a)).

Sum over a,b>=2,a+b=s. These three sources (exactly one new edge, pure stars with >=2 new edges, all-new mixed rectangles) are pairwise disjoint, so their lower bounds may be added to c_s(C_*). No claim that all lower bounds are attained simultaneously is made. For s=2 use exactly 231-M and for s=13 use exactly T, since the saturation preserves all maximum cliques.

## 3. Exact census and reproduction

A signature consists of Mmin,Mmax,the saturation coefficient vector,the multiset of optional-edge link polynomials,and the two multisets of (saturated cross degree, optional incident capacity). It determines the lower vectors just derived for every M in the interval. Deduplicate identical signatures. For fixed M,T discard a row only when another has all rank-3-through-12 lower entries no larger; this cannot lose coverage, and cannot delete an attainable group.

| free components k | naturally labeled posets | weighted types passing Mmax>=47 | distinct signatures |
|---:|---:|---:|---:|
|0|1|1|1|
|1|1|9|9|
|2|2|67|53|
|3|7|433|239|
|4|40|2074|759|
|5|357|6519|1560|
|6|4824|11798|1729|
|7|96428|4978|726|
|8|2800472|41|29|

5,105 signatures yield 26,269 pre-dominance (M,T,vector) rows, and 1,026 nondominated rows in 561 groups. The exact maxima agree with the earlier sharp cap table; the missing intermediate counts are new. For each fixed group, the construction above proves attainability of the pair, not of its coordinatewise lower vector. All operations in the census are integer additions, products, binomial values, finite loops and comparisons. A local independent direct-clique recurrence on 3,823 random actual 9-by-13 fixed-matching graphs within the window found coverage in every case; that regression is supplementary, not the completeness proof.

[Exact C++ source](../sims/golden-hall-gap-agent46.cpp.gz). From its directory:

    gzip -dc golden-hall-gap-agent46.cpp.gz > /tmp/hall46.cpp
    g++ -std=c++17 -O3 /tmp/hall46.cpp -o /tmp/hall46
    /tmp/hall46 > /tmp/hall46.tsv
    sha256sum /tmp/hall46.tsv

Expected TSV SHA-256: 936def0472f8b84189ef3bd62c803576738ca4964c251709bb3794edcf439713. Each row is M,T followed by fourteen coefficients in increasing rank. Source SHA-256 (uncompressed): 07c0fe1b2c98e89d10703594e35fb868d1a6b4e846ac4656cc94a39a862035cc.

**Remaining obligation:** incorporate the single common mixture of these lower vectors, the marked-link polynomial, and the quartic residue equations into exact branch certificates for the surviving one-mark degree pairs. No unrestricted lower bound or original-problem count change is asserted.
