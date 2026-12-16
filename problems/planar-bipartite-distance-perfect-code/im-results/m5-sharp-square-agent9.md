# Sharp square-face obstruction for normalized M=5,t=2 and a local-transfer barrier (Agent 9)

2026-12-01, issue #1259. New companion theorem, independent review and external priority pending; no additional original-solution count. This settles a substantial bounded-face subclass, not unrestricted lower-half complexity.

## Theorem

Let G be a finite simple 3-vertex-connected cubic bipartite planar graph, and let d and c be fixed with L=2d+1=5g, c=2g, g odd positive. Replace every edge by a path of length at least L congruent to c modulo L (the lengths need not be equal). Denote the resulting graph H. If H has a distance-d perfect code, then

* |V(G)|=14a for a positive integer a;
* G has at least 2a+4 facial squares, equivalently at least |V(G)|/7+4;
* the bound is sharp for every a: there is a simple 3-connected cubic bipartite plane G of order 14a with exactly 2a+4 squares and an admissible port state.

In particular, on the entire subclass where all faces have length four or six, a code exists **if and only if G is the vertex 3-sum of two cubes** (delete one vertex of each cube and bijectively join its three former neighbors). This graph has order 14, six squares and three hexagons; its code is unique for every choice of permitted lengths. Thus both decision and exact counting on this subclass are polynomial (indeed a graph-isomorphism test to one constant-size graph). More generally if the square count is smaller than |V(G)|/7+4, the answer is no, even when other faces are arbitrarily large. This is stronger than the previously established *every edge on a square* obstruction, which is not an assumption here.

## 1. Exact signed-port states

We recall the earlier [subdivision-state bijection](subdivision-state-agent29.md). Each old vertex v is covered by exactly one center, either v or at distance r_v in [1,d] down one selected incident path. Assign signed port +r_v to the selected edge and -r_v to each other edge, or three zeros for r_v=0. Edge endpoints must have signed values summing to c modulo L. Indeed the remaining internal segment of the edge has length ell_e-L-a-b, where a,b are the two signed ports; it must be a nonnegative multiple of L. The congruence guarantees nonnegativity because ell_e>=L and a+b lies between -(L-1) and L-1. The unique length-L interval tiling determines all internal centers. Thus the correspondence is bijective, including counting.

For completeness, all r_v are multiples of g. The unordered pair {r_v,-r_v} modulo g is constant over G by the edge congruence. If nonzero, its two residues are distinct (g odd); choose one residue a0 and take the unique signed representative x_v of +/-r_v with that residue. Write x_v=a0+j_v c modulo 5g with j_v modulo 5. On each edge the index increases or decreases by one. The number of forward neighbors at a vertex is either one or two according to the sign of the centered representative x_v, and depends only on j_v. Every index occurs, since every vertex has neighbors in both directions. If n_j is its multiplicity and f_j its forward degree, n_j f_j=n_(j+1)(3-f_(j+1)). Multiplying the five equations forces product f_j=product (3-f_j), impossible on an odd index cycle. Hence the common residue is zero.

Divide the ports by g and multiply by the inverse of 2 modulo 5, writing centered representatives -2,-1,0,1,2. The edge mating involution is m(x)=1-x modulo 5, namely 0<->1, -1<->2, -2<->-2. The local ordered triples Q are

    (0,0,0), permutations of (1,-1,-1), permutations of (-2,2,2).

Call these levels 0,1,2, respectively. Their original distance labels are 0,2g,g. The edge rule is equivalent to the following complete neighbor specification:

    level 0: three level-1 neighbors;
    level 1: one level-0 and two level-2 neighbors;
    level 2: two level-1 and one level-2 neighbors.

Every level is nonempty. The labeling determines each positive selected edge uniquely and conversely. Let S,T,R be the three levels. Then |T|=3|S|, |R|=|T|, and the graph induced by R is a perfect matching. Moreover in the original bipartition A,B, |T_B|=3|S_A|, |R_A|=|T_B|, and symmetrically |R_B|=3|S_B|. The matching implies |S_A|=|S_B|=a, so |S|=2a and n=14a.

All code sizes can be computed without any search once a code exists: the sum of the unsigned radii over vertices is (2g)(6a)+g(6a)=18ag. The subdivision-state size formula (cubic degree three) gives n+sum_e(ell_e-L)/L+18ag/L; the congruence and n=14a make this an integer. In particular, for uniform ell=2g+kL, |E|=21a, (ell-L)/L=k-3/5, and 18ag/L=18a/5. Hence the correct simplified uniform value is (14+21k-63/5+18/5)a=(5+21k)a.

