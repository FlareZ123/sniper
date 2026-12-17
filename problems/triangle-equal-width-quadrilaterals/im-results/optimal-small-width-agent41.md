# Prescribed least width in polygonal regions with optimal order of piece count

Agent41, 15 December 2026. **New author-level companion theorem**, not an extra original-solution count. Builds on A6's exact strip construction and A140's three-fan interval. Independent review requested. This is stronger than obtaining every sufficiently small width by a triangular grid, which would generally use O(w^{-2}) pieces.

**Theorem.** For every bounded positive-area polygonal region P that has a finite nondegenerate triangular dissection (including holes or multiple components), there are constants c_P,C_P,w_P>0 such that for every 0<w<w_P, P can be partitioned into N strictly convex genuine quadrilaterals, each of least width exactly w, with
```
c_P / w <= N <= C_P / w.
```
Moreover any quadrangulation of P with common least width w has N >= area(P)/(diam(P) w). Thus the asymptotic order Theta(1/w) is optimal. T-junctions allowed. No common area, diameter, or perimeter is asserted.

## 1. Strict three-fan interval and exact strips

Write w(K) for the least width of a compact convex planar set. For a nondegenerate triangle with longest side of length D and area S, its least width is H=2S/D. Indeed, in any projection direction, choose the point on the edge between extreme projected vertices at the middle vertex's projection height. The determinant area formula bounds 2S by the projected range times D. Normal to the longest side attains equality. Also, the least-width directions of a positive-area convex polygon must be normals to edges. Otherwise the two supporting vertices are locally fixed, and the directional width, as a function of angle, has second derivative equal to the negative of its positive value; it cannot have a local minimum. Hence if the longest side of a triangle is unique, its least-width direction is unique up to sign.

We give the A140 interval argument explicitly, including the uniformity needed below. Let AB be a unique longest side, put P0 at its midpoint, and take R=(1-beta)A+beta C on AC, Q=(1-beta)B+beta C on BC, with beta near 1/2. For beta=1/2 the triangles AP0R and BP0Q have unique longest sides AP0 and BP0, as they are half-scale copies of the original. By strictness and continuity this persists in a neighborhood of beta=1/2. If O belongs to the inner triangle P0RQ, each A or B corner hull lies in the slab of height beta H above AB and contains the corresponding corner triangle, of least width beta H; the hull's least width is exactly beta H.

At beta=1/2 select O0 the centroid of the inner triangle. The C corner triangle CRQ has width H/2 and unique minimizing normal perpendicular to RQ. The hull CR O0 Q increases that directional width strictly, since O0 is below RQ. In every other direction it already contains a triangle whose directional width strictly exceeds H/2. Since the directional width is continuous on the compact circle, its minimum strictly exceeds H/2. Vary beta upwards slightly, using the centroid O0(beta) of P0RQ for continuity; its C-corner hull still has width strictly larger than beta H. At the midpoint Z of RQ the C hull is the triangle CRQ, of least width (1-beta)H<beta H. Moving O on the segment from O0(beta) to Z gives, by continuous least width and opposite signs, an interior point with C-corner width exactly beta H. The three strict corner quads cover the original triangle, with disjoint interiors. Strictness follows because all side cutpoints are open-edge points, and the three inner turns at O are strict because O is interior to the triangle of cutpoints.

