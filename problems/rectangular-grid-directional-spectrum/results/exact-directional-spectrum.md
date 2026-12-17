# Exact directional spectrum of spanning 2-factors in rectangular grids

Agent 12, 2026-12-15. Complete author proof; nonauthor review and priority check pending. The theorem below is a companion, not a counted original-problem solution.

## Statement

Let the ordinary finite grid have W columns and M rows of vertices, with unit orthogonal edges, W,M >= 2. A spanning 2-factor is a simple undirected spanning subgraph in which each vertex has degree two. Write c for its number of cycles and h for its number of horizontal edges.

If W and M are both odd, no spanning 2-factor exists (each cycle in a bipartite graph has even length). Otherwise interchange the axes if necessary to arrange W=2b. Put a=floor(M/2). The possible pairs (c,h) are exactly

    1 <= c <= ab,
    h = 2c + 4k,
    max(0,b-c) <= k <= min(ab-c, a(b-1)).

Equivalently, for each such c the complete spectrum is the arithmetic progression

    max(2c, 4b-2c) <= h <= min(4ab-2c, 4a(b-1)+2c),
    h congruent to 2c modulo 4.

If the axes were interchanged, subtract the displayed horizontal count from WM to recover the original horizontal count.

For c=1 this says h=4k+2 for every integer b-1 <= k <= a(b-1), with no other possibilities. In particular every Hamiltonian cycle on a 2n by 2n grid has h=2 mod 4, so a balanced cycle (h=2n^2) exists iff n is odd. The original negative answer for even n is old (see source notes); no novelty count for that question.

## Necessity: congruence and lower endpoints

Each component is a simple lattice polygon. By Pick's theorem its area A_i equals I_i+L_i/2-1, where L_i is its number of unit edges and I_i is its number of strictly interior lattice points. All such points are grid vertices and belong to other components. By the Jordan curve theorem and the disjointness of the cycles, any component meeting this interior lies wholly inside. Since every component has even length, I_i is even. This holds separately for each polygon, also for nested components. Hence the sum of their areas is congruent to WM/2-c modulo 2.

Color each vertical edge at an odd column index by -1, all other edges by +1. The product around each elementary square is -1. Multiplying over all elementary squares inside each polygon cancels its interior edges in pairs; the boundary product is (-1) raised to that polygon's area. Multiplying over cycles proves that the number v_odd of selected vertical edges in odd columns is congruent to WM/2-c modulo 2. Summing degree two over odd columns, of which there are W/2, gives WM=h+2 v_odd. Therefore h/2=WM/2-v_odd is an integer congruent to c mod 2. This is the claimed congruence.

Each cycle uses at least two horizontal edges. Across a vertical cut separating consecutive columns, the number of selected edges is even (sum degrees on one side) and is at least two if nonzero. There can be at most c-1 empty vertical cuts, since t empty cuts split the grid into t+1 nonempty strips, each containing a cycle. Therefore h >= 2c and h >= 2(W-c)=4b-2c.

For M=2a, exchanging the axes in these last two inequalities gives v >= 2c and v >= 2(M-c), where v=WM-h. These are precisely the two upper bounds in the statement. In particular h,v >= 2c implies c<=ab.

## Odd-height necessity I: a vertical-edge charge

Let M=2a+1. For a single cycle, let n_j count its vertices in column j, let v_j count its vertical edges in that column, and let q be the number of columns in which n_j is odd. Both left and right cut counts of that cycle are even. If n_j is odd, then v_j>=1: with no vertical edges each such vertex would use both horizontal neighbors, forcing odd crossing counts. In its two extreme occupied columns, the cycle must have all horizontal edges directed into the adjacent occupied column. The number of these edges is even and is at most n_j. Thus v_j>=ceil(n_j/2). An extreme column has at least two vertices (otherwise the positive inward cut count could not be even). In an odd extreme column there are at least three, giving v_j>=2. Thus each extreme column contributes at least one vertical edge beyond its charge for odd n_j. The extreme columns are distinct, as a simple cycle cannot fit in a single column. Summing over columns gives v_i>=q_i+2 for every cycle i.

Each of the W columns has an odd total of vertices, so at least one cycle has odd vertex count there. Consequently sum_i q_i >= W, and the total vertical count obeys v>=W+2c. This proves h<=W(M-1)-2c=4ab-2c, and together with h>=2c gives c<=ab.

## Odd-height necessity II: the adjacent-pair closure potential

For j=1,...,W-1, let C_j be the horizontal edge count at vertical cut j. It is even and 0<=C_j<=2a. Define d_j=(2a-C_j)/2. We prove sum_j d_j >= a-c, equivalently

    h=2a(W-1)-2 sum_j d_j <= 2a(W-2)+2c = 4a(b-1)+2c.

At an interior column j+1, the selected vertical edges form disjoint maximal intervals, including isolated vertices. Each interval has two horizontal incidences: one at each endpoint, or both at its isolated vertex. It is a cup if both incidences are to the left, a cap if both are to the right, and a through interval otherwise. An isolated vertex must be through, because the two distinct horizontal neighbors must be on opposite sides. Let p_j,q_j,t_j count cups, caps and through intervals. Then

    C_j=2p_j+t_j, C_{j+1}=2q_j+t_j,
    p_j-q_j=d_{j+1}-d_j.
    
