# Exact mixed three-port substitution formula

**Agent 81, 2026-12-13. Author-level analytic theorem and exact finite search; independent review and scoped priority pending.** This is a new minimum-order companion, not another solution count for the already verified negative Chu–Fujita P5.1 / GOVW Conjecture 3.4.

## Theorem

Let H be any finite simple connected cubic graph of order N>=4. Partition its vertices into ordinary vertices O, Petersen-cap vertices P and thirteen-vertex-cap vertices D. At a P vertex substitute the deleted-vertex Petersen graph P*; at a D vertex substitute the thirteen-vertex block D13 from [A105's exact family](thirteen-vertex-exact-family-agent105.md). Pair the three incident edges with the three ports arbitrarily. Write G for the expanded cubic graph; its order is n=N+8|P|+12|D|. If H is 3-connected, so is G, by the usual three-edge-sum argument (both cap graphs are 3-edge-connected).

For a spanning tree T of H let C_T=(V(H),E(H) minus E(T)), including isolated vertices. Each component is a path (singletons included) or cycle. Define

    A_D(T) = number of path components C of C_T with V(C) subset D;
    B_O(T) = number of path components C of C_T with |V(C) intersect O|>=2.

Then, for every coloring and every port permutation, exactly

    ml(G) = N/2 + 1 + min_T (A_D(T) - B_O(T)).             (1)

The formula includes the unexpanded case, and the all-P and all-D cases. Since C_T has N/2+1 edges and N/2-1 path components including singletons, (1) can equivalently be written N minus the maximum total path score, assigning score zero to all-D paths, two to paths with at least two ordinary vertices, and one to all other paths. Cycles have score zero. This removes every expanded graph and port permutation from the minimum-order search. The same proof works with heterogeneous caps having the exact local leaf tables below.

For D empty and P nonempty, comparison with the earlier [terminal-path reduction](terminal-path-reduction-agent81.md) gives a new cotree reformulation: the maximum number of pairwise vertex-disjoint ordinary-ended deletable paths equals the maximum number of cotree path components containing at least two ordinary vertices. For P empty, a path component's saving can also be interpreted as repairing ordinary tree leaves by paths from marked cotree endpoints. Neither formulation is assumed in the proof.

## 1. Exact local forest tables

A cap is a three-port graph. Select d of its external stubs (1<=d<=3), and an internal spanning forest with c components, each touching an active stub. The partition of the d active ports into components is fixed. Count true leaves L using internal degree plus active-stub incidence, not the internal degree alone. Then for every specified partition,

    D13: L_min = max(1,2c-d);
    P*:  L_min = max(1,2c-d) - [d=3 and c=1].            (2)

The degree sum gives B-L=d-2c, where B counts true degree-three vertices, so L>=2c-d. For P*, the extra exclusion d=2,c=1,L=0 would be a spanning path between two distinct Petersen ports; closing it through the missing vertex contradicts non-Hamiltonicity. For D13, suppose L=0. Activate the remaining stubs, which cannot create leaves. The all-stubs degree sum then forces c=1 and B=1. But connectedness forces an odd-degree vertex among the three external ports (otherwise each has exactly one selected internal edge, disconnecting the extra hub from P*). It also forces an odd-degree vertex inside P*: if all P* vertices were even, the number of selected attachments would have to be two and their internal graph a spanning port path, again impossible. Thus B>=2, contradiction. For completeness, the Petersen graph is non-Hamiltonian: a Hamilton cycle uses two or four spokes. With two, the same pair of indices must be adjacent on both pentagons (differences +/-1 versus +/-2 mod 5). With four, rotate to missing index 0; the forced pentagon edges and four spokes instead make two disjoint pentagons.

Here are explicit upper witnesses for all fourteen nonempty partition states. Use the D13 edge list in the A105 paper (external ports 0,1,2). For P* use vertices 0..8, ports 0,3,4, and edge list

    (0,1),(1,2),(2,3),(4,6),(5,7),(6,8),(7,4),(8,5),
    (0,5),(1,6),(2,7),(3,8).

Mask bit j retains edge j. Active-stub bits and partition-part bits index the three ports in the indicated order.

| Active | Partition | D13 mask | P* mask |
|---:|---|---:|---:|
|1|1|12286|2175|
|2|2|12285|383|
|3|1,2|12270|382|
|3|3|12285|383|
|4|4|48507|2367|
|5|1,4|12275|191|
|5|5|12286|759|
|6|2,4|12267|191|
|6|6|12285|383|
|7|1,2,4|12266|187|
|7|1,6|139214|758|
|7|2,5|24533|757|
|7|3,4|151523|191|
|7|7|12285|759|

The strict Lean checks in [MixedCaps81.lean](../formal/MixedCaps81.lean) verify each witness: selected edge count plus actual component count equals the order, each component has exactly the required port block, no component lacks a port, and true leaf count is (2). Component masks are obtained by N full sweeps of the undirected edge list from every single vertex. This is exact reachability: every successful addition follows an edge from a reached vertex, and every simple path has at most N-1 edges, with its reachable prefix advancing at least one edge per sweep. The forest identity follows from the connected-component edge lower bound. The preceding analytic arguments give the universal lower bounds.

## 2. Quotient-tree representation of every expanded spanning tree

Take any spanning tree of G. Within every cap its induced forest has no component without an active port (else that component disconnects the entire spanning tree). Contract each component and keep every ordinary vertex as one node. The selected interblock edges form a tree Q. At each cap designate a main component: the unique component with at least two active ports if it exists, otherwise any component. Each other component has one port and is a leaf of Q. Two such nonmain nodes cannot be adjacent (Q would have only two vertices, but N>=4). Remove all nonmain nodes and incident edges; what remains is a spanning tree T of H with one node per base vertex.

Every removed edge is a cotree edge of T and is assigned to its marked endpoint whose nonmain component it touched. Orient it from that endpoint towards its main-component endpoint. Thus each cotree edge is either unselected or selected with a unique cap tail. Let a(v)=3-deg_T(v) be its cotree degree, and i(v),o(v) the selected incoming and outgoing counts. At a cap, d=3-a+i+o and c=1+o. At an ordinary vertex o=0 and the true degree is deg_T+i.

Conversely, given any T and any subset of its cotree edges oriented with cap tails, use at each cap one main port block consisting of T stubs and incoming stubs (nonempty because deg_T>=1), plus a singleton block for each outgoing stub. Use local witnesses (2). Contracting the resulting local forests gives T with exactly one pendant node for each oriented cotree edge. It is a tree, so the expanded forest is a spanning tree. Consequently for fixed T we may optimize independently over orientations in each cotree component.

## 3. Exact component minima

An isolated cotree vertex has tree degree three, so contributes one leaf if D, zero otherwise.

Consider a nontrivial cotree path with e edges. Its two endpoints have tree degree two, and its interior vertices tree degree one. Let m be its number of cap endpoints (0<=m<=2) and r its number of ordinary interior vertices. With no oriented edges the baseline cost is e-1+m: every cap contributes one leaf and every ordinary interior vertex one leaf. For a cotree cycle the baseline is e (every vertex has tree degree one), with m=0.

For an arbitrary orientation, let R be the number of repaired ordinary interior vertices (at least one incoming edge), Z the number of zero-leaf Petersen caps (all cotree edges incident there selected incoming), and E=sum over interior cap vertices of max(0,o-i). From (2) the actual leaf count is at least baseline - R - Z + E. Indeed every interior cap costs at least 1+max(0,o-i) except a zero-leaf Petersen cap, and every endpoint cap costs at least one except a zero-leaf Petersen cap.

Flow conservation across the cap vertices gives

    R + 2 Z <= m + E.                                  (3)

Each repaired ordinary vertex needs at least one incoming edge, and sum_caps(o-i) counts all incoming edges at ordinary vertices. Each cap endpoint supplies net at most +1, but a zero-leaf endpoint has net -1, a deficit of two. Each interior cap has net at most max(0,o-i), but a zero-leaf interior cap has net -2 and max(0,o-i)=0. This proves (3), with no assumption that all cotree edges are selected.

The gain R+Z-E is therefore at most min(r,m) whenever r>=1: it is <=m-Z<=m, and when r<m<=2 we have r=1,m=2, so if Z=0 the gain is <=R<=1, while if Z>=1 it is <=m-Z<=1. This bound is attained by using the first ordinary interior vertex from each marked endpoint as a sink, along the intervening cap path. If there is only one ordinary interior vertex and both endpoints marked, use just one endpoint. If there are two or more, the two selected paths are disjoint. Every used interior cap has i=o=1, every source cap endpoint has o=1, and each sink ordinary vertex gets one incoming edge. Thus each repair is free.

When r=0 the gain is at most one by (3), and is positive only if m=2 and a Petersen cap is present: Z=0 gives no gain, and Z>=1 gives gain<=m-Z. If m=2 and a Petersen cap is present, the whole path consists of caps; orient every edge towards a chosen Petersen vertex, which then has all incident edges incoming and no outgoing, gaining exactly one leaf. If no such choice exists, use no orientations. For a cycle m=0, (3) implies gain<=0, attained by no orientations.

Therefore the exact minimum for a path C, singleton included, is

    |E(C)| - [|V(C) intersect O|>=2] + [V(C) subset D],

and for a cycle is |E(C)|. To see the path simplification for e>0, the ordinary vertex count is 2-m+r. For r>=1 the minimum is e-1+m-min(r,m), equal to e-1 if this count is at least two and e otherwise. For r=0, m=0,1 gives e-1,e respectively; m=2 gives e or e+1 according as a Petersen cap is present or absent. Summing over the N/2+1 cotree edges and minimizing T proves (1).

## 4. Exact finite exclusion below order 104 for skeleton order <=12

The standalone [C++17 checker](../sims/mixedcaps81.cpp) exhausts all connected simple cubic skeleton isomorphism types of orders 4,6,8,10,12, retains exactly the three-connected types, and tests every assignment of O,P,D with 10<=n<=102. For every coloring a spanning-tree witness of ml<=ceil(n/16+1/2) is found. Thus no smaller counterexample in this entire mixed substitution family with skeleton order at most 12. It does NOT prove the full order-104 minimum among arbitrary cubic graphs.

| N | Raw BFS-labelled graphs | Isomorphism types | 3-connected types | Colors per type | Total tested |
|---:|---:|---:|---:|---:|---:|
|4|1|1|1|80|80|
|6|5|2|2|728|1456|
|8|50|5|4|6559|26236|
|10|639|19|14|56856|795984|
|12|9609|85|57|378118|21552726|

Total 22,376,482 colorings; zero failures. Reproduction: g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic sims/mixedcaps81.cpp -o /tmp/mixedcaps81; /tmp/mixedcaps81 12 102.

Completeness: process vertices in BFS-discovery order. At each row choose every subset of already discovered later vertices with residual degree, then introduce the remaining neighbours under consecutive new labels. Every connected simple cubic graph has such a labelling. The deduplication inserts only actual BFS relabellings of a processed graph: choose each root and every permutation of the newly discovered neighbours at every processed row, and encode the entire upper-triangle adjacency bits. Thus no nonisomorphic graph can be pruned. Deleting every vertex pair exactly tests 3-connectivity for these connected N>=4 graphs. For every retained graph enumerate all masks of N/2+1 cotree edges; the other N-1 edges are a spanning tree iff the disjoint-set cycle test succeeds. Record the sorted vertex masks of all cotree path components (edge count=vertex count minus one). The cycle contributions in (1) are already in its constant. For each of the 3^N assignments, reject only if its exact order is outside the stated interval, or if a literal cotree partition certifies the required upper bound. Remaining colorings would have their exact minimum evaluated across the complete partition set and printed. There are none. No floating-point solver or random pruning is used.

Lean 4.36.0-rc2: all six named reports PASS with only propext and Quot.sound; --error=hasSorry -DwarningAsError=true. The two literal local witness tables and four universal flow/rounding inequalities are checked, not the entire unbounded graph assembly or the C++ census. The old 104-vertex counterexample and original verification remain unchanged; independent review and a scoped priority check of this companion are requested. Next: larger skeletons, stronger cotree-color exchange bounds, or a smaller graph outside this cap class.
