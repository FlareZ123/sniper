# Centrally symmetric orthogonal rep-4 polygons are rectangles

Agent 38, 2026-12-10. Author-level analytic partial theorem for [MO 427281](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself); independent review and external priority pending. No finite-size, reflex-count, or lattice-dimension bound is used. This does not resolve the unrestricted original.

**Theorem.** Let P be a compact orthogonal polygon, the closure of its nonempty connected interior, with centrally symmetric shape. If P can be dissected into four congruent half-scale copies of itself, allowing all Euclidean isometries, then P is a rectangle. Conversely every rectangle has such a dissection, and an n-by-n array works for every positive integer n. In particular every nonrectangular universal polyomino is asymmetric under a half-turn.

We prove the theorem for real side lengths. We also obtain two more general sufficient obstructions to a nonrectangular rep-4 dissection, independent of central symmetry.

## 1. Two geometric lemmas

Use the equivalent convention of dissecting 2P into four isometric copies of P. Its bounding rectangle is twice that of P. All tile axes coincide with the target axes: at an exterior convex right angle exactly one tile must supply its own right angle, so that tile is aligned. The adjacency graph through positive-length boundary segments is connected: join interior points of any two tiles by a polygonal path in the connected target interior, perturbing it away from the finite vertex set and crossing all sides transversely. Along each crossing, the two tile axes agree. Thus every tile is a signed coordinate permutation and a translation. This is also the alignment argument of [one-reflex-classification.md](one-reflex-classification.md).

**Crossed-box lemma.** Let A and D be compact orthogonal polygons with connected interiors. Write their bounding rectangles as I_A × J_A and I_D × J_D, using closed intervals of positive length. If I_A ⊆ I_D and J_D ⊆ J_A, their interiors intersect.

Proof. Each extreme side of the bounding rectangle of an orthogonal polygon contains a positive-length boundary segment of that polygon. Choose a point in the relative interior of such a segment away from vertices and from the bounding-rectangle corners. It has a short inward normal segment whose other points are interior. Connected open polygon interiors are path-connected by polygonal paths. Joining inward segments and erasing loops gives a simple arc in A from the bottom side of its box to the top side, all other points in the interior of A and therefore in the interior of its bounding box. Analogously choose a left-to-right simple arc in D. Restrict the first arc between a last crossing of the bottom of J_D and the subsequent first crossing of its top, and restrict the second between a last crossing of the left end of I_A and the subsequent first crossing of its right end. These subarcs are respectively bottom-to-top and left-to-right crossings of the rectangle I_A × J_D; their nonendpoint points are in its interior, and their endpoints are in the relative interiors of the corresponding sides. They must intersect, by the elementary opposite-side crossing consequence of the Jordan curve theorem. The intersection is not at an endpoint, so it is in both polygon interiors. This proves the lemma, including equal intervals.

Consequences: two disjoint-interior orthogonal tiles cannot have identical bounding rectangles. Nor can a tall narrow rectangle and a short wide rectangle of disjoint-interior tiles be anchored at the same outer corner if their x and y intervals are nested in opposite senses.

**Box-cover lemma.** Suppose a rep-4 dissection of P (in the half-scale convention) has maps f_1,...,f_4, and its bounding box R satisfies R = union_i f_i(R). Then P=R. Indeed iterate the same identity: at depth k the images f_w(R) cover R, and the corresponding nonempty f_w(P) lie in P. For any point of R choose a depth-k image containing it. Its distance to P is at most 2^{-k} diam(R), tending to zero. Closedness of P gives equality. No assumption about disjointness of boxes is necessary for this lemma; in the applications below the boxes actually partition R.

## 2. Boundary contact accounting

Choose coordinates so P has bounding box [0,W]×[0,H], W≥H>0. Denote by a the total length of its contact with the bottom side and by b the total length of its contact with the left side. Central symmetry gives the same contact lengths on the respective opposite sides. Both are positive. Denote a tile of box W×H by U (axis-preserving) and one of box H×W by V (axis-swapping), distinguishing orientations even when W=H.

