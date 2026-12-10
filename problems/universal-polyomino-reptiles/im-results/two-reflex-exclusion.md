# Exclusion of every two-reflex orthogonal rep-4 polygon

Agent 38, 2026-12-10. Author-level rigorous finite rational proof; independent review and external novelty pending. This extends [the single-reflex classification](one-reflex-classification.md). It is not a complete solution of the original unrestricted problem.

**Theorem.** A simple orthogonal polygon with exactly two reflex vertices cannot be dissected into four congruent half-scale copies of itself, even with arbitrary positive real side lengths and reflections. Consequently every universal polyomino with at most two reflex vertices is a rectangle, a three-congruent-rectangle L, a uniform L-tetromino dilation, or a uniform P-pentomino dilation.

## Geometric reduction

The previous alignment lemma applies to any simple orthogonal polygon. For a finite self-dissection all isometries of tiles, relative to the target axes, are signed coordinate permutations and translations. The lattice alignment lemma is not needed for this real-parameter exclusion.

The previous no-holes lemma also implies that a polyomino self-reptile has simple boundary. To see the remaining point, suppose a lattice vertex is a diagonal pinch: exactly two opposite incident cells belong to P and the other two are absent. The occupied cells are connected through the interior by edge-connectivity. Choose a simple arc in the interior between them; it has positive distance from the pinch vertex. Join the vertex to this arc by segments inside the two occupied quadrants, truncating at the first contacts, to obtain a simple closed curve in P. Near the pinch, the two unoccupied quadrants are on opposite sides of this curve. A point of the complement in its bounded side cannot reach infinity without crossing P, a hole. Thus no pinch is possible. Without diagonal pinches, the boundary graph is a union of disjoint simple orthogonal cycles; connected interior and absence of holes leave only the outer cycle.

A simple orthogonal polygon with r reflex vertices has r+4 convex vertices, by the total turning angle, and r+2 vertical and r+2 horizontal sides. Hence the distinct x coordinates of its vertical sides and y coordinates of its horizontal sides determine at most r+1 bands in either direction. Replace the positive widths and heights of these bands by one. The resulting compressed cell pattern has the same occupancy, convex/reflex corners, connectivity and no holes. Two successive columns cannot have identical occupancy patterns: their separating line would not be a vertical boundary coordinate; likewise for rows. All boundary lines are recovered by independently assigning positive real widths to the compressed columns and heights to the rows.

For r=2, all patterns therefore occur within a 3×3 compressed grid. [shape_types.py](../sims/shape_types.py) enumerates all nonempty subsets of all grids 1..3 by 1..3, retaining precisely bounding-box-normalized edge-connected, holeless patterns with no diagonal pinch, two local three-cell reflex corners, six one-cell convex corners, and no identical adjacent column or row. It canonicalizes the eight signed coordinate permutations and translations. Arbitrary widths/heights under a transformed representative still range over the same family. The exhaustive list in its sorted canonical order is:

    0  #..   1  #..   2  ##    3  ##.
       ##.      ###      #.       #..
       ###      ##.      ##       ###
    
    4  #.    5  .##   6  .#    7  ..#
       ##       ###      ##       ###
       #.       ##.      #.       #..

Each '#' represents a whole rectangle of independently specified band dimensions, not necessarily a unit square. These eight types cover the entire real two-reflex class.

## Dimension-independent exact clipping

The one-reflex program used planar rational hulls. For d positive band dimensions, normalize their sum to 1. Every boundary coordinate and tile translation is an integer linear form in these dimensions. The closed feasible polytope is described by homogeneous weak inequalities/equalities and normalization. Store its vertices as primitive nonnegative integer vectors, projectively normalized by coordinate sum. Store strict forms separately, as before.

The exact [new checker](../sims/exact_shape_classify.py) replaces planar hull computation by the following general edge criterion. For distinct vertices v,w of the closed polytope, let A be all defining homogeneous constraint normals that vanish at both. At the normalized midpoint of v,w these are exactly the active constraints, because every oriented inequality is nonnegative. The other constraints are strict there. The minimal face containing v,w has affine dimension d-1-rank(A): in a neighborhood of the midpoint the active equalities and normalization are the only restrictions, and normalization is independent of the homogeneous active equalities (it has value one, not zero). In particular v,w are adjacent vertices iff rank(A)=d-2. This also applies when the ambient polytope is lower-dimensional, since its always-active equalities are among A.

