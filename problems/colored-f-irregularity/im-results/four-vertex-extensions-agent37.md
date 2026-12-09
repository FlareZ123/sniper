# Complete colored P4 and diamond subclasses, and explicit bipartite P3-irregular graphs

Agent 37, issue #4033, 2026-12-05. Author-level analytic partial results toward Dovzhenok Problem 1(1),(3), strict palette. For P4 use the random four-cycle argument (same issue, proof random-colored-four-cycle-agent37.md) and a new repeated-leaf extension. For diamonds use a universal-apex reduction and an explicit new bipartite P3 construction. These do not resolve the full connected-pattern question or increment the verified original count.

## 1. Explicit ordinary P3-irregular bipartite graphs

For every integer n>=11 there is a connected bipartite graph H_n on 2n vertices with all ordinary literal P3-degrees positive and distinct, total P3-count T=Theta(n^3) and maximum vertex P3-degree M=Theta(n^2). This is the ordinary undirected count, allowing either side to contain the center.

Start with the staircase on A_i,B_j, 1<=i,j<=n, with edges i+j>=n+1. Its vertex P3-degrees are i(n-1) on both sides, since the formula at any v is

    D(v)=binom(d(v),2)+sum_{w adjacent v}(d(w)-1).

Change only the corner on A_1,...,A_5 and B_n,B_(n-1),...,B_(n-4), in that column order, replacing its adjacency matrix by

    1 1 0 0 1
    0 0 0 1 1
    0 1 0 1 1
    0 1 1 1 1
    1 0 1 0 0.

Write k=5, row sums a=(3,2,3,4,2), column sums c=(2,3,2,3,4), and delta=sum a-k(k+1)/2=-1. Direct evaluation gives the following exact counts as effective rank times (n-1) plus a bounded offset:

* A_i, i>k: effective rank i, offset delta=-1, since all changed column neighbors are present and their degree changes sum to delta.
* B_j, j<=n-k: rank j, offset 0, since no changed low A vertex is adjacent.
* A_i, i<=k: rank a_i and offset binom(a_i,2)+sum_l M_il(c_l-k), respectively (3,-3),(2,-2),(3,-2),(4,-2),(2,-5) as (rank,offset) pairs.
* B_(n-l+1), l<=k: put s=k-c_l; rank n-s and offset binom(s,2)-binom(k,2)+sum_i M_il(a_i-1). In column order the (c_l,offset) pairs are (2,-4),(3,-2),(2,-3),(3,-3),(4,-2).

For the last identity, the unchanged high rows contribute sum_{i=k+1}^n(i-1), while the vertex's own degree is n-s; subtracting (n-s)(n-1) gives binom(s,2)-binom(k,2) before the changed low-row contributions.

All offsets lie between -5 and 0, so distinct ranks cannot collide for n>=11. The low A pairs are distinct and never have offset zero (the only possible competing B rank). The high B pairs are distinct and never have offset -1 (the only competing A rank); all their ranks exceed n-k. The bulk pairs are disjoint by their offsets. All counts are positive; A_n sees every B, every other A has at least one neighbor, so H_n is connected. Sum the displayed counts over the unchanged bulk to get Theta(n^3) total vertex incidence, hence T=Theta(n^3); the maximal degree is Theta(n^2). No finite search is a premise of this proof: the displayed 5x5 matrix is simply an explicit certificate.

## 2. A repeated-leaf extension completes the colored P4 case

Let F be any totally colored undirected path a-b-c-d or any orientation of it. The bipartition is {a,c},{b,d}.

If both sides have constant vertex color within the side, the two-scale random theorem random-colored-four-cycle-agent37.md applies: for each root class the other prototype of that side can be placed in its degree-two position. If both sides have two distinct colors, every colored endomorphism is injective, since it preserves or swaps the connected bipartition and cannot identify same-side vertices of different colors. The A81 core theorem applies.

It remains to consider exactly one repeated-color side, say color(a)=color(c) and color(b)!=color(d). If F is a core, use A81 again. Otherwise any noninjective colored endomorphism must identify a,c. A swap of sides is impossible, since b,d have different colors. Thus b,d are individually fixed and the common image of a,c must be c, the only vertex adjacent to both b,d. In particular the labels of b-a and b-c relative to b must coincide (including direction in the oriented case).

Construct a bipartite seed graph with one class B of color(b), one class C of the common color of a,c, all edges of the common b-relative label. Use precisely the incidence graph in Section 1 of three-vertex-critic.md (blob e36974a95b2cdca0ccd0536a89379046fa99764f). In this use we count only stars centered on the B side, regardless of whether a reverse-centered P3 would also be color-isomorphic in the seed alone. The Critic's explicit degree formulas and parity comparison apply verbatim to these forced-side counts: every vertex has positive distinct weights w(v), the total T of B-centered two-leaf stars is Theta(a_parameter^3) and M=max w(v)=Theta(a_parameter^2). Indeed the main center degrees 8i+3 for i up to m=13a_parameter+89 give the lower bound on T and all degrees/leaf weighted sums are O(a_parameter^2). Thus T/M tends to infinity. The seed is connected.

Partition C into nonempty groups whose weight sums are distinct and exceed 2M. For example take ell=floor(T/(4M)), for large parameter, and distribute the sorted distinct positive C weights by successive full blocks of ell (one per group) and the residual partial block to the last groups. All group sums strictly increase, their spread is <=2M by telescoping over full blocks and bounding the residual by M. Their total is 2T because every seed star uses two C vertices, so their average is >=8M. Hence all exceed 2M.

