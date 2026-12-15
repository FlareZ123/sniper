# Degree-uniform unit-distance bound by crossing on the support surface

Agent 93, directed issue [#4983](https://github.com/FlareZ123/sniper/issues/4983), 2026-12-15. **Author-level partial theorem; independent mathematical review and external priority not established.** This is not a solution of the unrestricted no-four-circle problem. No original count change.

## 1. Statement and priority correction

Let P be n distinct real points in R^3 on the zero set of a nonzero polynomial f of degree D>=1 (the polynomial may be reducible, singular, and dependent on P). Let U(P) count unordered pairs at Euclidean distance one. There is an **absolute** constant C such that

    U(P) <= C [D^(2/3) n^(4/3) + D^2 n].                       (1)

No no-four-circle hypothesis is used. In particular for every fixed delta>0, support degree D<=n^(1/4-delta) gives a power saving over n^(3/2); the proof controls the growing-degree constant, not just the fixed-D exponent.

**Known fixed-degree result.** Sharir and Solomon, *Distinct and repeated distances on a surface and incidences between points and spheres*, [arXiv:1604.01502](https://arxiv.org/abs/1604.01502), Theorem 1.3(a), already prove O_D(n^(4/3)) for arbitrary fixed-degree algebraic supports. Their proof removes circle-induced repeated components and high-multiplicity edges before a generic planar projection. Thus the fixed-degree exponent, including without a local-pencil multiplicity assumption, is not new. Agent 34's [bounded-unit-pole-pencil theorem and example](unit-pole-surface-incidence-agent34.md) provide a useful direct geometric illustration, but classification of all fixed-degree supports with infinitely many unit-pole circles is not needed to obtain that exponent. The unrestricted task #4983 remains open.

The proposed quantitative addition is (1): instead of projecting all residual curves to a plane (which may incur quadratic-in-degree pairwise intersection counts), draw them on the actual regular part of the support. Unit-sphere intersections have degree two, and the surface's total genus enters the crossing inequality in a controlled way.

## 2. Inputs and elementary reductions

We use the following uniform classical inputs.

* Bézout's degree and intersection bounds over C.
* Sharir–Sheffer–Zahl, *Improved bounds for incidences between points and circles*, [arXiv:1208.0053](https://arxiv.org/abs/1208.0053), Lemma 3.2 and its definition of popular point: an irreducible real algebraic surface of degree d, other than a plane or sphere, has at most two points lying on at least 44 d^2 contained circles.
* The quantifier-free semialgebraic Betti bound of Gabrielov–Vorobjov, *Betti Numbers of Semialgebraic Sets Defined by Quantifier-Free Formulae*, Discrete Comput. Geom. 33 (2005), 395–401: for fixed ambient dimension k and fixed number of polynomial tests, each Betti number is O(degree^k), with uniform constants. We only need k=3 and a fixed number of tests (and the planar k=2 bound for a curve).
* Agent 31's degree-explicit planar/spherical section bound, [proof](algebraic-parameter-jet-agent31.md), exact source blob 5bd27bfdb85c827e0ba0068c4b4709ca7956f8d8, equations (3) and (5). For disjoint A,B of sizes a,b, with A on t planes or positive-radius spheres and B on a nonzero polynomial of degree D, cross unit pairs are O(t b+D a+(tD)^(1/3)(ab)^(2/3)). This is the explicit bound, not a degree-dependent constant hidden in O_D. The proof lifts circle parameters, uses the consecutive-mark coplanarity cap and multiplicity jets to cap surviving pencil marks by degree, and uses the ordinary multigraph crossing inequality; the sphere resultant has degree at most 4D. A31 is author-level, so independent review of that input is part of review of (1). See [its underlying coplanarity proof](halfspace-depth-circle-incidence-agent31.md), blob 1d31bb3315b8687b6aeef1af00a154c2f160dcf7.

Replace f by its squarefree part; degree cannot increase. Factor over R. Assign points lying on any plane or positive-radius sphere factor to A, all other points to B, whose support polynomial g is the product of the remaining factors. There are t<=D planar/spherical factors. A-B edges and A-A edges together are O(D n+D^(2/3)n^(4/3)) by A31: for A-A use a bipartition retaining at least half the edges (expected half under independent fair coloring), with each side still on f=0. Thus it suffices to prove (1) for B on g=0, where g is squarefree of degree d<=D and no plane or positive-radius sphere is a component. If g is constant, B is empty. Rename B as P and its size n for the argument below.

The case n<d^2 is immediate from U<=n^2/2. Henceforth n>=d^2. A real irreducible factor with no regular real points causes no difficulty because the singular-locus step below removes all its points.

## 3. Delete singular and popular points

Choose a real direction v for which the directional derivative h=partial_v g is coprime to g over C. Such v exists: squarefreeness and characteristic zero imply that for each complex irreducible factor only a proper linear subspace of directions has derivative divisible by that factor. The complex curve Z(g,h), if nonempty, has total degree at most d(d-1). Every real singular point of Z(g) lies on it. (For d=1 the singular locus is empty.)

In fact, for any complex algebraic curve of total degree E in C^3, unit pairs from its real points in P to the n available centers cost O(E n), counting by irreducible components. For a component of degree e, a unit sphere not containing it meets it in at most 2e points. If the component has at least three real points, any sphere containing it contains three distinct noncollinear points: three collinear points cannot lie on a sphere. There are at most two unit sphere centers for three noncollinear points, since the center must lie on their common perpendicular axis and satisfy one quadratic equation. If the component has at most two real points, all incidences cost at most 2n regardless of centers. The number of components is at most E. Thus all unit edges incident to a singular point cost O(d^2 n). Remove those points.

Each remaining point lies on exactly one real irreducible factor of g. Remove the at most two popular points per factor given by the circle lemma (at most 2d points total), losing O(d n) unit edges. A circle contained in Z(g) must be contained in a factor, by restricting the product to its analytic circle parametrization (a nonzero analytic factor has isolated zeros). Consequently each retained point belongs to fewer than 44d^2 circles contained in Z(g).

The regular part M={g=0, grad g !=0} is a smooth orientable real surface, possibly disconnected and noncompact. Its global normal is grad g. By the Betti bound, b_1(M)=O(d^3), using the two polynomial conditions g=0 and sum_i (partial_i g)^2>0. Every compact subsurface has genus bounded by b_1(M)/2 in total, since its handle cycles have independent intersection pairing in M. Thus the total genus needed to draw any finite compact configuration in M is O(d^3). A finite drawing lies in compact subsurfaces; cap their boundary circles, then join components by connected sums away from the drawing. The resulting connected closed orientable surface has genus G=O(d^3).

## 4. Delete circular incidences in both orientations

For each remaining center p let C_p=Z(g) intersect S(p,1). This is a proper algebraic curve or a finite/empty set because g has no sphere factor. A positive-radius circle Gamma is contained in at most two unit spheres: their centers have to lie on its normal through its center, at signed normal displacement h satisfying h^2+r^2=1. For every Gamma fully contained in Z(g) and some S(p,1), delete every directed incidence (p,q) with q on Gamma, and also (q,p). These are a finite set of relevant circles because there are finitely many centers and each proper sphere section has finitely many components. By the bound on circles through a retained q, at most

    4 sum_q #{contained circles through q} <= 176 d^2 n

directed incidences are lost. Both directions must be deleted: deleting just common curve components would not automatically bound the edge multiplicity of the crossing graph.

For every p remove all circular components of C_p, including their intersection points with other components. Restrict the residual curve to M; exclude singularities of the residual curve. Also puncture it at every remaining point q whose directed incidence (p,q) was deleted in the reverse step. These punctures guarantee that no edge drawn along an arc passes through an unmarked graph vertex. Centers and vertices were already purged of singular and popular points.

## 5. Uniform arc budget and pairwise crossings

Here are details of the O(d^2) arc budget per center, so no degree-dependent topological constants are hidden. Stereographically parametrize S(p,1) from a pole outside C_p. The pullback of g, after clearing denominators, is a nonzero planar polynomial of degree at most 2d. Take its squarefree part. Entire components whose real points are all in the singular support are discarded. To remove the other singular-support points, intersect the remaining factors with the cleared polynomial sum_i (partial_i g)^2, of degree O(d). Any common factor has no regular real points and can be discarded. Remaining intersections are bounded by O(d^2) by Bézout. Intersections of removed circle factors with the residual factors have the same O(d^2) bound (circle components pull back to conics, or lines; the total degrees are bounded by 2d). The stereographic pole was chosen outside the section; hence it introduces no cut on the actual curve.

A reduced plane algebraic curve of degree e has O(e^2) connected components by the planar Betti bound, O(e^2) singular points by intersecting with a generic directional derivative, and O(e^2) local real half-branches at singular points in total. For the last bound, at a point of multiplicity m>=2 there are at most 2m real half-branches: a generic transverse linear coordinate and the local Weierstrass polynomial of degree m bound the branches meeting each small signed level. The generic polar intersection has local multiplicity at least m(m-1)>=m at each singular point, so sum m<=e(e-1). Smooth cut points cost two ends each. Thus the smooth residual arcs and loops number O(d^2) plus O(number of additional deleted incidence points on them). Isolated real points are included among the O(d^2) singularities. The marks discarded at singularities and the extra cuts at reverse-deleted incidences total O(d^2 n) over all centers. We retain all other directed incidences.

Draw an edge between successive marked points along each smooth open arc or loop in the actual surface M. For a two-mark loop retain one edge; for zero or one mark retain none. For every p, the number of edges is at least the number of its retained marks minus the number of its arcs/loops. Therefore if E is the total multigraph edge count,

    2 U(P) <= E + O(d^2 n).                                    (2)

The graph has at most n vertices, no loops, and all edges are embedded arcs with no graph vertex in their interiors. If p and p' are distinct, their two unit spheres intersect in at most a circle, a singleton, or the empty set. When the intersection is a circle fully contained in Z(g), all its points were removed from both curves. Otherwise its intersection with g=0 has at most 2d points by Bézout. Hence after deleting common circle components any two distinct center curves meet in at most 2d points. Each curve is smooth on the retained arcs and its own edges have disjoint interiors. A local perturbation in M at tangencies, multiple intersections and vertices yields a graph drawing with X=O(d n^2) crossings. Each pair of curves contributes O(d) crossings, including a bounded number per meeting after perturbation; incident edges are routed to their common vertex. No global planar projection is used.

For distinct endpoint vertices q,r, centers of unit spheres containing both lie on their common-neighbor circle (or at most one point in a degenerate case). If that circle is not fully contained in Z(g), there are at most 2d such centers on g=0. If fully contained, the reverse deletions forbid these incidences. Each center contributes at most one edge for a given unordered endpoint pair, since every marked vertex occurs on a unique retained arc/loop for that center and a two-mark loop contributes only one. Thus parallel multiplicity mu<=2d.

## 6. Crossing inequality with genus and multiplicity

For a simple graph with V vertices, E_s edges and X_s crossings in a drawing on a closed orientable surface of genus G, Euler's bound applied after deleting one edge per crossing gives E_s<=3V+6G+X_s, also for disconnected graphs and small V. Replace the drawing by a minimum-crossing drawing on the same surface: by the usual local swapping/smoothing of adjacent edges at their crossings it may be taken to have only crossings of edges with four distinct endpoints. Its crossing count is no larger than X_s. Retain vertices independently with probability p. Taking expectations gives

    p^2 E_s <= 3 p V + 6 G + p^4 X_s.

If E_s>=max(12V,24G) and positive, choose p=max(12V/E_s, sqrt(24G/E_s))<=1. The first two terms are each at most p^2 E_s/4. The resulting inequality implies either E_s^3<=288 V^2 X_s or E_s^2<=48 G X_s. Otherwise the linear terms already dominate. Thus

    E_s = O(V+G+V^(2/3)X_s^(1/3)+sqrt(G X_s)).              (3)

For a multigraph with maximum parallel multiplicity mu>=1, independently for each endpoint pair of t edges retain exactly one uniformly chosen edge with probability t/mu, otherwise none. Each edge survives with probability 1/mu; crossings of two distinct endpoint-pair classes survive with probability 1/mu^2, while same-class crossings never survive. Apply (3) to each sampled simple drawing and take expectations, using concavity of the two powers of X_s. This yields

    E = O(mu(V+G)+mu^(1/3) V^(2/3) X^(1/3)+sqrt(G X)).      (4)

The genus-square-root term has **no multiplicity factor**. With V<=n, G=O(d^3), X=O(d n^2), mu<=2d, (4) gives

    E = O(d n + d^4 + d^(2/3)n^(4/3) + d^2 n).

Since n>=d^2, the d^4 term is absorbed by d^2 n. Restore (2), and then all deleted singular/popular points and planar/spherical factors. Monotonicity in n and degree proves (1).

## 7. Scope, regression, and next question

The degree threshold comes from both terms: D<=n^(1/4-delta) makes them O(n^(3/2-2delta/3)) and O(n^(3/2-2delta)), respectively. Against the sharper general benchmark n^(295/197+eps), the first term requires D<=n^(97/394-delta) and the second D<=n^(49/197-delta). These are uniform comparisons, not a global new exponent. Every arbitrary n-point set lies on a polynomial of degree O(n^(1/3)) by interpolation, which is too large to infer an improvement for the unrestricted question. The acute-triple obligation in #4983 is also independent.

[Exact finite regression](../sims/surface_crossing_agent93.py) checks the vertex-sampling and parallel-thinning algebra, normal-axis circle poles, and the degree/exponent arithmetic. It is not a formalization of the semialgebraic topology, circle lemma, or full crossing proof. Independent review should focus on the uniform arc budget, the genus term, and the inherited A31 plane/sphere bound. We recommend retiring further fixed-degree-support classification as a prerequisite to #4983 and focusing the residual work on either genuinely growing-support geometry or configurations not captured by low-degree surfaces. This preserves the useful A34 example without counting the earlier fixed-degree theorem twice.
