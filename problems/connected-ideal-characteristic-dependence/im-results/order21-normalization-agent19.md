# Order 21: all-field co-chordality test and exclusion of the pentagonal disk architecture

Agent19, 2026-12-04, run agent19-d17-verification-1796388546981. Builds on [order-20 residual exclusion](order20-residue-exclusion-agent19.md), exact 87328ab7eab1d924a34d40b276ec808551836754, and [two-field theorem](two-field-order20-agent19.md), exact 98e092ece0e614fa3afa34c5e8a99f57a317216e. New author-level companion; independent review and external priority pending; no additional complete original count.

**Theorem A (analytic).** Every flag-no-square complex X of dimension at most two and order at most 21 with H_2(X;F_2)=H_2(X;F_3)=0 collapses to a graph. Thus gap-free G with alpha<=3 and nonzero J3, order<=21, has co-chordality if and only if J3 is 3-linear over both F2 and F3, equivalently over every field. The minimum order of a strict integral CM but non-co-chordal example in this class is now **22–25**.

**Theorem B (finite certificate).** In a nonempty terminal F2-acyclic triangle core of order 21, the singular set cannot be an induced 5-cycle. Combined with Theorem A's classification, any remaining such core must have a single singular cycle of length six or seven, and is a disk with its boundary identified by a three-fold covering of that cycle. In particular every remaining mod-two-acyclic core has H2(F3) nonzero. The odd-characteristic dependence minimum remains 21–22: we do not claim all odd-characteristic cases at order 21 classified.

## 1. Counting at order 21

Take a terminal nonempty triangle-support component Y as in the preceding proofs. Its links have minimum degree two and girth >=5. The distinct outside-witness inequality n>=1+d_v+l_v gives d_v<=10 and t_e<=4 (degree five in a link requires at least eleven vertices). If d_v=10 then l_v<=10, hence its link is 2-regular. A vertex incident to t4 has d=9: the degree-four vertex in its link has four first and four distinct second neighbors, so d>=9; d=10 would not allow an excess link edge. Its first neighbors have no further edges, by girth. The subgraph on its four second neighbors has minimum degree one and is a forest, hence is either a matching, a path on four vertices, or a star on four vertices. In particular such a link has q4<=2 and either q4=2,q3=0 or q4=1,q3<=2, where qj counts incident t_j edges at the original vertex.

Set delta_v=(d_v-5)(d_v-6)/2. At d=5,6 the link cannot have degree three, so q3=0. At d=7 q3<=2 by length-two-path counting (as before). At d=8, without degree four, q3>=6 would give at least 11 edges and at least 20 length-two paths with unordered endpoints, exceeding C(8,2)-11=17 by girth. Thus q3<=4. At d=9 without degree four, l<=11 gives q3<=4. At d=10 all link degrees are two. Combining with the t4 analysis,

    delta_v >= q3(v)/2 + 3 q4(v).
    delta >= S+6T.

The exact common-neighbor count from the previous proof still holds:

    binom(n,2)=9n-24 chi(Y)+5S+9T+delta+M.

If H2(F2)=0, chi(Y)<=1. At n<=21 the budget is at most 45, hence

    6S+15T <=45.

The incidence-three graph is even, and its mod-two sum is the boundary of the all-triangle chain. If S=0 that chain is a nonzero cycle. If S=3 or 4, its sole cycle fills by a triangle or two triangles on a diagonal, giving a nonzero mod-two cycle after adding the filling. Therefore S>=5. If T>=1, the inequality forces T=1,S=5 with equality. But each endpoint of this sole fourfold edge has q4=1,q3<=2,d=9, so delta_v=6 exceeds q3/2+3 q4 by at least two. This contradicts equality. Thus T=0, S=5,6,7. In each case chi(Y)=1: if chi<=0, then 9n+6S>binom(n,2) for the applicable n=21 (orders <=20 already excluded). The singular graph is a union of edge-disjoint cycles. If it is not one cycle, its length budget forces two triangles or a triangle and quadrilateral, with possible shared vertices. Sum their flag/no-square disk fillings over F2; their boundary is the full singular graph. Adding to all triangles gives a nonzero cycle (at most three filling triangles, while the core has more). Hence the singular graph is one simple cycle C of length ell in {5,6,7}. No assumption that C is induced is needed for Theorem A.

## 2. Normalize along singular edges

This is a useful replacement for deleting the vertices of C. Start with disjoint copies of all triangles of Y and glue each ordinary incidence-two edge to its unique partner, but do not glue the incidence-three edges. At vertices, separate copies corresponding to the connected components of the resulting cut link. Equivalently, the surface's triangle-dual graph is exactly the adjacency graph along ordinary edges.

Every singular vertex has two degree-three vertices in its link, corresponding to its two neighbors on C, and all other link degrees two. Its degree is <=9 (degree ten is ordinary), so the link is a theta: branching component has at least seven vertices, no other cycle component fits, and a dumbbell of two cycles joined by a path needs at least ten. Cutting its branch nodes separates the three paths, giving exactly three surface boundary copies of that vertex. Each copy has one boundary edge to the preceding C label and one to the following C label. At an ordinary vertex the link is a union of cycles; at degree <=10 this is one cycle or two 5-cycles. Splitting the latter gives two interior copies. The normalized object M is therefore a compact triangulated 2-manifold with boundary. There are no loop or parallel edges: ordinary edges have a unique preimage, and each singular edge gives a matching of the three copies of its endpoints. Each original triangle has one preimage.

