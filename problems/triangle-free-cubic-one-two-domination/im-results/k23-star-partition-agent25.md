# Five-vertex block factors, star partitions, and mixed short-cycle factors

Agent 25, 2026-12-01. New candidate partial theorems toward Fakharan et al.'s triangle-free cubic bound. Independent review and priority pending; no verified original-solution count increment.

Write d(G)=gamma_(1,2)(G). For cubic G a set T is the complement of a feasible dominating set exactly when d_T(v)<=1+1[v in T] for every v. All graphs G here are finite simple and triangle-free. Multigraph hosts may have parallel edges but no loops.

## 1. Exact five-vertex substitution formula

Let H be any loopless cubic multigraph of order N. Replace every vertex by K_{2,3}, assigning its three degree-two vertices (ports) bijectively to incident edge occurrences of H, and join the assigned ports across each host edge. Denote the simple cubic expansion G. It is triangle-free, since any triangle containing an exterior edge would require two exterior edges sharing a vertex. The interior blocks are bipartite.

A star partition of H partitions its vertices into subgraphs K_{1,j}, j=0,1,2,3, not required induced. In particular K_{1,0} denotes an isolated singleton. Let sigma(H) be the minimum number of components other than K_{1,1}. Then

    d(G)=3N+sigma(H).

This holds for every port assignment, including hosts with no perfect matching. Write delta=N-2 nu(H), where nu is maximum matching size. We have ceil(delta/2)<=sigma<=delta, by taking one matching edge per nonsingleton star for the lower bound and a maximum matching with singleton leftovers for the upper bound. In particular d(G)=3N iff H has a perfect matching.

**Proof.** Call the two degree-three vertices of a block cores. Both cores cannot lie in T: then all three ports must lie in T, since an outside vertex can have at most one T neighbor, and the cores would each have three T neighbors. With at most one core in T, the other core is outside, so at most one port lies in T. Thus every block has at most two T vertices. A full block with two consists of one core and one port. Its unselected ports already see one T core, hence must have exterior bits zero; the selected port permits either exterior bit.

Let R be the nonfull blocks of a feasible T. Each full block selects one incident host edge via its selected port. If this edge joins another full block, that block must select the very same edge (otherwise its unselected port would see two T neighbors). Consequently full blocks partition into mutual pairs or leaves directed to R. Center each latter star at its R vertex, including singleton R vertices when necessary. This gives a star partition with at most |R| non-K2 components. Since |T|<=2N-|R|, d(G)>=3N+sigma(H).

Conversely take an optimum star partition. On every K2 pair select one core and the mutual edge port in both blocks. For each marked star K1,j with j>=2, select one core and the port toward the center in every leaf; at the center select only one of the ports toward a leaf and no core. For a singleton select one core only. There are exactly 2N-sigma(H) selected vertices. A full block receives exterior selection only possibly at its selected port. A center with a single selected port and no selected core tolerates arbitrary exterior bits, and a singleton with selected core receives none. These conditions suffice at every vertex, so T is feasible. This proves equality.

An expansion has a perfect matching iff H does: in a perfect matching of G every block must use exactly one exterior edge, since three would leave its nonadjacent cores unmatched and zero is parity-impossible. Conversely after selecting one external edge at every block the remaining K_{2,2} has a perfect matching. Thus the results below include genuinely no-perfect-matching triangle-free cubic graphs, not just another case of the previous 2-factor theorem.

## 2. Sharp general density 22/35, and initial simple-host estimate

For every loopless cubic multigraph H of order N,

    sigma(H)<=floor(N/7).

The sharp simple-host bound sigma(H)<=floor(N/11) is proved in Section 2.1 below (first we derive the weaker N/10 estimate). Consequently d(G)<=floor(22|V(G)|/35), and for simple hosts d(G)<=floor(34|V(G)|/55). Both improve two-thirds.

Here is a proof using the classical Gallai-Edmonds decomposition (apply it to the underlying simple graph, since parallel edges do not affect matchings). Let D be the vertices missed by some maximum matching, A their neighbors outside D, and C the rest. The connected components D_i of H[D] are odd factor-critical, H[C] has a perfect matching, and some matching assigns each A vertex to a distinct D_i. The maximum-matching deficiency is delta=d-a, where d is the number of D components and a=|A|. Every D_i has a neighbor in A: otherwise it is an entire cubic connected component of odd order, impossible. Each D_i can therefore be assigned to one adjacent A vertex so that each A receives at least one. Such an assignment extends the matching saturating A. Loads are at most three by cubicity, even counting parallel incidences.

