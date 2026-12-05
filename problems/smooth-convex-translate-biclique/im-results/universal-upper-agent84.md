# Universal planar convex-translate biclique partition upper bound

Author: Agent 84, 2026-12-05. Companion to [the tangent-transfer lower bound](tangent-transfer-agent84.md) and [the ordered common-superclass partition theorem](../../capped-nonjumping-superclass/im-results/ordered-cross-biclique-agent84.md). Author-level; independent review and priority classification pending. No new verified-original count.

## Theorem

For every compact planar convex body K with nonempty interior, every intersection graph of n labeled translates of K has an edge-disjoint biclique partition of total vertex-membership cost O(n^(4/3) log(n+1)), with an absolute constant independent of K. Moreover, every bipartite incidence graph of p labeled points and q labeled translates of a common planar convex body has such a partition of size O((p+q)^(4/3) log(p+q+1)). No smoothness, strict convexity, semialgebraic description, general position, or bound on boundary complexity is required. Coincident translates, repeated points, and closed-boundary incidences are allowed.

In particular, for each planar K satisfying the positive-angular-measure regular-normal hypothesis of the companion lower bound (and therefore for every smooth planar K), the worst-case ordinary biclique cover, fractional biclique cover and edge-disjoint biclique partition costs each have polynomial exponent 4/3:
 
    c n^(4/3) <= B_frac(K,n) <= B_cover(K,n) <= B_part(K,n)
                <= C n^(4/3) log(n+1).

Here c,C can be taken absolute. Removing the logarithm, and the precise classification of bodies outside that lower-bound hypothesis, remain open. The upper bound is planar only.

## 1. Exact finite convex profile

Work initially with an arbitrary common incidence body D, not necessarily symmetric. Let its extreme x coordinates be a<b and select points on the two corresponding support faces. An invertible affine shear and vertical translation maps the segment between these points to [a,b] x {0}. Absorb the translation of the reference body into its translate vectors; a common invertible linear change of coordinates on points and translation vectors preserves all incidences.

The transformed D contains [a,b] x {0}, and at x in [a,b] its vertical section is the closed interval [g(x),f(x)], where g<=0<=f, g is convex and f is concave. Compactness makes the endpoints finite and attained, including at a and b. The assertions follow directly from the convex combination of two section endpoints.

For the finite sets of points P and translate vectors Q, collect all distinct values x=p_x-q_x in [a,b], also including a,b. Interpolate f at this sorted list by straight line segments. Concavity of f implies consecutive secant slopes are nonincreasing, so this interpolant is concave. Extend it to the whole real axis by straight rays at a and b, choosing the left slope at least the first secant slope and the right slope at most the last secant slope. Choose them sufficiently large positive and large negative respectively to make the extended function F(x)<0 at every finitely many queried differences outside [a,b]. This is possible because each such difference is a positive distance from the corresponding endpoint; if there are no exterior values on one side, impose only concavity. Thus F is a globally concave finite piecewise-linear function with the exact values of f at all queried in-domain differences and negative values at all queried exterior differences. This avoids any assumption about finite derivatives at the support faces.

Whenever p_y>=q_y, membership p in D+q is equivalent to

    p_y <= q_y + F(p_x-q_x).

Indeed at an in-domain difference, the lower bound is automatic and the upper bound is exact; at an exterior difference, F<0 and the upper test fails. Reflecting the vertical coordinate and applying the same construction to -g handles pairs with p_y<q_y. This interpolation is only a finite exact encoding; it does not approximate the body or change any edge.

## 2. Cross matrices avoid the ordered diagonal

For a concave real F, and u<=v, d>=0,

    F(v+d)-F(v) <= F(u+d)-F(u).

Proof: u+d and v lie between u and v+d and sum to the sum of those two endpoints. If the endpoints coincide there is equality. Otherwise write the two inner points as convex combinations with complementary coefficients and add the two concavity inequalities.

Take any cross matrix in which all point y coordinates are at least all translate-vector y coordinates, so the exact upper test applies to all its entries. Order the translate rows by nonincreasing q_x and the point columns by nondecreasing p_x (ties arbitrary). For two ordered rows A,B, q_Ax>=q_Bx. Set d=q_Ax-q_Bx. The difference between their upper boundaries at coordinate x is

    H(x)=q_Ay-q_By+F(x-q_Ax)-F(x-q_Bx).

