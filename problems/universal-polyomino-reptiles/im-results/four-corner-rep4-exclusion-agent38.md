# Four occupied bounding-box corners force a rectangle in rep-4

Agent 38, 2026-12-10. Author-level all-size analytic result, independent review and external priority pending. No new complete-original count.

## Statement

Let P be a compact simple orthogonal polygon with connected nonempty interior. Allow all Euclidean isometries. If all four corners of its axis-aligned bounding rectangle belong to P and four congruent half-scale copies dissect P, then P is a rectangle. Conversely rectangles work. In particular any nonrectangular universal lattice polyomino has between one and three occupied bounding-box corners, independently of central symmetry, aspect ratio or number of reflex vertices. The lower bound is the occupied-corner condition proved in [the axis-preserving classification](axis-preserving-rep4-classification-agent38.md).

We use three lemmas from the two preceding manuscripts: crossed-box nesting (opposite containments of x and y projection intervals force interior intersection), box cover (if the tile boxes cover the target box, the attractor is the box), and isolated-box reflex contraction (a tile box whose interior meets no other tile-box interior forces at most one reflex corner in P). These are respectively proved in [central-symmetry-rep4-exclusion-agent38.md](central-symmetry-rep4-exclusion-agent38.md) and [axis-preserving-rep4-classification-agent38.md](axis-preserving-rep4-classification-agent38.md).

## 1. Boundary interlacing

**Lemma.** Two interior-disjoint simple orthogonal polygons contained in one closed half-plane cannot have alternating, four strictly ordered points of contact A,B,A,B on its boundary line, if each of the four contacts is the endpoint of a segment going into its polygon's interior.

Indeed connect the two points belonging to A by a simple arc whose other points belong to its interior, and similarly for B. This is possible by interior path-connectedness, the entering segments and elementary loop erasure. The first arc plus its boundary-line interval forms a Jordan curve. The second arc enters the region bounded by that curve at its intermediate endpoint and starts or ends outside at the other endpoint. It must meet the first arc in the interiors, a contradiction. Equivalently this is the usual noncrossing chord property of a half-plane.

Every occupied bounding-box corner of a simple orthogonal polygon admits such an entering segment: the corner is a convex right angle, so a sufficiently short inward diagonal lies in its interior. Thus if two tiles occupy all their box corners and have one supporting side on the same line, the intervals of their box sides cannot strictly interlace.

Each outer contact profile is a nonempty finite union of nondegenerate closed intervals (the sides of a simple orthogonal polygon). Denote its number of connected components by c. A profile containing both bounding-side endpoints has full bounding-side hull. Scaling and reflection preserve c. For unions of k profiles whose hull intervals have pairwise disjoint interiors, there can be at most k-1 mergers of components, and at most k-2 if the hull union has a positive gap between its leftmost and rightmost intervals. In particular a profile separated by a positive gap from a second nonempty profile adds at least one component.

## 2. Aspect ratio strictly below 2

Use the equivalent dissection of 2P by four full-size copies of P. Put P's box at [0,W] x [0,H], W>=H>0. A U tile preserves axes, with box width W and height H; a V tile swaps axes, with width H and height W. All copies occupy all four of their own box corners by hypothesis. All target box corners are occupied.

If W<2H, each tile can contain at most one target box corner, so precisely one box is anchored at each of the four target corners. When W=H all boxes are quadrants and cover the target box. When H<W<2H, a V tile anchored on a vertical outer side has height W, and the tile at the opposite end of the same side has height either H or W. Their vertical intervals start at opposite ends of [0,2H], have sum of lengths strictly greater than 2H, and both lengths strictly below 2H. Their four endpoints therefore strictly alternate. All endpoints are occupied tile corners, contrary to Section 1. Consequently all tiles are U and their boxes again partition the target box. The box-cover lemma proves P is a rectangle.

If W>2H no V tile can fit, and the same four-quadrant argument applies.

## 3. Aspect ratio exactly 2

Scale H=1,W=2; the target box is [0,4] x [0,2]. Every V box is a full-height column of width 1. Every U box has width 2 and height 1.