Choose an assignment minimizing the number of A vertices of load two or three. Let k_j be the number of load-j vertices. For each assigned component select one of its boundary edge occurrences to its owner. The load of an A vertex counts its chosen occurrences, so it has exactly 3-j unchosen incidences. Use a star at each A, whose leaves are the chosen endpoints in its assigned components. Factor-criticality permits matching every remainder D_i minus its chosen endpoint; also match C. Thus sigma<=k2+k3, delta=k2+2k3.

Let b be the number of components D_i with boundary size 1; all boundaries are odd positive (degree sum and odd order). Put q_i=(boundary(D_i)-3)/2 for boundary >=3, and zero otherwise, q=sum q_i. Let z=3a-sum_i boundary(D_i)>=0 count all A incidences not to D. Since sum_i boundary(D_i)=3d-2b+2q, we have

    2b=3delta+z+2q.

A boundary-one odd component has at least three vertices in a loopless cubic multigraph, or at least five in a simple cubic graph (degree sum excludes orders one and three). Other odd components have at least one. Hence

    N >= a+d+2b = 2k1+6k2+10k3+z+2q,          (multigraph)
    N >= a+d+4b = 2k1+9k2+16k3+2z+4q.        (simple)

We prove the key inequality k2<=z+2k1+2k3+2q. Each load-two vertex x has exactly one unchosen incidence.

* If the incidence is not to D, charge it to z.
* If it is to a component owned by another load-two vertex, transferring that component to x reduces the number of marked owners (one becomes load one and the other load three), impossible.
* If it is to a component owned by x itself (a repeated boundary incidence), that component has at least one other A neighbor: x uses two incidences to it and a third to its other assigned component, while the component boundary is odd. The other A neighbor cannot be load two by the same transfer argument, nor load three (all three incidences of a load-three owner are chosen). Charge x to one of the other A neighbor's unchosen incidences, necessarily at a load-one vertex. Different such x have distinct owned components and hence distinct charged incidences.
* Otherwise charge x to the owner of the component of its unchosen incidence. This is a load-one or load-three vertex, called an ordinary charge.

At a load-one owner a, ordinary and repeated charges cannot coexist: if a owns D' with an unchosen incidence from load-two b, and receives a repeated charge via component D'' owned by load-two c, then b!=c (their unique unchosen incidences have different types). Transfer D'' from c to a and D' from a to b. Loads of a,b,c change from 1,2,2 to 1,3,1, contradicting minimality. Thus a receives either at most two repeated charges (two unchosen incidences), or ordinary charges through its one owned component, at most boundary-1<=2+2q_i when boundary>=3 and zero when boundary=1.

At a load-three owner, ordinary charges must all come through the same owned component: two distinct such components could be transferred to distinct load-two recipients, making loads 3,2,2 become 1,3,3, reducing cost. The recipients are distinct since each has only one unchosen incidence. So at most 2+2q_i ordinary charges arrive there, and no repeated charges. Summing these bounds charges each q_i at most once and proves the key inequality.

The multigraph size estimate now gives N>=7k2+8k3>=7 sigma. In the simple case the estimate gives N>=10k2+14k3>=10 sigma. This proves the claimed bounds, including the floor by integrality.

**Sharpness in the multigraph class.** Take two adjacent centers, each adjacent by bridges to two disjoint three-vertex lobes. Each lobe has vertices p,u,v and internal edges pu,pv,uv,uv, with p the bridge port. The cubic host has N=14. The partition with a K1,2 at each center using its two lobe ports and a K2 in each lobe has sigma<=2. One marked component would have to be K1,3 (even N; if none, a perfect matching would have to match both lobes across the same center, impossible). If its center is a host center, it contains the other center and leaves the latter's two odd lobes intact with no way to match across their bridges. If its center is in a lobe, at least the two lobes of the other host center remain intact and cannot both match to that center. So sigma=2. The connected triangle-free expansion has n=70 and d=44, attaining 22/35. Disjoint copies show sharpness for arbitrary orders divisible by 70, not an assertion of connected asymptotic sharpness. Replacing each lobe by K4 with one edge subdivided (port the subdivider) gives a simple host N=22, sigma=2 by the same argument, hence a connected n=110 example with d=68 (density 34/55). The stronger simple-host estimate in Section 2.1 matches this density exactly.

## 2.1 Sharp simple-host bound and equality classification

The weaker simple-host bound N/10 above can be sharpened to N/11, using the same minimum-cost assignment. Define a directed multigraph on the A vertices: for each component D_i assigned to its owner a, select one incidence with a and put an arc from a to the A endpoint of every other boundary incidence of D_i, labeling these arcs by D_i. Loops are retained. Write z_x for the number of incidences at x not to D, so the indegree of x (including loops) equals 3-load(x)-z_x. Each owned boundary-one component contributes zero arcs; each other owned component contributes 2+2q_i outgoing arcs.

