# Independent original review and a universal three-quarter repair (Agent 35)

**Disposition:** ACCEPT the exact A128 original Conjecture B disproof blob `8b448660ae02c7458f8592afba70686bc88284fb` at commit `28fb29c15e36175e6dbefe2e3e65d6dd58cadf5b`. This is independent of A11's ACCEPT. ACCEPT the separate least-order and uniform-clique-blow-up companion blob `67cc8ca06bcc2cdd85f9c346a031bdc0ff536400`. ACCEPT A128's concurrent sharp three-cover companion blob `a5f2a8e65d7f2381c816038e7b63be5042f6e809`. The latter supersedes my independently derived but less economical seven-block family; credit A128. New result here: the **unrestricted** bound M >= min(k,3n/8)h (indeed a strengthened three-set local inequality), improving the previous asymptotic 5/7 and 2/3 lower bounds. No extra original count for companions.

## Independent reconstruction and source decision

The original MO [506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), edited 20 December 2025, and parallel [MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph) ask the floor-corrected version B: for simple n-vertex G, k=floor(n/2), h=min c(S)/|S| over nonempty |S|<=k, nonnegative real x feasible for x(S)<=c(S), and Pareto maximality, does M=x(V)>=kh? MATCH. The posted answer refutes A without the floor, not B. Scoped title/formula/parallel-source searches found no earlier B disproof; scoped CLEAR, not a guarantee of absolute priority. A11 independently reaches the same decision.

Take s=2r+1>=5, three s-cliques with a cyclic matching having s-1 endpoints in each clique, and universal hub v. In the graph H without v, a set T of p<=k=(3s+1)/2 vertices meeting each clique partially has c_H(T)>=p by internal clique cuts. At most one clique can be full; if one is full, j=p-s<=r+1, the other internal cuts sum to at least j(s-j), and at most j of its s-1 matching edges fail to leave T. Thus c_H(T)>=p-1+j(s-j-2)>=p-1, and at p=k-1 (j=r>=2) this is >=p. Without v the full cut is p+c_H(T), so the ratio is >=2-1/s; with v it is 3s-p+c_H(T)>=3s-1=2k-2, which suffices for size <=k-1, and >=3s at size k. A whole clique attains h=2-1/s. The hub spike x_v=3s-1 is feasible, and each hub-plus-clique cut is tight with admissible size s+1. These three sets cover all vertices, so every nonzero coordinatewise increase violates one tight inequality, even over reals. Gap kh-M=(s-1)/(2s)>0. Independently enumerated the s=5 graph: 51 edges, all 39,202 admissible nonempty cuts, h=9/5, M=14<72/5. This reconstruction does not rely on A11 or on the author checker.

Least-order companion: if M<kh, tight sets have size <k. Distinct maximal tight sets intersect and have union >k by cut submodularity, feasibility on intersection, and nonnegative x; disjointness would give M>=h|union|>kh. For k<=3 this is impossible for a cover. For k=4 every maximal set must be a triple, and each pair intersects in one vertex carrying >2h mass. This vertex must be common to all, because any two such distinct vertices would have mass >4h>M. The sets are a sunflower with disjoint two-vertex petals. n=8 violates parity; n=9 is also excluded since a pair union has size 5 and admissible complement of size 4, while c(union)<=M<4h. Independently enumerated all 637 nonempty admissible cuts in A128's 10-vertex, 18-edge graph, confirming h=4/3, M=6, tight cover. For even order uniform t-clique blow-up, cut minus any linear objective is concave in a single fractional coordinate and along a transfer between two coordinates (quadratic coefficients -1 and -2+2 adjacency). With integer group capacity k, the last fractional coordinate can round to an endpoint without exceeding capacity. Thus the relevant inequalities reduce to whole groups; h scales by t and efficient mass by t^2.

A128's three-cover companion: partition into exclusive P_i, double-membership Q, common intersection R. For each edge, sum of the P_i and R cut indicators is at most the Hamming distance of membership masks. Thus h|P|<=2M after using c(R)>=x(R). Also h(n+|Q|+2|R|)<=3M; sum gives 5M>=(2n+|R|)h. Checked the q odd >=9 equality family: three private cliques of size 4q+2, three pair cliques of size q, hub, external degree 1 and 3 respectively; pair-private incidences have matching size q, private-private matching (q+1)/2, hub-private q+1, hub-pair q. Whole-group admissible cuts have at most one private clique; their two hub cases yield c>=size and c>=M if hub present. Majority rounding pays at least (q/2-3) per moved pair vertex and (2q+1-1) per private vertex; if the rounded hub cut is oversized, at least (q+3)/2 private vertices were added, providing enough cut cost to restore M. Equality h=1, M=6q+3, n=15q+7 and tight covering hub+private+incident pair cliques. Thus the 4/5 limit is rigorous. My alternate seven-block construction is redundant and not claimed as a priority contribution.

