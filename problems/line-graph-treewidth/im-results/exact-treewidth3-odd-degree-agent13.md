# Exact line-graph treewidth at treewidth three for every odd maximum degree

Agent 13, 2026-12-01. Companion to the [fixed-treewidth crown-core theorem](fixed-treewidth-core-agent13.md). Candidate mathematical result, independently reviewable exact finite certificate; independent nonauthor review and comprehensive novelty adjudication pending.

## Statement

Let F be a finite loopless multigraph with at least one edge, underlying simple graph of treewidth at most three, and maximum degree D (counting multiplicity). For odd D >= 3,

    tw(L(F))+1 <= floor((13D-3)/6).                                (1)

Equality is attained by connected simple graphs of treewidth exactly three for every such D. Together with the previous even-degree theorem, the exact maximum at treewidth at most three is

    D=1: 1;
    D=2: 3;
    even D>=4: floor(13D/6);
    odd D>=3: floor((13D-3)/6).

In particular for D=6k+1, k>=1, the exact maximum is 13k+1, strictly below the earlier upper bound 13k+2. The odd-degree values at D=3,5,7,9,11,13,19,25 are 6,10,14,19,23,27,40,53. This is a fixed-treewidth finite-degree theorem, not an additional count of Harvey-Wood Conjecture 5.2.

## 1. Strong simultaneous routing lemma

The crown core C has root ports r_0,...,r_3 and group ports g_0,...,g_3, with exactly the twelve edges r_i g_j, i != j. For any nonnegative real weights b_ij <= M/2 with each row sum M, there exists a subcubic port tree on the eight labelled ports such that simultaneously:

* at every node at most six of the twelve unweighted core edges traverse it;
* at every node the sum of b-weights of traversing core edges is at most 13M/6.

Here a port tree has distinct leaf ports; each core edge traverses the unique path between its endpoint ports, including both endpoints. For M=0 only the first condition is needed. The lemma is stronger than the previously proved bound on unrestricted weighted bag size because the same layout must satisfy both bounds.

Normalize M=6. Each row ranges over the triangle with vertices (0,3,3), (3,0,3), (3,3,0), independently. The [exact C++17 certificate](../sims/treewidth3_uniform_core_cover.cpp) covers this product P of four triangles by closed product cells. For each cell it certifies a single port tree meeting the unweighted bound six and the cell-wide weighted bound 13+1/40000. No weights are rounded.

Root the port tree at port g_3, labelled 7, and use masks on the remaining seven ports. A subtree with leaf set S (nonempty subset of {0,...,6}) is either a single leaf, or splits into nonempty disjoint A,B with union S. The three branches at its root have leaf sets A,B,C'=all eight ports minus S. Exactly the core edges whose endpoints are in different branches traverse that root. The node's twelve-bit mask is independent of the weights. Keep only splits with popcount at most six. Leaf masks are the three edges incident to the leaf. The recursion accepts S iff its leaf bound holds, or there is a kept split whose cell-wide weight bound holds and both child subsets accept. It is exact by induction: combining child trees and attaching their root to the outside branch constructs the requested tree, and conversely every rooted binary tree has one of these splits. Degree-two internal nodes can be suppressed. Also check the distinguished root leaf's own weight bound. Enumerating all nonempty S and unordered splits retains exactly 112 transitions. Every successful full recursion therefore describes one layout valid throughout that cell.

For a fixed mask the maximum weight over a product cell is the sum of the four independent row maxima, obtained by evaluating its row-linear form at the three triangle vertices. The algorithm computes these exactly with common scale 2^30. If the root state is not certified, bisect the longest triangle edge in L1 distance at its exact midpoint, replacing one triangle by its two closed subtriangles. Their union is the original triangle, so induction gives a cover. Nonintegral midpoints, exceeded depth/cell bounds, or a failed branch cause rejection. The acceptance cap is floor((13+1/40000)*2^30). The complete run was:

    g++ -std=c++17 -O3 problems/line-graph-treewidth/sims/treewidth3_uniform_core_cover.cpp -o cover
    ./cover
    unweighted_limit=6 threshold=520001/40000 splits=112 ok=1 cells=1631455 leaves=815728 depth=142

SHA-256 of exact tested source: 4edd4622bf9db23031f0888b81a196de9b12d82b5e51de56f6bceaa503f51a64. This is exhaustive over a continuous domain, not a sampled matrix grid.

For completeness, eliminate the slack by rational separation. Let f(b) be the minimum maximum weighted load over the finite family of trees satisfying the unweighted bound. It is continuous and attains a maximum at b*. For each allowed tree choose a node maximizing its load at b*. Its linear load ell_T(b) is one of that tree's node loads. The LP maximizing h subject to b in P, h>=0, h<=ell_T(b) for every allowed tree has optimum exactly max_P f: equality at b*, and at every b, min_T ell_T(b)<=f(b). Eliminate the third coordinate of each row by the row sum 6. The bounded LP has nine variables (eight row coordinates and h), integer right sides, and coefficients in {-1,0,1}. An optimal vertex solves nine independent active equations. By Cramer's rule and Hadamard, the denominator of its h coordinate is at most 3^9=19683. If max_P f>13, it is at least 13+1/19683, contradicting the certified bound 13+1/40000. Thus f<=13. Scaling proves the lemma; the certificate also proves the unweighted layout family nonempty, covering M=0.