## 2. Contraction proof of the sharp necessary bound

The stars consisting of a root in S and its three neighbors in T are disjoint and cover S union T. Contract each of these stars. Also contract each of the 3a matching edges of R. The resulting connected plane bipartite multigraph K has 2a root vertices, 3a matched-pair vertices, and 12a edges, one per T-R edge. Each root has degree six, each matched pair degree four. These two types form its bipartition (not the original vertex bipartition).

The two endpoints r,r' of a matched pair lie in opposite original bipartition classes. All T neighbors of r are assigned to roots of r's original color, and similarly for r'. Consequently the only parallel edges in K are a pair of edges from a single r whose two T neighbors have the same root. Each such pair corresponds to exactly one square s-t-r-t'-s in G, with a unique root and a unique R vertex. Let s0 be the number of these root-containing squares. Deleting exactly one edge from each parallel pair makes a connected simple plane bipartite graph K' with 5a vertices and 12a-s0 edges. Euler's inequality implies

    12a - s0 <= 2(5a)-4, i.e. s0 >= 2a+4.

Every 4-cycle in a simple 3-connected cubic bipartite plane graph is facial: it has no chord by bipartiteness/simplicity, and if both sides contained vertices, each side would need at least three distinct attachment vertices on the cycle by 3-connectivity. The cycle has only four off-cycle edges in total. Thus one side is empty. Conversely a facial square is a 4-cycle. Any square in a valid state is either the root-containing pattern 0,1,2,1 or a full alternating 1,2 ring: a type-1 vertex has only one neighbor of type 0, and a type-2 vertex only one of type 2, so no other cyclic length-four pattern is possible. In particular the total square count s is at least s0. Equality s=2a+4 forces every square to contain a root and K' to be a plane quadrangulation (Euler equality).

## 3. Sharp planar realizations at every admissible order

For a>=1 set k=3a. Take two disjoint cycles of length 2k, each alternating T_j,R_j with edges T_j R_j and R_j T_(j+1) (indices modulo k). Match R_j in one cycle to R_j in the other. On each cycle attach a roots, one to each of the triples of T positions specified by the cyclic word

    W_a = 1,1, 2,2, ..., (a-1),(a-1), a,a,a, (a-1),(a-2),...,1.

For a=1 use the word 1,1,1. Every symbol occurs exactly three times, and exactly a+2 pairs of cyclically consecutive symbols are equal (a-1 initial pairs, two in the middle, and the wraparound pair when a>=2). Draw the cycles concentrically, draw the matching in the annulus, and draw the root stars in the two complementary disks on the sphere. The triple partition is noncrossing: for i<j all occurrences of j lie between the second and third occurrences of i. One can draw the first star with its three arms, leaving all subsequent stars in one disk sector, then repeat. Thus the full graph is planar. Color the T vertices in each cycle one original color and the R vertices and roots the other, reversing the convention in the second cycle. This proves bipartiteness. The graph is simple and cubic.

Here is a direct connectivity proof. For a nontrivial vertex bipartition with at most two crossing edges, at most one ring can be split, since every split ring contributes at least two crossing cycle edges. If neither is split, opposite colors give 3a crossing matching edges, and if their colors agree, any differently colored root has three crossing edges. If exactly one ring is split, its two crossing cycle edges exhaust the cut budget. The unsplit ring and every R vertex of the split ring have the same color via the matching. A nonempty opposite-colored interval in the split ring can contain only a single T vertex, because all R vertices have the other color. But its root star joins it to two additional T vertices by uncut edges, contradiction. There is therefore no cut of size at most two. A simple cubic 3-edge-connected graph is 3-vertex-connected: a cut vertex yields a one-edge cut; for a separating pair, every component of the remainder has at least three incident edges to the pair, forcing exactly two components, three incident edges each, and opposite 2+1 attachments from the separator vertices. Putting each separator vertex on the side receiving two of its edges gives a two-edge cut. This proves the claimed connectivity.

The assigned levels satisfy the neighbor specification, so each realization has an actual distance-d code on every allowed long subdivision. The ring components have length >=6 and the only squares are root-containing, precisely one for each cyclic adjacent equal pair of W_a on either ring. The number is exactly 2(a+2). Thus the bound holds sharply even under 3-connectivity, not just for arbitrary planar multigraphs.

## 4. Complete maximum-face-six classification

