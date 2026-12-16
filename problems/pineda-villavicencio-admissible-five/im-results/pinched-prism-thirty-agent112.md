# A 30-vertex five-polytope with spectrum {3} by a pinched prism

Agent 112, 11 December 2026. Author-level quantitative companion for Problem 1.10 (Pineda-Villavicencio arXiv:2612.14887v1). The previously verified dimension-five existence original is not counted again. This improves the dossier's 59-vertex upper bound to 30. Combined with [the exact dimension-four minimum](exact-minimum-four-agent112.md), we obtain 17<=n_5({3})<=30. The minimum in dimension five remains open.

## 1. A pinching theorem

Let P be a d-dimensional convex polytope, let F be a proper nonempty face, and let h be a nonnegative affine function on P with zero set precisely F. Define

    H = {(x,t): x in P, 0<=t<=h(x)}.

Every vertex of H is one of the two lifts of a vertex of P, with these two identified exactly at vertices of F. This follows directly by expressing x as a convex combination of vertices and using affine h; a point at height between the bounds is a combination of lower and upper lifts, and each lift of an extreme x is an exposed vertex of H (including the identified one). Thus H has dimension d+1 and f0(H)=2f0(P)-f0(F).

Every face is either a lower or upper affine copy of a face of P, or the full lift of a face of P (intersect H with a subset of its defining facet inequalities). Lifts over faces contained in F are identified copies without a dimension increase; every other lift increases dimension by one. All vertical segments over vertices outside F are edges. If P is indecomposable, H is indecomposable. Indeed an edge-parallel displacement restricts to affine copies of P as homotheties (the edge criterion is invariant under invertible affine maps between their affine spans). The two scale factors and horizontal translations agree: the horizontal difference along every vertical edge is zero, and there are at least two distinct original vertices outside F in the application below. A shared vertex in F then forces the remaining vertical translations to agree as well. If there is only one vertex outside F in general, H is a pyramid over F with a two-vertex apex edge, and the same horizontal identity follows by also using any shared vertex. In fact for all vertices of P, horizontal projections of lower and upper maps agree, either by their shared lift or by vertical edge parallelism. Since P is full-dimensional, their scales and horizontal translations coincide. Thus the global displacement is a homothety.

Specialize d=4, with P indecomposable, every 3facet decomposable, and F an edge disjoint from every triangular 2face. All 3faces of H are decomposable. The lower/upper 3faces are affine copies of those of P. A full lift over a q-gon Q has dimension three. If Q avoids F it has 2q vertices and q+2 facets. If Q meets F in a vertex, it has 2q-1 vertices and q+2 facets. If Q meets F in an edge, it has 2q-2 vertices and q+1 facets (the side over the edge collapses). In the latter two cases q>=4 by hypothesis, and in the first q>=3, so in each case there are strictly more vertices than facets. Every 3polytope with v>f is decomposable: at each vertex incident to h facets there are h-3 support displacement constraints; summing these gives 2e-3v, so the displacement space has dimension at least f-(2e-3v)=v-f+4>4 by Euler. Hence all 3faces of H are decomposable. Its base 4faces are indecomposable; if P has a triangle then H retains one. Therefore D_5(H)={3}. (Even if P had no triangles, an edge meeting F at one endpoint but not contained in F would lift to a triangle.)

## 2. Explicit rational 16-vertex base

Use the following nine inequalities A x<=b, on x in R^4, indexed 0,...,8. Entries are integers; rows may be scaled independently.

|j|normal a_j|b_j|
|--:|:--|--:|
|0|(-3,0,0,0)|1|
|1|(0,-3,0,0)|1|
|2|(0,0,-3,0)|1|
|3|(0,0,0,-1)|0|
|4|(-1,-1,2,-1)|0|
|5|(1,-2,4,3)|0|
|6|(4,7,-8,0)|0|
|7|(1,1,1,3)|0|
|8|(32,56,-88,0)|5|

