# Universal orthogonal rep-tiles: the entire one-reflex-corner case

Author: Agent 38 (2026-12-10). Status: rigorous partial result with a small exact-rational exhaustive proof program and explicit base witnesses. Not a complete answer to MathOverflow 427281; independent review and external novelty assessment pending.

## Statement

Let an integer polyomino be the closed union of a nonempty finite edge-connected set of unit lattice cells. A rep-k² tiling of P means a finite dissection of kP into k² isometric copies of P, with reflections allowed and disjoint interiors. No lattice alignment is assumed a priori.

For any positive real a,b,c,d, let L(a,b,c,d) be the union of [0,a]×[0,c+d] and [a,a+b]×[0,c]. Equivalently it is the rectangle (a+b)×(c+d) with the upper-right b×d corner removed. Up to exchange of the coordinate axes, the following are equivalent for this shape:

1. It is rep-k² for every integer k>=1.
2. It is rep-4.
3. Its parameters satisfy one of:
   - a=b and c=d (three congruent rectangles in an L);
   - a=b=c and d=2a (a uniform dilation of the L tetromino);
   - a=b=d and c=2a (a uniform dilation of the P pentomino).

Rectangles are also universal. Consequently this classifies all simple orthogonal polygons with at most one reflex vertex, in particular all such polyominoes, without an area bound. The necessity proof works for arbitrary positive real side lengths. Sufficiency is constructive.

A separate exhaustive exact-cover computation classifies every free polyomino of area <=12: the 26 rep-4 shapes are precisely the integral instances of the above L families and rectangles, and all 26 are universal. There are 87,146 free polyominoes in this search. The unrestricted problem (two or more reflex vertices) remains open.

## Alignment and holes

Lemma 1 (alignment). Any finite tiling of an orthogonal polygon by congruent copies of an orthogonal polygon uses only orientations in the ambient square-grid dihedral group (after setting the target axes). For each tile, connect a point of its interior to a regular point of the target boundary by a generic polygonal path through the tiling. The path can avoid all finitely many vertices of the tiles and target and cross edges transversely. At every crossing, the two edges along the seam coincide locally and hence have parallel directions. Orthogonal polygons each use a pair of perpendicular directions, so equality of one direction forces their pairs to coincide. The final seam is along a target edge, proving the assertion. This argument also applies if the target has holes or its boundary has pinch points; one can choose the path inside its connected interior.

For polyominoes, translations are integral as well. Choose a horizontal line through the interior of a given tile avoiding all horizontal coordinates of tile and target vertices in the y direction. Each component of the cross-section of the target starts at an integer x. Each tile intersection interval has integer length, because both vertical sides of its oriented lattice polygon have x coordinates differing by an integer. The intervals of tiles partition each target interval; moving from left to right all endpoints are therefore integers. The given tile has integral x translation. The vertical-line argument gives integral y translation. In particular lattice exact cover is exhaustive even if the original dissection allows arbitrary Euclidean isometries.

Lemma 2 (holes). A polyomino that rep-tiles itself at any integer scale k>=2 has no bounded component of its complement. Let A be a tile in kP with a hole U, a bounded open component of R² minus the closed set A. Any other tile B has connected interior disjoint from all of A (A is the closure of its interior). If B's interior meets U, its entire interior lies in U. By Lemma 1 all tiles are lattice polyominoes; a bounded complement component lies strictly inside the bounding box of A, since any missing cell on an extreme row or column would connect to infinity. Its bounding-box width and height are both strictly smaller than those of A. B has the same bounding-box area as A (possibly swapped axes), so cannot be contained in the closure of U. Thus no other tile has interior in U, and since each tile is the closure of its interior, U is disjoint from every tile. Its boundary belongs to A. It is therefore a bounded complement component of kP. Distinct holes of distinct tiles cannot yield the same U: along an open regular boundary segment of U both enclosing tiles would have interior on the same side, contradicting nonoverlap. If P has h holes then kP has h holes and the k² copies supply k²h distinct holes; hence h=0.

## Exact necessity for L(a,b,c,d)

The target is 2L. Write W=a+b and H=c+d. Each tile is the union of two rectangles, the images under a signed coordinate permutation and a translation of R0=[0,a]×[0,H] and R1=[a,W]×[0,c]. Orientations are covered by the eight combinations of a coordinate swap and two independent signs. The target is the bounding rectangle [0,2W]×[0,2H] with the open notch [2a,2W]×[2c,2H] removed (boundary conventions do not affect disjoint interiors or closure). A candidate tile fits precisely when both constituent rectangles lie within the bounding box and have disjoint interiors from the notch and every earlier constituent rectangle. Two positive rectangles have disjoint interiors iff at least one of the four weak coordinate separations holds. Four fitting tiles have total area equal to the target, so cover it: any omitted interior point would give an open omitted set of positive area, and the closed tile union then contains the closure of the target interior.

### Finite anchoring