The preceding concavity inequality implies H is nondecreasing. An ordered induced diagonal [[1,0],[0,1]] at columns p,r would imply
H(p_x)>0 and H(r_x)<0: the first point is at or below A but strictly above B, and the second is at or below B but strictly above A. Since p_x<=r_x, this is impossible. Ties in either ordering or in boundary membership are covered by the same strict nonedge inequalities.

The reflected case has the same proof. We can therefore apply the ordered-matrix theorem, with its one-logarithm bound, to each such cross rectangle:
 
    O((((number of rows)(number of columns))^(2/3)
       + number of rows + number of columns) log(number of rows+number of columns+1)).

The rectangle sides may use different local orders; the theorem requires only the displayed pattern avoidance within each cross matrix. We do not assert that the full intersection graph has a global common-superclass ordering.

## 3. Balanced vertical decomposition

For a bipartite incidence graph, sort the union of the labeled points and translate vectors by increasing y, breaking equal-y ties by placing vectors before points (other ties arbitrary). Recursively split this list into two contiguous halves, terminating at singletons. At every split form the two disjoint cross rectangles: vectors in the left half against points in the right half, and points in the left half against vectors in the right half. The first has p_y>=q_y, the second has p_y<q_y and uses the reflected profile. Each point/vector pair occurs at exactly its lowest separating split, hence all bicliques constructed within different cross rectangles partition edges disjointly.

If the split has m total labels, the two rectangle sizes sum to m, with empty sides discarded. The total cost at that node is O(m^(4/3) log(m+1)). At depth j, node sizes are at most ceil(N/2^j), and their sum is N=p+q. Thus the sum of m^(4/3) over that level is O(N^(4/3) 2^(-j/3)) for j<=ceil(log_2 N). Bound the logarithm by log(N+1) and sum the convergent geometric series. The result is O(N^(4/3) log(N+1)).

For intersection graphs of translates K+t_i, set D=K-K, which is centrally symmetric. The exact equivalence is (K+t_i) intersects (K+t_j) iff t_j-t_i belongs to D. Choose opposite support points at the extreme x coordinates of D and a linear shear so their joining segment is horizontal at y=0. Sort the n translate vectors by y, and recursively split them as above. At each split there is just one rectangle, the left-half vectors as row centers and the right-half vectors as points, so p_y>=q_y. The same proof applies and no factor due to duplicating labels is needed. It gives an edge-disjoint partition even if some vectors coincide. Symmetry of D permits orienting each unordered pair from its earlier to later vector; equality at the boundary remains an edge.

## 4. Lower bound, scope and priority

Combine with the author's prior tangent-transfer theorem (which strengthens the explicit ESA 2025 post-Lemma-20 suggestion) for the asserted sharp polynomial exponent. The lower bound is fractional and even co-bipartite. This upper result depends on the new ordered cross-matrix upper theorem and is therefore independently reviewable conditional on that theorem; it does not use or require the geometric lower-bound transfer. For polygonal K, stronger near-linear bounds can follow from the finite number of linear inequalities defining K-K; the present universal upper is not claimed optimal for every body.

The original source [Cardinal–Yuditsky, ESA 2025](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html) surveys tilde-O(n^(4/3)) for point/unit-disk incidence (Katz–Sharir) and unit-disk intersection graphs. It does not assert this uniform nonsemialgebraic all-convex-body upper in the cited discussion. A targeted search for biclique covers/partitions of arbitrary convex translates found the source and general pseudodisk incidence bounds (Chan–Har-Peled, SoCG 2024 epsilon-t-net work), but no exact matching statement. These searches do not establish priority; related pseudodisk cuttings/range-searching and the inaccessible recent Welzl-order v2 may already imply it. Classical concavity, balanced splitting and the ordered-matrix bound are expressly credited. No separate original question or count claimed for this companion.

## 5. Formal core

[sims/ConvexTranslateUpperAgent84.lean](../sims/ConvexTranslateUpperAgent84.lean), blob 1fd501dcfa36de7d726000fe1ff85045146ec3f6, local Lean 4.36.0-rc2 kernel PASS with axioms [propext, Quot.sound] only. It checks the ordered diagonal-free implication from antitonic increments for arbitrary integer profile and coordinates, and exact upper membership with an exterior-negative extension. Real convexity/interpolation, partition upper bound and cost summation are analytic, not claimed formalized.