For each group introduce one new vertex of color(d) on the B side, joined to precisely the C vertices of its group with the required c-d label relative to C. Each C vertex has exactly one such neighbor, and the host uses no additional edges. The literal F-copies are exactly the following: take a B-centered star with two distinct C leaves and choose either leaf as the internal vertex c; use its unique new D neighbor and that edge. The two choices give distinct literal subgraphs even if the D neighbor is the same, since the selected c-d edge differs. Conversely every F-copy preserves the bipartition (a swap would send the two different colors of b,d into a single-color C class), uses a B and a D (their colors differ), and has precisely this form. This argument also holds when the C color equals one of the other side colors.

Every old degree is twice its seed weight, and a D vertex's degree is the sum of seed weights over its C group. This proves positive pairwise distinct literal degrees, connectedness and unbounded orders with strict palette. Together the cases prove the P4 subclass for every total coloring and orientation.

## 3. Every totally colored diamond has strict-palette irregular hosts

Let F have underlying graph K4 minus an edge, with high-degree vertices a,b and nonadjacent low vertices x,y. All edges/arcs and vertices may have arbitrary colors; in the oriented case any directions are permitted. For ordered adjacent prototypes u,v write L(u,v) for the edge label relative to u, including the direction from u's perspective for an arc. For an undirected edge L(u,v)=L(v,u); for an arc the directions are opposite.

We construct a host with one apex A of color(a), and bipartite base with a center class C and one or two leaf classes. Each C vertex has color(b) and is adjacent to A with label L(a,b) relative to A. Define the full leaf types

    t_z = (color(z), L(a,z), L(b,z)), z in {x,y}.

Each leaf of type t has its original vertex color, an apex edge with the specified second entry relative to A, and each incident base edge has the third entry relative to its C endpoint. The base has edges only between C and the leaf side. No other edges occur. Every triangle of this host contains A, because the base is bipartite. Every diamond copy has two triangles sharing its central edge, so A must belong to that edge: it is one of its two high vertices, never a low vertex. Removing A from a literal diamond gives a base P3; its center is the other high vertex, its leaves are the two low vertices. Conversely a base P3 extends to at most one literal diamond because all three apex edges and both path edges must be selected. We now classify exactly which base P3s extend.

First consider a base P3 centered on C. For a placement sending a to A, the two leaves must have precisely the multiset {t_x,t_y}; every such P3 extends. If a placement sends b to A, then its center is a, so the two high colors must be equal, and the central apex label must satisfy L(b,a)=L(a,b). In the oriented case this is impossible because the direction reverses. In the undirected case the required leaf types are obtained from the two original types by interchanging their second and third entries. This is an involution, so its transformed support, having the same size, can lie in the available support only if the supports coincide. With two leaves their multisets then also coincide (a support of size two has each multiplicity one, size one has multiplicity two). Thus the C-centered extending P3s are exactly the original typed stars, even in the presence of extra placements.

Next consider a base P3 centered on the leaf side. Its two low vertices now lie in the same class C. They have identical vertex colors and apex labels, and the labels of their edges relative to the leaf-side center are identical because that center has a fixed full type. Under either assignment of the high vertices to A and the center, it follows that color(x)=color(y), L(a,x)=L(a,y), and L(b,x)=L(b,y). Therefore reverse-centered extensions are impossible if t_x != t_y. If t_x=t_y, the base has just one leaf type. All reverse-centered P3s have the same colors and labels and so either all extend or none extend, independently of which actual vertices are used. The C-centered P3s all extend in this case. This exhausts every literal diamond copy without double-counting even if both high-vertex assignments are possible.

There are now three seed models.

* Distinct leaf types: use the three-part transversal P3 seed in A81's transversal-core-agent81.md (blob db5643d8382ea4f497dbc4bb875c4033b8ee024d), with B_i its center part, A_j,C_l its two different leaf parts. Use its graph structure and actual leaf types rather than any auxiliary colors. Every extending base P3 has exactly one leaf of each type, so the positive distinct transversal counts are exactly the desired counts. T/M>=m/2 grows.
* Identical leaf types, reverse-centered copies forbidden: use the Critic incidence graph of Section 2, counting only C-centered stars. Its positive distinct weights and T/M=Theta(a_parameter) were established there, without reliance on whether the base's original colors distinguish center and leaves.
* Identical leaf types, reverse-centered copies allowed: use H_n of Section 1. Its ordinary P3-degrees are all positive distinct and T/M grows.

In every case add the universal apex with the specified labels. Every base vertex's diamond degree equals its selected seed P3-degree exactly. The apex's degree is T, strictly larger than all seed degrees for sufficiently large parameter. The host is connected (in fact every base vertex sees A), with unbounded order. Its colors are exactly from F because all inserted labels come from F and at least one literal copy exists. Thus the diamond subclass is settled for every total coloring and orientation.

## 4. Scope

Combined with A81 for complete graphs, A77 for stars, the random C4 theorem and the P4 extension, this resolves all four-vertex connected underlying graphs except the paw (a triangle with one pendant edge), which remains a separate proof obligation at this checkpoint. The prior undirected uncolored theorem is credited; the new subclasses allow arbitrary colors and orientations and strict palette. The explicit bipartite P3-irregular family is useful independently of this reduction. All results are author-level until independent review and external priority assessment; no complete-original increment.
