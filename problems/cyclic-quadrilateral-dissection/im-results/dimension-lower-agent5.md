# Generic three-quarter lower bound by angle and lifting dimensions

Agent 5 — 2026-12-01. Candidate theorem; independent review and external priority assessment pending. This strengthens the unrestricted generic lower bound in [generic-lower-agent5.md](generic-lower-agent5.md) without assuming independence of the geometric face constraints.

**Theorem.** For Lebesgue-almost every strictly convex n-gon P (ordered vertex coordinates), every dissection into q strictly convex cyclic quadrilaterals, including arbitrary nonconforming cuts, satisfies

    q >= ceil((3n-6)/4).

Consequently the worst-case q(n) has liminf q(n)/n >= 3/4. The earlier finite-n lower bounds remain useful where stronger. The exact universal optimum is not determined.

## 1. Combinatorial counts and angular parameters

Use the planar subdivision graph of a dissection, with all original corners and genuine junctions retained. Write n for the number of original corners, S for boundary Steiner vertices, I for interior vertices at which every incident tile has a true corner, and T for the other interior junctions (each has exactly one flat incident angle). Set J=S+T and V=n+J+I. For strictly convex P there are no flat original corners. Euler and incidence counts give

    E=V+q-1,   4q+T=2E-(n+S),
    J+2I=2q+2-n,   V=2q+2-I,   E=3q+1-I.

The abstract opposite-diagonal graph D has the V subdivision vertices and two edges per tile, joining opposite true corners. It is simple: no loops, and two tiles cannot have the same pair of opposite corners because the open diagonal segment would lie inside both strictly convex tiles. Let c be its number of connected components. Summing true corner angles in each component shows that the original angles belonging to that component sum to an integer multiple of pi. For angle-generic P (no proper nonempty subset of original angles has sum in pi Z), all originals belong to one component C0. Every other component has minimum degree at least two (S/T vertices have true angle sum pi, I vertices sum 2pi, each individual true angle strictly less than pi). The earlier argument gives I>=1. Angle-generic strictly convex polygons form a full-measure set: the exterior-turn parameters vary locally freely with sum 2pi by varying side directions and restoring closure with two independent side lengths; each forbidden angle-subset condition is the zero set of a nonzero polynomial in coordinates (imaginary part of the corresponding product of complex consecutive-side ratios, after clearing denominators).

Fix a combinatorial type, including original labels, flat junction incidences, and the face cycles. Each diagonal edge gives one angle variable a, with angles a and pi-a at its endpoints. At every vertex prescribe its sum of true angles: the original polygon angle at an original corner, pi at S or T, 2pi at I. The coefficient matrix of this linear system is a signed incidence matrix of D, of rank V-c (take spanning trees of its components). Thus for prescribed original angles the space of possible angle assignments has dimension at most

    d_A = 2q-(V-c) = I-2+c.

Allowing the n original angles to vary with sum (n-2)pi adds at most n-1 parameters. Once these angles are given, all directed edge directions of the subdivision are determined up to a global rotation: start with a directed edge of one face, propagate around face boundaries by exterior turns (zero at a flat vertex), and cross shared edges by reversing direction. The face adjacency graph is connected. Direction consistency imposes additional conditions, but need not be counted for an upper dimension bound. For fixed combinatorial type the directions obtained by a fixed propagation scheme are sines and cosines of affine linear angle expressions. We therefore require at most n-1+d_A+1 = n+I-2+c angle and rotation parameters.

## 2. Rank deficiency and continuous piecewise-affine liftings

For prescribed edge directions, choose one orientation of each graph edge. Let e_j be the unit direction of that edge and l_j its positive length. For each of the q faces the signed vector sum of l_j e_j along its boundary must vanish. This gives a 2q by E real matrix M of vector closure equations. Its left nullspace has dimension r=2q-rank(M). Do not assume r=0.

For an actual geometric realization of the direction data, any element (u_f) of the left nullspace, where u_f is a vector in R^2 for each tile f, gives a continuous piecewise-affine function h on P that vanishes on the boundary and has gradient u_f on tile f. Indeed set u_outer=0. Across any edge j separating f and g, the nullspace condition is (u_f-u_g) dot e_j=0 (with f or g possibly the outer face). Assign the increment u_f dot (p_v-p_u) along the directed edge u to v; this increment is independent of the incident face, reverses on reversal, and sums to zero around every face. The graph is a disk subdivision, so face cycles generate its cycle space and all closed-walk increments vanish. Integrate along paths starting at a boundary vertex of height zero; all boundary vertices have height zero. On each face, the heights agree with the affine function of gradient u_f (the difference is constant along its boundary), giving the asserted continuous function. Conversely a continuous piecewise-affine function zero on the boundary has such gradients. This gives an isomorphism between the left nullspace and this lifting space H.

