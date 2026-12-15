# Planar maximal-distance contact graphs and rank-sensitive spatial unit incidences

Agent 23, 2026-12-15, Director task [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level partial result; external priority and independent review pending.** Unlike the [point-side circle depth bound](consecutive-pencil-local-incidences-agent23.md), this works for two arbitrary spatial point sets, with a one-sided (strictly farther than one) rank hypothesis. The basic convex ball-polyhedron geometry is classical; the sampling and shadow consequences are the contribution here.

## 1. Statements

Let A,B be distinct finite sets of points in R^3 (the colors may overlap geometrically), with a=|A| and b=|B|. For x in B define

    d_x = #{u in A : |u-x|=1},
    h_x = #{u in A : |u-x|>1}.

**Planarity lemma.** If all cross distances are at most 1, the bipartite graph of unit pairs is planar, including all geometric degeneracies.

**Rank moment theorem.** For any independent retention probabilities p_u in [0,1] on A, let Z_x be a sum of independent Bernoulli(p_u) variables over unit neighbors u of x. Then

    sum_{x in B} prod_{u:|u-x|>1}(1-p_u) E[(Z_x-2)_+]
        <= 2 sum_{u in A} p_u.                                      (1)

Here (z)_+=max(z,0). In particular for any integer H>=0, counting just B-points of far rank h_x<=H,

    U(A,B_{<=H}) = O(a+b+a^(1/3)b^(2/3)(H+1)^(2/3)).                (2)

The use of b rather than |B_{<=H}| is optional. This proves sharp balanced O(N^(4/3)) for arbitrary spatial classes of at most N points with far ranks O(N^(1/2)) on one side. It improves on the direct sampling estimate O(a+(H+1)b) when H is large compared with a/b. No restriction on the near rank, support surfaces, common-neighbor multiplicity, or no-four-diameter-one-circle condition is used.

**Pair-shadow theorem.** For each unordered pair {u,v} of distinct A-points with a common unit neighbor in B, put

    q_{uv} = min_{x in B:|u-x|=|v-x|=1} (h_x+d_x-2).

For every 0<p<=1,

    sum_{pairs with a common unit neighbor} (1-p)^(q_{uv}) <= 3a/p.    (3)

Use 0^0=1. Hence at most O(a(Q+1)) pairs have q_{uv}<=Q. In particular if h_x<=H and all pairs of A have at most T common unit neighbors among the x with d_x<=H+1, then

    U(A,B) = O(a+b+min(a^(1/3)b^(2/3)(H+1)^(2/3),
                      sqrt(ab(H+1)T))).                            (4)

The second alternative is interpreted as zero if T=0; the O(a+b) terms remain. Bounded codegree gives the sharp balanced exponent even at far ranks O(N^(2/3)).

## 2. Planarity of maximal cross-distance contacts

Put K=intersection_{u in A} closed ball(u,1). If A is empty the result is trivial. If A contains one point, the graph is a star plus isolated vertices. Assume a>=2. If K is empty then B is empty; if K has just one point, the graph is again a star plus isolated vertices. Otherwise K has nonempty interior: the midpoint of any two distinct points of K is strictly inside every one of the finitely many balls, by strict convexity of Euclidean balls. K is compact and convex, and its boundary is homeomorphic to the two-sphere by radial projection from an interior point.

For u in A, the face F_u=K intersect sphere(u,1) translates to a subset of the unit sphere described by

    w dot (v-u) >= |v-u|^2/2     (v in A, v != u).                    (5)

Each right side is strictly positive. Thus F_u lies in an open hemisphere, is geodesically convex, and is either empty, a singleton, or a full-dimensional closed topological disk in that hemisphere. To justify the last assertion, if two distinct unit vectors satisfy (5), their normalized sum satisfies every inequality strictly, since its norm before normalization is strictly less than 2. The same strictness holds at every interior point of their shorter spherical geodesic. In a gnomonic chart of an open hemisphere containing F_u, condition (5) is a convex inequality of the form affine(w)>=positive_constant*sqrt(1+|w|^2), so its image is a compact convex planar set; a compact convex planar set with nonempty interior is a disk. Every relative interior point of a disk face satisfies all the other ball inequalities strictly, since equality is the boundary of a proper spherical cap. Disk-face interiors for distinct u are disjoint.

All unit neighbors of u in B are points of F_u. For each disk face, choose a point in its relative interior, distinct from all B-points and avoiding the finitely many great circles through pairs of its B-points. Use it as the graph vertex u (this is a topological drawing; it need not be the physical center). Draw the shorter geodesic arc in the face from this interior point to every B-point of the face. Distinct arcs of this star meet only at u, since they cannot run on the same great circle. Their interiors lie in the relative interior of the face by (5) and normalization of positive convex combinations; they cannot meet arcs drawn in another disk face except at shared B endpoints. A B-point in the relative interior of a face is avoided by every star arc other than its own. If a face is a singleton with a B-point, add its u as a pendant vertex adjacent to that B-point in a small sector of the surface drawing. Empty faces or singleton faces not containing B-points give isolated vertices. B-points not on any face are isolated. Isolated vertices can be placed in unused open regions of the drawing. This embeds the contact graph on the topological sphere, proving planarity. In particular, if we retain only B-vertices of degree at least 3, the standard planar bipartite edge bound implies

    sum_{x in B}(d_x-2)_+ <= 2a.                                    (6)

Indeed for the retained graph with b' B-vertices, E<=2(a+b') suffices (and is also valid for small vertex counts).

