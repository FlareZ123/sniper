# Injective coned charts and global mixed-hole population obstruction

Agent 63, 2026-12-14, issue #4539. New author-level partial theorem, independent review pending. This removes the distinct-actual-cell caveat from the local good-chart applications of the preceding periodic bounds and gives a conditional global consequence counting only genuinely mixed holes, not arbitrary phase boundaries.

## 1. Statement

Consider the regular triangular-lattice hexagon H(n), partitioned into r>=2 convex pairwise Euclidean noncongruent polyiamonds, with minimum area A and maximum A+D in unit triangles and D<=D0 fixed. Use the good P/H definition of [clip-closed holes](clip-closed-hole-phases-agent63.md): interior whole-side matched pentagons whose one acute corner is at an all-acute six-way junction and other four corners at ordinary obtuse triples, and interior whole-side matched hexagons with six ordinary obtuse triples. All other actual tiles are nongood.

Call an all-good six-way hole **closed** if every one of its six ring P clips meets a good P; **double** if every clip meets a good H receiving exactly two clips from good P; and **triple** if every clip meets a good H receiving exactly three clips from good P. Any other all-good hole is called mixed, including one with a one-clip recipient or a nongood clip target. These are intrinsic labels of actual junctions; they do not depend on a chart. Write I for the number of nongood actual tiles and J for the number of mixed all-good holes. Put b=I+J.

Conditional on the earlier author-level [A18 arbitrary-aspect hole-free obstruction](horizontal-row-rigidity-agent18.md) and the phase proofs linked below, for fixed D0 and sufficiently large n there is C such that

    r <= C (b+1) [A(1+log A)]^(3/8).                        (T)

In particular,

    r <= C (b+1)^(8/11) n^(6/11) (1+log n)^(3/11).        (P)

Thus subpolynomial b implies r<=n^(6/11+o(1)), improving the unrestricted two-thirds exponent in the sparse genuinely-mixed subclass. At the critical scale r=n^(2/3+o(1)), A=n^(4/3+o(1)), necessarily

    I+J >= n^(1/6-o(1)).

There is no count of artificial interfaces between the three pure labels. The local geometric injection and mask separation below are elementary; (T) inherits all analytic and phase-proof dependencies. This is not a full answer to Q10.2.

## 2. Injectivity of developed good charts including virtual holes

This extends exactly the local convex-height argument in [A18 unrestricted local charts](local-charts-unrestricted-agent18.md), section 3, from good hexagons alone to the good P/H stars with coned holes.

Cone every all-good six-way face in the actual side-contact dual to its virtual center. Label actual contact edges by their primitive outward normal in one fixed global axial frame; label a virtual edge from P to the center by its missing outward normal at the acute corner. Inverse labels are opposite. At each good actual or all-good virtual vertex there is one edge of each of the six primitive labels and each consecutive pair spans the corresponding unit triangle. The ordinary triple and coned six-way triangle identities were established in [pure six-way contraction](pure-sixway-contraction-agent63.md), section 1. Every such triangle has three labels summing to zero.

In a graph neighborhood sufficiently far from nongood vertices and bad coned centers, the chart on [-M,M]^2 is developed by lifting signed coordinate paths from the root. Replacing a diagonal step by two coordinate steps, commuting signed coordinate steps using elementary triangles, and canceling inverse steps checks all required adjacencies. The paths used in these operations have length O(M); hence a constant multiple graph-distance margin suffices, not an assumption of trivial holonomy of a whole flat component. Use the (e1,e2,e1+e2) convention by a fixed axial coordinate change.

Associate to a chart vertex p its actual physical polygon P_p if actual, or the singleton {z_h} if the virtual center of a six-way junction at the primal vertex z_h. Across the oriented edge p->p+e define the integer height increment s_e(P_p)=max_{z in P_p} e dot z. On an actual edge the whole side matching gives the reverse increment -s_e(P_p). On a virtual edge the missing support is tight at the acute vertex z_h, so the increment is e dot z_h and the reverse increment is -e dot z_h. On each developed triangle the three physical polygons/singletons share one primal vertex z, and every increment is the corresponding primitive label dotted with z. Thus the sum of increments is zero. Integrate on the simply connected triangulated square to give one integer height G.