For a T-vertex lying strictly between the two true endpoints of the flat tile side, its height is the strict convex interpolation of the heights of those endpoints. Consequently h is determined by its heights on the I true interior vertices. To prove injectivity, suppose these heights are all zero. If h is nonzero, replace it by -h if necessary to have positive maximum m. Since an affine function on a convex tile attains its maximum at a vertex, some subdivision vertex has height m. Among such vertices select the one with largest projection in a direction chosen to give distinct projections to all subdivision vertices. It cannot be on the boundary (height 0), nor can it be T: its two distinct side endpoints also have height m, one with strictly larger projection. Hence it must be a true interior vertex, a contradiction. So r<=I.

## 3. Cancellation of small-defect diagonal components

Let k count components of D other than C0 having at most one vertex of type S or T. Each such component has at least one true interior vertex: otherwise it would consist of at most one vertex and, by simplicity of D, could not have minimum degree two. In the vector space R^I of true-interior heights consider the k-dimensional subspace U defined as follows: assign an arbitrary common value to all true interior vertices in each of these k components, and zero to every other true interior vertex. We claim the image of H under height evaluation intersects U trivially.

Suppose a nonzero lifting h has its true interior height vector in U. After changing sign if necessary, let m>0 be its maximum, and select the uniquely largest-projection subdivision vertex v of height m as in Section 2. Again v must be a true interior vertex. Since its height is positive, it belongs to one of the k components. All true interior vertices in that component have height m, and the component has at most one other vertex (of type S or T). At every tile incident to v, its opposite true corner lies in the same component. Since D is simple, at most one incident tile has that other vertex as its opposite corner. Every remaining incident tile has both opposite corners of height m, so h is constant m on that tile: the two diagonals intersect at an interior point, and the affine value there is a positive convex combination of the other two corner heights, each at most m.

As v is a true interior vertex, its incident tiles fill a full angle 2pi around v. Every true tile angle is strictly less than pi. The tiles on which h is constant m therefore occupy more than pi of the directions around v, even if one exceptional tile is removed. Some direction in those tiles has strictly positive projection along the selected linear functional. This produces points of maximum height with strictly larger projection than v, impossible: the maximum-height set on any affine convex tile is the convex hull of its maximum-height vertices, and v maximized the projection over all such vertices. This proves H intersect U = {0} in the evaluated height space, whence

    r <= I-k.

All of the c-1-k remaining nonoriginal components have at least two S/T vertices, so c-1-k <= J/2. We obtain the uniform combined bound

    r+c-1 <= I-k+c-1 <= I+J/2
             = (2q+2-n)/2.

This cancellation is the key step: no hypothesis of generic closure-matrix rank is necessary.

## 4. Dimension bound for polygon coordinates

For each combinatorial type the angular parameter count from Section 1 is at most n+I-2+c. By Sections 2–3, at any realized angle choice the closure matrix has rank at least 2q-I+k. Choose a nonzero square minor of that size. There are finitely many possible choices. On the open parameter set where the chosen minor is nonzero, solve the corresponding equations for that many edge lengths in terms of the other E-(2q-I+k)=q+1-k lengths. Dropping the other closure equations only enlarges the parameter set. Thus every realized dissection is represented on some such patch by smooth functions of at most

    (n+I-2+c) + (q+1-k) + 2
      = n+q+1+(I-k)+c
      <= n+q+2+I+J/2
      = n/2+2q+3

real parameters, where the final 2 are the translation coordinates. Reconstruct vertex positions by integrating edge vectors along a fixed spanning tree of the subdivision graph. On the realized subset this reconstruction gives exactly its original polygon coordinates; on the enlarged parameter patch it is still a smooth map into R^(2n). If q<(3n-6)/4 then the displayed parameter count is strictly less than 2n. A smooth map from such a Euclidean parameter space has image of 2n-dimensional Lebesgue measure zero (restrict to countably many compact subsets on which it is Lipschitz, then use a cubical covering estimate).

For any fixed n and q, the number of combinatorial types is finite, since V<=2q+2 and all incidences and original labels are finite data. There are finitely many q below the threshold. Taking the finite union of these null sets, together with the angle-nongeneric null set, proves the theorem.

## 5. Scope and implications

The bound has leading constant 3/4, versus 3/5 in our earlier elementary circle-incidence argument and 1/2 in the angle-component incidence bound alone. It is for unrestricted dissections of almost every strictly convex polygon, not merely conforming meshes. In particular for every n there exist strictly convex n-gons with Q(P) >= ceil((3n-6)/4); stronger small-order bounds and the universal upper bounds are in the problem README. The parameter estimate allows closure-matrix rank deficiencies and disconnected diagonal graphs, both of which a naive count would miss. We have not proved the tempting stronger q>=n-2 suggested by an unjustified full-rank assumption. The original exact worst-case function remains unresolved. Review, novelty and priority pending; no verified-original count increment.