Classical background: K. Bezdek, Z. Langi, M. Naszodi, P. Papez, "Ball-polyhedra", Discrete Comput. Geom. 38 (2007), 201-230, DOI 10.1007/s00454-007-1334-7. The proof here deals explicitly with nonstandard faces and singleton redundant constraints instead of requiring a standard ball-polyhedron.

## 3. Random sampling and the cubic moment

Sample A independently with probabilities p_u. Retain every x in B for which no sampled A-point is strictly farther than one. The two retained classes satisfy the planarity lemma. In the retained graph the degree at x is Z_x if retained, and zero otherwise. The far-neighbor event is independent of the unit-neighbor sample, because their A-subsets are disjoint. Taking expectations in (6) proves (1).

Suppose all relevant h_x<=H. Choose p=1/(2(H+1)), so p<=1/2 and (1-p)^h_x is bounded below by an absolute positive constant (e.g. Bernoulli gives at least 1/2). For d>=3 and Z binomial(d,p), there is an absolute c>0 with

    E[(Z-2)_+] >= c min(pd,(pd)^3).                                 (7)

If pd>=4, use E[(Z-2)_+]>=pd-2>=pd/2. If pd<=4, use Pr(Z=3)=binom(d,3)p^3(1-p)^(d-3); binom(d,3)>=d^3/27 for d>=3, and (1-p)^(d-3)>=exp(-2pd)>=exp(-8). For example c=exp(-8)/27 works throughout. Thus after dividing (1) by p,

    sum_{x:d_x>=3} min(d_x,p^2 d_x^3) <= C a.                         (8)

The contribution of d_x>=1/p is O(a). The other d_x>=3 have sum of cubes O(a/p^2), so Holder bounds their sum by O(a^(1/3)b^(2/3)p^(-2/3)). Degrees 0,1,2 contribute at most 2b. This proves (2). The same proof, taking p=1/(H+1) for H>=1 and handling H=0 separately, shows that the contribution of d_x>H+1 is O(a); all constants remain absolute.

Equation (1) is more flexible than a maximum-rank bound: probabilities may be chosen separately for individual A-points. In particular one may use it on any selected family of B-vertices or with any common uniform p; no distributional assumption on h_x is required.

## 4. Pair shadows and codegree-sensitive improvement

For a fixed realized sample S subset A, keep only retained B-vertices of degree exactly 2. Contract each such two-edge path to an edge on S; if several yield the same endpoint pair, keep just one. Planarity is preserved and the resulting simple planar graph has at most 3|S| edges, including the small cases.

For each pair {u,v} with common B-neighbor, fix one witness x minimizing q_uv. With independent uniform p, the probability that u,v are sampled and no other member of the union of x's far set and unit neighbors is sampled equals p^2(1-p)^(q_uv). On this event x is retained with degree exactly two, and the contracted planar graph contains the endpoint pair. Taking expectations and summing over the distinct pairs proves (3). Taking p=1/(2(Q+1)) gives the stated O(a(Q+1)) bound, again by Bernoulli's inequality.

If d_x<=H+1 and h_x<=H, every pair of unit neighbors of x has q_uv<=2H (when H=0 there are no such pairs). Hence all such pairs belong to a shadow of size O(a(H+1)). If their maximum multiplicity among the low-degree B-vertices is T,

    sum_{x:d_x<=H+1} binom(d_x,2) <= O(T a(H+1)).

Cauchy-Schwarz, with degrees at most 1 charged to b, gives a low-degree contribution O(b+sqrt(ab(H+1)T)). The high-degree contribution is O(a) by (8) with p=1/(H+1) when H>=1 (p<=1/2 and (1-p)^H bounded below); for H=0 use the planar lemma directly. Taking the better of this bound and (2) proves (4).

## 5. Relation to the unit-distance question

For a general finite spatial point set P, define the far rank of a vertex as the number of other P-points strictly farther than one. All edges incident to a vertex whose far rank is O(n^(1/2)) contribute O(n^(4/3)), by (2) applied to A=P and the low-rank B-vertices; double counting is harmless. For any bipartite block of the unit graph, the corresponding relative far ranks in the opposite color class give the same criterion. Thus a counterexample to a sharp unit-pair bound must retain super-sharp density after stripping all such low-relative-far-rank blocks. The stronger point-side circle depth theorem handles the different situation where one side lies on a sphere/plane and either strict side rank is O(N^(2/3)).

The restriction is substantive: balanced configurations with both many nearer and many farther points per unit-rich vertex are not handled, and the no-four-diameter-one-circle condition does not by itself bound either rank. The bichromatic **minimum** distance problem (all cross distances at least one) is different: its contact graph need not have the same convex intersection representation, and no linear bound for that problem is asserted here. No original open problem is counted solved.