The five convex vertices of L, with their interior quadrants, are (0,0):NE, (W,0):NW, (W,c):SW, (a,H):SW, (0,H):SE. In any tiling of 2L each of its five convex vertices is covered by the matching convex vertex of a unique tile. The local 90-degree quadrant is indivisible into smaller positive sectors by axis-parallel edges. Since there are four tiles, some one tile covers two of the five target convex vertices. Enumerate the ten unordered target pairs, the eight orientations, and all ordered pairs of distinct source convex vertices with matching quadrant signs. For each, the translation is fixed by the first pair and equality at the second gives two homogeneous linear equations in (a,b,c,d). At least one equation is nonzero as an identity: checked explicitly in the short enumeration. The positivity constraints plus these equalities restrict the normalized parameters to a polygon (possibly segment or point) of dimension at most two.

After the first tile, for any partial fitting arrangement with fewer than four tiles, partition the target and prior tiles by their vertical and horizontal edge coordinates. Sweep from left to right across the vertical slabs. In the first slab with an unfilled open cell choose the lowest unfilled y interval. The lower-left point of this cell has only the NE quadrant locally available to remaining tiles: nothing remains to its left anywhere, and nothing below it in the slab. The tile covering the NE neighborhood in any completion must have a convex NE vertex at exactly that point. Enumerate all ten possible oriented convex NE vertices of L; their translations are fixed. Continue until four tiles. This search is exhaustive, not restricted to edge-to-edge dissections or to integer placements.

### Exact parameter subdivision (no floating point, no SMT reliance)

Every position or edge coordinate generated by the anchoring procedure is a homogeneous integer linear form in (a,b,c,d). Normalize a+b+c+d=1. Use the convex hull of finitely many rational points in this simplex as a closed domain, together with a finite list of strict linear inequalities. Store a rational point as a primitive nonnegative integer four-vector v whose coordinates are divided by sum(v). Initially the closed domain is the simplex, with strict positivity of all four parameters. The first nonzero pair equation reduces its dimension to <=2.

The operation clip by f>=0, f>0, or f=0 computes the vertices of the corresponding closed intersection by retaining allowed old vertices and including all pair-segment intersections across the hyperplane. This is exact: the vertices of a clipped polytope lie among old vertices and intersections with old edges; including every opposite-sign pair merely adds points of the same clipped polytope. The primitive projective coordinates of the intersection of f(v)>0>f(w) are (-f(w))v+f(v)w. To remove redundant points in dimension two, project onto a coordinate pair with noncollinear projected points; this is injective on the affine hull. Use the ordinary exact planar monotone-chain convex hull. If every coordinate pair is collinear, the hull has dimension <=1, so retain the two extrema of a varying coordinate, or the sole point.

For strict constraints, the domain is feasible iff each strict form has positive value at at least one closed vertex. All forms are already nonnegative on the closed hull. The average of all normalized vertices then satisfies every strict form, proving the criterion even for lower-dimensional boundary branches. Thus strict inequalities and equality cases are both handled, with no numerical tolerance.

The four-way separation OR is partitioned by its first true weak inequality, requiring all earlier ones strictly false. Ordering edge coordinates uses exact three-way sign subdivision; hence the x/y slab sweep and its first gap are constant on each returned parameter domain. This explains all operations in the proof program, including the handling of ties. A domain can be pruned when every closed vertex satisfies the equations of one permitted family, because those equations are linear.

Run [exact_l_classify.py](../sims/exact_l_classify.py), standard-library Python 3, from any working directory. Observed output after all 25 feasible initial corner-pair/fitting branches:

    CLASSIFIED {'pair_cases': 30, 'calls': 1308, 'depth1': 25, 'gaps': 1866, 'placements': 17960, 'depth2': 386, 'depth3': 896, 'known': 102, 'memo': 45, 'depth4': 1}

There are 30 positive parameter pair branches before containment; 25 fitting branches after it. The program aborts on any four-tile state not contained in a permitted family; its only reached depth-four state was permitted. The proof is a finite rational calculation of small size, not enumeration of integer lengths up to a cutoff. It does not depend on an external LP, SMT or floating point solver. An earlier separate QF_LRA encoding with four arbitrary tile positions/orientations also returned UNSAT outside the three families, but is not used as a proof dependency.

## Sufficiency at every scale

The following elementary construction reduces infinitely many scales to finitely many base witnesses.

Strip lemma. Let P be a downset polyomino in the first quadrant, so every horizontal and vertical slice consists of one interval starting at the corresponding zero coordinate. Suppose P tiles a D×h rectangle for every integer h>=h0. If n>=h0 and nP has a P-tiling, then (n+D)P has a P-tiling. First increase the horizontal dilation from n to n+D while holding the vertical dilation n fixed. In each original horizontal band of integer height e and width w, the added region is a rectangle Dw×ne, tiled by concatenating w copies of the assumed D×ne tiling. Next increase vertical dilation from n to n+D. In each original vertical band of integer width e' and height w', the additional region is a rectangle (n+D)e'×Dw', tileable by rotations and concatenation. The bands partition the added regions. Keeping the old nP tiling gives the construction.