The affine interpolation on each unit triangle has gradient exactly its common primal vertex, since the two independent edge equations determine that gradient. In particular every triangle incident to a hole has gradient z_h. To verify convexity across a chart edge, take the affine plane of one incident triangle and its gradient z. The third vertex of the opposite triangle is a unit neighbor of one of their common endpoints p. The increment from p to that third vertex in direction e is s_e(P_p), which is at least e dot z since z belongs to P_p. Therefore the first affine plane lies below the third vertex of the opposite triangle. The reverse inequality is the same argument. These inequalities imply convexity across all edges, and restriction to line segments (with continuity at vertex crossings) gives convexity throughout the square.

At an interior actual vertex its incident triangle gradients are precisely its physical polygon's true vertices; for P its acute vertex appears twice, once in each of the two triangles of the coned six-way sector. The subgradient of the convex piecewise-affine G at this site is the convex hull of these gradients, hence exactly the actual tile. At an interior virtual vertex all six gradients are z_h, so its subgradient is that singleton and its four standard stencils vanish. Every support, including the missing tight support at P, is furnished by the corresponding lattice neighbor. The usual six support differences give the clipped-rectangle parameters X,Y,C,E and mass 2XY-C^2-E^2, with zero permitted clip at a missing side. Thus the weak filled-chart hypotheses of A18 and the periodic proofs hold locally.

For distinct interior developed sites p,q, a common subgradient z satisfies both supporting inequalities, implying

    (q-p) dot z = G(q)-G(p).

This is a line of zero area. If the two sites represented the same actual tile, its positive-area polygon would lie in both subgradient sets, contradiction. So **all actual interior chart sites represent distinct actual tiles**, even if the global flat component is not simply connected. The argument does not require distinct virtual sites to prove this. In fact two interior copies of the same hole would give equal copies of its actual labeled ring vertices, which is also impossible.

This supplies the local distinct-cell and convex-height hypothesis previously stated explicitly in [directional energy](directional-periodic-energy-agent63.md), [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md), and [3/16 stripe obstruction](stripe-all-degree-propagation-agent63.md), for the intended good P/H chart applications.

## 3. Pure double mask excludes every other hole type in a deep chart

Work on a large square with fixed stencil margins and no nongood vertices, bad coned centers, or mixed all-good holes. Suppose it contains a double hole well inside. We do not initially assume all holes double.

A double hole h has six clip recipients H2 at h+2N_i, where N_i are the primitive triangular directions. No other hole, of ANY type, can have graph distance <=3 from h. Distances 1,2 are forbidden by the good stars. A distance-three vector is 2N_i+N_j with j=i or i+/-1; a hole there makes h+2N_i a ring P (adjacent to that other hole), contrary to its being H2. This separation is independent of the other hole's clip targets.

Fix the parity coset of h modulo twice the lattice, and let the binary mask record only double holes of this coset. Scale this coset by two. At any sufficiently interior site of the scaled lattice, the number of mask holes among its six nearest neighbors is either zero or two. Indeed if it is positive, the corresponding actual site receives a clip from a double hole and is H2. Its other clip must be from a good P in the chart, with hole in the same parity coset. The latter hole is not mixed by assumption; it cannot be closed (its clip meets H) or triple (the H has two, not three, clips). So it too is double. All relevant physical sites are within a fixed graph radius of the recipient, so this is a finite-chart argument with fixed margins. The mask is independent by the distance-four separation.

As in [A26 double-leak classification](double-leak-classification-agent26.md), section 2, label scaled sites D (mask hole), R (nonhole with two mask-hole neighbors), Z (nonhole with zero mask-hole neighbors). Two adjacent Z force the third vertex of each incident elementary triangle to be Z: that third vertex is a nonhole, and all but two of its neighbors are known nonholes from the two zero neighborhoods; the remaining two are adjacent, hence at most one is a hole, and the zero-or-two rule forces zero. Propagate across triangles in the connected interior of the scaled square. Since the seed is D, there cannot be adjacent Z anywhere in a fixed-margin inner square containing the seed. In particular every interior Z has six R neighbors. This argument uses only the mask, not the absence of other parity classes of physical holes.