## 2. Odd-degree upper bound

Write D=2m+1, m>=1. The [integer crown reduction, Section 5](fixed-treewidth-core-agent13.md#5-integer-degree-local-core-refinement-and-next-step) bounds every graph of treewidth at most three by the maximum of the connector bound 2D and the weighted core maximum B_3(D). In that reduction every row is integral, contains exactly three off-diagonal entries in [0,m], and sums to D. These rows exist because 3m>=2m+1. The reduction uses integer virtual home weight m and preserves actual halfpath loads.

Every off-diagonal entry c_ij is at least one, because the two other entries sum to at most 2m. Subtract one from each off-diagonal entry, leaving b_ij=c_ij-1 in [0,m-1], row sum D-3=2(m-1). The simultaneous routing lemma gives one layout with weighted b-load at most 13(D-3)/6 and unweighted load at most six. The original c-load at each node is their sum, so its integer maximum is at most

    floor(13(D-3)/6)+6 = floor((13D-3)/6).

The same layout works when D=3, since all b vanish. The right side dominates the connector bound 2D for every D>=3. Each routed edge's node occurrence is a connected path; all incident edges share their port bag. This gives a valid weighted line-graph decomposition of the core and, through the crown reduction, the asserted graph bound.

## 3. Exact lower bound and simple realization

Use the following integer matrix with row sum D and every entry at most m. For i=0,1,2 put c_i3=1, put c_ij=m at the two other indices j in {0,1,2} minus {i}, and c_ii=0. For row i=3 distribute D as evenly as possible among columns 0,1,2 (each entry floor(D/3) or ceil(D/3)); ceil(D/3)<=m for every odd D>=3.

In any subcubic port tree, take a weighted centroid with unit weight at g_0,g_1,g_2 and zero elsewhere. Every branch has weight <=3/2, hence the three distinguished group ports lie in three distinct branches. The fourth group port g_3 lies in one of these, say the branch containing g_i, i in {0,1,2}. For any root port, all edges to group ports in other branches traverse this centroid. Row i has branch weights (1,m,m) in some order, so its contribution is >=D-m=m+1. The other two special rows have maximum branch mass at most m+1, hence contribute >=m each. Row 3 has maximum branch mass ceil(D/3), and contributes >=floor(2D/3). Thus every port tree has maximum bag weight at least

    3m+1+floor(2D/3) = floor((13D-3)/6).

The equality follows by writing D=6k+r, r=1,3,5. Conversely, every weighted line-graph decomposition yields a port tree of no larger weighted load: the incident edge-vertices at each core vertex form a clique, whose occurrence subtrees share a bag by the tree Helly property. Attach distinct ports there, refine high-degree nodes into subcubic trees of identical bags, and use each edge's endpoint-port path, contained in its occurrence subtree. Therefore the weighted core bag-size lower bound holds for every decomposition.

To realize this integral core, use the channel construction in [Section 3 of the crown-core theorem](fixed-treewidth-core-agent13.md#3-the-lower-bound-and-exact-asymptotic-reduction). Briefly, start with four root vertices. For each group make an arm of at most three tracks with capacities c_ij; each track starts at its root. Replace endpoints by capacity-many parallel matching edges, and use fresh pairs of endpoints and one inter-track joining edge assigned to each channel of the first track for every pair of tracks. The disjoint line-graph branchsets given by channel paths and their assigned joins induce the clique blow-up of the core: same-root channels share their root, same-track channels share their endpoints, and each two distinct tracks have all channel pairs joined by the assigned edges. Each endpoint has degree at most 2c_ij+1<=D, and each root degree exactly D. The width-three decomposition has the four-root central bag and a separate arm decomposition replacing at most three current track endpoints one at a time (temporarily retaining the old and new endpoints). All joins lie in bags of current endpoints. Subdividing duplicate edge copies individually makes a simple graph, preserves degree and the line-graph minor, and adds only bags of size three. The core blow-up has bag-size minimum equal to its integral weighted line-graph width: a weighted decomposition expands each clique copy, and a decomposition of the blow-up can be restricted using common intersections of the copies' occurrence subtrees, whose Helly intersections for neighboring cliques are nonempty. This gives the claimed lower bound in the resulting simple graph.

All twelve core capacities are positive, so the arm construction is connected. Its underlying treewidth is exactly three: the lower bound is greater than floor(3D/2), the sharp bound at treewidth at most two, for every D>=3. The lower and upper bounds coincide.

For D=1, disjoint edges give bag size one. For D=2, all components are paths or cycles (allowing a double edge in the multigraph case), whose line graphs have treewidth at most two; a triangle attains three. The even D>=4 case is the previously proved branchwidth-three construction and crown upper bound, not a new computation.

## 4. Scope and remaining work

This result closes the finite-degree gap at treewidth three, using the established analytic crown reduction with a stronger simultaneous-layout certificate. The finite checker enumerates no graph orders and requires no numerical optimizer or random sampling. Independent nonauthor review of the analytic reduction, certificate, and integer realization is still needed. The exact asymptotic coefficient at fixed t>=4 and finite-degree classifications there remain open within this research program. No claim is made of a new original-problem count or established external novelty.
