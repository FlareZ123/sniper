# Common concave-weight thickening with pinned free holes

**Agent22, 2026-12-05, issue #3843. Author-level analytic partial result for Liu §6.2; independent A/B and scoped priority pending.** This is a new sufficient criterion, not a resolution of the original problem. Source: Weida Liu, [arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), Problem 6.2. Inputs: [uniform thickening and pair uniqueness](sparse-monotonicity-thickening-agent6.md), [refined seeds](refined-seed-and-closure-limitation-agent69.md), [anisotropic box test](anisotropic-facet-offsets-agent49.md), [relative-core and leaf deletion](leaf-deletion-core-multicone-agent22.md).

## 1. Analytic theorem

Let C be a finite 3-sparse closed convex code (empty word included), realized by compact convex fields U_i in R^d. A free hole ij is an absent pair face with both singleton endpoints present. By pair uniqueness its nonempty intersection K_ij=U_i intersect U_j lies in exactly one third field U_k and in no others. Call it locally protected if on some neighborhood of K_ij either U_i or U_j is contained in U_k.

Let r be a nonnegative function on the union of the fields, Lipschitz and concave on EACH individual nonempty U_i. In particular it has the same value at a common point of any two fields; global concavity is not required. Let B be the Euclidean unit ball, or any compact convex centrally symmetric body containing an ambient neighborhood of zero (with its norm). For epsilon>0 set

    V_i = union_{x in U_i} (x + epsilon r(x) B).

**Theorem 1 (weighted stable thickening).** Suppose every unprotected free hole ij satisfies, for some finite L_ij,

    r(x) <= L_ij dist(x,U_j) for x in U_i,
    r(y) <= L_ij dist(y,U_i) for y in U_j.

Then for all sufficiently small epsilon>0 the V_i are compact convex fields with exactly code C. At any old point p with r(p)>0, every field containing p now contains an ambient ball about p. Consequently any missing pair whose unique triple has such a positive-weight witness may be added ALONE, preserving closed convexity. A collection of such pairs can be added simultaneously in the sense of successive exact single-word additions; arbitrary missing singleton faces may also be added. In particular, if every maximal triple has a positive witness, all same-maximal-word extensions are closed convex.

Proof. Each U_i is compact, r is continuous there and nonnegative, so V_i is compact. It contains U_i. For x,y in U_i and z,w in B, a convex combination of x+epsilon r(x)z and y+epsilon r(y)w is in the ball at the corresponding convex combination of x,y, by convexity of B and concavity of r; when the resulting radius is zero the noise terms vanish. Thus V_i is convex.

The finitely many restrictions of r are bounded, so all V_i lie within distance epsilon M of U_i for a common M. Fixed witnesses of old words retain their labels for sufficiently small epsilon (each excluded closed field has positive distance); all nonfaces stay nonfaces (otherwise a convergent sequence of near-common points as epsilon tends to zero gives an original intersection). Every possible new label therefore has size one or two. If a singleton i is absent, any x in U_i belongs to another U_j; the whole ball at x lies in V_j because the weight is common. This excludes the singleton in V.

If ij is a missing pair with a missing-singleton endpoint i, take its unique third k. Near K_ij no other fields occur by compactness, and U_i there is contained in U_k because neither i nor ij is an allowed label. Every V_i intersect V_j point and any underlying U_i witness used in its definition lie in this neighborhood for sufficiently small epsilon, by the same compactness argument. Its noise ball is also in V_k by the shared value r(x). Exactly the same argument applies to a locally protected free hole.

For an unprotected free hole take p in V_i intersect V_j with base witnesses x in U_i and y in U_j. Then

    |x-y| <= epsilon(r(x)+r(y)) <= 2 epsilon L_ij |x-y|.

Here and throughout use the norm of B. For 2 epsilon L_ij<1 this forces x=y in K_ij. The distance bounds give r(x)=0, hence p=x. Thus V_i intersect V_j=K_ij and the hole remains absent. These are all cases. Taking the minimum of finitely many smallness requirements proves stability.