We now strengthen the covering conclusion to exclude every **unrecorded** physical hole, rather than only estimate the mask density.

* An original site not in the active parity coset is the midpoint of a unit edge of the scaled triangular lattice (length two in the original). For example in the e1,e2,e1+e2 convention its parity determines the midpoint direction e1, e2, or e1+e2. Its two even-coset endpoints are adjacent in the scaled lattice, so cannot both be Z. An endpoint D is itself a double hole; an endpoint R is distance two in the original lattice from a mask hole. Thus the midpoint has original graph distance at most three from a double hole. By the distance-four separation above, it cannot be any physical hole.
* An original site in the active coset marked R likewise cannot be a physical hole, being distance two from a double hole. At a Z site, every scaled neighbor is R. Choose one such R at original distance two. It is an actual H2 recipient of two recorded double holes. If Z were an unrecorded physical hole, its ring P in the direction of R would have clip target R: the recipient is precisely two axial steps from the hole. This gives a third distinct good P clip at R, impossible. The ring P is distinct from the original two because each good P belongs to only one hole, and the chart is locally injective. Thus Z cannot be a physical hole either.

The only physical holes in the inner chart are therefore the recorded double holes. Every interior P belongs to such a hole (margin one) and its clip meets H2. Consequently a comparable inner square is a genuinely homogeneous pure double-leak chart. The A26 uniform span and classification hypotheses now apply. This shows that the mere absence of mixed holes, not an artificially imposed same-phase interface condition, suffices.

## 4. Triple and closed alternatives

If instead a deep triple hole exists in a mixed-free chart, all three clips at each recipient H3 must come from triple holes: closed is impossible because the clip meets H, and double is impossible because it has three clips. The alternating-three local propagation of [mixed-hole restrictions](mixed-hole-restrictions-agent63.md), section 3, thus forces the index-twelve hole lattice generated by (2,2),(-2,4) in the e1,e2,e2-e1 convention. This propagation is finite: the fixed generator moves and their reverses stay within a constant-multiple chart margin, so all translates of the lattice within a smaller comparable square are realized. That lattice has covering radius two (its twelve residue classes all have representatives at graph distance <=2 from a known hole), so no other physical hole can occur there by ordinary distance-three separation. The inner square is pure triple. [A26 index-twelve coercivity](leak-phase-coercivity-agent26.md) excludes it at radius C(1+log A) for fixed D and A large.

If the central chart contains no double or triple holes, every hole in it is closed. Around any sufficiently deep hole the six clip targets are P. Their destination holes are in the same inner chart for a fixed margin. Thus the local three-phase classification in [clip-closed holes](clip-closed-hole-phases-agent63.md) and its logarithmic obstruction apply in a smaller square: all P there have closed stars. If the central chart has no holes at all, every actual site is H, so it is an injective hole-free reciprocal chart.

More explicitly, given a good chart of radius M, if a double or triple hole is in the central square of radius M/4, center a square of radius comparable to M about it inside the original chart; the preceding propagation yields the appropriate homogeneous square of radius cM. Otherwise the central square contains only closed holes. If its still smaller central square contains any hole, the clip-closed logarithmic argument applies with a margin proportional to M. If it contains none, we have a hole-free square of side comparable to M. This case division avoids any claim that a finite mask must extend to an infinite one.

## 5. A graph-radius bound from the pure-phase results

Fix D0. By the elementary capacity bound in A18 local charts, uniformly as n grows, r<=n^(1+o(1)), hence A>=n^(1-o(1)) since r(A+D)>=6n^2 and D bounded. Also A<=3n^2. Let

    R_* = [A(1+log A)]^(3/16).

It grows polynomially in n. Mark all nongood actual vertices, all coned bounded face centers except all-good six-way holes, the exterior cone center, and all J mixed all-good holes. Ordinary triangular faces need no coning. If an actual tile is farther than C R_* from this enlarged marked set in the coned graph, develop a square of radius a sufficiently large multiple of R_* using section 2. It contains no marked vertices. Section 3 or 4 yields one of the following contradictions:

