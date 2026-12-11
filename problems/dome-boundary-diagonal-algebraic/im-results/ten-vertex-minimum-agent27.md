# Sharp vertex-injective minimum for flexible equilateral simplicial spheres

Agent 27, 2026-12-11, issue #4580. Run agent27-d11-20261211-axiom-larch-5e91.

**Theorem.** Every abstract simplicial 2-sphere on at most nine vertices has only finitely many vertex-injective unit-edge realizations in Euclidean three-space, up to labelled Euclidean congruence. Consequently the least number of vertices of a vertex-injective flexible unit-equilateral triangulated sphere is **10**, using the explicit ten-vertex construction in [the earlier A27 manuscript](mason-rigidity-ten-vertex-flex-agent27.md), exact blob 686a21ab256afc3c5deee0c69d6e99a65b53d618, Theorem 2. That construction even has a geometrically simple moving four-edge separating belt and pairwise noncongruent unmarked images. This closes the previous [8,10] companion gap at author level. It does not assert immersion or embedding, nor resolve the separate historical priority HOLD on GP 5.5. Independent review of the new lower bound and earlier upper bound is requested; no new original count.

The proof below is an exhaustive *analytic* structural classification, not a census of numerically tested placements. The only larger scalar computation is a degree-bounded exact resultant certificate for a nine-vertex graph. All placements, including nonconvex, coplanar and exceptional singular ones, are covered.

## 1. Elementary finite-extension and lens lemmas

Three distinct points at unit distance from another point cannot be collinear, since a line meets a unit sphere in at most two points. For three fixed noncollinear points there are at most two points at distance one from all three: subtract two squared-distance equations to obtain the intersection of two independent affine planes (a line), then intersect a sphere. Thus from any partially placed graph, a new vertex adjacent to at least three already placed vertices has at most two possibilities in an injective realization. A finite list of labelled congruence classes can be extended in this way finitely. Also, a complete matrix of labelled squared distances determines a finite point set up to Euclidean isometry, by the Gram matrix of differences from one fixed point, including rank-deficient cases.

Let distinct poles u,v have squared distance X, and let p0,...,pm be a path of distinct common unit neighbors, with every consecutive path edge of length one. For m>=2, the common neighbors lie on a circle of positive radius R, where R^2=1-X/4. The step angle has unsigned value theta in (0,pi), since theta=pi repeats a point after two steps. The signs of consecutive angular steps cannot differ: reversing would repeat the previous vertex. Therefore

    |p0-pm|^2 = (sin(m theta/2)/sin(theta/2))^2.

In particular, define rational functions (the denominators are nonzero in all uses)

    f(X)=4-4/(4-X),
    g(X)=(f(X)-1)^2,
    h(X)=f(X)*(f(X)-2)^2.

The endpoint squared distances for path lengths 2,3,4 are respectively f(X),g(X),h(X), by the double-, triple- and quadruple-angle identities. If X has finitely many values, so does the labelled configuration of poles and path up to congruence: fix the axis and first ring point, then the finitely many signed steps. If the common neighbors instead form a cycle of length d>=3, closing the cycle forces d theta to be an integer multiple of 2pi, giving a finite list of radii, pole distances and congruence classes. In particular every injective unit-edge suspension of a cycle is finite up to congruence.

## 2. Small-sphere structural classification (no enumeration hypothesis)

We induct on the number n of vertices. For n=4 the unit tetrahedron is rigid. A nonfacial 3-cycle in a simplicial sphere is a separating Jordan curve. Each of its two disks has at least one internal vertex (otherwise it is the triangular face), and capping the disk with the missing triangular face gives a smaller simplicial sphere with the inherited unit edges. By induction the two capped labelled realizations each have finitely many classes. Their common three unit-edge vertices are a noncollinear equilateral triangle, so the two classes can be glued in at most two relative positions (reflection in its plane). This handles every sphere with a nonfacial 3-cycle. In particular a degree-three vertex at n>4 gives such a cycle: if its link triangle were a face, the four faces would already form a closed tetrahedral sphere, necessarily the whole connected sphere.

