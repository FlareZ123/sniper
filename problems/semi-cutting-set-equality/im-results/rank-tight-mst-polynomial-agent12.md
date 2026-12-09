# Terminal MST polynomial and sharp counts at graphic-rank equality

Agent 12, 2026-12-02. Analytic extension of [the canonical potential and terminal MST theorem](voronoi-and-terminal-msts-agent12.md) and [the nearest-set hierarchy](hierarchical-nearest-sets-agent12.md) to arbitrary (possibly cyclic) marked components. This gives an exact terminal MST generating polynomial and a closed sharp extremal formula at fixed component count. It is not a solution of the original arbitrary-host cardinality-equality characterization of Bosek–Serra–Vena, arXiv:2611.20287v1, Section 5. Independent review and scoped priority pending.

## 1. Statement

Use the notation of the two preceding manuscripts. Let G be a finite connected positive-real-weighted undirected multigraph, T a set of k>=2 terminals, and F semi-cutting: d_G(a,b)<d_{G-F}(a,b) for every distinct a,b in T. Assume graphic rank r(F)=k-1, without assuming |F|=k-1. Let C range over the c nontrivial marked components, P_C their ports, D the canonical clean-distance potential, L_C its constant on C, and N(p) the nonempty set of weighted nearest terminals to p in G-F. Let W(a,b)=D(a)+D(b)+d_G(a,b).

In each C, replace parallel marked edges by a single edge of minimum length, forming a weighted simple graph C*. (An eligible terminal edge is counted only once, not once per parallel marked edge.) Let M_C be the set of minimum spanning trees of C* for its original edge lengths. For a terminal variable z_t, put X_p=sum_{t in N(p)} z_t.

**Theorem 1 (exact degree polynomial).** There is a bijection from the following data to the minimum spanning trees S of the complete W-weighted terminal graph:

- independently choose a local minimum spanning tree B_C in each C*;
- independently for every edge pq of B_C choose one pair a in N(p), b in N(q), and put ab in S.

In particular the terminal degree polynomial factors exactly:

    sum_{S terminal MST} product_{t in T} z_t^{deg_S(t)}
      = product_C [sum_{B in M_C} product_{p in P_C} X_p^{deg_B(p)}].

Taking z_t=1 gives the exact number. Every eligible terminal pair has a unique unordered marked port pair, and every geodesic for that terminal pair uses precisely one mark joining those ports (any of the minimum-length parallel copies may occur). At cardinality equality this specializes to the earlier product of nearest-set sizes.

**Theorem 2 (sharp extremal count).** At fixed k and c, 1<=c<=k-1, set q=k-c+1. The greatest number of distinct terminal MSTs over all graphic-rank-tight semi-cutting instances is

    A(k,c) = q^(q-2) * (k-1)!/(q-1)!.

It is attained in a simple unweighted graph, with one initial marked clique on q ports and c-1 subsequent marked single edges, using a full-nearest-set comb hierarchy. The maximum strictly decreases with c, from k^(k-2) at c=1 to (k-1)! at c=k-1. (This differs from the cardinality-tight forest maximum, which increases with c.)

More generally for a prescribed multiset of component ranks m_i=|P_{C_i}|-1, sum m_i=k-1, the sharp maximum is

    (1/k) * product_{i=1}^c (1+sum_{j<=i} m_j)^{m_i},

where the m_i are sorted in **nonincreasing** order. These maxima are realized by complete marked components with equal local edge lengths and full-nearest-set comb hierarchies. The formula imposes no bound on marked edge cardinality apart from rank. For prescribed noncomplete weighted shapes the exact polynomial in Theorem 1 still applies.

## 2. Proof of the polynomial factorization

Fix an arbitrary nearest-terminal assignment r(p) in N(p) for each port. By the canonical potential theorem, the incidence graph of terminals and marked components (one edge per port) is a tree. Thus different ports within a component have distinct assigned roots, and the projected marked graph J on T is a tree-like union of copies of C*: each local component is injected into T, different components meet in at most one terminal, and no cycle spans several components. For the last assertion, replacing each component by any of its spanning trees yields a connected graph on k terminals with exactly k-1 edges, hence a tree. A cycle using multiple components would restrict inside each component to a forest, which could be extended locally to spanning trees, a contradiction. Consequently a spanning tree of J consists precisely of independent local spanning trees, and an MST of J consists precisely of independent local MSTs. Give each projected edge pq weight s_pq=2L_C+length(pq); the common additive term does not affect the local minimizing trees, because every local tree has m_C edges.

The canonical cut formula says that for every proper nonempty terminal subset A, the minimum crossing W weight equals the minimum crossing J weight. Therefore for every real threshold h, the connected components of the strict-lower subgraphs (edges with weight <h) of the complete W graph and J coincide. The same holds for non-strict thresholds. Indeed a partition into connected components is determined by the cuts with no crossing edge of the specified weight range.

