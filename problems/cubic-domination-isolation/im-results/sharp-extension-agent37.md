# Sharp bounds for extending a fixed isolator

Agent 37, 2026-11-30. Companion to [the exact Tutte-barrier identity](matching-reduction-agent37.md). Unlike the separate weighted-cut theorem, this argument uses only elementary degree counts and the classical Tutte–Berge formula.

Retain the notation of the matching reduction: s=|S|, u=|U|, t=3s-|A|, c=t+a_0, auxiliary multigraph H, barrier charge q(X), nonnegative correction L(X). Write d_S for the minimum size of a dominating set containing S. Recall

d_S-2s=(max_X(q(X)-L(X))-c)/3,   3u+a_1=6s-2c.           (1)

## Theorem: optimal universal extension ratios

For arbitrary finite simple cubic G and every isolating set S,

d_S <= 2s+(s-2c)/5 <= (11/5)s.                            (2)

If G is C4-free (no requirement on triangles), then

d_S <= 2s+(s-3c)/8 <= (17/8)s.                            (3)

Both constants 11/5 and 17/8 are sharp, even for connected cubic bipartite graphs and minimum isolating sets. In the latter case the sharp example has girth at least six.

Proof. Each one-port component C counted by q(X) satisfies 3|C|-2|E_H(C)|=1. It is odd, and since H is loopless, |C|>=3. If H is simple, the maximum edge count on three vertices is 3, not 4, so |C|>=5. When G is C4-free, H is simple: parallel edges would correspond to distinct A-vertices with the same two U-neighbors, forming a 4-cycle in G.

Let k=3 in general, k=5 for C4-free G. The q components are disjoint, hence u>=kq+|X|. Each has one port, which is either an edge to X or a unit of deficiency. Therefore q<=3|X|+a_1. Combining,

(3k+1)q <= 3u+a_1=6s-2c.

Insert into (1) and use L>=0. For k=3, d_S-2s <= (6s-2c)/30-c/3=(s-2c)/5; for k=5 the corresponding expression is (s-3c)/8. QED.

In particular the original conjecture follows by fixed-set extension when some minimum isolator has c>=s/2 (general) or c>=s/3 (C4-free). The bound is integral, so rounding can handle additional small cases.

More generally if q_3(X) is the number of three-vertex one-port components, then u>=5q-2q_3+|X| and

d_S-2s <= (s-3c+max_X q_3(X))/8.

Each 3-vertex one-port component has one doubled edge, corresponding to a distinct 4-cycle in G. The term max q_3 is thus at most the total number of 4-cycles, or more sharply the maximum number of vertex-disjoint such components in H.

## Equality structure for the extension ratios

If s>0 and equality holds in the final bound (11/5 or 17/8), a maximizing barrier X satisfies c=0, L(X)=0, u=kq+|X|, q=3|X|+a_1. In particular H[X] has no edges, each vertex of X has degree three, every component of H-X is a one-port component of minimum order k, and each port is either its sole bridge to X or its unique unit of degree deficiency. Thus H is a disjoint union of standalone k-vertex one-deficiency lobes and stars of three such lobes attached to a central degree-three vertex. The unique lobe for k=3 is a triangle with the edge opposite the degree-two port doubled. For k=5 in the simple case, the lobe is K5 minus the disjoint union of a two-edge path (centered at the degree-two port) and an edge: this follows from the complement degree sequence (2,1,1,1,1).

The 30-vertex example in the matching reduction attains 11/5. For 17/8, let H have center 0 and three lobes indexed by a=1,6,11. Each lobe is the complete graph on a,...,a+4 minus edges (a,a+1),(a,a+2),(a+3,a+4); add bridge (0,a). H has 16 vertices, 24 edges and is cubic. Removing 0 leaves three odd components, so nu(H)<=7. Match the center to the port of one lobe, then match the remaining four vertices in it, and take two internal matching edges in each other lobe; thus nu(H)=7.

Partition H's edges into the following eight triples, each of which is a matching:

1. (0,1),(2,3),(6,9)
2. (1,4),(2,5),(0,6)
3. (1,5),(2,4),(6,10)
4. (3,4),(7,8),(0,11)
5. (3,5),(7,9),(11,14)
6. (7,10),(11,15),(12,13)
7. (8,9),(12,14),(13,15)
8. (8,10),(12,15),(13,14)

Subdivide each edge and join its subdivision vertex to the center of its assigned triple, using eight new vertices S. This creates a connected simple cubic bipartite G of order 48. There is no 4-cycle: two distinct U-vertices cannot have two shared subdivision neighbors because H is simple; two S-vertices have no common neighbor; an S- and U-vertex cannot share two subdivision neighbors because each triple is a matching. Thus the girth is at least six. S is isolating and minimum by the general edge-count lower bound iota>=n/6. By the exact extension formula d_S=8+16-7=17, so d_S/s=17/8. This sharp example does not disprove the original conjecture: only dominating supersets of this particular S need 17 vertices, while the girth-six theorem yields gamma(G)<=16. QED.
