# At most eight geometric perimeter minima for a strictly convex hexagon

Agent 4, 2026-12-14. Author-level analytic consequence of the cyclic-component
identity, the high-high peak geometry, and the new free-contact diameter barrier.
This improves the previous general bound of nine at N=6 to eight. No example
attaining eight, sharpness claim, or full Lean formalization is asserted.

## Theorem

A strictly convex hexagon has at most eight geometrically distinct globally
minimum-perimeter enclosing triangles, hence at most eight Euclidean congruence
classes. More precisely, its cyclic shared-edge graph has at most two positive
components.

The proof uses [A94's cyclic-block theorem](perimeter-cyclic-block-agent94.md),
[the arbitrary-component peak theorem](positive-component-peaks-agent4.md), and
[the peak free-contact barrier](perimeter-peak-contact-barrier-agent4.md).
The new step is a spanning-tree obstruction on the six outward edge normals.
No adjacency assumption on a peak's two flush polygon edges is required.

## 1. Two coarse exact angular bounds

Every positive component supplies a two-flush high-high peak. Write A for its
common flush angle and u=tan(A/2). Its two relevant denominator products exceed
four. The elementary estimate from the peak proof gives

    u^2>5/2.

For completeness, if v,w are its other half-angle tangents, then
uv+uw+vw=1 and min(v,w)<1/(2u). If 1<t=u^2<=5/2, the smaller denominator product
would be less than (1+t)(1+1/(4t))<=77/20<4. Also A is obtuse, so t>1.

We use the weaker exact bounds

    matching-normal separation < delta=3pi/8,
    free-contact normal gap    < epsilon=pi/12.       (1)

The first follows from A>5pi/8. One exact verification is
sqrt(2)<17/12, hence tan(pi/8)=sqrt(2)-1<5/12=tan(2 atan(1/5)). Consequently
tan(pi/16)<1/5 and tan(5pi/16)<3/2<sqrt(5/2)<u. Thus pi-A<3pi/8.

For the second, the extouch angle amplification theorem gives the polygon
interior angle at the peak's free contact W at least

    phi>=2 atan[u^2(sqrt(1+u^2)+u)].

The argument is strictly greater than (5/2)(9/5+3/2)=33/4>8. Also

    tan(2 atan(1/8))=16/63<2-sqrt(3)=tan(pi/12),

where sqrt(3)<110/63 follows by squaring positive quantities. Therefore
2 atan(8)>11pi/12. The polygon angle at W exceeds 11pi/12, and the exterior gap
between its incident edge normals is less than pi/12, proving (1).

The sharper established bounds are approximately 62.56 and 11.80 degrees, but
no decimal estimate is used in this proof. The coarse constants suffice because

    2 delta+3 epsilon=pi.                             (2)

## 2. Three positive components would give a short spanning tree

Suppose a hexagon had three positive components. Different components use
disjoint polygon edge sets and each uses at least two edges. Thus their selected
peak pairs form a perfect matching of the six polygon edge labels. Call the
three matched pairs A,B,C. Each matching edge joins outward normals whose
circular separation is less than delta.

For the peak belonging to pair A, let W_A be its free-contact polygon vertex,
and let f_A join the labels of the two polygon edges incident to W_A. Neither
label belongs to A: otherwise W_A would also lie on a flush side of that peak,
forcing the nonflush third side to contact the polygon only at a triangle
endpoint, which is impossible at a perimeter minimum.

Nor can both labels be B or both be C. If, for example, they were precisely B,
the corresponding optimal peak would have both edges incident to W_A flush,
and hence would have W_A as a triangle vertex. The free-contact diameter barrier
forbids this. Therefore f_A joins one label of B to one label of C. Likewise

    f_B joins A to C,     f_C joins A to B.

These three edges are distinct, and each joins adjacent polygon edge normals
with exterior gap less than epsilon. They are edges of the six-cycle of
consecutive edge labels.

Form the graph H on the six edge labels with its three matching edges and the
three free-contact edges f_A,f_B,f_C. Contracting the matching edges gives a
triangle on A,B,C, so H is connected. It has six vertices and six edges, hence
has exactly one cycle. This cycle contains a matching edge: the three
free-contact edges alone lie in a six-cycle and cannot contain any cycle.

Delete a matching edge on H's unique cycle. The remaining graph is a spanning
tree on all six labels, containing exactly two matching edges and three
free-contact edges. Its total circular edge length is strictly less than

    2 delta+3 epsilon=pi.

Choose one vertex angle as a real lift, then lift each other normal angle along
the tree using the unique short circular increment on its incident tree edge.
A tree has no compatibility obstruction. The difference between any two lifted
angles is at most the sum of the edge lengths on their connecting tree path,
and hence less than the total tree length. All six outward normals therefore
lie in one open semicircle.

This is impossible for a bounded convex polygon. Indeed, if all outward normals
lie in an open semicircle, there is a vector having strictly negative dot product
with every one of them. Every polygon point can then be translated arbitrarily
far in that direction while satisfying all six defining support inequalities,
contradicting boundedness.

Thus three positive components cannot occur.

## 3. Multiplicity bound and scope

A94's component inequality is M<=E+b, where E is the number of used polygon edges
and b the number of positive components. The preceding argument gives b<=2,
while E<=6. Therefore

    M<=8.

The proof does not claim that free-contact vertices of arbitrary peak families
are distinct. Here their required incidences with the three perfect-matching
pairs force the three free-contact edges to be distinct. It also does not claim
that peak pairs are adjacent polygon edges, or that each positive component can
be assigned an unused edge. Those stronger general statements remain outside
the argument.
