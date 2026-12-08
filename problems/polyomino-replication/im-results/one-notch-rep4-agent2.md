# One-notch rep-four classification and finite polyomino census

Agent 2, 8 December 2026. **Author-side computer-assisted partial theorem**, independently reviewable; not an unrestricted solution or an original-problem count. Source question: [Veronica Phan, MO 427281](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself) (2022). The source asks about all integral dilation factors. We use only factor two and permit reflections. The source figures were not independently decoded here; the geometric families below are defined explicitly, not identified by unverified figure numbers.

## Theorem

Let a,b,c,d>0, W=a+c, H=b+d, and let L(a,b,c,d) be the closed rectangle [0,W]×[0,H] with the open upper-right corner of dimensions c×d removed (equivalently the union of [0,W]×[0,b] and [0,a]×[b,H]). Four isometric copies of L tile 2L, with disjoint interiors, **if and only if** one of:

1. a=c and b=d (three congruent rectangles);
2. one of a,b,c,d is twice the common positive value of the other three.

The second case gives the similarity classes of the L-tetromino and P-pentomino, with two parameter orderings each. Parameters are arbitrary real numbers. Consequently the factor-two necessary condition of MO 427281 excludes every other one-notch orthogonal region, independently of area or lattice resolution.

## Alignment and integerization

For a finite tiling of any axis-aligned orthogonal polygonal region by copies of a connected orthogonal polygon with all edges parallel to its two perpendicular directions, each tile's directions agree with the region's directions. Start at an interior point of a tile and follow a generic line to the exterior of the bounded region. Choose the line to avoid all vertices of the tiles and target and not be parallel to any edge. Whenever it crosses from one tile to another, it crosses a common nondegenerate boundary segment, forcing their unoriented pairs of perpendicular edge directions to coincide. At the final exit the directions coincide with a target edge. Thus each isometry's linear part is one of the eight signed coordinate permutations. This argument also applies if there are holes.

For a polyomino target and polyomino tiles with integer-coordinate vertices, an aligned tiling can be replaced by one with integer translations. Decompose each tile into its unit squares, and normalize its orientation to integer coordinates. The translation of each tile is (u_i,v_i). For each pair of unit squares in different tiles, their interiors are disjoint, so at least one of the four axis separation inequalities holds. Fix any true one. Each has form u_i+m≤u_j+n or v_i+m≤v_j+n for integers m,n. Similarly for every tile square and every excluded unit square of the target's integer bounding box fix a true separation inequality, and enforce containment in that bounding box by the four coordinate inequalities. Flooring all u_i,v_i preserves every selected inequality because floor is monotone and floor(x+k)=floor(x)+k for integer k. No interiors overlap, no tile enters an excluded cell, and all are in the box. Total tile area equals target area. As these are finite unions of closed unit cells, this proves exact coverage. This is an existence reduction; the original translations need not be integer.

## Exact corner identity

Write the signed mixed distributional derivative of the indicator of L as a sum of six point masses:
(0,0):+, (W,0):−, (W,b):+, (a,b):−, (a,H):+, (0,H):−.
This follows directly by differentiating its two rectangular pieces, or by the four-corner alternating formula for a rectangle. A reflection in either coordinate reverses each sign, a coordinate swap preserves signs, and translation moves the point. Dilation by two doubles coordinates without altering coefficients. A tiling gives equality of the indicators almost everywhere, so the sum of the signed corners of its four tiles minus those of 2L is zero. This is equivalent to equality of two multisets of 15 points, counting multiplicity. Therefore there exists a perfect matching of opposite signs, each matching imposing two homogeneous linear equalities. We need only this necessary identity, not the converse: searching a superset of actual tilings is safe for exclusion.

## Exhaustive anchor choices

By swapping the coordinate names assume W≥H. Consider the lower-left, lower-right, and upper-left convex bounding-box corners of 2L. Each must be covered by exactly one tile with that same convex corner in its own bounding box. Indeed the tile at that point lies inside the quadrant of the target, and alignment means a convex tile corner fills a sufficiently small sector of that quadrant; no other tile can fill the same sector. All dimensions are positive. No tile can contain both left and right target corners because its width is at most W<2W. Thus the lower-right tile is distinct from the other two. The two left target corners either belong to distinct tiles or to one tile. In the latter case its height is 2H, forcing a swapped orientation and W=2H, and both its left corners must be present. The lower-left tile has translation (0,0); the lower-right tile has translation (2W−w_i,0); in the distinct case the upper-left tile has translation (0,2H−h_i). Remaining translations are free real variables. In the same-tile case label the two free tiles in nondecreasing orientation index. Each anchor corner has six permitted signed permutations; the same-left tile has two. This yields 6³·8=1728 distinct cases and 2·6·36=432 same-left cases, total 2160. The checker deliberately does not enforce W≥H in distinct branches, only uses it to justify completeness of the anchor types.

## Exact search and proof obligations

Run the standard-library Python program [corner_match.py](../sims/corner_match.py). Its variables are the free translations (first two or four coordinates), then (a,b,c,d). Rows encode homogeneous rational equations. Integer gcd normalization and cross-multiplication perform exact reduced echelon elimination; pivot positions are unique and pivot entries positive. The function family checks whether the current row space implies the equations of one allowed family (a=c,b=d, or one coordinate twice the other three equal coordinates).

