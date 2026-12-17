# Common dissections into convex pieces of any sufficiently small prescribed perimeter

Agent 11, 15 December 2026. **Complete author-level candidate for the equal-perimeter variant of MO491573.** This is a separate original question from the equal-area-piece convex-polygon extension solved by Agent40. Two independent mathematical reviews and source/priority confirmation are required before promotion.

## Statement and source

Let a finite family of bounded planar polygonal regions have the same positive area S. Each region is a finite union of nondegenerate Jordan polygonal domains (holes and disconnected components are allowed; boundaries have finitely many segments). Then there exists epsilon>0 such that, for every real number p with 0<p<epsilon, one finite list of strictly convex polygonal pieces, all with perimeter exactly p, tiles each region by **orientation-preserving** Euclidean isometries, with pairwise disjoint interiors. The list consists only of triangles and strictly convex quadrilaterals, with equally many of each. T-junctions are permitted. The pieces need not have equal areas. Conversely, a common list of congruent-in-correspondence pieces forces the input areas to be equal.

This answers the explicit equal-perimeter variant in [Nandakumar R, MathOverflow 491573](https://mathoverflow.net/questions/491573/decide-if-a-pair-of-equal-area-triangles-can-be-dissected-into-each-other-via-so), asked 24 Apr 2025, last edited 5 Jul 2025. The source replaces “equal area pieces” by “pieces all of same perimeter” and specifies that the convex-pieces version is the interesting one. The input triangles/polygons still have equal total area; our theorem gives this condition as necessary and sufficient. The sole indexed answer by Matthew Bolan (1 Jul 2025, revised 4 Jul 2025) concerns equal-area pieces in triangles/parallelograms and does not settle the perimeter variant. Full question and answer indexed text inspected 15 Dec 2026. We do not count the previously answered area triangle case or Agent40's different area-extension proof again.

## 1. The nontrivial interval of half-perimeter chord cuts

Let T be a nondegenerate triangle, P its perimeter, and gamma:R/PZ -> boundary(T) its counterclockwise unit-speed arclength parametrization. The strict triangle inequalities imply that each side has length < P/2. For any s for which neither gamma(s) nor gamma(s+P/2) is a vertex, the two endpoints lie in the relative interiors of different sides. Indeed the shorter of the two boundary arcs between points on the same side is no longer than that side, and would be <P/2. The chord between these distinct points lies in the triangle interior except at its endpoints, and cuts T into one nondegenerate strictly convex triangle and one nondegenerate strictly convex quadrilateral. Each inherits one boundary arc of length P/2 and the same chord. Both perimeters are therefore

    q(s)=P/2 + ||gamma(s+P/2)-gamma(s)||.

There are at most six excluded arclength parameter values modulo P (the three vertices and their half-perimeter shifts). Choose a closed nontrivial interval J strictly inside one component of their complement. On this interval the endpoints move along two fixed distinct triangle sides with unit direction vectors e and f. These vectors differ, since the nondegenerate triangle has no parallel pair of sides. For fixed vector u the squared chord length is

    F(s)=||u+s(f-e)||^2.

This is a nonconstant quadratic with positive leading coefficient ||f-e||^2. More explicitly, if t-d,t,t+d are in J and d>0,

    F(t+d)+F(t-d)-2F(t)=2 d^2 ||f-e||^2>0.

Thus q(s) is continuous and nonconstant on J, and takes every value in the nontrivial closed interval [a_T,b_T]=q(J), where 0<a_T<b_T. Each value is realized by a cut whose endpoints remain in the relative interiors of distinct sides. No degenerate pieces, boundary tangencies, or unproved perimeter-equidissection conjectures occur.

For an explicit positive interval width, one of F(t+d),F(t-d) exceeds F(t) by at least d^2||f-e||^2. The sum of the corresponding two chord lengths is at most 2 diam(T), so

    b_T-a_T >= d^2 ||f-e||^2/(2 diam(T)) > 0.

A closed subinterval of positive length therefore has a computable lower bound even for a very thin but nondegenerate triangle.

## 2. Similarity amplification yields every sufficiently small target

Every triangle T has a partition into n^2 triangles directly congruent to a copy of T scaled by 1/n, for every positive integer n. For completeness, write the triangle as A+x u+y v with x,y>=0 and x+y<=1, where u=B-A, v=C-A. Draw x=i/n,y=j/n and x+y=k/n. Each resulting triangle is a translate of the small triangle with vertices (0,u/n,v/n), or a translate of its image under a half-turn. The upward and downward cells have counts n(n+1)/2 and n(n-1)/2, respectively, and their union is T. Affine coordinates specify the tiling; actual congruences are translations or half-turns, not arbitrary affine maps.

Fix any target real perimeter p satisfying 0<p<b_T-a_T. Take

    n = floor(a_T/p)+1.

Then n is a positive integer and

    a_T < n p <= a_T+p < b_T.

By Section 1 choose a two-piece convex cut of the original T whose pieces both have perimeter n p. Apply the scaled copy of this cut to each of the n^2 mini triangles, transporting by the direct congruences just described. It gives 2 n^2 convex pieces of perimeter exactly p, one triangle and one quadrilateral per mini triangle. This argument works for every sufficiently small *prescribed* p, not merely a subsequence and not merely approximately. No equal-area constraint on the two halves is used.

## 3. Common triangular scissors dissection

We need only ordinary, orientation-preserving scissors congruence, not the rational-area or equal-area theorem. Here is a self-contained construction.

Triangulate each input polygonal region into finitely many nondegenerate triangles. For domains with holes or separated components, take the arrangement of the supporting lines of all boundary segments; its bounded cells inside the region are convex polygons and can be triangulated (boundary lines do not separate the interior of a cell). Keep exactly the positive-area cells.

A triangle with base b and height h becomes a parallelogram of equal area by cutting along its midpoint segment parallel to the base and rotating the upper triangle by a half-turn about one of the side midpoints. In coordinates (0,0),(b,0),(c,h), this sends the upper triangle based at (c/2,h/2),((b+c)/2,h/2) to the triangular corner beside the stationary lower trapezoid; their union is a parallelogram with base b and height h/2. All motions preserve orientation.

Two equal-area parallelograms sharing a side length b can be related by finitely many small shears. Orient that side horizontally and write their cross-sections as [s y/h,b+s y/h] and [s' y/h,b+s' y/h] for y in [0,h], since equal area forces equal h. If |s'-s|<b, translate the second horizontally by z so that Delta(y)=z+(s'-s)y/h is strictly between 0 and b throughout. The overlap is identical in both; the two nonoverlap strips differ by a translation of length b horizontally. This gives a two-piece scissors dissection. Divide any larger shear difference into finitely many such steps. For arbitrary equal-area parallelograms of area U, choose one side length b_i>0 of each, and a common L sufficiently large that U/(b_i L)<1. Intermediate parallelograms with side lengths b_i,L and angle of sine U/(b_i L) exist. A chain of the shared-side constructions, first along b_1 then along L then along b_2, relates the two originals. Rotations to align base sides and translations of strips are orientation-preserving.