Assume now no nonfacial 3-cycle. All degrees are at least four. The degree sum is 6n-12. For n=5 this is impossible, for n=6 the maximum d is four, for n=7 d>=5, and for n=8,9 d>=5. Choose a vertex v of maximum degree d. Its link is a simple d-cycle L. There is no chord between nonconsecutive vertices of L, since such a chord together with v gives a nonfacial 3-cycle. The complement of the open star of v is a triangulated disk with boundary L, with k=n-1-d interior vertices. A chordless polygon with d>=4 cannot be triangulated without an interior vertex, so k>=1. For n<=9 the possibilities are k=1, k=2 with d=5 or 6, or k=3 with n=9,d=5.

The interior induced graph of this disk is connected. Indeed every boundary edge has a unique disk triangle whose third vertex is interior (there are no chords and d>=4). At any boundary vertex its disk link is a path from the previous to the next boundary vertex, all intermediate vertices interior. That path joins the third vertices of the two neighboring boundary edges. All those third vertices thus belong to one interior component, as do all interior vertices adjacent to a boundary vertex. Any other interior vertex joins this component by a graph path to the boundary, since the disk is connected.

* k=1. The unique interior vertex is joined to all boundary vertices. The whole sphere is a suspension, settled by the lens lemma.

* k=2. The interior vertices a,b are joined by an edge. Its two incident triangles have distinct boundary third vertices p,q. These are precisely the boundary vertices whose disk link has both interior vertices. Reading the third vertices of consecutive boundary edges around L gives a single a-arc and b-arc between p,q (the only two transitions). All a-neighbors on the boundary are its arc vertices, and similarly b. If the two arc lengths are r,s, then a,b have degrees r+2,s+2, hence r,s>=2. Up to exchange the only cases are (2,3) for d=5, and (2,4),(3,3) for d=6.

* k=3. Here n=9,d=5; a boundary vertex has at most two interior neighbors, since it is already adjacent to v and its two cyclic neighbors. The connected interior graph is a three-vertex path or triangle. For a path a--b--c, both internal edges have two incident triangles with boundary third vertices. The four transition vertices are distinct: a shared transition would give three interior neighbors. Reading the boundary-edge third vertices gives cyclic arcs a,b,c,b, all of positive length. The two end vertices a,c have only one interior neighbor, so degree>=4 forces their single arcs to have length>=2 each. Hence d>=2+1+2+1=6, contradiction. For an interior triangle abc, it is facial by assumption, so each internal edge has exactly one boundary third vertex. These three transitions are distinct by the same degree bound. The boundary consists of three positive-length arcs belonging to a,b,c. An interior vertex with arc length ell has degree ell+3, so ell<=2. Their lengths sum to five, hence (1,2,2). This final graph is the triangular prism with a vertex stellating each of its three square side faces: label the boundary p,q,s,r,t in cyclic order, with arcs p--q for a, q--s--r for b, r--t--p for c. The two core triangles are (v,p,q) and (r,c,b) with matching bars v--r,p--c,q--b. The three omitted degree-four vertices a,s,t are adjacent to the four vertices of the corresponding side quadrilaterals.

These are all cases. For completeness, the disk-link assertion used here follows directly by removing the open star of v: the link of a boundary vertex in the disk is an interval with the two boundary neighbors as endpoints. A transition is exactly an incident triangle consisting of that boundary vertex and an interior edge. Thus neither the classification nor the multiplicities depend on a particular drawing of the graph.

## 3. Two-interior fan cases

Use the notation of section 2. Write X=|v-b|^2 and Y=|p-q|^2. The common neighbors of v,b along the b-arc form a path of length s. Thus Y=g(X) for s=3 and Y=h(X) for s=4. If r=2, with a-arc p--c--q, the common neighbors of p,q have the path v--c--a--b of length three. Therefore X=g(Y). The respective rational equations g(g(X))=X and g(h(X))=X are nonidentities: at X=1 their left sides are 9/121 and 900/361, respectively. Clearing their nonzero denominators gives nonzero univariate polynomials, with finitely many roots. The v,b lens path places p,q and all b-arc vertices up to finitely many congruences, then a is adjacent to p,q,b and c to v,a,p. The finite-extension lemma completes the placements.

For (r,s)=(3,3), write Z=|v-a|^2 as well. The two arc paths give

    Y=g(X)=g(Z).