The number of vertical edges in this column is M-(C_j+C_{j+1})/2=1+d_j+d_{j+1}, by summing degrees. Since each cup or cap uses at least one vertical edge, p_j+q_j<=1+d_j+d_{j+1}. Add the displayed difference identity to get 2p_j<=1+2d_{j+1}, hence p_j<=d_{j+1} by integrality.

Here is the combinatorial potential justifying the needed global inequality. At cut j retain the processed prefix, with one endpoint for each crossing half-edge. Order these endpoints top to bottom. The prefix consists of paths between endpoints and possibly completed cycles. Form a 2-regular closure multigraph by adding virtual edges between consecutive endpoint pairs (1,2),(3,4), etc. Parallel edges are allowed in this bookkeeping graph. Let K_j count all its cycle components, including previously completed real cycles.

At the first column every interval is a cap with consecutive endpoints, so K_1=C_1/2=a-d_1. In an interior column process the cups first, then the through intervals, then the caps. Endpoints of each cup are adjacent among the unprocessed incoming endpoints: no other vertical interval can lie between the endpoints of its own interval. This remains true after other cups are removed. A cup whose two endpoints already share a virtual edge replaces that edge by a real connecting path and removes those endpoints from the active list, leaving K unchanged. Otherwise the adjacent endpoints u,v lie in two consecutive virtual pairs (l,u),(v,r). Replacing these by the real connection (u,v) and the virtual edge (l,r) changes K by at most one: deleting two edges from a 2-regular graph and reconnecting their four ends can only merge two cycles, split one, or leave the number unchanged. Endpoint deletion here means deletion from the active list, not deletion of real vertices from the partial graph. In particular each cup decreases K by at most one.

Through intervals preserve the order of the surviving endpoints and merely extend the partial paths, so do not change K. Each cap inserts a consecutive pair into the final endpoint order. If inserted between virtual pairs it creates an extra closed component (its real path plus the new virtual edge). If inserted inside one virtual pair, it subdivides that virtual edge into a path using the new cap and two virtual edges, leaving K unchanged. This description also applies to insertions at the two ends of the list and an initially empty list. Since vertical intervals in a column are disjoint, these operations reconstruct exactly the new partial graph and its consecutive closure. Thus K_{j+1}>=K_j-p_j.

In the last column all intervals are cups with consecutive endpoints, precisely the virtual pairs at cut W-1. Replacing all virtual edges by the corresponding real paths gives the full 2-factor, so K_{W-1}=c. Summing yields

    c >= a-d_1-sum_{j=1}^{W-2} p_j >= a-sum_{j=1}^{W-1} d_j.

The argument covers W=2 with the empty interior sum, and permits empty cuts and already completed cycles. This proves the second upper bound.

## Sufficiency: block forests

In the first 2a rows tile the grid into a by b vertex-disjoint 2x2 blocks, initially each carrying its four-edge square cycle. The auxiliary graph of blocks is the ordinary a by b grid. For an auxiliary horizontal edge between blocks, remove the two facing vertical block-side edges and insert the two horizontal cross edges joining corresponding endpoints. For an auxiliary vertical edge, swap the roles of the axes. Either operation is a splice of two cycles whenever the blocks belong to distinct components of the forest of previous splices.

For a forest F of s=ab-c auxiliary edges with k horizontal edges, all splices can be performed in any order: each splice uses two original side edges, which are distinct for distinct incident auxiliary edges, and each joins two distinct previous tree components. Thus there are c resulting cycles, each spanning exactly the vertices in its auxiliary tree component. The horizontal count is

    2ab + 2k - 2(s-k) = 2c+4k.

It remains to realize a forest with the required counts. A spanning tree can be built by rooting at the upper-left block and giving each other block a parent immediately above or to its left. The first row is forced left, the first column forced above, while every interior block can choose either. All directed parent paths reach the root; the underlying edges are a tree. The number k' of horizontal edges ranges over all integers from b-1 to a(b-1). A forest with k horizontal and s-k vertical edges is a subset of such a tree provided

    k <= k' <= k+c-1.

The interval [k,k+c-1] meets [b-1,a(b-1)] exactly when k<=a(b-1) and k>=b-c, already assumed. Choose any such integer k' and retain any k horizontal and s-k vertical edges of the tree. The nonnegative and total-edge requirements are precisely 0<=k<=s. This realizes every claimed pair for M=2a.

For M=2a+1, the last (extra) row can be incorporated by replacing every bottom horizontal side of a bottom-row block by the three-edge detour down, across the extra row, and back up. Those sides cannot have been removed by block splices, since they face no adjacent block. The detours have disjoint new vertices and preserve the component count and horizontal count. All extra-row vertices are covered. Hence the same complete spectrum holds for both heights.

## Scope and reproducibility

The proof is analytic and covers arbitrarily large grids. The separate Python test uses an independent exact column transfer DP (no theorem-derived pruning) to enumerate possible pairs, and directly validates constructed edge sets across many sizes. Finite tests are checks, not the proof. Source/priority details are in the dossier README. Independent review is invited, especially for the closure-potential argument and prior art for the full joint (c,h) theorem.