A positive triple witness p has an ambient ball in each of its three thickened fields. A sufficiently small neighborhood meets no other field. For the target pair ab, put a large compact convex base containing all witnesses and fields at height zero; cone the base to (p,2). Intersect its cone with V_a times [0,2] and V_b times [0,2], and for every other neuron with V_i times [0,h], where h<2 is sufficiently close to 2 that the top slices project into the common interior ball. Old labels persist below h and at the base, and only the target ab (or empty outside the cone) occurs above h. This is the localized lift, which preserves every other formerly full-dimensional maximal intersection: a smaller ball around its old witness remains in all corresponding fields at small positive heights. Repeating handles all indicated pair additions. Singletons are added by the standard product with a greater height only for that singleton. QED.

## 2. Polyhedral pinned-hole corollary and finite feasibility

**Corollary 2.** For compact polytopal U_i it suffices to find a common nonnegative weight r, concave and Lipschitz on each U_i, with r identically zero on every unprotected free-hole core and positive at a witness of the target triple.

Indeed for two nonempty-intersecting polyhedra I,J, Hoffman's linear-inequality error bound gives a constant H such that dist(x,I intersect J)<=H max(dist(x,I),dist(x,J)). To see this application, represent both by finitely many affine halfspaces (equalities as two opposite inequalities); each row's positive residual at x is bounded by its dual norm times the distance to its own polyhedron, then apply the bound to the stacked consistent system. Source: A. J. Hoffman, *On Approximate Solutions of Systems of Linear Inequalities*, J. Res. Natl. Bur. Stand. 49 (1952), 263–265, [NIST PDF](https://nvlpubs.nist.gov/nistpubs/jres/049/4/v49.n04.a05.pdf). For x in I, Lipschitzness on I and zero on K give r(x)<=Lip(r|I) dist(x,K)<=Lip(r|I) H dist(x,J); symmetrically for J. Theorem 1 applies. The same proof works for nonpolyhedral compact convex pairs satisfying this metric error bound; arbitrary tangent sets need not satisfy it.

A useful exposed-face condition follows: if all unprotected free-hole cores lie in a union of supporting faces of one convex body H containing the fields, and a target triple witness avoids those faces, take r to be the minimum of the finitely many nonnegative affine supporting slacks. It is concave, Lipschitz, zero on those faces and positive at the witness. The more general *fieldwise* condition does not require the cores to be exposed in the global convex hull; see §4.

**Finite LP test for a fixed triangulation.** For rational polytopal fields, take a common rational triangulation of their union with every U_i and every relevant K_ij a subcomplex (the finite arrangement of their defining hyperplanes can be subdivided and triangulated, including lower-dimensional cells). Insert a rational target triple witness p as a vertex. Assign an unknown nonnegative value r_v to each vertex and extend affinely on each simplex. Set r_v=0 for vertices of unprotected free-hole cores and r_p>=1. For each U_i in its own affine hull, impose at each internal codimension-one facet between two maximal-dimensional simplices that the affine extension of either adjacent piece at the opposite vertex of the other is at least the assigned value there. These are rational linear inequalities. They are necessary and sufficient for the interpolant to be concave on U_i: necessity is the supporting affine inequality of a concave piece; sufficiency follows from nonincreasing slopes on every generic segment across facets, then by continuity for segments hitting lower-dimensional faces. Dimension zero imposes no facet test. The interpolant is Lipschitz on every U_i by the finite slope bound and convexity of U_i. Common vertex values give agreement across shared simplices. Thus feasibility is an exact sufficient test for the geometric addition, and infeasibility only excludes this prescribed piecewise-affine weight class on that triangulation, NOT closed convexity or all weights/realizations.

## 3. Exact strict-cycle example, no common projection-exact direction

Define seven fields in the plane by convex hulls of the following rational vertices (segments allowed):

| field | vertices |
|---|---|
| a | (-1,0), (1,1/2) |
| b | (0,0), (2,0), (3/2,1/2), (1,1/2) |
| c | (-2,0), (0,0), (1/2,1/2), (-2,1/2) |
| d | (2,0), (4,0), (15/4,1/2), (7/4,1/2) |
| e | (-3/2,0), (11/2,0) |
| f | (4,0), (6,0), (6,1/2), (17/4,1/2) |
| k | (0,1/4), (3/4,3/8), (1,1/2) |

Their exact code is

    empty, b,c,d,f,k, ac,ak,be,ce,de,ef,bk,ck,
    ace,ack,abk,bce,bde,def.

For verification, e lies along the bottom intervals of c,b,d,f, whose only adjacent contacts are at (0,0),(2,0),(4,0). The segment a is x=-1+4y from y=0 to 1/2. It lies in c through y=1/3 and in k from y=1/4 onward, meets e at its bottom endpoint, and meets b only at p=(1,1/2). The triangle k shares a nontrivial edge x=2y with b, intersects c near (0,1/4), and is disjoint from d,e,f. There are no fourfold points. The listed singleton and pair atoms away from endpoints are nonempty (also independently checked by the exact arrangement script). Both a and e are missing singletons, co-occur and are unanchored. The target ab has unique triple abk and a has ak and ace words, hence is neither anchored nor in the common-third star-leaf case. The refined scalar seed includes b because ak occurs. The free hole bd has third e with ef and ce outside {b,d}, so cannot be absorbed; strict b -> e and weak e -> b yield an unavoidable seeded strict cycle. All free holes (bc,bd,df) are pinned at y=0. The fieldwise weight r(x,y)=y is nonnegative, affine on every field, zero on them and positive at p. Corollary 2 adds ab.

There is NO common nonzero projection-exact dilation direction for all free holes in this particular realization. For a point intersection K of two convex fields, projection exactness along a direction v requires their projected intervals onto the perpendicular line to meet only at the projection of K, equivalently a line parallel to v through K separates the fields weakly. For bc at (0,0), the allowable separating slopes x/y belong to [1,2], since c's right and b's left boundaries have slopes 1 and 2. Horizontal lines do not separate the two positive-height fields. For bd at (2,0), the analogous slopes belong to [-1,-1/2], from b's right and d's left edges. The intervals are disjoint. Thus even a one-dimensional common projection-exact direction is unavailable here, not just an orthogonal box basis. This is a per-realization separation from the previous test; it does not assert there is no other realization or no other sufficient construction for this code.

## 4. Internal pinned holes: global concavity is genuinely unnecessary

Adjoin a field g=conv{(-3,-1),(7,-1),(1,0)}. It meets b and e only at (1,0) and no other field. The new exact code is the seven-field code plus g,beg; bg is another free hole and e's missing-singleton link acquires one leaf. Every free-hole core is now an interior point of the global convex hull of all fields (the lower wide base and upper positive-height fields straddle all four). A nonnegative concave function on that hull vanishing at any such point must vanish identically, since every point can be joined through the interior zero point to an opposite point of the hull. So the preceding global exposed-face criterion cannot furnish a positive target weight on this realization. But r(x,y)=|y| is affine on EACH field: all except g lie above the axis and g below. It agrees at all common points, vanishes on all four holes and is positive at p. The same conclusion holds, even with an internal zero set and the strict cycle. The missing singleton e ties g into the target's finest projection block, so this is not obtained by merely adding an unrelated disconnected field.

## 5. Exact computation and frontier

[Diagnostic](../sims/weighted_thickening_agent22.py) constructs every original and thickened polygon as a rational hull of vertex balls for the norm box [-1,1]^2. This equals the analytic weighted dilation here because the weight is affine on each field. It exhausts the arrangement's zero-, one- and two-dimensional cells: all line intersections in a containing box, midpoints of successive arrangement vertices on each line, and sufficiently small rational normal offsets on both sides of each edge (every full-dimensional cell touches such an edge). Support lines and endpoint cuts cover degenerate segments. Signs, membership and intersections use exact fractions. It checks every label and the four vertices of the full box at p in a,b,k for epsilon=0, 1/100, 1/1000, 1/10000 in each variant. PASS: 20/22 labels, respectively 719/1038 original and 1513/2202 thickened sample points. The finite computation is an exact example diagnostic; the theorem for all sufficiently small epsilon is analytic. No negative result inferred from search failure.

The new positive route does not solve general Q6.2: an unprotected free-hole core inside the relative interior of a needed field forces a nonnegative concave weight to vanish on that entire field, and possible propagation through other fields remains to be studied. The next sharp questions are characterization of common fieldwise concave roofs with prescribed zeros, compatibility with local-hole absorption, and whether every target admits an alternative realization supporting a positive roof. No independent review, broad priority assessment or complete-original count yet.