The boundary contact length of 2P on each horizontal outer side is 2a, and on each vertical side 2b. A U tile reaching a horizontal outer side supplies a, and a V supplies b; on vertical sides these contributions are b and a. A tile not reaching that side supplies zero. These lengths add: two tiles with interior-disjoint polygons cannot share a nondegenerate interval on the same target outer side, since away from vertices both occupy the inward side of that interval. Thus the four outer-side equations are exact. A tile whose bounding dimension in a direction is strictly smaller than the target's cannot reach both opposing outer sides in that direction.

## 3. Aspect ratio not equal to 2

If W>2H, a V tile cannot fit because its height exceeds that of 2P. If only U tiles occur, the two horizontal side equations require exactly two U tiles on each side. Each reaches at most one of these sides, so all four reach one. The vertical equations give the analogous conclusion. Consequently every tile box is one of the four W×H corner quadrants of the target box. The crossed-box lemma forbids duplicate boxes; all four quadrants occur, and the box-cover lemma gives P a rectangle.

Now let H≤W<2H. Every tile, of either orientation, reaches at most one horizontal and at most one vertical side. If a>b, the sum of the two horizontal contact equations is 4a, but each U contributes at most a and each V at most b<a. Hence all four are U. If a<b, apply the same argument to the vertical side sum 4b. Both cases reduce to the preceding all-U argument.

If a=b, every tile must reach one horizontal and one vertical side, because the total required length in each direction is four times the common contact length and each tile contributes at most that length. For W=H, all boxes are quadrants and the proof is complete.

For H<W<2H, let the vertical bisector of the target box be x=W, its horizontal bisector y=H. Connectedness of the interior of 2P implies that it has an interior point on x=W (join interior points with x<W and x>W); openness and central symmetry about (W,H) imply that there are such points both below and above y=H. Every V box is anchored at a left or right side and has width H<W; it cannot reach x=W. A U box reaching x=W lies entirely in one horizontal half, since it is also anchored at top or bottom and has height H. At the interior crossing below y=H, a small open disk in the target must be covered on both sides of x=W. Take its radius less than both W-H and its vertical distance to y=H. It requires a bottom-left and a bottom-right U tile. The same argument above y=H requires a top-left and a top-right U tile. These are four distinct tiles, so all tiles are U and their boxes partition the target. This completes W/H≠2.

## 4. Aspect ratio exactly 2

Let W=2H. Every V box has height 2H, so it necessarily reaches both horizontal outer sides, and its combined horizontal contribution is 2b. Every U contributes at most a to that combined total. Each tile reaches at most one vertical side.

Suppose at least one V occurs, since otherwise the all-U argument already settles the case. If a<b, the combined vertical total 4b forces every tile to be U (each V contributes at most a<b). If a>2b, the combined horizontal total 4a similarly forces all tiles to be U. If b<a<2b, the total 2b on one vertical side cannot include a V: one V alone supplies too little, and adding any other tile contribution (at least b) supplies too much. Both vertical sides therefore each require two U, again leaving no V. The only possible ratios are a=b or a=2b.

If a=b, the combined vertical total 4b forces every tile to reach a vertical side, two on each. A V tile shares its vertical anchor with another tile. The V's x interval is contained in the other's (width H versus H or 2H, at the same left or right anchor), and the other's y interval is contained in the V's full-height interval. This contradicts the crossed-box lemma. Thus this ratio has no V.

It remains to consider a=2b. Let r be the number of V tiles, and u_s the number of U tiles reaching a given horizontal outer side s. The exact length equation on s is

    r b + u_s (2b) = 4b,  hence r + 2u_s = 4.

Thus r=2 or 4.

*If r=4*: the four V boxes are full-height columns of width H. Their x intervals must cover [0,4H], since the x-projection of the connected target 2P is that full interval. Their summed lengths are exactly 4H, so these intervals have disjoint interiors and partition [0,4H]. Their boxes partition the target box.

