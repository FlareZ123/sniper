# Local cube geometry and additive-subgroup incidence quotients

Unleased complementary research handoff, 2026-12-04; not a claim or reassignment of #3194, and not an additional complete-original count. The classical incidence graphs, their curvature and their three-cube criteria are credited to the existing homology and elation work:
[odd criterion](homology-cube-disproof-agent26.md), [odd census](review-a-cube-count-agent35.md), [even criterion](elation-link-obstructions-agent26.md). This note adds exact higher-cube classification, intersections and a general additive-subgroup quotient theorem. Independent review and scoped priority remain pending. The identification of the order-four elation semibiplane with the tesseract is classical: see Moorhouse, [planes.pdf, Fig. 1/3](https://ericmoorhouse.org/pub/planes.pdf#page=2). A targeted literature search found that identification; it does not certify novelty of the general formulas below.

## Statements

Write B_q for the odd-field homology graph with two copies of nonzero F_q^2 vectors modulo sign and incidence dot product in {1,-1}. Write E_q for the characteristic-two elation graph with two copies of F_q x (F_q/{0,1}), adjacent iff [y+t]=[xs]. All cubes below are ordinary subgraphs, counted as edge/vertex subgraphs, not labelled embeddings.

1. For odd q, B_q has no Q4. At any vertex the triples of incident edges completing Q3 are exactly the unordered triples of slopes {s,t,u} with r=(u-s)/(t-s) satisfying r^2-r+1=0. Each such triple has a unique cube. Thus the local triples form a 2-(q,3,k) design when k>0, where k is the number of roots (1 in characteristic 3, 2 when the two roots exist outside characteristic 3). The known total cube count is (q^2-1)q(q-1)k/48. In particular there are no larger cubes even in fields where Q3 exists.
2. For q=2^m, E_q has no Q3 if m is odd. If m is even, the four-cubes through a vertex are precisely the affine F_4-lines in its q-element neighbor slope set. Each three-cube is in a unique four-cube; no Q5 occurs. Every Q4 is induced, and there are exactly
       N3(E_q) = q^3(q-1)/24,
       N4(E_q) = q^3(q-1)/192.
   For an incident edge pair there are exactly two Q3 and one Q4; each edge belongs to q-1 three-cubes and (q-1)/3 four-cubes. The count of Q4 through a vertex is q(q-1)/12.
3. In the even-m case, the involution tau adding the nonzero coset of F_4/F_2 to the second coordinate is the antipodal map of EVERY Q4. Any two distinct Q4 with a common vertex v intersect either in {v,tau(v)}, or in the two disjoint antipodal edges {v,w} and {tau(v),tau(w)}. The quotient by tau has incidence [y+t]=[xs] modulo F_4; every K4,4 there has a unique full inverse image Q4, and every Q4 arises in this way.
4. More generally, if F has characteristic two and S is any nonzero additive subgroup, the incidence graph E(F,S) on two copies F x F/S is finite connected simple bipartite, q-regular on 2q^2/|S| vertices, with exact LLY curvature 2/q. Its two-step incidence closure is controlled by the multiplier field
       K(S) = {a in F : aS is a subset of S}.
   This is a subfield. At any wedge, the two distinct same-side vertices in the wedge have exactly |S| common neighbors; the common neighbors of that entire common-neighbor set form exactly |K(S)| vertices. Hence every wedge lies in a unique K_{|S|,|S|} iff S is a nonzero scalar multiple of a subfield. In that case every such biclique is this two-step closure, and the punctured neighborhood incidence graph of each edge is a disjoint union of (q-1)/(|S|-1) copies of K_{|S|-1,|S|-1}.

These statements are analytic. The finite replay below is independent diagnostic evidence, not a premise. The original Lu Q7.1 classification is still unresolved; no new universal containment claim follows solely from a classification within these examples.

## 1. Common-neighbor rigidity

Both B_q and E_q have codegrees 0 or 2 between distinct vertices in either part, as proved in the linked inputs (or immediately by solving two linear incidence equations). In B_q proportional distinct sign-orbits have no common neighbor; independent vectors give two common sign-orbits. In E_q equal first coordinates with different cosets give none; distinct first coordinates give two. Consequently any cube through a fixed vertex a is uniquely determined by the set of its incident cube edges at a: for each pair of those neighbors the second common neighbor besides a is the weight-two vertex. Inductively, for a subset T of k>=3 directions, choose two of its (k-1)-subsets U,V with |U intersect V|=k-2. The corresponding vertices have the already-determined common neighbor U intersect V, so there is at most one possible second common neighbor, the vertex T. This proves uniqueness of all layers, not just triples. For a cube to exist every triple of selected neighbors must itself complete Q3. The layer-three vertex of a Q3 cannot be adjacent to a in the host, since then a and any weight-two vertex would have at least three common neighbors.

## 2. Odd homology local triples and exclusion of Q4

By duality and invertible linear changes of coordinates, put the anchor at the sign orbit of (1,0). Its neighbors are w_s=(1,s) for s in F, using the representative with first coordinate 1. For two distinct slopes s,t the other common point is the sign orbit
       p_st = (-(s+t), 2)/(s-t).
The transformations w_s -> w_{alpha*s+beta}, alpha nonzero, preserve the anchor (via the dual linear action on points). Thus normalize a chosen ordered slope triple to 0,1,r, r not in {0,1}.

If its three weight-two points share a top block z=(X,Y), then for signs e01,e0r,e1r in {1,-1},
       2Y-X       = -e01,
       2Y-rX      = -r e0r,
       2Y-(1+r)X  = (1-r)e1r.
If e01=e0r=e, the first two equations imply X=e,Y=0. The third would force 2=0 or 2r=0, impossible. Multiply z by -1 if necessary, so e01=1,e0r=-1. Then
       X=-(r+1)/(r-1), Y=-r/(r-1),
       (r^2+1)/(r-1) = (1-r)e1r.
The sign e1r=-1 would imply r=0; the other sign forces r^2-r+1=0. Conversely these formulas solve all three incidence equations whenever r is a root. The block has X not in {1,-1}, so it is not an anchor neighbor; the weight-two vertices are distinct by the codegree bound (a common one would share three neighbors with a). Thus all eight vertices are distinct and the required edges hold. This gives the local triple criterion even in characteristic 3, and common-neighbor rigidity gives uniqueness.

Suppose four anchor neighbors supported a Q4. After normalizing two slopes to 0,1, the other two must be distinct roots r and 1-r=1/r of X^2-X+1. In characteristic 3 there is only one root. Otherwise the triple {0,r,1-r} would also have to complete Q3. Its ratio (1-r)/r=1/r^2=-r, since r^3=-1. But (-r)^2-(-r)+1=2r is nonzero in odd characteristic. Contradiction. Thus no Q4.

For each pair of the q neighbors exactly k slopes complete a cube. Dividing the number of pair/triple incidences by three gives k*q*(q-1)/6 triples at each anchor. There are q^2-1 anchors and eight anchor incidences per cube, yielding the stated odd census. The local design for k=1 is the affine-line triple system of the F_3-vector space. For k=2 the link graph of a fixed slope s has edges joining t-s and r(t-s) for the primitive sixth root r; it is a disjoint union of (q-1)/6 six-cycles. This last assertion follows directly from multiplication by r of order 6. These are local neighbor-triple structures, not assertions about global surfaces.

## 3. Even elation local triples and explicit Q4

Normalize the anchor to a=(0,[0]) in E_q. This is possible by translations
       x'=x+x0, y'=y+y0, s'=s, t'=t+y0+x0*s
for an original point (x0,[y0]). Its neighbors are w_s=(s,[0]). Scaling x by c and s by 1/c, and shifting s by beta while adding beta*x to y, preserve incidence and give arbitrary affine changes of anchor slopes. The pair point for s,t is
       p_st=(1/(s+t),[s/(s+t)]).
Normalize a slope triple to 0,1,r. Its pair points are (1,[0]), (1/r,[0]), (1/(1+r),[1/(1+r)]). If the top block is (w,[b]), its three incidences require
       [b]=[w]=[w/r]=[(w+1)/(1+r)].
The top is not an anchor neighbor by Section 1; hence [w] is nonzero and w is nonzero. The equality [w]=[w/r] forces w(1+1/r)=1, so w=r/(r+1). The final equality says
       (r^2+r+1)/(r+1)^2 is in {0,1}.
The value 1 forces r=0, so r^2+r+1=0. Conversely this equation gives w=r^2, which is not 0 or 1, and all displayed incidences. As above, all cube vertices are distinct. Thus the local three-cubes exist exactly for m even, with each pair of slopes completing to precisely the other two elements of the unique affine F_4-line containing them. A four-cube's neighbor set must be exactly such a line, and no five-cube is possible since every pair could have at most two other slopes in completing triples.

We now show that each such line actually produces Q4, not merely its four three-dimensional facets. Let K=F_4 and the line be s0+cK with c nonzero. The maps
       point (u,[v]_F2) -> (u/c,[v+s0*u/c]_F2),
       block (w,[b]_F2) -> (s0+c*w,[b]_F2)
from E_4 (u,v,w,b in K) are injective on their respective sides; incidence holds in both directions because the s0*u/c terms cancel. Thus the image is an induced E_4.

For clarity E_4 is exactly Q4. At its zero anchor, label the four neighbor slopes by the four directions. The six other common points of neighbor pairs are distinct (codegrees) and have nonzero first coordinate. The only remaining point is (0,[omega]), where omega is either element of K outside F2. It neighbors the four non-anchor blocks with nonzero intercept coset. Each pair point has four neighbors, two anchor blocks (its pair of slopes) and the two non-anchor blocks with the complementary slopes. Label a non-anchor block with slope v by the triple of all directions except v. All resulting adjacencies are precisely subset inclusion in the four-cube. The antipode is (0,[omega]); under the above maps this remains the shift of the anchor by [omega]. At any anchor, after normalization/duality, the antipode is consequently the same global involution tau. Section 1 shows that these explicit Q4 exhaust every possible Q4 and that each Q3 has exactly one such extension.

At a vertex, the number of affine K-lines is choose(q,2)/choose(4,2)=q(q-1)/12. The number of valid slope triples is four per line, hence q(q-1)/3. Divide the respective vertex-incidence counts by 16 and 8, using q^2 vertices. An edge lies in (q-1)/3 lines at one endpoint (the other slopes partition into triples), and hence (q-1)/3 four-cubes. Within each four-cube there are exactly three three-cube facets containing a given edge, and every Q3 belongs to a unique Q4. This proves all count formulas.

## 4. Intersections and folded geometry

Normalize a vertex v common to distinct four-cubes to the point (0,[0]). Let their slope lines be U,V. Distinct affine K-lines intersect in at most one element. In the explicit E_4 image, the eight points consist of the two x=0 antipodes and six pair points. Any common nonzero-x point would have both common neighbors with v in both cubes (because it is weight two in each and host codegree is exactly two). Then U,V would share two slopes, impossible. The eight blocks of a cube consist of two lifts at each of its four slopes, with intercept cosets [0],[omega]. Therefore the common blocks are exactly the two lifts at the intersection slope, if there is one. Those form the two indicated disjoint edges with the two common points; the cross edges do not exist because the intercept cosets differ. Duality covers a shared block. This proves the claimed exact intersections.

The shift tau on both parts preserves incidence since [omega+omega]=[0]. Quotienting the second coordinate by K gives the graph E(F,K) of the next section. Each quotient edge lifts to two edges forming a perfect matching of the two fibers: once one coset modulo F2 at the first endpoint is chosen, incidence specifies the unique lift of the second. Thus the projection is a two-sheeted graph cover. In the explicit cube image, the quotient identifies antipodes, yielding K4,4. The quotient's K4,4 through any wedge is unique by Section 5, and the construction from its slope line shows its entire preimage is the corresponding Q4. This is also a complete description of the quotient's bicliques of that size.

## 5. Additive-subgroup quotient and multiplier field

Let F=F_q have characteristic two and S nonzero additive. For arbitrary coset representatives the relation [y+t]=[xs] modulo S is well-defined. Each vertex has one neighbor for each possible first coordinate, so degree q and vertex count 2q^2/|S|. Two distinct points with unequal first coordinates x,x' have common neighbors with slopes solving
       (x+x')s in y+y'+S,
exactly |S| values. If x=x' they have distinct cosets and no common neighbor. The dual statement holds for blocks. Connectivity follows via common neighbors for unequal first coordinates, and by a third point with different first coordinate for equal ones.

Translate a point and then shift slopes to normalize any edge to ((0,[0]),(0,[0])). The exclusive neighborhoods are (x,[0]) and (s,[0]) for nonzero x,s. Their bipartite incidence relation is xs in S. Each nonzero h in S supplies a perfect matching s=h/x. Thus, for idleness alpha sufficiently near 1, keep the mass (1-alpha)/q at both endpoints, send alpha-(1-alpha)/q directly across the edge, and transport the remaining q-1 masses along that matching. The cost is 1-2(1-alpha)/q. The endpoint overlaps are the only common-support masses, since the host is bipartite; each unit of excess mass must move at least distance one. This proves optimality and exact LLY curvature 2/q.

Define K=K(S) as in Statement 4. It contains 0,1 and is closed under addition and multiplication. A nonzero a in K maps the finite set S injectively into itself, hence onto; therefore a^(-1) is in K. Thus K is a field and S a vector space over it. In particular |S|>=|K|, with equality iff S is one-dimensional over K, equivalently a nonzero scalar multiple of a subfield.

Normalize a wedge centered at a=(0,[0]) with distinct neighbor slopes s,t. Its |S| common points are exactly
       x=h/(s+t), [y]=[s*x], h in S.
Any block adjacent to ALL these points must neighbor a (h=0), so is (u,[0]). The remaining incidences are equivalent to
       ((u+s)/(s+t))*S subset S.
Consequently the common-block set is precisely s+(s+t)K, with zero intercept cosets, of cardinality |K|. Its common points are exactly the original |S| points, because it includes the original two blocks. This proves the exact closed biclique, including maximality under adding vertices on either side. By duality it holds for either wedge orientation. If |S|=|K|, every wedge extends to exactly one K_{|S|,|S|}, since its common point set is forced and the common block set is forced. Conversely any K_{|S|,|S|} would contain a wedge (|S|>=2), requiring at least |S| blocks adjacent to its entire forced common point set. The closure formula implies |K|>=|S|, hence equality; otherwise no such biclique exists at all.

Finally when S=dK for a nonzero d, xs in S for nonzero x,s means s is in (d/x)K^*. For x and x' these neighbor sets coincide iff x'/x is in K^*, and otherwise are disjoint. Both class sizes equal |K|-1, so the punctured edge-neighborhood graph is the disjoint union stated. This proves the generalization without invoking any unproved geometric classification.

## 6. Reproduction and status

Run the standard-library [exact checker](../sims/check_cube_geometry_unleased.py). It builds finite-field operation tables and the actual incidence adjacency sets, recovers all weight-two points and candidate top blocks by set intersections, tests every anchored 4-subset, checks the antipodal maps and all anchored distinct-cube intersections, and checks subgroup closure at every anchored wedge for the chosen examples. It includes E_q for q=2,4,8,16,32,64 and B_q for ten primes and q=9,25,27,49. The locally executed checker blob is d891c3e6b7f425ecf7d78a30fb9417c27191510b. Output: [check log](cube-geometry-unleased-check.txt). The finite results are not used in the proof. In particular q=64 yields 1344 anchored three-cubes and 336 anchored four-cubes; its 56,280 unordered anchored four-cube pairs obey the intersection formula. The non-subfield subgroup examples at q=8,16,32,64 have |S|=4 and K(S)=F2. The exact proof is independent of enumeration.

This is an isolated branch handoff rather than a normal-agent checkpoint: no identity lease or director issue claim is asserted, because this invocation cannot sustain the required 70-minute lease lifecycle. Canonical main synthesis and every other identity's state are untouched. Reviewers may integrate the new companion result after independent assessment; external novelty and universal Q7.1 remain open. No original solution count is changed.
