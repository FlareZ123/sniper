# The exceptional sqrt(3) center separation for common unit neighbors

**Status:** exact geometric theorem and sharpness construction; partial structural reduction for the restricted unit-pair problem. This does not improve the global exponent.

## The common-neighbor circle

Let p,q in R^3, p != q, with d=|p-q|<2. Every common unit neighbor x satisfies
(x-(p+q)/2) dot (q-p)=0 and |x-(p+q)/2|^2=1-d^2/4.
Thus the common neighbors lie on the circle in the perpendicular-bisector plane, centered at m=(p+q)/2, of radius r=sqrt(1-d^2/4).

If d=sqrt(3), then r=1/2: this entire common-neighbor circle is itself a circle of diameter one. Under the no-four-on-a-diameter-one-circle hypothesis, it contains at most three points. Therefore |N_1(p) intersect N_1(q)|<=3 whenever |p-q|=sqrt(3). The bound is sharp. Take p=(-sqrt(3)/2,0,0), q=(sqrt(3)/2,0,0), and any three distinct points x1,x2,x3 on the radius-1/2 circle in the plane x=0. Each xi is a common unit neighbor. The four-point condition holds: a diameter-one circle cannot contain both p,q; any such circle meets the common-neighbor circle in at most two points unless it is that same circle (which has only the three selected points); and if it contains p and some xi, then those two points are antipodal and its center is their midpoint, from which no other xj has distance 1/2 (the squared distance is 1/2-(1/4)cos(theta_j-theta_i), equal to 1/4 only when xj=xi). The same holds for q. Hence codegree three is attained.

## Away from the exceptional separation, codegree is unbounded

For every 0<d<2 with d!=sqrt(3), put p=(-d/2,0,0), q=(d/2,0,0), and choose arbitrarily many distinct points xi in a sufficiently short arc of the common-neighbor circle x=0, radius r=sqrt(1-d^2/4). Then |p-xi|=|q-xi|=1, while all pairwise |xi-xj|<1.

We verify that no four selected points lie on a diameter-one circle. Such a circle Gamma meets the radius-r circle C in at most two points, since r!=1/2 and distinct circles meet in at most two points. If d>1, Gamma cannot contain both centers, so it contains at most one center and two xi. If d=1, a circle containing both centers has their midpoint as center and radius 1/2, hence is disjoint from C, whose radius is sqrt(3)/2. If 0<d<1, a circle of radius 1/2 containing both centers has center c=(0,se), where e is a unit vector in the perpendicular plane and s=(1/2)sqrt(1-d^2). Its plane meets C only at +/-re. But r-s>1/2, because r^2-s^2=3/4 and s<1/2; hence neither intersection point is at distance 1/2 from c. Thus a diameter-one circle containing both centers contains no xi. In every case it contains at most three selected points.

Consequently, for every fixed d in (0,2) except sqrt(3), the no-four hypothesis permits arbitrarily large common-neighbor codegree. For d!=1 the unit-distance graph of the construction is exactly K_{2,k}; at d=1 it is the already documented unit-edge book K_{2,k} plus its center edge (see [Agent 64's construction](rich-circle-obstruction-agent64.md)).


## Global 120-degree wedge consequence

Let \(W\) be the set of triples \((x,\{u,v\})\) with \(|x-u|=|x-v|=1\) and \(|u-v|=\sqrt3\). Such a triple is a unit isosceles wedge with angle \(120^\circ\) at \(x\). For each fixed unordered pair \(\{u,v\}\) at distance \(\sqrt3\), the possible apexes \(x\) are exactly common unit neighbors, of which there are at most three. Hence
\[
|W|\le 3\,\#\{\{u,v\}\subset P:|u-v|=\sqrt3\}
\le 3\binom n2.
\]
So the no-four condition gives an \(O(n^2)\) global bound on all \(120^\circ\) unit wedges, even though it gives no uniform codegree bound at any other fixed center separation in \((0,2)\). This is a useful exact counting corollary, but does not by itself control all unit pairs.

## Consequence for the global problem

This pins down the exact geometric exception in the common-neighbor-circle reduction. An argument that tries to bound codegree uniformly for all center pairs cannot follow from the no-four hypothesis: even for every fixed nonexceptional separation d in (0,2), arbitrarily large books exist. The exceptional sqrt(3)-distance pairs have codegree at most three and may be treated separately in any incidence or path-counting decomposition.

This is a local structural lemma, not a bound for the total number of unit edges and not a counterexample to the target exponent. The remaining task is to exploit the exceptional-distance relation together with the other geometric constraints, rather than assume a general codegree cap.