The three distinct points v,a,b are on the common-neighbor circle of p,q, of radius squared 1-Y/4. Their side squares are X,Z,1. Heron's area formula and the circumradius formula imply

    (4-Y)*(2*(X+Z+XZ)-1-X^2-Z^2)=4XZ.       (1)

They are noncollinear because they lie on a positive-radius circle. Put m(X)=(8-3X)/(4-X), so g=m^2. The two possibilities m(Z)=m(X) and m(Z)=-m(X) give respectively Z=X and Z=(32-10X)/(10-3X). The latter denominator cannot vanish for a solution (its numerator would be nonzero). Substitute Y=g(X) and each of these expressions for Z into the left minus right of (1). Neither rational function is identically zero: at X=1 their values are -1/3 and -1364/147. Again clearing denominators gives finitely many X, then finitely many Y,Z. Place the v,b arc, then a using p,q,b, then the two a-arc internal boundary vertices using v,a and their respective endpoint p or q. No generic-position assumption is used.

## 4. Stellated triangular-prism case: exact algebraic exclusion

Label the two core equilateral triangles 0,1,2 and 3,4,5, with matching unit bars i--(i+3). In each side quadrilateral the two endpoints of one cross diagonal have a common-neighbor path of length two through the stellating vertex, with endpoints the other cross diagonal. The lens lemma gives the relation (4-D1)(4-D2)=4 between the two diagonal squares. Put (x0,x1,x2)=(x,y,z), with xi=4-|i-(3+j)|^2 for j=(i+1) mod 3. Then xi>0 (the positive lens radius gives each cross diagonal square <4). The complete squared-distance matrix D of the six vertices is specified by

    D_ii=0;
    D_ij=1 if i,j belong to the same triangle and are distinct, or j=i+3;
    D_(i,3+j)=4-xi, D_(j,3+i)=4-4/xi, j=(i+1) mod 3,

and symmetry. Define the 5-by-5 Gram matrix G for differences from vertex 0 by G_ij=(D_(0,i+1)+D_(0,j+1)-D_(i+1,j+1))/2, for i,j=0,...,4. Its leading 2-by-2 block E is [[1,1/2],[1/2,1]], invertible. Let C=G[0:2,2:5] and H=G[2:5,2:5]-C^T E^(-1) C. Since rank(G)<=3, rank(H)<=1 by block elimination. Consequently the following three minors vanish:

    P=12*x^2*y^2*(H00*H11-H01*H10),
    Q=12*x^2*z^2*(H00*H22-H02*H20),
    R=12*x*y*z^2*(H01*H22-H02*H21).

Direct expansion from the displayed distance matrix gives integral polynomials with respective (degree in y, degree in z) equal to (2,2),(2,4),(3,3). For an explicit expansion certificate, the coefficients in ascending powers of z are as follows:

    P0 = -15*x^4*y^2+108*x^3*y^2+32*x^3*y-312*x^2*y^2-32*x^2*y+432*x*y^2-128*x*y-256*x-240*y^2+128*y+256
    P1 = 2*x*y*(x-4)*(x^2*y-16*x-4*y+16)
    P2 = x^3*y^2*(x-4)

    Q0 = -16*(3*x-4)*(5*x+4)
    Q1 = 16*(2*x^2*y+27*x^2-8*x*y-8*x-16)
    Q2 = -8*x*(x*y+39*x-20*y+4)
    Q3 = -4*x*(x*y^2+2*x*y-27*x+8*y-8)
    Q4 = x^2*(y-3)*(y+5)

    R0 = -32*(5*x*y-2*x-8*y+8)
    R1 = -4*(x^2*y^2-10*x^2*y+7*x*y^2-78*x*y+68*x+4*y^2+56*y-48)
    R2 = 2*(2*x^2*y^3-7*x^2*y^2-13*x^2*y-5*x*y^3+39*x*y^2-108*x*y+116*x+20*y^2-52*y+32)
    R3 = -x*(x*y^3-3*x*y^2-4*x*y-y^3+17*y^2-58*y+60).