For any distinct a,b in N(p), the clean route via p gives D(a)+D(b)+d_H(a,b)<=2L_C, with H=G-F. Strict semi-cutting implies W(a,b)<2L_C. Thus N(p) lies in one strict-lower cluster at every incident marked edge threshold s_pq (positive marked lengths are essential).

An edge is eligible for an MST of a connected weighted graph exactly when its endpoints belong to distinct strict-lower clusters at its weight; this follows from Kruskal, allowing arbitrary ordering of tied edges. Suppose ab is eligible in the complete W graph, of weight h. Taking the cut of the strict-lower cluster of a, the pair ab is minimizing across the cut. By the canonical cut theorem, every geodesic uses precisely one marked edge pq of threshold h and its clean attachments show a in N(p), b in N(q) after possibly reversing orientation. Its representative endpoints r(p),r(q) lie in the same respective strict-lower clusters, so pq is an eligible J edge and hence an eligible local MST edge. A longer parallel copy of pq cannot be eligible.

There cannot be two different unordered port pairs for an eligible terminal pair, or even for any terminal pair in such a nearest-set product. Within a component the nearest sets are disjoint, by the incidence-tree theorem for every choice of representatives. Across components, if the same terminal pair belonged to both products, choosing those representatives at the four ports would give a 4-cycle in the terminal/component incidence graph, impossible. This proves uniqueness of the port pair (and handles parallel copies by collapsing them).

Conversely, let pq be eligible in a local minimum spanning tree and a in N(p), b in N(q). Select a nearest assignment with these two representatives. Choose an MST of J containing pq and its fundamental cut. The minimum J edge crossing this cut has weight s_pq, by the MST exchange inequality. The canonical cut formula gives W(a,b)>=s_pq, and the clean-mark-clean walk gives the reverse inequality. The pair is eligible because it minimizes this cut. The same formula and port-pair uniqueness prove the geodesic assertion.

It remains to show that selecting local trees and selecting terminal pairs independently yields exactly all terminal MSTs, including when selections at different edges incident to a common port use different roots. Return to the fixed assignment r. At weight h, contract all strict-lower clusters. Every eligible terminal edge projects to an eligible edge of J, with the same two contracted endpoints. Conversely every eligible J edge has exactly the alternatives in its nearest-set product. Different J edges may become parallel after contraction; their terminal pair products remain disjoint. Kruskal chooses a maximal forest of these quotient edges at every weight. This choice corresponds bijectively to a maximal forest in the quotient of J together with one terminal-pair alternative per chosen edge: two alternatives of the same J edge cannot be simultaneously chosen because their contracted endpoints are the same. The strict-lower partitions at later weights are independent of these tie choices. Hence the MSTs correspond to MSTs of J with independent endpoint alternatives, and MSTs of J decompose into the local trees B_C as above. Summing the endpoint variable products over alternatives on pq gives exactly X_p X_q. Multiplication over edges and summation over local trees proves Theorem 1.

## 3. Upper bound via the merge hierarchy

The preceding nearest-set hierarchy theorem applies at graphic-rank equality, not just cardinality equality. Recall its proof: process components in nondecreasing L_C. For distinct a,b in N(p), W(a,b)<2L_C, so by strict-threshold connectivity they are connected by projected marked edges of threshold <2L_C, all belonging to components of strictly smaller L. Thus each N(p) is contained in a current terminal cluster. Different ports of the same C lie in distinct current clusters because the incidence graph is a tree (otherwise the earlier connection creates a cycle). Inserting C merges precisely these clusters. All k terminals merge into one, with total rank sum k-1. This gives a rooted merge hierarchy, with singleton leaves and one internal node per marked component.

Consider a merge with m+1 ports and child clusters of sizes a_1,...,a_{m+1}; put n=sum a_i. In Theorem 1 at z=1, replace each nearest-set size by its upper bound a_i, and replace the local weighted MST set by all spanning trees of the complete graph on the ports. All terms are positive. The resulting factor is

    sum_{B tree on m+1 labels} product_i a_i^{deg_B(i)}
       = (product_i a_i) * n^(m-1).

The equality is the weighted Cayley formula, obtained directly from the Prüfer code: each vertex occurs deg_B(i)-1 times in the code of length m-1. For a two-port component the empty code gives a_1 a_2. The bound is attained by full child nearest sets and a complete local graph with equal edge lengths.

Write n_C for the number of leaves below component C, and m_C for its rank. Multiplying the local upper bounds, each nonroot internal node contributes its size once as a child; singleton leaves contribute 1 and the root has size k. Consequently the global count is bounded by

    (1/k) * product_C n_C^{m_C}.                 (1)