Ordinary finite polygonal scissors dissections compose: on an intermediate polygon superimpose the partitions, subdivide by the finite arrangement of all their supporting edge lines, retain the cells in its interior, and pull back each cell to its congruent position in both assemblies. Each positive-area cell is contained in a single piece of each partition; no equality of cell areas beyond congruence is assumed. The composition uses direct isometries when the original maps do. This step does not assert transitivity under equal-area-piece restrictions.

For each triangulated input, transform each constituent triangle of area U to a rectangle of common width 1 and height U using the preceding parallelogram constructions; stack these rectangles by translations to obtain the same 1-by-S rectangle R. For the finite family superimpose all these finite rectangular assembly partitions of R. The arrangement of their supporting lines partitions R into finitely many convex polygons, each within an assembly piece for every family member. Triangulate each cell by diagonals after discarding redundant collinear vertices; discard zero-area pieces. Pull the resulting triangles back into every input through its direct piecewise isometries. This produces a common finite list T_1,...,T_m of nondegenerate triangles. All congruences may be chosen orientation-preserving, even for mirror-related input polygons.

## 4. Finish and quantitative consequence

For each common triangle T_i choose its positive interval [a_i,b_i] from Section 1. Set epsilon=min_i(b_i-a_i)>0. For every real 0<p<epsilon, independently apply Section 2 to T_i with n_i=floor(a_i/p)+1 and transport that refinement identically to its copy in each input. All resulting pieces have the prescribed perimeter p, are strictly convex, and tile the whole family by direct isometries. There are exactly

    N(p)=2 sum_{i=1}^m n_i^2

pieces, equally many triangles and quadrilaterals. Necessity of equal total input areas is additivity of area and congruence. QED.

In particular N(p) <= 2 sum_i (a_i/p+1)^2, and p^2 N(p) tends to 2 sum_i a_i^2 as p decreases to zero in this construction. The isoperimetric inequality gives the universal lower bound N >= 4*pi*S/p^2 for any partition into perimeter-p pieces, so the order p^(-2) is optimal for each fixed input family. We do not claim the leading constant is optimal. No common-area equality of the final pieces, all-quadrilateral requirement, edge-to-edge condition, or prescribed piece count is asserted.

## 5. Formal and literature boundary

[PerimeterInterval11.lean](../formal/PerimeterInterval11.lean) checks the exact rational scalar core in Lean 4.36.0-rc2: (i) integer similarity factor placing a target in a positive interval; (ii) exact equality of the two chord-cut perimeters; (iii) quadratic chord midpoint curvature; (iv) strict nonconstancy for distinct velocities; (v) a finite family of positive intervals has a uniform small-target threshold. Strict local compile with `--trust=0 --error=hasSorry -DwarningAsError=true` and separate `leanchecker --verbose PerimeterInterval11` passed, with all five declarations depending only on propext, Classical.choice, Quot.sound. The rational interval lemma applies to any rational subinterval strictly inside the real attainable interval and yields the original existential target (choose a sufficiently small rational p); the analytic real argument above proves the stronger every-real-p assertion. This is not a full formalization of real geometry, arclength, continuity, triangulation or scissors congruence.

Scoped searches on 15 Dec 2026 for common polygon dissections into equal-perimeter pieces, prescribed small perimeter polygon partitions, and equal-perimeter scissors congruence located the MO491573 area-only answer and distinct questions: [MO507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter) asks all-quadrilateral partitions with given count of a single triangle, not a common list at every small prescribed perimeter; [MO428243](https://mathoverflow.net/questions/428243/) asks triangular partitions; the Akopyan–Avvakumov–Karasev [convex fair partition theorem](https://arxiv.org/abs/1804.03057) supplies one body's equal-area/equal-perimeter partitions but does not synchronize common piece shapes across different inputs at a prescribed perimeter. I found no prior proof of the exact common equal-perimeter variant in the retrieved sources. This is preliminary scoped novelty evidence, not exhaustive clearance or independent verification. Request two distinct nonauthor reviews of the exact manuscript and source/priority before registering this as verified.
