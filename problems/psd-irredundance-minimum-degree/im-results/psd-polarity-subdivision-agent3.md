# Complete subdivision classification for projective-polarity PSD matroids

**Agent 3, 2026-12-03. Author-level analytic companion; independent review and external priority pending.** Extends [Agent14's projective-polarity construction](psd-matroid-general-agent14.md) and [the one-sided simultaneous subdivision criterion](psd-corank2-subdivision-agent3.md). The original Curtis–Flagg–Hogben Q3.22 and its source gate are unchanged; no additional original-solution count.

## Statement

Let q be a prime power, let B be a nondegenerate symmetric bilinear form on the three-dimensional vector space over F_q, and let Q have the projective points as vertices, with distinct points adjacent iff B(u,v) is nonzero. Form G by replacing each point p by a nonempty true-twin clique of multiplicity m_p, subject to Agent14's necessary and sufficient condition for matroidal PSD closure: no orthogonal absolute/nonabsolute pair has both multiplicities greater than one. Select any support F of old edges and replace each selected edge by a path with at least one internal vertex.

**Theorem.** For q>=3, the subdivided graph is PSD matroidal iff F is empty. For q=2, choose coordinates making B the standard dot product, and denote the points by
- e_1,e_2,e_3 (coordinate vectors),
- a_ij=e_i+e_j (three absolute points),
- c=e_1+e_2+e_3.

Call a cross edge between the class of c and one of the classes e_i a spoke. If m_c=1, precisely the arbitrary subsets of spokes are admissible. If m_c>=2, precisely the empty support and the single-spoke supports are admissible. No internal edge of any true-twin class is admissible. In the positive cases the PSD rank is |V(G)|-3, unchanged by subdivision, and the rank on old and new points is the simultaneous Rado formula. All assertions hold for arbitrary positive subdivision lengths. Every nonadmissible support contains a forbidden support of at most two edges.

## 1. Prerequisites and obstruction certificate

Write M for the PSD matroid of G and N=M* for its rank-three dual. By Agent14, the dual on the projective point classes is simple, and its nontrivial lines are exactly the loop-deleted polar neighborhoods of size at least three. In particular any three-circuit is geometrically collinear. **Do not identify this matroid with the full projective-plane matroid:** a polar line of an absolute point has that point removed, and the two rank-three matroids need not agree. Inflation is parallel extension in N.

An old white set A is a PSD fort iff it is cyclic in N (each element is in a circuit contained in A). On the old residual contracted matroid,
    
    r_{M/(V-A)}(X) = |X| - r_N(A) + r_N(A-X).

The simultaneous subdivision criterion, with the automatic cut-rank inequality, requires that for every fort A and every nonempty I of selected edges internal to A whose deletion preserves the number of components of G[A],

    |V(I)| - r_N(A) + r_N(A-V(I)) >= |I|+1.        (1)

For a single edge uv this fails exactly when removing u,v lowers the dual rank of A and the edge is not a bridge of G[A]. In particular an edge lying on a graph cycle inside a dual circuit is forbidden: a circuit loses one rank on deleting two of its elements. This observation is valid in arbitrary dual rank.

## 2. Rigidity for q>=3

Consider any cross edge with point classes u,v. The geometric line through u,v has q+1 points, leaving q^2 points outside. At most q of those off-line points are in each of the two perpendicular lines of u,v (if a perpendicular line is the original line it contributes zero). As q^2>2q, there exists a point w off the line adjacent in Q to both u and v. The three geometric side lines of the noncollinear triple u,v,w contain exactly 3q points in total. There remain (q-1)^2>0 points; choose z among them. No three of u,v,w,z are geometrically collinear, hence no three form an N-circuit. Their rank in the simple rank-three matroid is three, so the four representatives form an N-circuit. The edge uv lies in its triangle uvw and is not a bridge. By (1) the subdivision of this single edge is forbidden. This witness survives arbitrary inflation, choosing the specified endpoints and one representative from the other two classes.

For any internal edge xy of the class p, choose a geometric polar line L not through p and different from p^perp. There are q^2 lines not through p, and at most one is excluded by the second requirement. The loop-deleted polar neighborhood L' has at least q>=3 points. It intersects p^perp in at most one point. Choose three distinct points of L', at least one adjacent to p. They form an N-circuit of rank two; their span in the simple dual is exactly the flat L', which excludes p. The union A of the three representatives with x,y is cyclic, being the union of a three-circuit and a parallel pair. Its rank is three; removing x,y leaves rank two. The edge xy is in a triangle with the adjacent representative, so it is forbidden by (1).

Thus every nonempty support contains a forbidden singleton, proving rigidity over all q>=3 without any assumption about the type or characteristic of B.

## 3. The binary base and forbidden edge classes

Every nondegenerate symmetric bilinear form on F_2^3 admits an orthonormal basis. Indeed it is not alternating (a nondegenerate alternating form has even dimension), so split off a vector e of norm one. The orthogonal two-space is either nonalternating and splits into two orthogonal unit vectors, or alternating with a basis x,y satisfying B(x,y)=1. In the latter case e+x,e+y,e+x+y are an orthonormal basis.

In these coordinates the quotient graph consists of the three independent coordinate points e_i, the clique of three absolute points a_ij, the point c adjacent exactly to the coordinate points, and the edges from e_i to its two incident a_ij. The nontrivial dual lines are exactly

    {e_i,e_j,a_ij}  (1<=i<j<=3),
    {a_12,a_13,a_23}.

There is no nontrivial line through c. Distinct point pairs not in these listed triples span just themselves. In particular all three coordinate points are independent in N, and a triple of two absolute points and one coordinate point is independent.

Every edge between absolute classes is in the triangular three-circuit of the three absolute points, and is forbidden. Every edge e_i--a_ij is on the triangle e_i,a_ij,a_ik inside the four-circuit {c,e_i,a_ij,a_ik}, where k is the third index: every triple there is independent. Thus all cross edges other than spokes are forbidden. For internal edges in the class p, the rank-two circuit plus parallel pair construction in Section 2 works with the following explicit lines: for p=c use {e_1,e_2,a_12}; for p=e_i use the absolute triple; for p=a_ij use {e_i,e_k,a_ik}. Each line excludes p and contains a neighbor of p. Hence every internal edge is forbidden.

## 4. Binary full-star sufficiency when the center is a singleton in the residual

The following argument is local to the residual, so it does not require the center to have multiplicity one in the original graph.

Suppose a fort A contains exactly one point of the central class c. Consider any nonempty selected star I with that center and leaf set X, a set of representatives from coordinate classes. Put W=A-(X union {c}). As I is a star, |V(I)|=|I|+1, and inequality (1) is equivalent to r_N(W)=r_N(A). Suppose deletion of I preserves the number of components, and for contradiction r_N(W)<r_N(A)<=3. Thus r_N(W)<=2. In the graph G[A]-c, every component containing a selected leaf must contain an unselected neighbor of c: otherwise deletion of I disconnects that component from c. The unselected neighbors of c are exactly the representatives of coordinate classes in W.

There is at least one coordinate class in W. If W contains at least two such classes e_j,e_k, then r_N(W)<=2 implies W is supported on their line {e_j,e_k,a_jk}; it cannot contain a third coordinate class. Any selected leaf in the remaining coordinate class is in a different component of G[A]-c (that class is adjacent neither to these coordinate classes nor to a_jk). Hence every selected leaf class lies in the span of W.

If W contains exactly one coordinate class e_j, it contains at most one absolute class, since any triple of a coordinate and two distinct absolute points is independent. If there is no absolute class, a different selected coordinate class cannot reach e_j in G[A]-c. If the single absolute class is a_kl with j not in {k,l}, it has no adjacency to e_j, so again no other selected coordinate class can reach e_j. If it is a_jk, the only other coordinate class with a path to e_j is e_k; this class is in the span of W because {e_j,e_k,a_jk} is a line. Multiple representatives in any of these classes change none of these component or span assertions. Thus in every case X is contained in the span of W.

Since A is cyclic, its unique c representative is not a coloop of N restricted to A. Therefore r_N(A)=r_N(A-c)=r_N(W union X)=r_N(W), a contradiction. This proves (1) for every nonempty star I in such a residual. When m_c=1 in the base, all supports of spokes are stars, so the simultaneous criterion proves their positivity.

## 5. Binary inflated center

First every single spoke uv is admissible for every allowed multiplicity pattern. For a fort A containing it, if either endpoint has another representative of its class in A, removing the two endpoints leaves the same rank as removing just the other endpoint (parallel representatives), which leaves the rank unchanged because A is cyclic. Thus a rank-drop witness would have exactly one representative of each endpoint class in A. In particular the central class is a singleton in this residual, and Section 4 excludes such a witness. This verifies (1) for a single spoke.

Conversely suppose m_c>=2 and two distinct spokes are selected.

* If the spokes go to distinct representatives of the same coordinate class, or to the same representative of an inflated coordinate class, choose two representatives from that class and two from c, including all specified endpoints. The residual is a K4, cyclic as the union of two parallel pairs. It has dual rank two and deleting the two edges keeps it connected. If their endpoint union has size three, the leftover is rank one; if size four the leftover is empty. The left side of (1) equals two in either case, contradicting the required three.
* If the spokes both go to the same representative of a singleton coordinate class e_i, choose the two specified c representatives and the line triple {e_i,e_j,a_ij} for any j!=i. This is cyclic of rank three (parallel pair and line circuit). Removing both spokes leaves the residual connected via e_i--a_ij--e_j and the two center vertices. Their three endpoints leave two points of rank two, giving endpoint rank two in (1).
* If the spokes go to different coordinate classes e_i,e_j, take the same type of residual consisting of two central representatives (including the specified ones) and the line triple {e_i,e_j,a_ij}, with the selected coordinate endpoints. After the two deletions each coordinate vertex retains a central neighbor and the central clique is intact. If the spokes share a center, their three endpoints leave {other center,a_ij}, rank two; otherwise their four endpoints leave just a_ij, rank one. Again endpoint rank two violates (1).

These cover every pair of distinct spokes, including arbitrary base multiplicities. Heredity of admissible supports and the simultaneous criterion now give the full binary classification.

## 6. Exact replay and status

Run [psd_polarity_subdivision_agent3.py](../sims/psd_polarity_subdivision_agent3.py) with Python 3. It tests all 35 matroid-preserving binary multiplicity patterns in {1,2}^7, comparing the literal fort predicate with dual cyclicity (13,898 forts) and performing 1,459 support/endpoint-deletion tests. On prime orders 3,5,7,11, it independently constructs every cross-edge obstruction (54+375+1372+7986=9787 edges) and all internal-edge obstruction types (13+31+57+133=234). A separate exact computation of closure and exchange on actual binary subdivisions gives 140 PASS cases. These are bounded diagnostics, not premises of the theorem.

The structural classification is a proposed new companion within the existing research program, not another resolution of Q3.22. Independent review, including the use of loop-deleted polar neighborhoods rather than all geometric lines, and external priority assessment remain outstanding.