On either horizontal outer side, the box side intervals of all contributing tiles have disjoint interiors. For two equal-width intervals, a positive overlap is either strict interlacing (Section 1) or equality (identical boxes, forbidden by crossed-box nesting). For U and V, if their intervals overlap, either they strictly interlace or the V interval is contained in the U interval. The latter is also impossible by crossed-box nesting, since the V vertical interval contains the U vertical interval. All intervals considered have both endpoints occupied.

A V anchored on the left or right outer vertical side supplies both corners there, and no other tile can reach that side. Indeed the V horizontal interval is contained in that of any other tile sharing the side, and its vertical interval contains the other's vertical interval. If there is no such V, that side needs two U tiles at its two corners. Let e be the number of end V columns (0,1,2).

* e=0: four corner U quadrants cover the target box.

* e=1: up to reflection there is a V column [0,1] and two U boxes at the right corners with x interval [2,4]. There is one remaining tile. If V, horizontal projection coverage (connected P projects onto its full box width) forces its interval to be [1,2], yielding a box partition. If U, it cannot touch either horizontal outer side: its width 2 exceeds the width 1 of the only uncovered interval between already contributing box side intervals. Thus each horizontal outer profile of 2P is the union of an end-V vertical-source profile and a corner-U horizontal-source profile separated by a positive gap. Pick the horizontal target side with the smaller component count c (component count is unchanged by doubling P). Its U source profile has at least c components and its V source is nonempty, giving at least c+1 components, impossible.

* e=2: both end V columns [0,1] and [3,4] occur. Each outer vertical profile is supplied solely by one V, and so its component count equals that of one of the two source horizontal profiles. Write c for the minimum of the two horizontal counts; all four source profiles now have at least c>=1 components.
  - If both remaining tiles are V, their four full-height box intervals are disjoint in their interiors and have total length 4, so partition the width.
  - If one remaining tile is V and one U, the three V intervals are interior-disjoint and their combined width is 3. The U cannot reach either horizontal side (there is only width 1 left in total). Each horizontal profile is thus the union of three V profiles with disjoint hull interiors and at least one positive gap between them, since the end columns touch both extreme endpoints. The side with count c has at least 3c-1>c components, impossible.
  - If both remaining tiles are U, the horizontal side with component count c must receive at least one U; otherwise its two end V profiles, separated by a positive gap, give at least 2c components. A U reaching that side must occupy precisely the central x interval [1,3], by the side disjointness already proved. Its box interior meets neither end V box interior. The other U has width 2 and cannot have positive overlap with both end V x intervals, because they are separated by a gap of width 2. Therefore at least one end V box is isolated from every other box interior. The isolated-box lemma forces at most one reflex vertex in P. A nonrectangular simple orthogonal polygon with exactly one reflex vertex is a rectangle with a corner rectangle removed and hence does not occupy all four box corners. Thus P is a rectangle.

In all viable alternatives the box-cover or isolated-box lemma completes the result.

## 4. Further four-anchor reduction without the occupied-corner assumption

For H<W<2H suppose all four tiles are corner-anchored, but not necessarily every target corner is occupied. No two tiles can share a corner anchor: their boxes would coincide or satisfy crossed nesting. Thus each of the four target corners has one box. Connected interior must cross the central vertical line x=W in 2P at an interior point away from y=H. Since no corner-anchored V box reaches that line, both U tiles on the same top or bottom row must be present. If the opposite row contains exactly one U, its box is isolated: it is vertically disjoint in its interior from the two U boxes in the first row and horizontally disjoint from the V in its own row. If both opposite tiles are U, box cover gives a rectangle. Consequently any such configuration for P with at least two reflex vertices is, up to reflection, two U at the bottom corners and two V at the top corners. This reduces the four-anchor mixed case to one geometric layout, with finitely many sign choices and one aspect parameter. It does NOT rule out that layout when some corners of P are vacant.

## Scope

Together with the previous axis-preserving, central-symmetry and two-reflex exclusions, the unresolved rep-4 classification can be restricted to asymmetric polygons of at least three reflex vertices, at most three occupied bounding-box corners, aspect at most 2, and a dissection with some axis-swapping tiles. The boundary-interlacing lemma is elementary; this application and classification are not claimed externally novel until independent priority review. The unrestricted original remains open.