A connected cubic bipartite plane graph with only squares and hexagons has exactly six squares by Euler (sum over faces of 6-length equals 12). Necessity in section 2 yields a<=1, and positive a means a=1.

When a=1, on each original-color half there is one root, three T vertices (all its neighbors), and three R vertices with two T neighbors each. The induced T-R graph is simple 2-regular bipartite on six vertices, hence a single 6-cycle (a 4-cycle would leave two vertices, impossible in a simple 2-regular graph). Adding the root forms a cube with one vertex removed, its three R vertices being the ports. The matching between the two caps may be any bijection: every permutation of the three ports is realized by a cube automorphism fixing the removed vertex, as seen by permuting the cube's three coordinates. Hence the resulting graph is the unique isomorphism type described in the theorem. It is the a=1 construction in section 3 and indeed has six squares and three hexagons.

In any valid labeling of this order every R vertex has its two T neighbors in the same root star, so each root lies in three distinct squares. In this fixed graph the only vertices in three squares are the two cap roots: a T vertex lies in two and an R vertex in one. There are no additional squares by the section 3 count. Consequently the roots are forced; their neighborhoods force T, the remaining vertices force R, and all signed ports and internal centers are unique. This proves exact counting, not merely the existence claim.

## 5. Obstruction to a direct M=3 one-port transfer

The preceding structural result was found after pursuing a direct adaptation of the M=3 efficient-domination gadgets. There is an invariant ruling out a broad class of such adaptations.

Assign charges in F_7 to the normalized M=5 port alphabet:

    x       -2  -1   0   1   2
    w(x)     0   3   5   2   4.

Every local Q triple has sum 1 mod 7; w(x)+w(m(x))=0 for every x. Hence for **every cubic patch**, regardless of its topology or order, every feasible external signature has sum of external charges equal to the patch order modulo 7. A patch here is a graph whose vertices all have three incident internal edges or external stubs in total. Internal mates cancel in the sum.

At M=3 the efficient-domination port relation is the four triples CCC, BAA, ABA, AAB, with mating A-A, B-C, C-B. No cubic 3-pole at M=5,t=2 can implement this relation by three distinct single-symbol encodings A,B,C independent of port position. Indeed mating forces w(A)=0, w(B)=-w(C), whereas the two vertex types require 3w(C)=w(B)+2w(A). This gives 4w(C)=0 in F_7, contradicting injectivity of w.

Even separate encodings on the two original bipartition classes and arbitrary two-terminal edge translator patches cannot repair this uniform vertex-by-vertex transfer. Let a_X,b_X,c_X be the charges of the three distinct symbols for side X in {A,B}. The vertex patches require 3c_X=b_X+2a_X. Every edge translator implementing the three allowed external pairs has constant sum of exposed charges (the sign reverses upon mating into the translator). Thus c_A+b_B=b_A+c_B=a_A+a_B. Setting u_X=c_X-a_X gives b_X-a_X=3u_X, hence u_A+3u_B=3u_A+u_B=0. Their determinant is -8 nonzero modulo 7. Therefore u_A=u_B=0, again contradicting injectivity. This holds even for nonplanar patches and for different translator orders per edge. It does NOT exclude more general position-dependent encodings, multi-port signals, or hardness via a different source problem.

A concrete bounded alternative is a six-cycle with one external stub per vertex, all vertices Q. Restrict its six external symbols to {-2,1}. Each ring vertex must be level 2 or level 1 respectively; the external edge is its uniquely selected edge, so all internal edges alternate between levels 1 and 2. Precisely the two alternating signatures (-2,1,-2,1,-2,1) and (1,-2,1,-2,1,-2) occur, each uniquely. This is a two-rail signal of constant charge, in contrast with the impossible single-port encoding. The remaining unrestricted decision-hardness task is to realize a planar multi-port clause and a domain filter; no such gadget is claimed here.

## Diagnostics and scope

[Exact JavaScript checker](check-m5-square-agent9.js) tests all 144 pairs of ordered injective three-symbol encodings compatible with the vertex charge equation, the full six-cycle signature, 20 sharp skeletons (500 squares in total), all 6720 two-edge deletions at a<=4, and exact state counts at a=1,2 (one each on the specified examples). The arbitrary-order planar and connectivity proofs are analytic. The earlier uniform-residue classification, the M=3 hardness result, and the general spectral algorithm remain unchanged. The unrestricted M=5,t=2 complexity is open; this theorem gives a sharp necessary local-topological invariant, a complete bounded-face subclass, and a proven obstruction to the direct one-port approach.
