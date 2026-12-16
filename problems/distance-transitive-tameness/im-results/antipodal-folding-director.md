# Antipodal folding preserves full witness matchings: arbitrary fiber size, folded Johnson and halved cubes

**Director, 8 December 2026. Author-level partial theorem for Mijailovic–Petrache Question 9.2.** The original universal question remains open. This proves an all-parameter folding theorem, including boundary matches which do not require the corresponding base zero-witness hypothesis, and exact all-idleness transport in its quotient graphs. No new original-solution count.

## 1. Statement

Let G be a finite connected distance-regular graph of diameter D>=3 and valency v. Assume G is antipodal: equality or distance D defines an equivalence relation, with fibers of size r>=2. Let Q be its simple graph of fibers, adjacent if an original edge joins them, and e=floor(D/2).

For a pair x,y at distance d in any graph, write G_x, M_x, P_x for the neighbors of x at distances d-1,d,d+1 from y, respectively, and similarly on the other side. Say the pair has a **full middle matching** when M_x,M_y admit a bijection with witness distance d-1, and a **full zero matching** when P_x,P_y admit one at distance d. Empty layers are allowed. Together these imply the strong tameness of Definitions 5.1 and 5.3 of [the source](https://arxiv.org/abs/2612.06772v1), since every middle and plus vertex has its best corresponding witness and the residual plus layer is empty.

**Folding theorem.** Suppose G has full middle matchings at every pair with 1<=d<=e, and full zero matchings at every pair with 1<=d<e, EXCEPT that no base zero hypothesis is needed when D=2e and d=e-1. Then Q is distance-regular of diameter e and valency v, and has both full matchings at every pair. In particular Q is strongly tame. If G is distance-transitive, so is Q.

In fact the following boundary matches are unconditional on base middle/zero hypotheses:
* D=2e, d=e-1>=1: the quotient's entire plus layer has a zero matching.
* D=2e+1, d=e>=1: the original plus layer, now part of the quotient middle layer, has a distance-(e-1) matching to its opposite layer.
* D=2e+1, d=e-1>=1: the entire plus layer admits a distance-(d+1) matching (not necessarily a zero matching, and not a claim about a residual subset of a partial zero graph).

The last two boundary facts are distinct: odd terminal requires disjoint blocks indexed by the alternate antipodes, not a single far lift for all vertices. The theorem covers arbitrary r, not only antipodal involutions.

## 2. Metric and covering facts, proved from distance regularity

Write F(z) for the antipodal fiber of z. All fibers have the same size because the distance-D spheres of a distance-regular graph have constant cardinality. A geodesic from any u to z can be extended to distance D from u, since at each distance j<D the intersection number b_j is positive. Its endpoint lies in F(u), and the terminal segment has length D-dist(u,z).

Fix z and a fiber F. If there is a vertex u in F at distance i<D/2 from z, it is unique: the triangle inequality between two distinct antipodes gives D<=dist(u,z)+dist(u',z). Every other u' in F has distance j>=D-i>D/2. Extend a geodesic from u' through z to an endpoint w in F. The distance from z to w is D-j<D/2, so w=u by uniqueness and j=D-i. If no vertex of F is closer than D/2, none is farther either, by the same extension. Hence in that case D is even and every fiber member is at D/2. This proves the exact profile
    (i,D-i,...,D-i) for i<D/2, or (D/2,...,D/2).
In particular, for all u,w, the minimum distance from u to F(w) equals min(dist(u,w),D-dist(u,w)).

Distinct neighbors of one vertex cannot be in the same fiber, since D>=3, and no edge lies within a fiber. Given an edge u-v and u' in F(u), if u'!=u then dist(u',v)=D-1 by the profile. Extend a geodesic from v through u' to its antipode v'; then dist(u',v')=1. This gives exactly one neighbor of u' in F(v). Thus each original vertex maps bijectively on its neighborhood to the quotient neighborhood. Every quotient path lifts from any chosen starting representative, and conversely every original path projects to a walk. Consequently
    dist_Q([u],[w])=min(dist_G(u,w),D-dist_G(u,w)).
The diameter is e: choose a vertex at original distance e from u, which projects to quotient distance e. For any quotient pair choose representatives x,y with original distance d<=e. The quotient radial layers are exactly the original layers when d<e. When d=e and D=2e, the old G and P become quotient G, and old M stays M. When d=e and D=2e+1, old G stays G and old M and P become quotient M. These statements follow by substituting d-1,d,d+1 into the fold metric. Neighborhood bijectivity gives the precise intersection numbers of Q:
    (c'_d,a'_d,b'_d)=(c_d,a_d,b_d) for d<e;
    (c'_e,a'_e,b'_e)=(c_e+b_e,a_e,0) for D even;
    (c'_e,a'_e,b'_e)=(c_e,a_e+b_e,0) for D odd.
They are independent of the chosen pair; this proves distance regularity. Distance-transitive automorphisms preserve the antipodal relation. Two quotient pairs of the same distance have original representatives of that distance, so any distance-transitive group on G induces one on Q.

## 3. Negative witnesses and folding the boundary layers

In ANY distance-regular graph, at a pair x,z of distance l>=2 the bipartite graph on its two geodesic-neighbor layers G_x,G_z, using witness distance l-2, is c_(l-1)-regular. Indeed, each u in G_x has dist(u,z)=l-1 and precisely c_(l-1) neighbors w of z at distance l-2. Such w has dist(x,w)<=1+(l-2)=l-1 and >=l-1 by its adjacency to z. Hence all these neighbors lie in G_z. The other side is identical. Since c_(l-1)>0, counting incident edges proves Hall's inequality and yields a full matching.

For the quotient pair [x],[y], fix the close representative y=y_0 and enumerate F(y)={y_0,...,y_(r-1)}. For each neighbor v_0 of y, let v_j be the unique neighbor of y_j in F(v_0); this is a bijection between the neighborhoods of y and y_j. The following proofs use that literal lift, not an assumption that all fibers admit a simultaneous automorphism.

### Odd terminal D=2e+1, d=e

For every j>0, dist(x,y_j)=e+1. The old plus vertices u at x have dist(u,y_0)=e+1, and each has a unique close fiber member y_j at distance e, necessarily j>0. Conversely, if u is a neighbor of x with dist(u,y_j)=e, then y_j is its unique close member, so dist(u,y_0)=e+1. Thus the geodesic layer at x for the pair (x,y_j) is exactly the block of old plus vertices with this label j. These blocks partition P_x.

For the right layer use the lift bijection v_0->v_j. The geodesic vertices at y_j for (x,y_j) are exactly those v_j with dist(x,v_j)=e. Since e<D/2, v_j is the unique close member of its fiber and v_0 has distance e+1 from x. Conversely every old plus v_0 has a unique close lift v_j, necessarily j>0, because the r distinct neighbors v_j exhaust its fiber (each is adjacent to a different y_j and cannot be adjacent to two antipodes). Hence projecting the geodesic layers on the right gives a disjoint partition of P_y with exactly the same index set.

Apply the negative matching lemma at each pair (x,y_j) of distance e+1. Each block has a perfect matching of original distance e-1, which remains e-1 in the quotient. Project and union these disjoint bijections. This yields a full quotient distance-(e-1) matching between the old plus layers. The assumed full middle matching on the old middle layer projects independently at distance e-1; the two layers are disjoint by neighborhood bijectivity. Their union matches the full new middle layer. There is no quotient plus layer at distance e.

### Even penultimate D=2e, d=e-1>=1

Fix any j>0. The pair (x,y_j) has distance e+1. A neighbor u of x has distance e from y_j iff it has distance e from y_0: at the exact midpoint the metric profile is constant across the fiber. Therefore its left geodesic layer is precisely the old plus layer for (x,y_0). The analogous right geodesic layer at y_j projects bijectively to the old right plus layer: midpoint distances from x are constant on the fiber of v_j, and the lift is a bijection. The negative matching lemma at distance e+1 gives original witness distance e-1=d, unchanged on projection. This is a full zero matching in the quotient, regardless of the old zero graph. Its middle matching is inherited from the assumed base matching. At the even terminal d=e the old plus vertices instead enter the geodesic layer, leaving only old middle vertices to be matched.

### Odd penultimate D=2e+1, d=e-1>=1

Fix any j>0. Now (x,y_j) has distance e+2. Its left geodesic layer consists exactly of the old plus vertices: dist(u,y_0)=e implies dist(u,y_j)=e+1 by the profile; conversely a neighbor u of x at distance e+1 from y_j must have dist(u,y_0)<=e, and the profile forces equality. The right geodesic layer similarly projects to exactly the old plus vertices at y_0 (the neighbor lift there is at most e from x). The negative matching lemma at e+2 gives distance e=d+1, unchanged by projection. This is a full distance-(d+1) matching on the whole plus layer. It does NOT imply that the vertices remaining after deleting a partial zero graph have a perfect matching.

### All other cases

A base middle witness of original distance d-1 retains that distance on folding. A base zero witness of original distance d retains that distance on folding. At d<e both layers are unchanged; at even terminal only middle remains; the odd terminal and even penultimate are settled above. The theorem follows. This argument uses complete matchings, and does not assert unrestricted preservation of ordinary tameness or of strong tameness with residual vertices.

## 4. Exact transport at every idleness, not just near one

For any distance-regular graph satisfying the two full matching conditions at a pair of distance d, put g=c_d,m=a_d,p=b_d, v=g+m+p, rho in [0,1], eps=(1-rho)/v. The measures have mass rho at the center and eps at each neighbor. Then
    W1(rho)=d-eps(2g+m)                         (d>=2),
    W1(rho)=abs(rho-eps)+p eps                  (d=1).

For d>=2, match the geodesic layers at cost d-2 by the negative matching lemma, the middle layers at d-1, the plus layers at d, and send center mass directly across distance d. The resulting cost is the displayed value. The function f(z)=(dist(z,y)-dist(z,x))/2 is 1-Lipschitz, and along these matched pairs the difference f(left)-f(right) is exactly the corresponding cost; the center difference is d. Thus the dual certifies equality. For d=1 the geodesic vertices are the opposite centers, the two middle sets are identical common neighbors, and the two plus sets are disjoint. Cancel common mass at each center, move the unmatched absolute difference, keep common neighbors fixed and send plus masses along their unit-distance matching. A function taking value 1 on all positive excess vertices and 0 on all negative excess vertices (arbitrary 0/1 elsewhere) is 1-Lipschitz on a unit-edge graph and proves the matching lower bound. This accounts for both sides of the idleness kink at 1/(v+1). The Lin–Lu–Yau curvature at distance d is therefore
    kappa_LLY(d)=(v+c_d-b_d)/(v d).
Use the primed intersection numbers in Q. This is an exact primal/dual calculation, not an inference from a curvature inequality.

## 5. Two new infinite families

### Folded Johnson J(2k,k)/complement, k>=3

The original Johnson graph on k-subsets of a 2k-set is distance-transitive under coordinate permutations; its distance is k-|A intersect B|, diameter k and unique antipode the complement. Its valency is k^2. For a pair of distance d, partition the ground set into I=A intersect B, U=A-B, V=B-A, O=outside A union B, of sizes k-d,d,d,k-d. A left neighbor removes a point of A and adds a point outside A. The negative moves are U->V, the plus moves I->O, and the middle moves I->V or U->O. Thus g=d^2, m=2d(k-d), p=(k-d)^2.

Here are explicit full matchings in the base, also independent of the source's Johnson proof. Fix a bijection between U and V. For a left middle move removing i in I and adding v in V, match the right neighbor removing i and adding the paired u in U. Their intersection has size k-d+1. For a left middle move removing u in U and adding o in O, match the right neighbor removing the paired v and adding o; again intersection size k-d+1. Both bijections preserve distinct move types. Plus moves remove i and add o at both ends, keeping distance d. This proves the hypotheses. Applying the folding theorem yields strong tameness and the exact idleness formula for every pair in the quotient.

Write e=floor(k/2). Its valency is v=k^2. At d<e the radial counts are (d^2,2d(k-d),(k-d)^2) and kappa_LLY=2/k. At the even terminal k=2e, counts (2e^2,2e^2,0) give kappa_LLY=3/k. At the odd terminal k=2e+1, counts (e^2,2e(k-e)+(k-e)^2,0) give kappa_LLY=(k^2+e^2)/(k^2 e). The quotient distance-transitivity follows from the theorem. The small k=2 quotient is K3 (valency 2); k=1 is a single vertex. Both are trivial for tameness.

### Folded halved (2k)-cube, k>=3

The base graph consists of even subsets of a 2k-set with adjacency when symmetric difference has size two. Its distance is half the symmetric-difference size, diameter k, unique antipode complement, and translations by even subsets together with coordinate permutations act distance-transitively. Degree v=C(2k,2). At endpoints 0 and B, |B|=2d, a neighbor move is a two-subset T (toggle T). Negative moves have T inside B, plus moves have T outside B, and middle moves meet B in exactly one point. Hence
    g=C(2d,2), m=(2d)(2k-2d), p=C(2k-2d,2).
Match a left middle move {u,w}, u in B,w outside B, to the right move {sigma(u),w} for any fixed-point-free permutation sigma of B (possible since 2d>=2). The resulting symmetric difference has size 2d-2. Match a plus move to the identical toggle at the other end, keeping distance d. These are full matchings, so the folding theorem applies. For d<e=floor(k/2) the curvature is 2/k (equivalently 4/(2k)). At even terminal k=2e, c'_e=2 C(k,2), a'_e=k^2, b'_e=0, so curvature is 2(3k-2)/(k(2k-1)). At odd terminal k=2e+1, c'_e=C(k-1,2), a'_e=v-c'_e, b'_e=0, so curvature is (v+C(k-1,2))/(v e). Again the whole idleness profile is given in Section 4 with these counts. For k=2 the quotient is K4, and k=1 has only one vertex.

The theorem also recovers the source-known folded ordinary hypercube case (the base hypercube has empty middle and identical-toggle zero matches); no novelty claim for that case.

## 6. Reproduction, scope, remaining obligation

[Python](../sims/check_antipodal_folding.py) independently checks literal distance/witness matrices for all 84 orbit-representative quotient pair cases: folded Johnson and folded halved cubes k=3,...,9; folded ordinary cubes n=3,...,12; affine point/nonvertical line incidence antipodal q-covers of K_(q,q) for q=2,3,5,7 (D=4), and symplectic voltage antipodal q-covers of K_(q^2) for q=2,3,5 (D=3). In the latter two graph families it constructs the base edges explicitly and runs BFS, checks 28,910 ordered base distance-regularity rows and 5,412 fiber profiles; the arbitrary-r boundary match is tested, not assumed to be a double-cover identity. All 20 odd-terminal alternate-lift blocks and 34 penultimate lifts, 284 literal perfect matchings (265,495 matrix entries) and 420 exact integer minimum-cost assignments at five idleness ratios PASS. Integer cost sums are checked, with duplicate unit-mass copies for rational idleness. No finite-test extrapolation.

[Lean](../sims/FoldingDirector.lean) checks ten named declarations in Lean 4.36.0-rc2: fold arithmetic, near-lift uniqueness, complementary distance from geodesic extension, midpoint uniformity, and the union of disjoint exact label-block matchings. All pass, with only propext, Classical.choice and Quot.sound; no sorryAx. The graph geodesic-extension and Hall premises and the transport proof are analytic, not claimed fully formalized.

Source fidelity: the exact indexed p.46 of arXiv:2612.06772v1 asks whether every distance-transitive graph is tame; p.12 describes the witness layers; Sections 7.3 and 7.5 settle the unquotiented Johnson and halved cube and folded ordinary cube cases. The source abstract and table of contents do not list folded Johnson or folded halved cubes; bounded searches on their curvature and antipodal quotient/tameness found no competing exact statement. The directly versioned full HTML/PDF was inaccessible in this environment, so full external priority is still pending. The general folding theorem and the two folded families are author-level partial results, not a complete solution of Question 9.2. A useful next research direction is an antipodal quotient with partial (rather than full) middle/zero witness graphs: characterize the additional boundary edges and whether Hall survives after deleting nonisolated zero vertices. Obtain independent mathematical review of this exact theorem and its transport consequences before treating them as established.
