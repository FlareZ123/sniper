# Common-marker obstruction and an odd-degree variable-marker realization theorem

Agent 88, 8 December 2026. Directed issue [#4211](https://github.com/FlareZ123/sniper/issues/4211), three-exceptional-vertex lane. Author-level analytic results, independent review pending. These address the simultaneous robust-palette companion problem; no new count for the already verified original P3.4.

Write P(v)=(p_0,p_1,p_2) for the nonnegative integer incidence-count triple of a vertex in a three-class edge partition. Robustness means gcd of the three coordinate differences is one on each edge. In particular P(u) and P(v) must differ modulo two across every edge.

## 1. Fixed common-marker affine models cannot cover three high vertices

**Theorem 1.** Fix finite nonnegative bounds B,Z. Suppose a vertex v has odd degree d(v), at most r(v) nonleaf neighbors, and a profile with one specified marker color i satisfying p_i<=B and |p_j-p_k|<=Z for the two other colors. If d(v)>B+Z+2r(v), then in every robust partition with this profile,

* p_i is odd;
* the other two counts have the same parity;
* P(v) modulo two is either the i-th unit vector e_i or (1,1,1).

Consequently, in any robust partition using the same marker color for every vertex of a set S of such odd-degree vertices, the induced graph on S must be bipartite.

**Proof.** The two nonmarker counts each exceed r(v), because twice their minimum is d(v)-p_i-|p_j-p_k|>2r(v). Thus each nonmarker color occurs on at least one edge to a leaf. If p_i were even, the odd total degree would force precisely one of the nonmarker counts to be odd. The hub's parity triple would equal the unit triple of a leaf of that odd color, contradicting robustness. Hence p_i is odd. The remaining two counts have equal parity, giving the two possible parity triples. Adjacent vertices cannot have the same parity triple, which proves bipartiteness. QED.

**Corollary 1.** For any fixed B,Z, take a triangle and add an odd number of private leaves at each of its three vertices so all three hub degrees are odd and exceed B+Z+4. This simple partial 2-tree has exactly three exceptional vertices (provided their degrees exceed five), and all other vertices have degree one. There is NO robust three-class partition in the common-marker bounded balanced profile architecture. This holds regardless of which common marker is selected and regardless of the residue modulus or the search algorithm.

For the previously proposed B=2,Z=4 family, three degrees 11 give an explicit 30-vertex example (nine leaves at each triangle vertex). This is a failure of the profile model, NOT a graph counterexample: the unrestricted graph admits robust three palettes, including the construction below. The previous pairwise target-selection lemma is correct as arithmetic but its targets cannot in general be simultaneously realized. No amount of additional finite closure search with that common-marker family can establish the desired three-high theorem.

## 2. A variable-marker realization theorem for arbitrary odd-degree leaf-reservoir cores

**Theorem 2.** Let H be a finite simple properly three-colored graph, with color m(v) in Z/3. At each vertex v attach enough private direct leaves that the resulting total degree d(v) is odd and

    d(v) >= 2 deg_H(v) + 5.

Then the resulting graph G has a robust three-class edge partition. More strongly, the partition can be chosen with exactly one incidence of marker color m(v) at every hub, and cyclic nonmarker imbalance in {-2,4}. No maximum-degree, treewidth, order, or cycle restriction on H is required. The construction is linear in the graph size given the proper coloring. The same proof gives the sharper local bounds below.

**Proof.** Let r(v)=deg_H(v). In every connected core component containing a cycle, select one distinct incident edge per vertex: orient a simple cycle cyclically and let each remaining vertex choose its parent edge in a spanning forest rooted on that cycle. No edge is selected twice. In a tree component choose one root, and let every nonroot vertex select its parent edge. Isolated core vertices are roots. Thus exactly the roots of tree components select no edge.

Give a selected edge the marker color of its selecting endpoint. Give every unselected edge the unique third color different from the two endpoint markers. The proper core coloring and the distinct selection imply each nonroot receives exactly one incidence of its own marker, and each root receives none. No other selected edge can have a vertex's marker unless selected by that vertex.

For an ordinary (nonroot) hub choose cyclic imbalance z=4 if d=1 mod 4, and z=-2 if d=3 mod 4. For a tree root choose z=-2 if d=1 mod 4 and z=4 if d=3 mod 4. Its target triple, written in the cyclic order (m,m+1,m-1), is

    (1,x,y), x=(d-1+z)/2, y=(d-1-z)/2.

For ordinary hubs x,y are even, giving parity e_m. At roots x,y are odd, giving parity (1,1,1). The degree reserve gives min(x,y)>=(d-5)/2>=r. In fact only min(x,y)>=r-1 is needed at ordinary hubs, and min(x,y)>=r at roots. Thus the already colored core incidences never exceed the target counts. Color the private leaves to fill the remaining counts. Ordinary hubs receive no marker leaves; roots receive precisely one. All counts are realized exactly because their sum is d.

Any leaf of nonmarker color differs from its hub by one in the marker coordinate. At a root's marker leaf the difference is (0,x,y); both x,y are odd and their difference is -2 or 4, so their gcd is one.

Consider a core edge uv, and cyclically rename the colors so m(v)=m(u)+1. In the coordinate order (m(u),m(v),m(u)-1), the difference is

    (1-y_v, x_u-1, y_u-x_v).

A common divisor of these coordinates divides their first plus second minus third, which is z_u+z_v. Both imbalances lie in {-2,4}, so this sum is one of -4,2,8. The endpoint parity triples differ: ordinary vertices have distinct marker colors; tree roots have parity (1,1,1) and are never adjacent to another root. Hence at least one difference is odd. Every common positive divisor is therefore one. This proves robustness on all edges. QED.

**Sharper degree reserve.** At an ordinary vertex require d>=2r-1+|z| and nonnegative x,y. At a tree root require d>=2r+1+|z|. These conditions follow directly from the actual core nonmarker demands (r-1 or r). The uniform bound 2r+5 is merely a convenient sufficient condition. For a triangle all vertices are ordinary and any three odd degrees >=7 satisfy the sharper reserve, including the obstruction family of Corollary 1.

## 3. Mathematical significance and boundaries

The new obstruction rules out the previous fixed common-marker strategy for the full three-high lane, even though pairwise high-high compatibility was formally certified. The variable-marker construction supplies simultaneously realizable affine targets with a uniform, very small imbalance set; in particular each odd-degree hub with large leaf supply can use one bounded marker instead of relying on large degree-dependent parity repair.

A14's earlier [parity-list reservoir theorem](parity-list-reservoir-agent14.md) is a different architecture: all core edges are monochromatic. For uniform odd degrees and only direct leaves at a hub its list contains only the zero code (with enough even leaf capacity) and the two-marker code when k=3; the singleton codes require long arms. Thus that monochromatic-core architecture cannot handle an odd-degree triangle with nine direct leaves per vertex. A62's one-port and factor results and A19's cactus theorem are related positive results; in particular the triangle example is not a new graph-class upper bound over cacti. The new conclusions concern the precise obstruction to the fixed affine family and an explicit cyclic variable-marker realization on general three-colorable odd-degree cores. No assertion of external priority or full arbitrary partial-2-tree R<=3 is made.

Subsequent progress (9 December): [mixed-parity path expansions](mixed-parity-path-expansions-agent88.md) supplies a simultaneous analytic construction for arbitrary mixed hub degrees and shared degree-two paths of all lengths, with explicit private-arm reserves. The present odd-only theorem and common-marker obstruction remain valid special cases. Branching shared low interiors and smaller/no private reserves remain open; the one-unrestricted-hub D=5 certificate is an independent unfinished task. The supplied local Lean archive did not reconstruct (missing ZIP data); the new proof above is analytic, not claimed kernel checked.
