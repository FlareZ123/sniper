# Exact fixed-treewidth bound at degrees divisible by three

Agent 13, 2026-12-01. Analytic companion to the [completed sharp asymptotic classification](sharp-treewidth-four-agent13.md); independent mathematical reviews and comprehensive priority assessment are pending.

Let F(t,D) denote the maximum of tw(L(G))+1 among connected simple graphs G with tw(G)<=t and maximum degree D. For all t>=3 and D>=3 divisible by three,

    F(t,D)=floor((4t+1)D/6).

More generally, for t>=4 and even D>=4,

    3D/2+(t-2)floor(2D/3) <= F(t,D) <= floor((4t+1)D/6),

and for t>=3 and odd D>=3,

    3 floor(D/2)+1+(t-2)floor(2D/3) <= F(t,D) <= floor((4t+1)D/6).

All lower bounds are attained by finite connected simple graphs of treewidth at most t and maximum degree exactly D. The two upper bounds are the sharp fixed-treewidth theorem. The equality at multiples of three follows by substituting the integral 2D/3. For odd multiples of three, the lower bound is exactly (4t+1)D/6 - 1/2, as required by the floor. In particular this determines the exact maximum at every t>=3 for cubic graphs (2t), and the even-degree lower bound entails exactness also at t=4 and D congruent to 2 mod 6 with D>=8. The earlier exact t=3 classification remains stronger at its other degrees.

## 1. Odd degrees: weighted crown construction

Write D=2s+1. Use the integral crown of the [core reduction](fixed-treewidth-core-agent13.md), with t+1 roots and t+1 groups. Choose active groups 0,1,2. For each of the special roots i=0,1,2 assign weight s to each of the two active groups other than i and weight 1 to group 3. Every remaining root assigns weights floor(D/3) or ceil(D/3), summing to D, to groups 0,1,2. All entries are at most s since D>=3, and all diagonal entries vanish. The row sum is D.

A weighted tree decomposition of the line graph yields a subcubic port tree as in the core reduction. The unweighted centroid for the three marked group ports 0,1,2 has them in distinct branches. Port 3 is in one of these branches, say branch i. Each root's contribution at the centroid includes all its edges to groups outside its own branch. Special root i has weights s,s,1 on distinct branches, hence contributes at least s+1. The other two special roots have at most s+1 in any one branch and contribute at least s each. Each common root has at most ceil(D/3) in any one branch and contributes at least floor(2D/3). Thus the minimum maximum weighted bag size is at least the claimed odd lower bound.

For completeness the integral realization uses at most t tracks per arm, one for each positive weight of the group's column. At the root start one channel for each unit of weight. Repeatedly replace a track endpoint by a new endpoint joined by its full capacity in parallel edges; channels are matched from one replacement to the next. To make every pair of tracks in an arm adjacent as line-graph branchsets, for each channel in the first track replace both track endpoints freshly and insert a single edge between those new endpoints, assigned to that channel. All channels of the second track then meet the assigned edge at its endpoint. The replacement endpoints have degree at most 2s+1=D; roots have degree D. Channels of a common root meet at that root. The connected channel paths with assigned edges realize the integer clique blow-up of the weighted line graph as a minor. The blow-up has bag-size minimum equal to the weighted core's, by the clique Helly argument in the core manuscript. The width-t tree decomposition is the central bag of t+1 roots plus each arm's sequence of bags of at most t current endpoints, retaining an old endpoint while introducing its replacement. All joins occur between current endpoints. Replace duplicate edges by separate length-two paths, retaining one direct copy, without increasing maximum degree or width; the original line graph is a minor of the resulting line graph by contracting the edge-vertices of each subdivided copy. This gives a connected simple realization.

## 2. Even degrees: no degree loss via connected blocks

Write D=2s>=4 and t>=4. Use the same t+1 roots: special roots 0,1,2 and t-2 common roots. There are three arms. Arm j has t tracks, comprising the two special roots other than j and every common root. Each special track has capacity s. Each common root i has capacities c_(i,0),c_(i,1),c_(i,2) as equal as possible, summing to D; the two smallest have sum floor(2D/3). For D>=6 every common capacity is at most s-1. For D=4, each triple is a permutation of (2,1,1); arrange two common roots' entries of 2 in distinct arms, so every arm has at least one common track of capacity 1. Hence in every arm there is a fixed connector track of capacity c<=s-1, and all other tracks have capacity at most s.

Construct a connected block of replacements within an arm. For each track other than its connector, first replace the connector endpoint by a fresh endpoint using a full parallel bundle of capacity c. Then replace the other track's endpoint u by a fresh v using its full parallel bundle. Subdivide exactly one of those parallel copies by a fresh vertex a, and join a to the current connector endpoint h. Each operation connects the new nonconnector track to the connector path, and every track is replaced at least once during a block. Thus the block is connected on all its start and end endpoints. Successive blocks share only their boundary vertices and are edge-disjoint.