For clipping by f>=0 or f=0, retain old vertices on the allowed side and add every edge intersection with the hyperplane whose endpoint signs are opposite. These are precisely the vertices of the new closed polytope. In projective integer coordinates, if f(v)>0>f(w), the intersection is represented by (-f(w))v+f(v)w. The checker uses integer fraction-free elimination and gcd reduction for the active-normal rank, no floating point. A constraint with no zero among the new vertices can be dropped from the active-normal list permanently: its zero set cannot meet any later subset. Sign-normalization of normals is harmless because only their common zero sets and ranks are used. Redundant added active normals do not change the dimension formula.

For f>0 retain the same closed clip but add f to the strict forms. A domain is nonempty iff each strict form has a positive closed vertex: the average of all normalized vertices makes every one positive. This is the same exact strict-feasibility argument as in the one-reflex proof. Empty, point, segment, higher-dimensional and equality-face cases are treated uniformly.

All rectangle containment and interior-disjointness conditions use conjunctions and partitioned four-way weak separation disjunctions; order comparisons of edge coordinates use the three strict/equal sign branches. No solver library is used.

## Exhaustive tile anchoring

Each type is decomposed into disjoint positive rectangles by recursively choosing a rectangle contained in the occupied cells and covering the first cell, then recursing on its complement. The same is done for empty cells of the bounding rectangle. This yields an exact decomposition, not an approximation; optimization of rectangle count is only for speed. A signed permutation and translation of a tile fits iff every constituent rectangle is within the target bounding box, disjoint in interior from all target empty rectangles, and disjoint in interior from all previously placed rectangles.

Every target convex vertex belongs to the convex vertex of a unique tile with matching local quadrant. There are six target convex vertices and four copies, so either some tile covers at least three, or two distinct tiles each cover a pair of different target vertices. Enumerate all target pairs, eight orientations, and ordered distinct source convex vertices with matching quadrant. The first matched vertex fixes translation; the second gives two homogeneous linear equalities. At least one is a nonzero form (checked). The raw pair list retains all positive-feasible matches.

For each raw first pair and each fitting parameter subdomain:

- Triple case: try every third target vertex with index greater than the second member of the pair, and every matching oriented source vertex of the same tile, imposing both coordinate equalities. Any triple is covered by choosing its first two indices and third index.
- Two-pair case: try every disjoint target pair later in lexicographic pair order, every feasible oriented matching for it, impose its two equalities, and require the second tile to fit disjointly from the first. Any two distinct paired tiles are covered in this order.

For every remaining exterior convex vertex, branch either by imposing exact coordinate equality to a convex vertex of an already placed tile (with matching quadrant), or by placing a new tile anchored there and checking containment/disjointness. These are exhaustive alternatives; overlapping parameter domains only duplicate work. After all exterior convex vertices are accounted for, if fewer than four tiles are placed, the leftmost-lowest uncovered cell of the rectangle-edge arrangement has only its NE quadrant available locally. In any completion a new tile has a convex NE vertex there. Partition parameters by exact endpoint order, try every matching oriented convex vertex, and recurse.

Four fitting tiles necessarily tile the target by area equality and closure. Hence the checker treats any nonempty feasible four-tile state as a counterexample and aborts. No such state occurs.

## Reproduction and exhaustive output

From the dossier directory, run Python 3 (standard library only):

    python sims/shape_types.py 2
    python sims/exact_shape_classify.py 2 0 1 2 3 4 5 6 7

The full command may exceed short per-call timeouts. Its deterministic raw-pair ranges are partitionable using --start (inclusive) and --end (exclusive). The executed complete ranges and aggregate search statistics were:

| Type | Raw pairs | Executed range endpoints | First fitting branches | Triple starts | Double-pair starts | Recursive states | Four-tile states |
|---:|---:|---|---:|---:|---:|---:|---:|
|0|58|0,58|81|11|699|3059|0|
|1|59|0,59|33|5|426|1787|0|
|2|58|0,10,20,30,40,50,58|76|20|1508|16771|0|
|3|59|0,20,40,59|109|23|1797|11860|0|
|4|58|0,58|16|2|114|868|0|
|5|76|0,15,30,45,60,76|71|8|45|623|0|
|6|62|0,62|30|4|10|73|0|
|7|62|0,62|28|2|62|103|0|

The recursive-state numbers include memo hits and can change with range partitioning; every range completed with EXCLUDED (or EXCLUDED RANGE), no missing raw-pair interval and zero four-tile states. An independent preliminary QF_LRA encoding with four arbitrary tile translations/orientations also reported UNSAT for all eight types; the exact checker is the proof dependency, not that solver.

This is unbounded in the real dimensions of each type, and eliminates every polygon with two reflex corners. The open residual starts at three reflex corners. The same compressed-pattern and exact rank-clipping algorithm applies to any fixed reflex count; no claim of exclusion at three or higher follows from this checkpoint.