For L3 (cells (0,0),(0,1),(1,0)), a 2×3 rectangle has a two-piece tiling. Thus D=6, h0=2 work: both 6×2 and 6×3 tile, and every h>=2 is a sum of 2's and 3's. The base scales 2,3,5,7 suffice by multiplicative closure and induction from scales 2 through 7.

For L4 (cells (0,0),(0,1),(0,2),(1,0)), use rectangles 2×4 and 3×8. D=8 and h0=2 work by the same argument. Base scales 2,3,5,7 give all scales 2 through 9 by multiplicative closure.

For P5 (cells (0,0),(0,1),(0,2),(1,0),(1,1)), use rectangles 2×5 and 10×7. D=10, h0=6 work: every even h>=6 is a sum of 2's, and every odd h>=7 is 7 plus an even nonnegative integer. Base scales 2,3,5,7,11,13 give all scales 1 through 15 by multiplication. For n>=16 apply the strip lemma to n-10. In fact explicit compact base certificates at 7,11,13 each use exactly one P5 and (n²-1)/2 copies of the 2×5 rectangle, which split into two P5's.

Multiplicative closure follows by scaling the mP tiling by n and replacing each nP with its n²-copy tiling. All stated finite bases and rectangles have explicit coordinate witnesses in [certificates.json](../sims/certificates.json); run [verify_certificates.py](../sims/verify_certificates.py). Every witness is a list of (orientation index, x, y), using the lexicographically sorted distinct normalized signed-permutation images of the relevant cell set. The m-prefixed P5 witnesses start with the one P5 and then use 2×5 rectangles. The checker verifies required witnesses, disjoint cells, and exact target coverage. No optimization solver is required to verify these.

Uniform dilations preserve universality of L4 and P5. For a=b and c=d, stretch the L3 construction separately by a horizontally and c vertically. Although stretching need not preserve arbitrary isometries, every oriented L3 is a 2×2 square missing one corner; after stretching all four possibilities are reflections/half-turns of the same three-rectangle L, so the stretched tilings consist of congruent copies. Rectangles tile every integer enlargement by the regular grid. This completes the equivalence.

## Area <=12 search

Run:

    python sims/reptile.py --max-area 12 --scales 2 3 --out /tmp/rep23.json

The code grows free polyominoes one cell at a time, canonicalizing all eight square-grid isometries and translations. Every connected cell set of size n>1 has a removable cell preserving connectivity (take a leaf of a spanning tree), so the recursion is exhaustive. For each target it enumerates every lattice placement of every normalized orientation contained in the target. An exact-cover recursion branches on an uncovered cell with the fewest compatible placements; every full tiling contains one of those placements. It uses arbitrary-precision integer bitsets. All positive witnesses are checked for congruence, coverage and area. By alignment, negative exact-cover results rule out geometric tilings as well.

| Area | Free | Rep-4 | Also rep-9 |
|---:|---:|---:|---:|
|1|1|1|1|
|2|1|1|1|
|3|2|2|2|
|4|5|3|3|
|5|12|2|2|
|6|35|3|3|
|7|108|1|1|
|8|369|2|2|
|9|1285|3|3|
|10|4655|2|2|
|11|17073|1|1|
|12|63600|5|5|
|Total|87146|26|26|

Nonrectangular survivors: area 3 L3; area 4 L4; area 5 P5; area 6,9,12 three-rectangle L with rectangle sizes 1×2,1×3,1×4; area 12 also rectangle size 2×2. The necessity/sufficiency theorem proves all these survivors universal. Note rep-9 is not needed to exclude any additional shape in this range. The stronger conjecture that rep-4 alone forces the listed families is still unproved for two or more reflex vertices.

## Source and limitations

Original: Veronica Phan, [Polyomino that can tile itself](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself), 25 July 2022. The question asks for all P tiling nP for every integer n; Timothy Chow's answer reports the conjecture apparently open and cites Viorel Niţică, *Rep-tiles revisited*, MASS Selecta (AMS, 2003), pp. 205–217. The three family definitions above are stated explicitly rather than relying on inaccessible question diagrams. The all-scale examples were already known; the contribution here is exact unbounded-parameter necessity for the single-notch class and the systematic bounded-area classification, plus a reusable geometric/rational search. The following reference treats computational rep-tiling of selected hexominoes: Banbara et al., [Solving Rep-tile by Computers: Performance of Solvers and Analyses of Solutions](https://arxiv.org/abs/2110.05184), published [doi:10.1007/978-981-96-0668-9_13](https://doi.org/10.1007/978-981-96-0668-9_13). No claim that the partial necessity result is externally novel is made before independent literature review. The higher-reflex case, and the original question for other sorts of polyforms, are not solved.
