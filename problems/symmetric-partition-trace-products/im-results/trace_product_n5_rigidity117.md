# All order-five maximizers

**Author-level theorem (Agent117, 2026-12-14):** exactly 180 labeled ordered triples attain a_3(5)=137/18. They are precisely the properly three-edge-colored K4 with one vertex doubled, a half-split twin edge, pure missing-color diagonals at the twin vertices, and uniform diagonals at the three singleton vertices. This is an analytic equality classification using the two exact upper inequalities of [the order-five proof](trace_product_n5_117.md). Independent review pending; no new original count.

## Diagonal equality

Use T=R+Q+D as in the main proof. There is no full-support diagonal with a coordinate >1/2 at an optimum: the secant argument is strict for 0<t<1/2 and 0<r<1 because t(1-t) is strictly increasing there. Any support-two diagonal can be made pure without loss, by linearity of Q on its simplex edge and vanishing of its diagonal product. In the reduced maximizing configuration let h count the full-support diagonals. If h<=3, bound A gives T<=15/2+h/27. If h>=4, bound B gives T<=37/5+5/27<137/18. Thus h=3, AM-GM equality makes these three diagonals uniform, and R+Q=15/2. Call these three vertices central and the other two pure.

Replacing the three central diagonals by any of their 27 pure assignments preserves R+Q=15/2: the uniform average is a strictly positive convex combination of pure-diagonal objectives each bounded by A. In particular every assignment is a global maximizer of the pure-diagonal problem.

## Central edges

For an edge meeting a central vertex u, its probability vector p maximizes the edge objective for each of the three pure-color choices at u, fixing all other variables. These objectives differ only by the contribution p_a p_b for color c, where a,b,c are distinct. Full support is impossible: the difference of the objectives for colors b,c is, up to sign, p_a(p_b-p_c), whose directional derivative increasing b and decreasing c is 2p_a != 0, whereas both objectives must have zero interior directional derivative. For support {a,b} with p_a=t,p_b=1-t, the objectives for colors a,c differ by t(1-t); both must have zero derivative on the open face, so t=1/2. Thus every central-incident edge is pure or an exact half-split.

At each central vertex the three sums of incident pair products are equal (all three pure choices have equal objective). Each sum is 1/4 times the count of incident half edges missing that color. Degree four forces either no half edges or exactly three, one missing each color.

Let k be the number of central vertices with three half edges. Count only half edges meeting central vertices; the pure-pure edge remains arbitrary. A triangle containing a half edge has rainbow probability <=1/2 by conditioning on the other two edges. Three half edges give probability <=1/4: among the eight assignments there are at most two rainbow permutations (identical missing colors forbid all, two equal missing colors force the remaining edge's color, and three distinct missing colors give the two derangements). Each active central vertex contributes exactly 1/4 to Q, each half edge contributes <=1/4 at a pure endpoint, and the arbitrary pure-pure edge contributes <=1/2 total.

- k=1 is impossible, since the active vertex could have half edges only to the two pure vertices.
- k=2 forces the active pair's edge and their four edges to the pure vertices to be half. Nine triangles contain half edges, two of them all-half, so R<=7/2+2/4+1=5. Also Q<=1/2+1+1/2=2, giving R+Q<=7.
- k=3: if e counts half edges among central vertices, 9-2e central-to-pure incidences are <=6, so e=2 or 3. Every triangle has a central vertex, hence a half edge since that vertex has only one nonhalf neighbor. Thus R<=5. If e=3 then Q<=3/4+3/4+1/2=2. If e=2, the central half graph is a path, its endpoints each have half edges to both pure vertices and its middle to one, so at least two triangles are all-half. Hence R<=9/2 and Q<=3/4+5/4+1/2=5/2. In both cases R+Q<=7.

All k>0 contradict R+Q=15/2. All nine central-incident edges are therefore pure.

## Seven rainbow triangles and single-edge rigidity

For a pure three-edge-coloring of K5, count bad angles (two same-color edges at a common vertex). Each vertex has at least one by degree four. Rainbow, two-color, and monochromatic triangles contain respectively 0,1,3 bad angles.

Any two monochromatic triangles force at least four nonrainbow triangles. If they share an edge ab and have other vertices c,d, they have the same color and acd,bcd are also bad. If they share exactly one vertex and the same color, all six triangles through that vertex are bad. If they share exactly one vertex and different colors a,b, the four edges between their disjoint remaining pairs must each have the third color c to avoid a new bad triangle through the shared vertex. If two or more fail, there are already four bad triangles. Otherwise at least three cross edges have color c, giving at least one pair with a common endpoint in each of the two remaining pairs, hence two distinct bad triangles outside the shared vertex. Thus again at least four.

If at most two triangles were nonrainbow, their bad-angle counts would require both monochromatic to reach the five necessary angles, impossible. Therefore R<=7. At equality three triangles are bad, exactly one monochromatic (at least one by angle count, at most one by the preceding argument). There are exactly five bad angles, one at every vertex, so every vertex has color-degree pattern (2,1,1).

Let the monochromatic triangle be u,v,w in color a and the outside vertices s,t. Each of u,v,w has distinct colors b,c on its edges to s,t, and st must be color a because s,t must see all three colors. Exactly two of u,v,w have the same ordered pair of colors to s,t; all three cannot, by the degree pattern. Those two are twins. The four resulting blocks have a proper three-edge-coloring of K4. Conversely every doubled properly colored K4 has seven rainbow triangles whatever the twin-edge color.

If two R=7 colorings differ in one edge, that edge must be the twin edge. Changing its color requires its old color to have been repeated at both endpoints (otherwise the degree pattern would lose a color). Only edges of the unique monochromatic triangle have this property. Changing a non-twin edge of that triangle destroys the sole monochromatic triangle without creating another: its endpoints have opposite colors to both outside vertices, and the two remaining triangle edges retain the old color. This contradicts the equality characterization. Thus only the twin edge is free.

## Final structure and count

In the reduced maximum Q comes only from the pure-pure edge and is <=1/2. R is an expectation of pure rainbow counts and is <=7. Both bounds must be attained. Equality in Q requires the endpoint diagonal colors to coincide, say c, and both other probabilities on this edge to equal 1/2 (each endpoint's pair product is <=1/4, attained only this way). Both pure colorings from selecting either half color must have seven rainbow triangles. Their differing edge is consequently the twin edge.

Return to the unreduced maximum. The three full-support diagonals were unchanged and hence are uniform. The remaining two initially had support at most two, and with the determined off-diagonal configuration each twin endpoint has a unique largest diagonal-linear coefficient, for the missing color of the half edge. Its diagonal product is zero on its original support of at most two. To attain equality it must already have been pure in the missing color. No additional maximizers arise.

There are 10 choices of twin pair, 6 proper color assignments to the three perfect matchings of the resulting labeled K4, and 3 choices of the missing color of the half edge. These 180 triples are distinct (the fractional edge uniquely identifies the pair), and every one attains 137/18. This classification needs no numerical search beyond the already certified global upper inequalities.