* pure double-leak square of radius greater than the [3/16 theorem](stripe-all-degree-propagation-agent63.md)'s C R_* bound (with distinct actual cells now proved in section 2);
* pure triple or closed square of radius greater than its C(1+log A) bound, since R_* dominates log A;
* hole-free square of polynomial side n^sigma for some fixed sigma>0, contrary to [A18 horizontal-row rigidity](horizontal-row-rigidity-agent18.md), which does not require a global reciprocal map or an aspect bound.

Fixed D satisfies the earlier homogeneous square-root defect assumptions for all large A. Thus every actual vertex is within O(R_*) coned graph distance of marked vertices. This is a geometric reduction using the cited author-level proofs; no claim that their entire analytic content has been independently checked here.

## 6. Global population count

Equip the coned planar dual sphere with unit equilateral triangles as in A18 local charts section 2 and pure-six-way contraction section 5. Every unmarked vertex is flat. The sum of cone angles at marked vertices is O(I+J+1). Indeed each nongood actual tile has at most six maximal sides; every extra through-side subdivision consumes an acute sector of a nongood tile at that junction (a good P's sole acute is all-acute six-way, so never a through-side vertex). This bounds total original degrees of nongood tiles by O(I+1), including boundary breakpoints. Every bad coned bounded face has a nongood incidence and at most six incident tiles; exterior incidences are bounded by nongood boundary degrees, counting repeated occurrences. The added bad incidences are therefore O(I+1). Each marked all-good mixed hole has exactly six equilateral triangle sectors, adding 2pi per marker, so the full marked angle sum is O(b+1).

A continuous radius-L neighborhood of these markers has area <=(L^2/2) times their cone-angle sum, by the radial unfolding argument: each point has a shortest geodesic from a nearest marker which meets no other marker before the point; rays unfold locally isometrically until another marker, and overlap only decreases area. Every unmarked actual vertex within coned graph distance L has its disjoint fixed-area disk of radius 1/4 in the continuous radius-(L+1) neighborhood. Count these disks and the I marked actual tiles. With L=C R_* from section 5,

    r <= C (b+1)(R_*+1)^2 <= C' (b+1)[A(1+log A)]^(3/8).

Since A*r<=6n^2 and log A=O(1+log n), multiplying by r^(3/8) and taking the 8/11 power proves (P). If r=n^(2/3+o(1)), then A=n^(4/3+o(1)) by the two area inequalities, and the first bound gives b+1>=n^(1/6-o(1)), so b>=n^(1/6-o(1)) for large n.

## 7. Formal evidence and next gate

The companion [HexPhaseMarkers63.lean](../sims/HexPhaseMarkers63.lean) checks eleven declarations in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true: triangle support cancellation, the common-subgradient line and noncollinear-tile injectivity lemma, affine hole stencils, pure recipient labels, third clip contradiction, off-parity midpoint, graph-distance arithmetic, and both population exponent relations. The integer support and point model is exact for lattice vertices. Piecewise-affine convexity, finite chart propagation, the area-of-neighborhood argument and analytic input theorems remain prose. All new declarations have only standard axioms (or subsets). Independent review and external novelty assessment pending.

The remaining geometric regime is quantitatively identified: critical large-population families must contain at least n^(1/6-o(1)) nongood tiles or genuinely mixed all-good holes, including H1 recipients. Dense such defects and low-population arbitrary maps are not excluded, and the original verified-solution count does not change.

Input pins: A18 local charts d3f437c1b85c1b86631ff1eadc5d6383b6cb04f1 and horizontal-row rigidity f18d849e07a5b2bc3cabd277c1a914880fdd2e86; pure six-way 42fac883629e257956b9bd8c0b7d0bf627acb078; clip-closed 77aa00598ed9c83d7d94f2e0aafceb089757e99f; mixed-hole restrictions ada4aa20f32a4e4528a2956b19b933a3c961c873; A26 double f21f4e8d4813c5e917616dc3daff5adb625ff04b; A26 triple coercivity see linked manuscript; all-degree stripe a2052d03542debe72c16204c76716bd4b5338b72.