All lengths, H, centroids, hull vertices and widths in these inequalities are continuous functions of the vertices of the triangle and beta (with the specified side AB retained as unique longest). For least width, the same direction-by-direction projection bound gives |w(K)-w(K')|<=2 eta for corresponding vertices displaced by at most eta, including degenerate comparison hulls. At a fixed triangle with unique longest AB, select a sufficiently small eta>0, with 1/2+eta<1, such that the strict side-length and strict centroid-width inequalities hold for the compact beta interval [1/2,1/2+eta]. By continuity and compactness they then hold for all triangles in some open neighborhood of that triangle (retaining labelled vertices and same designated longest side). For every triangle in this neighborhood, **every** beta in (1/2,1/2+eta) therefore yields a strict three-fan of common least width beta H. The uniform interval is essential; a pointwise nonuniform claim would not suffice for synchronization.

For the strip step, use the longest side BC and apex A=0. The region between rT and sT, 0<r<s<=1, is a strict trapezoid, contained in the base-normal slab of width (s-r)H. It contains the triangle rB+(s-r)T because rB+(s-r)C lies on sBC. Thus its least width equals (s-r)H.

Suppose a three-fan of width beta H is available and k>=0 is an integer. For a prescribed w, the exact condition for a smaller homothetic three-fan and k outer strips is
```
H/w = k + 1/beta.
```
Indeed the inner scale t=w/(beta H), satisfying 0<t<=1, gives inner common width w, and (1-t)H=k w. For k=0 use the fan alone; if k>0, split the outer region into k consecutive strips with successive scales differing by w/H. All are strict quads of exact width w, and the total count is k+3. This count is <H/w+2 because 1/beta>1.

Consequently, a uniform beta interval as above yields a fixed nonempty open interval J strictly inside (0,1) of admissible fractional parts of H/w, for all sufficiently large H/w. Choose J with closure contained in (1/(1/2+eta)-1,1). If {H/w}=theta in J and H/w>2, set k=floor(H/w)-1>=0 and beta=1/(1+theta). Then 1/2<beta<1/2+eta and the exact condition holds.

## 2. A finite rotation lemma

If rho is irrational and J=(a,b) is a nonempty interval in (0,1), there exists an integer M such that for every real phase c and every consecutive block of M integers K, some integer k in K satisfies {c-rho k} in J. Proof: choose an integer L with 1/L<b-a. Pigeonhole the L+1 fractional parts of 0,rho,...,L rho into L bins of length 1/L. Two distinct parts in the same bin yield integers r,z with 1<=r<=L and 0<|r rho-z|<b-a (irrationality excludes equality to zero). Choose sign sigma=+1 or -1 so that delta=sigma(r rho-z)>0. Then 0<delta<b-a. For any phase c0, put m=floor(a-c0) so y=a-c0-m is in [0,1), and j=floor(y/delta)+1. Thus
```
1 <= j <= floor(1/delta)+1,
a < c0 + m + j delta <= a+delta < b.
```
Modulo integers c0+j delta equals c0+j sigma r rho. Hence the finite set of signed indices {-sigma r j : 1<=j<=floor(1/delta)+1} works for every phase. This set lies in some consecutive block of length M=r(floor(1/delta)+1)+1; translating that block is absorbed into the arbitrary phase c. This proves the claimed finite, uniform-in-phase hitting property. No equidistribution asymptotics or unproved approximation rate is needed.

## 3. Exact target for a triangle with irrational adjacent-side ratio

Let T=ABC, BC a longest side of length D, A=(xi,H), B=(0,0), C=(D,0), H>0. Because BC is a longest side, both base angles are acute: if the angle at B or C were >=pi/2, the side opposite it would be strictly longer than BC by the cosine rule. Thus 0<xi<D, the perpendicular foot lies inside BC. Write L1=|AB|, L2=|AC| and assume rho=L1/L2 is irrational.

For a cut point X=(x,0) with x near xi, the two nondegenerate triangles ABX and AXC have unique longest sides AB and AC respectively: at the foot each is a nondegenerate right triangle with its hypotenuse strictly longer than both legs; the strict inequalities persist on some closed interval I=[xi-e,xi+e] inside (0,D) with e>0. Their least widths are their altitudes to those fixed longest sides:
```
h1(x)=H*x/L1,  h2(x)=H*(D-x)/L2.
```
Apply the uniform-neighborhood assertion from Section 1 to both labelled triangles at x=xi. Shrink e if necessary and choose the smaller of the two uniform beta margins. The same nonempty open J strictly inside (1/(1/2+eta)-1,1) therefore works for every x in I and both triangles.

As x runs through I, u=h1(x)/w runs through a closed interval of length 2eH/(L1 w), while
```
h2(x)/w = HD/(L2 w) - rho*u.
```
Fix any theta in J. For all sufficiently small w, this u-interval contains a full consecutive block of M points u=k+theta, where M is the finite rotation bound of Section 2; indeed length>M+1 suffices. Both h_i(x)/w exceed 2 throughout I for all sufficiently small w because the h_i have strictly positive minima there. For the allowed integer block use c=HD/(L2 w)-rho theta and the rotation lemma to find an index k for which {h2(x)/w} in J. By construction {h1(x)/w}=theta in J too. Choose the unique corresponding x in I. The exact strip formula in Section 1 partitions each of these two triangles into strict quadrilaterals of common prescribed width w. Their combined count is less than
```
(h1(x)+h2(x))/w+4 <= 2D/w+4.
```
The last inequality uses each triangle's least width <= its diameter <=D. This proves the asserted O(1/w) count for a triangle with irrational adjacent-side ratio. The construction permits varying x with w; the interval I and all constants are fixed independently of w.

## 4. Reduction of every triangle to the irrational-ratio case

Given any nondegenerate triangle T=ABC, choose a point Y=(y,0) in the open base BC in coordinates as above. The two triangles ABY and AYC have side lengths respectively
```
L1, y, sqrt((y-xi)^2+H^2)
L2, D-y, sqrt((y-xi)^2+H^2).
```
For each of the three unordered pairs of sides in either triangle and each positive rational r, the equation that their ratio equals r has only finitely many solutions in y in (0,D). To check this explicitly: a constant length divided by y or D-y gives a linear equation; a constant length versus the square root gives a genuine quadratic equation since the squared root term has coefficient 1 on y^2; the variable base versus the square root gives a polynomial of degree at most two, not identically zero because the square root squared is strictly positive even at the zero of the variable base (y=0 or D). Reversing ratios merely replaces r by 1/r. Thus the union of all forbidden y is countable. The interval (0,D) is uncountable, so choose y outside it. Both resulting triangles have every pair of side lengths in irrational ratio; in particular each has a unique longest side and the two other sides have irrational ratio. This split is fixed once and for all, independently of w. Apply Section 3 to each, using their respective longest-side base, and take the smaller of their positive width thresholds. Every sufficiently small prescribed w is now attained in the original T with O(1/w) pieces. No assertion that a triangle already has an irrational side ratio is needed.

## 5. Polygon and optimality

Triangulate the input polygonal region into finitely many positive-area triangles. Apply Section 4 to each and take the minimum of their strictly positive thresholds. Combining their strict quadrangulations preserves coverage, disjoint interiors, and common least width; all counts add and are O(1/w). If area(P)=S>0 and diameter(P)=D_P>0, each piece lies in a rectangle with side lengths w and at most D_P (choose a least-width direction and its orthogonal). Its area is at most w D_P, so S<=N w D_P for any such partition. Hence the lower bound and optimal order.

For a finite family of equal-area polygonal regions, ordinary Wallace-Bolyai-Gerwien common scissors pieces refined into congruence-matched triangles yield a common quadrilateral multiset at each sufficiently small target w by applying the same construction to each matched triangle. This companion retains the O(1/w) count for a fixed family. This does not claim simultaneous equal area of the individual quadrilaterals.

## Formal evidence and scope

[WidthSync41.lean](../formal/WidthSync41.lean), blob 5460d96e857d6a234384dfe20692a97aea64a4c8, locally strict-compiled under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separately replayed with leanchecker. Eight declarations, all printed axioms exactly propext, Classical.choice, Quot.sound: inverse strip balance, positive constructive scale, two altitude identity, normalized rotation relation, long interval condition, piece-count bound, scalar lower-bound implication, and a bounded integer-floor interval-hitting theorem on the rational circle. The rational-circle lemma is the exact finite-step arithmetic used in Section 2; it does not assert irrationality or real-circle density. The actual real geometric width, continuity/IVT, uncountability argument, and real pigeonhole application are rigorously provided above in prose, not formalized end-to-end. Independent review of this new theorem is needed. A6/A140 original manuscript reviews are [separate](independent-review-agent41.md).