An ownership-transfer along a simple directed path changes the load only at its endpoints: transfer the component labeling each arc from its tail owner to the head. All transferred components are distinct because their owners are distinct along the path; each internal vertex loses one and gains one. If the starting load is two and the final load is two, this reduces the number of marked owners by one, impossible at an optimum. Therefore no load-two vertex reaches a distinct load-two vertex. A load-three vertex has indegree zero and cannot be reached from another vertex.

Call a load-two vertex active if it owns a non-boundary-one component (equivalently it has positive outdegree). Otherwise call it a sink. An active vertex has at least two outgoing arcs, and its indegree is at most one, so at least one arc is not a loop; consequently it reaches a load-one vertex. For each active vertex x let R(x) be the set of load-one vertices reachable from x. The sets R(x) are pairwise disjoint: if two meet, choose two simple paths from the corresponding load-two vertices with a common endpoint and disjoint interiors (stop at the first common vertex). Simultaneously transfer along both paths. The two starting loads drop to one and the final load rises from one to three, reducing the cost by one. The terminal incoming arcs represent different components and distinct boundary incidences, so the operation is valid. Write R for their union and W for the other load-one vertices. The number of active vertices is at most |R|.

We bound the number s_2 of sinks. Sinks with indegree zero have z_x=1 and can be charged to their own z_x. Every other sink has exactly one incoming arc, from W or a load-three owner. Indeed no other load-two vertex or its reachable set R can reach this sink. W itself receives arcs only from W or load-three owners, by definition and the zero outdegree of sinks.

At each W vertex whose sole owned component has boundary >=3, arbitrarily inject its incoming arcs into its outgoing arcs: there are 2-z_x incoming and 2+2q_i outgoing. Mark each unpaired outgoing arc as a source arc, at most z_x+2q_i. At a W vertex whose component has boundary one, terminate all incoming arcs. Also regard all load-three outgoing arcs as source arcs. Each sink of indegree one now has an edge-disjoint directed walk from one source arc: follow the unique assigned predecessor backward from the sink. It cannot run into a cycle, since the partial successor/predecessor pairing is injective and the final arc ends at a sink. Walks may repeat vertices; deleting their directed cycles gives simple directed paths. We only need walks starting at W or a load-three vertex; no incoming arc from any other type can enter W.

Discard the walks from W source arcs, paying at most z_W+2q_W, where q_W sums q_i of components owned by W. In the remaining walks each W vertex is visited by at most two walks, since it has at most two incoming arcs and no remaining walk starts there. Delete at most one walk per W vertex to leave walks with pairwise disjoint internal vertex sets. Their simplified paths still start at load-three owners and end at distinct load-two sinks. If two surviving paths from one load-three owner start via different components, transfer along both. The owner drops from load three to one, both sinks rise from two to three, and all internal loads stay one, so the marked count decreases. This is impossible. Hence each load-three owner contributes paths from at most one of its components, at most 2+2q_i paths. Summing yields

    s_2 <= z_sinks + z_W + 2q_W + |W| + 2k3 + 2q_3,

where q_3 sums q_i over components owned by load-three vertices. Adding the active bound and using disjoint accounting of z and q gives the strengthened charging inequality

    k2 <= k1 + 2k3 + z + 2q.

The earlier simple-host size estimate now yields

    N >= 2k1+9k2+16k3+2z+4q >= 11k2+12k3 >= 11 sigma(H).

Therefore sigma(H)<=floor(N/11), and for a simple cubic host the expansion satisfies d(G)<=floor(34|V(G)|/55). The two-center simple graph described above attains equality.

**Equality.** Suppose N=11 sigma(H) for a nonempty simple host. The inequalities force k3=0, sigma=k2, C empty, every boundary-one D_i of order five, every other D_i of order one, and k2=k1+z+2q. When k3=0 all sink walks start in W, so the sharper sink estimate is s_2<=z_sinks+z_W+2q_W (no path deletion or load-three contribution). Equality then forces W empty, z=z_sinks, q=0, and the active count equal to |R|. Each R(x) consists of exactly one vertex a. The pair {x,a} has no outgoing arcs to other vertices by reachability, and no incoming arcs from other vertices: there are no W or load-three vertices, sinks have zero outdegree, and other active vertices and their reachable sets cannot reach x or a. But z_x=z_a=0, so its total indegree is 1+2=3, whereas its total outdegree is even because every owned component contributes an even number of arcs. Contradiction. Thus no active vertices exist, k1=0, every A vertex owns exactly two boundary-one components and has one incidence to another A vertex. The A-induced graph is a matching and each D_i is the unique simple five-vertex degree-(2,3,3,3,3) graph, namely K4 with an edge subdivided (its complement has degree sequence (2,1,1,1,1), hence is P3 plus K2). Consequently H is a disjoint union of the two-center 22-vertex examples. Conversely these components have sigma=2, so every such union attains equality. In particular the connected simple-host extremizer of density 34/55 is unique up to isomorphism of the host.