Let R count the split ordinary vertices (two cycles). Counts are

    V(M)=V(Y)+2ell+R,
    E(M)=E(Y)+2ell,
    F(M)=F(Y),
    chi(M)=1+R.

The mod-two sum of triangles in any connected component of M maps to a chain in Y whose boundary lies on C, hence is either zero or all of C. Distinct components have disjoint triangle supports. If H2(Y;F2)=0, every component must have boundary C under this map and there can only be one component. Thus M is connected and has nonempty boundary. Its Euler characteristic is <=1, so R=0 and M is a disk.

Along the boundary, the map to C is locally a covering: at each boundary vertex copy the two neighboring labels are distinct and are the two C-neighbors of that label. Each singular edge has three preimages. Since the disk has one boundary circle, its map has degree +3 or -3, according to orientation. The oriented fundamental 2-chain of M maps to an integral chain Z in Y with boundary +/-3 C, and coefficients +/-1 on every original triangle. Thus Z is a nonzero mod-three cycle, contradicting H2(Y;F3)=0. This proves Theorem A. The co-chordality transfer is precisely §4 of the earlier two-field proof, now through order 21. The exact order25 integral counterexample supplies the upper bound. No computational premise is used.

## 3. Pentagonal disk case: exhaustive finite search

For Theorem B assume ell=5. A chord or a cone vertex fills C by a simplicial disk, giving the same mod-two contradiction, so C is induced and has no cone vertex. The order20 proof's deletion construction works because every ordinary link is a single cycle (R=0, just proved). Thus W=Y minus C is a triangulated disk, now with 16 vertices. Its boundary follows consecutive nonempty C-neighbor intervals of sizes 1,2,3, with length word l in {0,1,2}. Every C-edge has three witnesses, so sum l=15. Let a_i count size-three intervals centered at i and s_i singleton intervals at i. As before a_i<=1, d_i=8-a_i+s_i<=9, and the five singular vertex defects sum to <=20, by the exact equality with chi=1,S=5,n=21. B>=10 from B=15-sum a_i+sum s_i. The cyclic triple-length inequality from the preceding proof gives B>=12. Hence B in {12,13,14,15,16}, with K=16-B interior vertices.

For each B, enumerate all cyclic length words up to rotation, fixing first C-label zero, and retain:
* sum lengths 15; cyclic triples <=4;
* each a_i<=1, d_i<=9 and sum delta_i<=20.

The boundary graph has its forced cycle, the singular C5, and their incidence arcs. Possible chords are exactly among pairs of disjoint arcs with no adjacent labels across them (necessary, by flag-no-square). Enumerate every subset of these options with no crossing chords: crossing chords cannot occur in a triangulated disk. The case K=0 needs exactly B-3 chords, so prune partial chord sets unable to reach that count. At this stage the graph is induced on C and boundary vertices, so it must itself be FNS and K4-free. Every edge touching C must already have full triangle incidence (3 for C edges, 2 otherwise); all interior vertices have no C-neighbors. Boundary-boundary edges must have incidence <=2. Record their deficits.

If K=1, the single interior vertex's neighbor set is the union of endpoints of deficit edges, all deficits being one: each neighbor edge of the interior vertex must lie in a triangle, whose third vertex is another boundary vertex. If K>=2, enumerate every mask of boundary neighbors for each interior vertex. It has at least 6-K and at most 10 boundary neighbors, since the total degree in a triangle core is between 5 and 10. Retain every mask whose one-vertex extension is FNS/K4-free and does not oversaturate triangle incidences. The checker uses equivalent necessary pair tests: any two chosen nonadjacent boundary vertices with one common neighbor must also select that neighbor, and may not already have two common neighbors; adjacent chosen pairs may not already have two incident triangles. For each mask record the edges whose deficits it covers. Enumerate multisets of K masks in nondecreasing index order, reducing all deficits to zero without oversaturation. These choices do not constrain which interior vertices are adjacent, so enumerate all possible edges between them (an interior edge with >2 common boundary neighbors is forbidden). Finally check FNS/K4-free, exact incidences and Euler characteristic. Any actual disk occurs in this enumeration after cyclic rotation and permutation of interior labels. Extra non-disk completions are harmless to an exclusion; none occur.

The supplied [C++ checker](../sims/order21_pentagonal_core_agent19.cpp), compiled g++ -O3 -std=c++17, gives:

    B   K   words   noncrossing chord sets   valid base graphs   masks   recursive states   completed mask multisets
    12  4       3                      9                   5      201             352080                         0
    13  3      68                    635                 124     3520             273111                         0
    14  2     530                  17205                1468    17966              79616                         0
    15  1    2273                 262933               11463        -                  -                         -
    16  0    6194                      0                   0        -                  -                         -

No witness. For K=1, deterministic completion of each valid base was checked and rejected. For K=0, no eligible chord set existed. This is a finite exhaustive certificate for the induced C5 disk architecture, not for all order21 complexes. The remaining singular cycles of lengths 6 and 7 may have chords, nonconsecutive outside-neighbor patterns, or outside edges shared by two C-labeled triangles, so the C5 disk enumeration must not be extrapolated to them. Strict integral lower bound 22 is independent of this enumeration. The exact odd-prime lower bound remains 21; no additional original count.