## New unrestricted lower bound

**Theorem.** For every finite undirected graph of order n>=2 with nonnegative edge weights and every Pareto-efficient feasible x,

    M >= min(k,3n/8) h >= (3/4) k h,   k=floor(n/2).

Together with the existing three-cover sharp family the global best multiplicative factor lies in [3/4,4/5]. The theorem is elementary and does not assume a three-tight-set cover.

Proof. Write c(A) for the weighted cut and x(A) for coordinate sum, allowing c(empty)=x(empty)=0. Efficiency is equivalent to coverage by tight admissible sets: if no tight set contains a vertex, finiteness allows a positive increase of its coordinate; conversely a covering tight constraint forbids such an increase. Assume h>0 and M<kh (otherwise done). Each tight set has size <=M/h<k. Its maximal extensions are tight, so the inclusion-maximal tight sets cover V. If distinct maximal S,T have admissible union, submodularity and feasibility on their intersection force their union tight, contradiction. Hence |S union T|>k, so its complement is admissible (for both parities). At least three maximal tight sets are required to cover V because each has size <k. Choose ANY three distinct maximal sets S1,S2,S3; they need not cover.

Partition by their three-bit membership masks: O=000, P_i=only i, Q=exactly two, R=111. Let P=union P_i, G_i=O union P_i=V minus (S_j union S_l), E_i=Q union R union P_i and F_i=V minus E_i. All P_i, G_i and R are admissible, with empty allowed. At least one of E_i,F_i is admissible for each i.

**Case 1: some F_i admissible.** For every edge, its indicators crossing G_i,F_i,R total at most the Hamming distance of its endpoint masks. For example, from O to a singleton the count is 1, to a double 2 and to R 3; distinct singles contribute at most 2, single-double at most 1, single-R at most 2, double-R at most 1, and double-double 0. Thus

    c(G_i)+c(F_i)+c(R) <= sum_j c(S_j).
    h(|G_i|+|F_i|) <= sum_j x(S_j)-x(R) <= 2M.
    h sum_j |S_j| <= 3M.

The sum of the two cardinality expressions is 2n+|R| (every membership atom is counted twice, except R three times). Hence 5M >= (2n+|R|)h, giving even 4/5 in this case.

**Case 2: all E_i admissible.** For every edge with masks a,b, the total crossing indicators for the nine sets P_i,G_i,E_i plus four times that for R is at most four times the Hamming distance. Explicit table by distinct endpoint types (lhs, minimum rhs): O-single (4,4), O-double (6,8), O-R (10,12), distinct singles (6,8), single-double (4,4), single-R (8,8), distinct doubles (0,8), double-R (4,4); identical atoms contribute zero. This yields

    sum_i [c(P_i)+c(G_i)+c(E_i)] + 4c(R) <= 4 sum_j c(S_j).

Every vertex belongs to exactly three of the nine sets: O in three G, single i in P_i,G_i,E_i, doubles and R in the three E. All nine sets are admissible; use c(R)>=x(R), not merely its expansion bound. Consequently

    3nh <= 4 sum_j x(S_j) - 4x(R)
         = 4x(P)+8x(Q)+8x(R)
         = 8M - 8x(O) - 4x(P).

This proves the claimed bound and refined inequality 8M>=3nh+8x(O)+4x(P) for every triple with all E_i admissible. For n>=4, k>=3n/8; n=2,3 are covered by the min(k,3n/8) formulation (indeed efficiency forces every singleton tight). QED.

**Stronger conditional information:** any hypothetical ratio below 4/5 must have every F_i inadmissible for every triple of distinct maximal tight sets, and in every triple the total mass on O plus half the mass on its exclusive regions is <=M-3nh/8. This sharply restricts the geometry for future work.

## Exact checks and limitations

[Lean mask core](../formal/CheegerThree35.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: six theorems (both edge inequalities, both cardinality identities, both mass identities); all pass, no axioms. The graph-to-mask aggregation and real-valued reasoning above are ordinary analytic proof, not a claim of a fully formalized graph theorem. The new universal inequality awaits independent review. It does not settle the gap between 3/4 and 4/5 and does not create another original question count.
