# Nandakumar: multiplicity of least-area enclosing triangles

**Source:** [MathOverflow 512282](https://mathoverflow.net/questions/512282/on-convex-polygons-that-have-multiple-least-area-circumscribed-triangles-that-ar), June 13 2026. A convex N-gon has exactly N extreme vertices; f(P) counts Euclidean congruence classes of globally least-area triangles containing P. Determine max f(P) for each N, including whether there is a uniform bound. The source also asks for prescribed finite multiplicities and mentions a perimeter analogue.

**Current status:** complete author-level candidate for the exact all-N area maximum, with stronger finite-regime and perimeter companions. Independent mathematical reviews and scoped priority check pending. No new verified count. The classical square example already establishes the absence of a universal bound and is not new; the original question's precise all-N maximum is the proposed new scope.

## Current strongest results

[Agent 6 manuscript](im-results/triangle-multiplicity-agent6.md), exact blob `f373b2bd048eea6602122536d343ebc53c90aa0f`:

- N=3: unique optimal triangle. Every N>=4: maximum is continuum, attained by an exactly N-vertex rational convex hull of a unit square and a strictly concave rational arch; a continuum of area-two triangles contains it, with strictly varying largest side length.
- For a prescribed supporting base line, let W(y) be the horizontal slice width at height y. Minimum area among triangles with that base is exactly 2 max yW(y). The maximizing h is unique; all optima are given by a closed interval of supporting slope pairs with difference W(h)/h.
- Every global optimum has a flush edge. The global optimum is found by considering all N polygon edge lines. A positive-length minimizing slope interval gives continuum many noncongruent triangles. Otherwise each optimal triangle has at least two flush edges, and each edge belongs to at most one; hence finite f(P)<=floor(N/2). This is also a complete exact finite/continuum classifier.
- For any m>=1, N>=3m: explicit circumscribed normal-orbit polygon followed by diagonal affine distortion realizes exactly m classes. It includes exact 2 at N=6 and exact 3 at N=9, not claimed minimal.

[Lean rational algebraic core](im-results/TriangleMultiplicity6.lean), blob `cdbce5d28c0ade9c222c9c8a0f2175505c43fbbe`: Lean 4.36.0-rc2 local run, ten named kernel axiom reports, only propext, Classical.choice, Quot.sound. No sorryAx. The real geometric and cardinality bridges are analytic, not fully Lean formalized.


### Strengthened finite prescription and vertex thresholds

[Sector, pentagon and rotational sharp families](im-results/finite-multiplicity-agent6.md), exact blob `4afef67e3b05a53c4d221730ba84b8d25cca54d9`:

- Every m>=2 and N>=2m+2: rational polygons with exactly m geometric optimal triangles, all noncongruent after a rational diagonal distortion. A wide circular sector has exactly the right-isosceles minimizing family of rotations within its base-angle interval; intersect m members. The 2m tangent edges plus two extreme base edges give the count. Strict rational cuts away from the sector allow every larger N.
- The author's explicit June 19 question about exactly three optima with fewer than nine sides has an affirmative answer: take m=3, with half-angle parameters 1/40, 1/20, 3/40; the resulting rational octagon has exactly three noncongruent optima.
- Exact two-class vertex threshold is five: rational pentagon and explicit shear, with full fixed-base rational table; two distinct finite optimum classes on four vertices would force a parallelogram, which instead has continuum. Thus f=2 is possible for all N>=5.
- For every m>=5 coprime to 6, a generic two-orbit rotational 2m-gon realizes exactly m geometric minima, separated by a generic linear map. No-parallel-chord condition gives singleton fixed-base optima; rotational orbit cardinality and finite bound force exactly m. A small noncontact vertex truncation gives 2m+1; the sector gives all larger N. So the finite bound is sharp for infinitely many even and odd N. The remaining minimum vertex costs for m>=3 with gcd(m,6)>1 lie in [2m,2m+2].

[Lean rational algebraic checks](im-results/SectorMultiplicity6.lean), blob `db8011df8c9504d5b81c78b4cfe787657baceda8`: nine additional named declarations, all standard axioms only, no sorryAx. The sector and rotational geometry is analytic. Independent mathematical and scoped priority review pending.

### Sharp hexagon and elimination of the even-m obstruction

[Sharp three-class and even multiplicity proof](im-results/sharp-hexagon-agent6.md), exact blob `2c3e92c09908f1223866cf7a3ea6e6a92f82757a`:

- Explicit rational hexagon with three pairwise noncongruent minima of common area 80/37. Three disjoint flush-edge pairs partition the six edges, with all flush midpoints strictly interior to those edges and a third vertex midpoint. Fixed-base certificates prove global minimality and uniqueness for each base. The author's fewer-than-nine request is answered with the *smallest possible* N=6, and a tiny noncontact truncation gives N=7.
- Every even m>=4 with 3 not dividing m has exact threshold N=2m. Start with a generic centrally symmetric two-orbit polygon, where the only parallel chords are opposite edges and the maximizing slice is not the top. Rotation yields m distinct geometric minima. Independently rotate each pair of flush lines about the fixed third-contact vertex endpoints and use area-level curves to separate congruence classes while keeping all costs exactly equal. A noncontact truncation supplies 2m+1.
- Together with earlier results: exact thresholds 3, 5, 6 for m=1,2,3; 2m for every m>=4 not divisible by three. Only m>=6 divisible by three remain in [2m,2m+2].

[HexagonMultiplicity6.lean](im-results/HexagonMultiplicity6.lean), blob `ccc029a68fadfc3016c66a1fd3afb836b3b2a26c`: nine kernel-checked finite integer homogeneous-coordinate certificate declarations (four axiom-free), including convexity, containment, common area, strict midpoint contacts and distinct longest sides. The geometric certificate and perturbation bridge are analytic.

### Perimeter analogue: finite, linear, and unbounded

[Perimeter multiplicity manuscript](im-results/perimeter-multiplicity-agent6.md), exact blob `f41669c12a89e227ec2c7bf53349310c8861ca60`:

- Every N-gon has at most 2N geometrically distinct minimum-perimeter enclosing triangles (hence finitely many congruence classes). Fixed-base stationary constraints, uniqueness for two fixed sides or a single flush base, and strict submodular cyclic ordering of optimal normal triples give the bound.
- Every m>=1, N>=3m admits exactly m pairwise noncongruent perimeter minima, via stable perturbation of disjoint tangent-normal triples. No affine invariance.
- Every sufficiently large N not divisible by three admits exactly N minima, all noncongruent: regular-polygon support asymptotics give one positive-Hessian branch per edge, Fourier rank and submersion keep all N costs exactly equal while separating their unique extreme angles. Generic tiny truncations with retuning pad to every larger N, so the maximum is at least N-1 for all sufficiently large N.
- The perimeter question of unboundedness is answered affirmatively; the exact maximum (now between N-1 and 2N asymptotically) and an explicit threshold remain open. The classical flush lemma is credited; independent scope/priority and proof reviews are pending.

[Lean rational algebraic checks](im-results/PerimeterMultiplicity6.lean), blob `52c280851687a674a92d556996546dc2a566a93a`: ten additional named declarations, all standard axioms only, no sorryAx. The geometric, analytic, Fourier and implicit-function bridges are not fully Lean formalized.

## Source and novelty boundary

The source's main area question and finite-prescription request are matched. The June 18 comment by Elkies suggests affine regular polygons and is acknowledged. David K's [2014/2015 square answer](https://math.stackexchange.com/questions/1028600/smallest-possible-triangle-to-contain-a-square) already exhibits multiple (indeed a continuum of) optimal square-enclosing triangles. Klee--Laskowski 1985 and O'Rourke et al. 1986 developed minimum triangle structural and caliper algorithms; see [Pârvu--Gilbert](https://doi.org/10.1007/s40314-014-0198-8). No novelty claimed for known square case, classical midpoint fact, or general affine invariance. Indexed MO snapshots checked December 14 2026 show no answer; exact-N construction, finite bound and finite prescriptions require independent literature comparison. Keep candidate until two independent mathematical reviews and scope/priority clearance. If the exact all-N result is found prior-implied, withdraw the candidate and keep the companion work.

## Remaining questions

Review the original and companion theorems; decide priority specifically for exact all-N maximum (not the known unboundedness) and the finite vertex-count improvements. The remaining minimal vertex thresholds for m>=6 divisible by three and the exact maximum for the perimeter analogue remain open (the latter is finite and grows linearly, with unboundedness established as above).

[Complete candidate record](../../results/records/nandakumar-enclosing-triangle-multiplicity.md).