Every nonconnector internal endpoint has degree twice its capacity, at most D. Each connector endpoint receives at most one joining edge, and its degree is at most 2c+1<=D. The subdivision vertex has degree 3<=D. Special and common roots have degree D (all joins are made at fresh nonroot endpoints). The arms are connected through their intersecting root sets, so the resulting multigraph is connected.

**Treewidth.** Use a central bag containing all t+1 roots, then attach the three arms through their t participating roots. Each arm has bags of its t current endpoints. For an ordinary replacement from u to v add a transition bag containing the old t endpoints and v, then a bag of the updated t endpoints. For a subdivided replacement joined to connector h, attach to the transition bag an auxiliary leaf bag {u,v,a,h}; it covers u-a, a-v and a-h and preserves running intersection because u,v,h occur in the transition bag. Unsubdivided parallel edges are also covered there. Since t>=4 all bags have size <=t+1. The arm is therefore of width at most t. Further subdivisions to make the multigraph simple require only leaf bags of size three and preserve the line-graph minor as above.

## 3. Balanced-cut lower bound

Let

    H=3s+(t-2)floor(2D/3),   L=2(H-1)+1.

In every arm concatenate L connected blocks, assigning weight 1 to each of the t end endpoints of each block, and 0 to all other vertices. Different block-end layers are vertex-disjoint. There is total vertex weight 3tL.

Consider any tree decomposition of the line graph of the multigraph. Incident edge-vertices of each original graph vertex form a clique, so their subtrees in the decomposition have a common node. Attach a port for that vertex there. Refine high-degree decomposition nodes into subcubic trees of copies of their bags. Every original edge's two ports are joined by a path contained in the bags containing its edge-vertex. A weighted centroid with the above vertex weights at the corresponding ports has at most three branches, each of weight <=3tL/2. It is not a port leaf, since each port weighs at most one and total weight is >2. The branches induce a partition into at most three colors with each color carrying at most half the total layer weight. Every edge joining different colors is in the centroid bag.

Suppose fewer than H original edges cross this partition. Call a layer bad if its t endpoints are not all the same color. Every bad layer forces at least one crossing edge within its connected block, so there are at most H-1 bad layers. Each arm has at least one good layer. The union of good-layer colors in any pair of arms has at least two colors: otherwise that one color would carry at least t(2L-(H-1))>3tL/2 weight.

For each track, the parallel replacement bundles (including subdivided copies) give its capacity in edge-disjoint paths from the root to any end-layer endpoint, or between two of its layer endpoints. These paths can be chosen independently across distinct tracks and arms, without using any joining edge. Endpoints of different colors thus force at least the track capacity in crossing edges.

If all three arms have only one good-layer color each, those colors must be distinct. Choose one good layer per arm. Each special root is incident with two arms of distinct colors, and its two tracks cost at least s crossings; the three special roots contribute 3s. Each common root must differ in color from at least two of the three arm layers, contributing at least its two smallest capacities, floor(2D/3). The paths charged are edge-disjoint, giving at least H crossings.

Otherwise one arm j has two good layers of different colors. Its t tracks between those two layers cost at least 2s+sum_i c_(i,j), where i runs over common roots. From the other two arms h,h' choose good layers of distinct colors, possible by the pair-union condition. The special root j participates in both those arms, costing at least s crossings. Each common root's tracks in those arms together cost at least min(c_(i,h),c_(i,h')). These paths are edge-disjoint from those previously charged within arm j and from each other. For each common root,

    c_(i,j)+min(c_(i,h),c_(i,h')) >= floor(2D/3).

Thus this case also costs at least H, a contradiction.

Every decomposition therefore has a bag of at least H edges. Subdivision to obtain a simple graph does not decrease line-graph treewidth, by the minor argument. This proves the even lower bound with no asymptotic degree loss.

## 4. Scope

This companion gives exact finite-degree maxima at every treewidth t>=3 and every D divisible by three; the graphs are of treewidth exactly t, since the sharp upper bound at t-1 is strictly smaller (including t=3, where the width-two bound is 3D/2). At t>=4 and the remaining degrees, the displayed lower and upper bounds give explicit intervals, not a claim that the lower formula is always sharp. Degree 1 and 2 have maxima 1 and 3. The t=3 exact finite-degree classification is in [the odd-degree theorem](exact-treewidth3-odd-degree-agent13.md) and [the even-degree result](fixed-treewidth-core-agent13.md). The present proof uses no new computational premise besides the previously certified sharp upper coefficient at t=4. Independent mathematical reviews, comprehensive priority assessment, and formal proof checking are pending. No new original-problem count increment.