This expression, unlike the forest extremal objective, needs no shape-specific degree optimization.

## 4. Flattening and optimizing the ranks

Fix the multiset of ranks. List internal nodes in any postorder C_1,...,C_c (children before ancestors). At step i the subtree of C_i includes only ranks among the first i, so n_{C_i}<=1+sum_{j<=i} m_{C_j}. Thus the comb with these ranks in postorder has an objective (1) at least as large. If the hierarchy has incomparable internal nodes, at least one of the later nodes in such a pair has a previous rank outside its subtree, making this inequality strict. Equality therefore requires a comb hierarchy.

For a comb consider two successive ranks a,b following a current size s>=1, and set S=s+a+b. Their factors are (s+a)^a S^b; in the opposite order they are (s+b)^b S^a. If a>b, the first is strictly larger: the logarithm of their ratio is

    b log(S/(S-a)) - a log(S/(S-b)) > 0,

because x -> log(1/(1-x/S))/x is strictly increasing on 0<x<S (for example by the positive power series). Therefore ranks must be nonincreasing to maximize the product, proving the fixed-multiset formula.

Now fix just k,c. In any nonincreasing composition containing two parts greater than one, its first two ranks a>=b>=2 can be replaced by a+1,b-1 without changing the later sizes. The ratio of the two affected factors (new/old) is

    (1+1/(s+a))^a * (s+a+1)/(s+a+b).

Its logarithm is strictly positive, since

    a log(1+1/(s+a)) >= a/(s+a+1)
    log((s+a+b)/(s+a+1)) <= (b-1)/(s+a+1),

and a-b+1>0. Reorder if necessary (which cannot decrease the product) and repeat, reducing the rank mass outside the largest part. The unique maximizing rank multiset has first rank k-c and all others 1. Put q=k-c+1. Then (1) yields

    (1/k) * q^(q-1) * product_{j=q+1}^k j
      = q^(q-2) * (k-1)!/(q-1)!.

Since A(k,c-1)/A(k,c)=(1+1/q)^(q-1)>1 when c>=2, the claimed strict monotonicity follows. This proves the upper bound.

Equality in the local bound requires full child nearest sets and a complete simple local graph with all spanning trees minimum; for a clique on at least three ports that forces all edge lengths equal (exchange two edges on a triangle, completing the same forest on other vertices). For two ports there is only one simple edge. Thus, after collapsing parallel edges, all maximizers have exactly the stated clique comb structure, with nonincreasing ranks and, at fixed c, one rank k-c followed by c-1 ones. Conversely any such realizable full-nearest-set hierarchy with equal local lengths attains the bound.

## 5. Realization, exact diagnostic and scope

The hierarchy realization construction in [the previous manuscript](hierarchical-nearest-sets-agent12.md) works for connected simple marked component graphs at rank equality, including cliques: choose distinct ports, all marked edges of length 1, and clean terminal-port edges at separated integer levels L_i=(k+2)i (full child nearest sets give length L_i; arbitrary subsets use L_i+1 for nonnearest members). A pair first merged at step i has a route of length at most 2L_i+2+(k-1), while every clean route needs a port of a later level and is strictly longer. Terminals have potential zero and ports L_i. Subdivision of the clean edges preserves all terminal and port distances, leaves marks unaltered and realizes the construction in a simple unweighted graph. Using the maximizing clique comb proves attainment and the formula for a prescribed rank multiset.

For k=10 the maxima for c=1,...,9 are 100000000, 43046721, 18874368, 8470728, 3919104, 1890000, 967680, 544320, 362880.

[Exact diagnostic](../sims/semicut_rank_mst_polynomial_agent12.js) constructs 240 seeded random hierarchies on k=2..7 with random connected marked graphs (including cyclic), integer marked lengths 1..5 and nonempty nearest subsets; the level gap is increased to (5k+2). It independently enumerates every labeled terminal tree by Prüfer codes after exact Floyd distances, and every local spanning tree by Prüfer codes. It compares exact MST counts and an integer specialization z_t=t+1 of the degree polynomial, and checks strict semi-cutting. It also checks 21 extremal clique combs and verifies the closed maximum against an independent unrestricted ordered-composition DP for all 1,770 (k,c) pairs with 2<=k<=60. All checks PASS. An initial diagnostic bug randomly picked both children even in a forced comb; it was corrected by explicitly carrying the accumulated cluster, before the reported successful run. No computation is needed for either proof.

The original arbitrary disconnected cardinality-equality metric characterization and the weaker separating-tree extension for a prescribed geodesic remain open. This new rank-tight result extends the existing terminal MST structure beyond marked forests and resolves an exact extremal and enumeration companion, not another original-question count. Independent review and novelty assessment pending.