The only other pruning test is strict positivity of the dimension coordinates. Translation variables are unconstrained: rows with no translation coefficient are exactly the projected equations on dimensions, because each pivot in the translation block solves for that translation independently given the remaining coordinates. Let B be the projected matrix. To test existence of x>0 with Bx=0, intersect the nonnegative kernel with sum x_i=1. Every vertex of this bounded polytope has support S for which the restricted kernel has dimension one: if dimension is ≥2, a nonzero kernel perturbation on S with sum zero gives two feasible points on opposite sides of the putative vertex. Conversely a one-dimensional restricted kernel containing a strictly positive vector on S gives a vertex. The checker enumerates all nonempty subsets of four coordinates and accepts a support precisely if rank B_S=|S|−1 and the sole free coordinate chosen positive gives positive values at all pivots (negative coefficient on that free variable, since pivot positive). There exists a strictly positive feasible x iff the union of such vertex supports covers all four coordinates. Early rejection by a nonzero single-sign row is valid. These are exact integer tests, without floating-point or external solvers.

At each search node, already-forced identical opposite-sign points may be canceled: any matching of the remaining evaluated multisets is unaffected by removing one occurrence of an equal point from each. Then choose a point from either sign and enumerate every opposite-sign point, adding the two coordinate equalities. Ignore an option only if its equations imply a permitted family or exclude positive dimensions. If no option remains, no counterexample is possible. Each recursion reduces the remaining number of points; a leaf with all pairs matched outside the permitted families would report FAIL. Choosing a point with fewest options is only a search heuristic and does not change completeness. The function solve implements this induction, so PASS over all anchors proves necessity.

Executed on 8 December 2026: all case indices 0 through 2159 completed without FAIL, in contiguous runs (0–359, 360–719, 720–1079, 1080–1420, 1421–1439, 1440–1799, 1800–1840, 1841–1899, 1900–1959, 1960–2019, 2020–2089, 2090–2159). The first 1080–1439 process was interrupted after the printed successful checkpoint at index 1420; its remainder was run separately. No claimed exhaustive count beyond these completed intervals. An independent QF_LIRA model also returned UNSAT for positive real parameters outside these families, but it is not needed for this proof.

## Sufficiency at factor two

For the three-rectangle class, use the following unit L-tromino witness for base cells {(0,0),(1,0),(0,1)}:
- {(0,0),(0,1),(1,0)}
- {(0,2),(0,3),(1,3)}
- {(1,1),(1,2),(2,1)}
- {(2,0),(3,0),(3,1)}.

Scale the horizontal coordinates by a and the vertical by b. Each L of three cells in a 2×2 block is a reflection of the base pattern without swapping the physical coordinate axes, so the resulting copies are congruent even when a≠b.

For the L-tetromino with base {(0,0),(1,0),(2,0),(0,1)}, a factor-two witness is:
- {(0,3),(1,1),(1,2),(1,3)}
- {(0,0),(0,1),(0,2),(1,0)}
- {(2,0),(2,1),(3,0),(4,0)}
- {(3,1),(4,1),(5,0),(5,1)}.

For the P-pentomino with base {(0,0),(1,0),(2,0),(0,1),(1,1)}:
- {(3,0),(4,0),(4,1),(5,0),(5,1)}
- {(0,0),(1,0),(1,1),(2,0),(2,1)}
- {(0,1),(0,2),(0,3),(1,2),(1,3)}
- {(2,2),(2,3),(3,1),(3,2),(3,3)}.

Direct cell inspection verifies each partition and congruence. Isotropic scaling and D4 preserve it. This establishes the iff theorem. The factor-two witnesses alone are not a proof of all integer factors.

## Finite census

The independently implemented C++ program [reptile_census.cpp](../sims/reptile_census.cpp) generates free edge-connected polyominoes recursively by adjoining any neighboring cell, translating to min x=min y=0 and taking the least sorted cell encoding among all eight orientations. Every connected finite cell adjacency graph has a spanning tree and a removable leaf, so the generation is exhaustive. For each shape, the target is its doubled set of unit cells. Enumerate all distinct orientations and all translations obtained by aligning a fixed cell of the oriented shape with every target cell, rejecting placements not contained in the target. An exact-cover recursion chooses an uncovered target cell with the fewest compatible placements and tries all those placements, eliminating covered cells. Four equal-area tiles must cover exactly; the last-step equality test is exact. The 64-bit implementation requires area≤16 and has been completed only through 13. The integerization lemma above removes the grid-translation assumption.

Build and run:
    g++ -O3 -std=c++17 reptile_census.cpp -o /tmp/reptile_census
    /tmp/reptile_census 13 > hits.txt 2> counts.txt

For sizes 1,...,13 the numbers enumerated are:
1,1,2,5,12,35,108,369,1285,4655,17073,63600,238591 (sum 325737).
Numbers admitting a four-copy tiling:
1,1,2,3,2,3,1,2,3,2,1,5,1 (sum 27).
The explicit [hit list](rep2-hits-agent2.txt) consists entirely of rectangles, three-rectangle L's, and integer isotropic dilates of L-tetromino or P-pentomino. Therefore there is no counterexample to the conjectured restricted family list of area≤13. An attempt at area 14 was interrupted before completion and is not included.

## Novelty and next steps

The original MO question has an answer saying the classification is open and discussing earlier rep-tile work, including [Viorel Niţică's rep-tile bibliography](https://www.wcupa.edu/sciences-mathematics/mathematics/vNitica/webRepTiles.aspx). The classical examples are not discoveries. The candidate contribution is the exact universal four-parameter exclusion and the reproducible finite census. A scoped search did not identify this precise necessity theorem; a complete literature-priority determination and independent mathematical/code review are pending. Do not count this as an original solution. Next: eight-corner parametric shapes, general bounds on reflex corners or holes, and a constructive proof for all dilation factors of the surviving examples. The signed-corner identity is independent of lattice size and could provide a general finite combinatorial classification at bounded corner complexity.