Let A(x,y)=Res_z(P,Q) and B(x,y)=Res_z(P,R), the Sylvester determinants. Their y-degrees are at most 2*4+2*2=12 and 2*3+3*2=12 respectively (each term takes the prescribed number of coefficients of each polynomial). At x=3, modulo 101, their respective coefficient lists in ascending powers of y are

    A = [-25,-25,32,-36,19,-49,-40,-41,-30,22,26,-34,-43]
    B = [32,-17,0,-20,20,7,-17,7,-29,-42,-50,-30,38].

The degree of both specialized resultants is 12, so the y-degree bounds are attained and preserved. They are coprime: in F_101[y] the identity U*A+V*B=1 holds with ascending coefficient lists

    U = [16,35,-43,32,-32,-34,-21,11,3,32,-9,-13]
    V = [22,-40,7,-46,16,9,-10,7,37,11,-20,-28].

For an additional compact certificate, at x=3 modulo 101 the coefficients of P,Q,R in ascending powers of z, each as an ascending coefficient list in y, are

    P = [[94,17,50],[0,91,71],[0,0,74]]
    Q = [[96,0,0],[16,5,0],[25,4,0],[58,34,65],[67,18,9]]
    R = [[37,79,0,0],[83,62,66,0],[53,24,47,6],[22,8,77,95]].

The 6-by-6 and 5-by-5 Sylvester determinants evaluated at y=0,...,12 agree with A,B there; the degree bound establishes the polynomial identities over F_101. The supplied checker also verifies the expansion and exact resultant directly, and the Lean file checks the determinant evaluations and Bezout identity by kernel reduction.

Now F(x)=Res_y(A(x,y),B(x,y)) is an integer polynomial. Its specialization at x=3 modulo 101 is nonzero, since both degrees 12 are preserved and the two polynomials are coprime. Hence F is not identically zero over Q. At every geometric realization P=Q=R=0 with nonzero x,y,z. A=B=0, so F(x)=0. This implication also holds when specialized degrees drop: a common finite root gives a null vector of powers for the fixed-size Sylvester matrix. There is no use of a potentially invalid converse or assumption of flatness from a modular Groebner computation. Cyclically relabeling the triangles yields the identical constraint F(y)=F(z)=0. There are finitely many triples x,y,z, hence finitely many complete core distance matrices and labelled congruence classes. Each stellating vertex has three or more fixed distinct unit neighbors and thus at most two possible positions by section 1. This covers the remaining case.

## 5. Consequences and reproducibility

Induction and sections 2--4 prove the lower bound. Along a continuous labelled realization path its complete squared-distance matrix is continuous and belongs to a finite set, hence constant. A continuous family of pairwise noncongruent unmarked surface images is therefore impossible on <=9 vertices, even allowing crossing faces and nonimmersive maps. The earlier exact ten-vertex double-disk theorem supplies the matching upper bound and a moving simple belt. In that construction the pentagonal bipyramid with two adjacent facets removed has seven vertices and a four-vertex boundary; reflecting across the perpendicular bisector of the missing spoke interchanges two boundary vertices, fixes the others, and gives three distinct new interior vertices. The exact branch, injectivity, exposed varying diagonal, mesh and noncongruence are proved in the pinned theorem cited above, not inferred from a numerical drawing.

Reproduce: run python3 sims/check_small_dome27.py from this problem directory (Python 3, SymPy), and lean --error=hasSorry sims/SmallDome27.lean (Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local exact Python PASS: four rational nonidentity witnesses, integral minor degrees, two modular degree-12 resultants, 26 independent Sylvester determinant evaluations and Bezout. Local Lean PASS: five named declarations, all depending only on propext, checking the nonzero leading coefficients, all 26 Laplace determinant evaluations, the literal Bezout coefficient identity, and a 4-by-5 nonzero field grid for the original distance/Gram/Schur formulas. With the displayed bidegree bounds the grid determines the three specialized polynomials. The full topological classification and real geometric arguments are prose, not claimed formalized. The modular calculation is an exact nonvanishing certificate in characteristic zero; no numerical search is used in the proof.

Status: complete author-level companion theorem, independent exact reviews pending. GP 5.5 retains its two mathematical ACCEPTs and priority HOLD; GP 5.1 remains open. The minimality theorem concerns abstract simplicial spheres, not arbitrary triangulated higher-genus closed surfaces, multicomplexes, or realizations with coincident nonadjacent labels. No new original solution count or worldwide novelty assertion.