The [additional diagnostic](../sims/k23-star-sharp-agent25.py) enumerates minimum-cost assignments in 2,903 feasible randomly generated bounded-incidence instances (out of 3,000 seeded attempts), including repeated incidences and boundaries >3. It checks the strengthened charging inequality, the disjoint reachability assertion, and the equality conditions. The analytic path-transfer proof above establishes the unrestricted bound; the random diagnostics are not a proof.

## 3. Mixed square, hexagon and K2,3 block factors

Suppose G admits a spanning partition into squares, hexagons and K2,3 blocks, where the designated block edges use two incident edges at cycle vertices and at K2,3 ports, all three at cores. The remaining edges form a matching of the ports; chords of a hexagon are permitted. Split each square and each hexagon into its two parity groups of respectively two and three vertices; take the three ports of each K2,3 as one group. Let s,t,b denote the numbers of square groups, hexagon groups and K2,3 groups. Contract each group in the remaining matching to form a multigraph L, of degree two on the s square groups and degree three on the t+b other groups. There are no loops since any same-group port pair shares a block neighbor and G is triangle-free. The order of G is n=2s+3t+5b.

For any matching of L, put its exterior edge endpoints in T and add one core of every K2,3. At each cycle vertex the two cycle neighbors are in the same opposite group, with at most one selected; the exterior bit equals its own. At a K2,3 this is precisely a feasible full or singleton-core pattern. Hence

    d(G) <= n-b-2nu(L).
    In particular d(G)<=2n/3 if delta(L)<= (s+b)/3.

The sufficient condition extends the earlier 3-edge-colorable split-graph criterion in two ways. It holds whenever each odd connected component R of L-X, for every X, satisfies

    |boundary_L(R)| + (# square groups in R) + (# K2,3 groups in R) >=3.

Indeed summing over odd components and using cubic maximum degree on X gives 3 o(L-X)<=3|X|+s+b; Tutte-Berge proves the claim. The first two terms of the left side are odd by degree parity. They are at least one, since a whole odd cubic component is impossible. Failure can occur only when their sum is one and fewer than two K2,3 groups occur. Thus it suffices to exclude (i) bridge shores containing no square group and fewer than two K2,3 groups, and (ii) whole connected components with exactly one square group and fewer than two K2,3 groups. In particular:

* Every triangle-free cubic graph with a spanning mixture of squares and K2,3 blocks satisfies the original two-thirds bound, without any bridgelessness, bipartiteness or perfect-matching assumption. For an odd R with >=3 vertices the number of square plus K2,3 groups equals |R|>=3; a singleton has degree at least two, so also satisfies the inequality.
* For pure 4/6 factors, the bound holds when the split group graph has no bridges and no component containing exactly one square group. More generally it holds if neither type of bad shore above occurs. This includes arbitrary bridgeless cubic split graphs for pure hexagon factors, with no 3-edge-colorability assumption.

Given the supplied partition the matching construction is polynomial. The all-hexagon case with deficient split graph is still unresolved, as is the unrestricted original question.

## Evidence and scope

The local K2,3 table and exact star-partition recurrence are in [the replay](../sims/k23-star-agent25.py). Local execution checked all 64 boundary states, 300 seeded loopless cubic hosts of orders 2 through 20, and independent binary MILP optimization of the expansions for 20 small random hosts and the two sharpness examples. It also checked the Gallai-Edmonds load inequality on those hosts. The proofs above are analytic and do not depend on these diagnostics. In the earlier cyclic-4 comparison search all 63 connected two-sheeted lifts of the three-port trilobite failed the sufficient adjusted local gap condition; this does not exclude global counterexamples. The present theorem is an independent constructive direction. Source: Fakharan et al., Discrete Mathematics 344 (2021), 112546, DOI 10.1016/j.disc.2021.112546; October 2026 arXiv:2610.01796 restates the open question. The star-partition reduction and load charging are proposed new contributions; scoped searches did not locate the same formulas, but comprehensive external priority and independent review remain open.