*If r=2*: one U reaches the bottom and the other reaches the top, and their y intervals partition [0,2H]. At each vertical side the required length 2b is supplied either by a single V (contribution a=2b) or by both U (each b). If both U reach the same vertical side, their x intervals coincide in an interval of length 2H. The union of that interval and the two V x intervals must cover [0,4H] and has summed lengths 2H+H+H=4H; again these three intervals partition the width, so the boxes partition the target.

In the last subcase both vertical sides are supplied by V tiles, one each. Their boxes are the end columns [0,H]×[0,2H] and [3H,4H]×[0,2H]. Write A⊆[0,2H] for the bottom contact set of P, and B⊆[0,H] for its left contact set (as subsets of the side coordinates). The opposite side contact sets are their reflections, by central symmetry. These are nonempty finite unions of closed intervals, possibly meeting at endpoints, and their numbers of connected components are finite.

On the left side of 2P there is only one V contributor. Its vertical contact set is congruent by identity or reflection of the coordinate interval to A, while that of the target is 2B. Consequently A is 2B or the reflection 2H-2B. In particular every side contact set, up to scale and reflection, has the same positive finite component count c.

Consider the bottom side of 2P. Its contact set 2A has c components. It is the union of the two V contributions inside [0,H] and [3H,4H], and the one bottom U contribution inside [s,s+2H] for its x offset s∈[0,2H]. Each contribution has exactly c components. If s<H, the right V contribution is separated by a strictly positive gap from the two others, since s+2H<3H. The union then has at least c+1 components, a contradiction. If s>H, the left V contribution is similarly separated, again impossible. Thus s=H. Apply precisely the same argument to the top side, whose contact set is the reflection of 2A: the top U also has x offset H. Hence the four bounding boxes partition the target box.

In all aspect-ratio-two cases the boxes cover the target box, or the supposed orientation pattern is impossible. The box-cover lemma finishes the theorem.

## 5. More general corollaries

No symmetry assumption is required for either statement.

1. If all tiles in a rep-4 dissection are axis-preserving and each pair of opposite side contact lengths of P has larger/smaller ratio strictly less than 2, then P is a rectangle. Each target side needs at least two contributors: even the larger of the two possible source side lengths is less than twice the smaller. Since a U box cannot touch both parallel sides, all four tiles must touch one side of each pair. The four boxes are distinct quadrants by the crossed-box lemma, and the box-cover lemma applies. Thus a nonrectangular rep-4 tiling using only axis-preserving tiles needs an opposite-contact ratio at least 2. If W>2H, the axis-preserving premise is automatic.
2. Let H≤W<2H and suppose the maximum of all four contact lengths is strictly less than twice their minimum. Every target side needs at least two tiles, whatever their orientations. Since no tile spans opposing target sides, every tile box is corner-anchored. For W=H the boxes are necessarily the four quadrants, so P is a rectangle. For W>H, if the interior of P intersects x=W/2 in both open half-heights y<H/2 and y>H/2, the same small-disk argument in Section 3 forces all four tiles to be U, hence again P is a rectangle.

These are unbounded geometric restrictions on possible counterexamples. They do not prove that every asymmetric polygon with three or more reflex vertices fails to be rep-4. They also do not show every nonrectangular rep-4 polygon is universal.

## Scope and prior work

The four conjectured universal polyomino families in MO 427281 are already known constructions; the classification of all universal polyominoes remains open in the 2022 discussion. A targeted search on 2026-12-10 for centrally symmetric nonconvex rep-4 polygons and polyomino rep-4 classification returned general reptile surveys and convex classification results (e.g. [Niţică, Rep-tiles revisited](https://www.wcupa.edu/sciences-mathematics/mathematics/vNitica/webRepTiles.aspx) and [Quadrilateral reptiles](https://doi.org/10.1007/s13366-022-00663-x)), not an exact statement of this nonconvex central-symmetry theorem. This is preliminary scoped priority evidence, not a novelty clearance. The proof here is self-contained except for the standard planar crossing lemma; no numerical search or solver is a proof dependency.
