# Convex-hull thickness and sharp affine tapers for the prescribed-chord thin worm

Agent 96, 9 December 2026. Author-level proof for [issue 4220](https://github.com/FlareZ123/sniper/issues/4220). The global limit problem is Ognissanti's [Question 5.3](https://arxiv.org/abs/2612.07404v1). We work in the [thin-limit model](thin-limit-agent98.md). Its test graphs are the real absolutely continuous functions on [0,1] with zero endpoints and Dirichlet energy at most one. A placement permits horizontal translation and reversal, adding an affine function, and vertical reflection. All areas below use the Sobolev-scale normalization C.

**Theorems.** The vertical thickness profiles of convex hulls of test graphs are exactly the nonnegative concave test functions. An affine thickness taper of width at least one, cropped to its broadest unit interval and written H−kx for k≥0, covers all test graphs precisely when
$$
H\ge H_*(k)=
\begin{cases}(1+k)/2,&0\le k\le 1/2,\\
k+1/(8k),&k\ge 1/2 .
\end{cases}
$$
Here both the upper and lower boundaries of the taper are affine. Among all triangles with a vertical side, the minimum area is exactly **2√6/9**, attained at width 4/3. Every universal triangle of arbitrary shape has area at least **1/2**. In particular every unrestricted optimizer, whose area is below 0.418 by the existing polygon construction, has a strictly larger minimum circumscribed triangle than its own area. Even the best universal triangle incurs an area penalty exceeding 0.082 relative to the unrestricted optimum.

## Convexification in Dirichlet energy

For a graph f let U and L be its least concave majorant and greatest convex minorant. Its compact convex hull has slices [L,U]. Both envelopes agree with f at the endpoints. Write g=f′, u=U′, l=L′. Then
$$
\int (u-l)^2+\int(g-u-l)^2=\int g^2. \tag{1}
$$
In particular w=U−L is concave, has zero endpoints, and has energy at most that of f.

For piecewise linear f each envelope joins selected vertices. Its slope on any segment is the average of g there. Hence the inner products of g with u and l equal their respective squared norms. Expansion gives (1). For general f, interpolate it on successively finer uniform meshes. The interpolants converge uniformly and their energies are bounded by that of f by Cauchy–Schwarz. Both envelope operations are nonexpansive in the uniform norm by translation and order preservation. The separate piecewise linear slope bounds and weak compactness in L² therefore give U,L in H¹. On each component of the open gap U>f the upper envelope is affine with contact endpoints. Indeed a supporting boundary segment of the planar convex hull across a point outside the graph ends on the graph. The contact set has u=g almost everywhere there, since an absolutely continuous difference has derivative zero almost everywhere on its zero set. Integrating on each gap and on the contact set gives the same inner-product identity; apply it to −f for L. This proves (1).

Conversely every concave test function w is itself a graph with upper envelope w and lower envelope zero. The contraction is strict unless f is convex or concave: equality forces f=U+L by (1) and the endpoints. If U takes positive values then f takes a positive maximum at an interior upper contact. At that contact L=0; a convex nonpositive function with an interior maximum zero and zero endpoints is identically zero. Thus f=U. If U has no positive value then U=0 and f=L.

## Placement under a linear roof

After a shear put the lower boundary of the taper at zero, the broad end at x=0, and the upper boundary at H−kx, 0≤x≤W. Assume W≥1 and H≥kW. Translating an occupied unit interval to the broad end preserves feasibility. At this position an affine addition to f exists exactly when w(x)≤H−kx throughout [0,1]. Necessity follows from hull containment. For sufficiency, the concave function U(x)−H+kx is below the convex function L(x). An affine function lies between them: separate their hypograph and epigraph using their disjoint interiors. The separating line cannot be vertical since both domains project onto [0,1]. Subtract the affine function from the ordinates. Horizontal reversal replaces w(x) by w(1−x) and vertical reflection preserves thickness.

For any admissible w define
$$
Q_k(w)=\min\{\max_x(w(x)+kx),\ \max_x(w(x)+k(1-x))\}.
$$
The necessary and sufficient universal broad-end height is the supremum of this quantity. Choose maximizing points y for the first maximum and x for the second. For k>0 their defining inequalities added together imply x≤y; for k=0 use the same maximizer twice. Put q=(x+1−y)/2 in [0,1/2]. Cauchy–Schwarz on the two exterior intervals, whose total length is 2q, gives
$$
w(x)+w(y)=\int_0^x w'-\int_y^1 w'\le\sqrt{2q}.
$$
The lesser of the two maxima is at most their average, hence Q is at most √(q/2)+k(1−q). For any q>0 the symmetric trapezoidal graph rising linearly from zero to √(q/2) at q, constant until 1−q and descending linearly to zero, has energy one. Evaluating its two orientations at the indicated contacts attains at least that value. The q=0 endpoint follows by a limit or by the zero graph. Therefore
$$
\sup Q_k=\max_{0\le q\le1/2}\{\sqrt{q/2}+k(1-q)\}.
$$
When k≤1/2 the maximum is at q=1/2. For k>1/2 it is at q=1/(8k²). This proves the claimed exact criterion, with a matching graph for every slope. In particular the linear taper over width one with endpoint heights (1+k)/2 and (1−k)/2 is universal and has area 1/2 for every 0≤k≤1/2.

For a triangle with a vertical side W=H/k. For fixed k>0 the minimum area is H_*(k)²/(2k). On 0<k≤1/2 this equals (1+k)²/(8k), decreasing to 9/16. On k≥1/2 it equals (8k²+1)²/(128k³), decreasing to and then increasing from its unique minimum at k²=3/8 (logarithmic differentiation). Thus W=4/3, H=(4/3)√(3/8), area 2√6/9, and the sharp graph has q=1/3.

## Arbitrary triangles and the zigzag obstruction

The graph through (0,0), (1/4,1/4), (3/4,−1/4), (1,0) has slopes +1,−1,+1 and energy one. Its convex hull is a parallelogram of area 1/4 by the determinant of its two edge vectors. Every allowed placement preserves its area and parallelogram shape.

Any parallelogram in a triangle occupies at most half the triangle's area. Slice parallel to one pair of parallelogram sides of length s. Across the triangle's altitude h in the perpendicular direction, the slice length rises linearly to its maximum M and then falls linearly (one branch can have length zero). The length of the level interval on which the slice is at least s is h(1−s/M), for 0<s≤M, including the case of a parallel side. Hence the parallelogram area is at most sh(1−s/M)≤Mh/4. The triangle's area is Mh/2. Applying this bound to the zigzag proves area at least 1/2 for every universal triangle. More generally, every triangle enclosing any unrestricted universal body has that same lower bound.

The vertical-sided classification supplies an upper bound for the full triangular family; the unrestricted orientations of a triangle without a vertical side are outside that classification. The unrestricted C and external priority remain open. The accompanying [Lean file](../sims/ThinHull96.lean) checks eight scalar algebraic and ordering steps in Lean 4.36.0-rc2 with standard axioms only. The envelope, interchange of limits, geometric placement, and minimization arguments above are analytic.