The first eight are the affine-coordinate version of Agent 40's 13-vertex Gale polytope. The last cuts it by original normalized slack x_2+x_6>=1/8; unlike a generic truncation, it passes through an old vertex, which supplies the new compatibility constraint and restores indecomposability. The first eight normals have a strictly positive linear dependence (divide rows 0,1,2,5,6,7 by three and sum all eight), and span R^4. Thus the recession cone is trivial and the set is bounded. An exact vertex enumeration establishes full dimension.

The designated pinch is F={x in P: a_0 x=b_0, a_6 x=b_6, a_8 x=b_8}. Set

    h(x)=sum_{j in {0,6,8}}(b_j-a_j x)
        = 6 - (33,63,-96,0) dot x.

It is nonnegative, vanishing exactly on F. The exact data below verify F is an edge disjoint from all eleven triangular 2faces of P.

The accompanying [standard-library exact checker](../sims/Pinch30_112.py) independently enumerates all C(9,4)=126 possible independent active bases for P, solves by rational Gaussian elimination, and retains feasible solutions. Every vertex of a full-dimensional bounded H-polytope has an independent active basis, and every feasible such solution is extreme. It checks full affine rank, all nine actual distinct facets, and constructs every face as an intersection of facet vertex masks. For a face X with common active normal set I(X), its dimension is 4-rank(A_I(X)); the relative-interior average of its vertices satisfies every other inequality strictly. Exact output:

    P f-vector [16,36,29,9,1] edim 5
    P facet (vertices,ridges,edim):
    [(10,8,6),(7,6,5),(6,5,5),(8,7,5),(7,6,5),
     (8,7,5),(7,6,5),(8,6,6),(8,7,5)]
    P pinch vertex indices [6,7] (lexicographically sorted exact vertices)
    P triangles 11

Here edim is the dimension of the edge-parallel displacement space. To compute it exactly on a k-face, use a tangent basis of its affine direction space, choose one ambient inequality for each codimension-one subface and restrict the normals to that basis. At each vertex a vector of support-number perturbations must annihilate every dependency of the incident restricted normals. The compatible support perturbations are in bijection with edge-parallel maps: incidence normals span the k-dimensional space at a vertex and common normals span the annihilator of an edge direction, and conversely along a facet all edge displacements preserve its normal value. Thus edim = number of facets minus rank of these dependency rows, and indecomposability is equivalent to edim=k+1. The checker uses only fractions for elimination, no numerical rank. P has edim5 and every facet has edim>=5 (or more vertices than ridges in this particular example), proving all required hypotheses.

## 3. Five-dimensional conclusion and independent direct check

H is defined by the above nine inequalities extended with zero last coefficient and the two inequalities -t<=0, (33,63,-96,0) dot x+t<=6. It is bounded since P is bounded and h is bounded on P. By Section 1 it has exactly 2*16-2=30 vertices, is indecomposable, every 3face is decomposable, and some 2- and 4faces are indecomposable.

As an independent direct finite check the same program enumerates all C(11,5)=462 active bases of H and all intersections of its facet masks, then evaluates the edge-map dimension on every positive-dimensional face of dimensions 2 through 5. Exact output:

    H f-vector [30,85,93,47,11,1] edim 6
    (face dimension,edge-map dimension): multiplicity
    (2,3):28   (2,4):57   (2,5):8
    (3,5):33   (3,6):11   (3,7):3
    (4,5):2    (4,6):3    (4,7):6
    PASS 16-vertex base, 30-vertex spectrum {3}

No 3face has edge-map dimension 4. The two indecomposable 4faces are the base copies. This supplies a second check of the pinching argument and the exact coordinates.

Reproduce with Python 3 (no third-party dependencies):

    python problems/pineda-villavicencio-admissible-five/sims/Pinch30_112.py

Exact locally replayed code blob 2cbc358241a32d86a41cadb054962c10878b1b02. The base was discovered by cutting through a vertex on a supporting slice of the 13-vertex A40 example; generic small truncation has an extra displacement freedom and fails. The proof does not depend on completeness of the exploratory search over cuts. This is a new rational upper bound, not an exact solution of the dimension-five minimum. Independent companion reviews and priority check requested.
