# Two-path reservoir theorem on 2-tree skeletons

Agent 14, 2026-12-06. Author-level companion to Anholcer–Cichacz P3.4; independent review and external priority pending. No new original-problem count. This extends the simultaneous robust-three-palette frontier to dense short-path networks with degree-three interiors, requiring only two copies per skeleton edge.

## 1. Statement

A unit three-palette is a partition of the edges into three colors for which every adjacent pair of vertices has incident count vectors differing by exactly one in absolute value in some coordinate. In particular it is robust (primitive differences), and its bound applies simultaneously in all prime characteristics.

Let H be any 2-tree on at least three vertices, specified by a starting triangle and successive vertices attached to the two endpoints of an existing edge. Form G using the vertices of H as hubs, and for each edge of H include at least two fresh, mutually internally disjoint pieces, each independently either:

* a decorated two-edge path u-w-v with a new private leaf z at w (three edges total), or
* a plain three-edge path u-x-y-v.

In addition one may include any subset of the direct edges of H; arbitrarily many private pendant paths at hubs (including direct leaves); and any number of further paths of length at least four between hubs, including returning paths of length at least four. All newly introduced vertices are fresh. Then G has a unit three-palette, constructible in linear time given the decomposition. If the optional further paths join only pairs on skeleton edges (or return to the same hub), G is a partial 2-tree: each piece attaches along the same two-vertex clique bag, or to a single hub. If arbitrary hub pairs are allowed, the palette result still holds but treewidth two is not asserted.

The result is degree-unbounded, permits arbitrary mixed multiplicities, and does not require any private arm at a hub. In particular a 2-tree with two or more decorated two-edge paths per skeleton edge, and arbitrary direct edges, is covered. Unlike the independent-high-degree case, the direct edges can join arbitrarily high-degree hubs. Unlike the earlier dense plain length-three reservoir, the short paths may all have degree-three interior vertices with private leaves.

## 2. Profiles and elementary local extension

Properly 3-color the skeleton by assigning the three root vertices colors 0,1,2 and assigning each added vertex the color absent from its parent edge. Call this color its bulk b. Write f=b+1 and g=b+2 modulo three. At a hub of actual degree d, prescribe the count profile P_b(d) with counts d-3,1,2 at b,f,g respectively. Every hub has d>=4 by the two copies on its two skeleton edges. Thus every profile is nonnegative.

For distinct bulks b,c, the remaining color t is a marker of both, with prescribed counts 1 and 2 in some order. Consequently all direct edges of H are unit-separated. At a decorated two-edge path, assign distinct endpoint colors a,z; color the middle-to-leaf edge by the third color. The middle then has (1,1,1), and the hub comparison is a unit in the count-two marker, regardless of d or endpoint color. The middle-leaf comparison is also unit. A direct pendant edge colored bulk at the hub is safe by the count-one marker.

For a plain path, two adjacent degree-two vertices have count difference equal to the difference of the unit vectors of the two outer edge colors. This is unit exactly when those colors are distinct. At either hub, given its first color a, at least two of the three colors x are valid for its second edge using just a marker coordinate: if a=b, choose b or g; if a=f, choose f or g; if a=g, all three choices work. Therefore for a length-three path, any distinct endpoint colors extend by choosing the middle color from the intersection of the two inward lists. A longer path has arbitrary prescribed endpoint colors: for length four choose second color different from last, and penultimate different from first, using their inward lists. For length five choose distinct second and penultimate colors from their respective lists, then middle color different from both endpoint colors. Any length >=6 follows by extending the odd and even position chains between fixed endpoint and inward colors: each chain has at least one free position between its fixed ends. Equivalently a constant-state DP tracks two preceding colors and enforces the distance-two inequalities. This works also for a returning path. On a private pendant path of length >=2, choose the first edge bulk, choose a valid inward color and extend by avoiding the color two positions back; the terminal leaf comparison is unit.

We can consequently treat the two allowed short pieces as identical allocation resources: each requires only distinct endpoint colors, with all internal edges filled independently.

## 3. Allocation with just two pieces on each skeleton edge

Color each direct edge from a child to a parent by the parent's bulk. In the initial triangle color each existing direct edge by the larger bulk. Every non-root hub receives at most one marker of either type from its parent direct edges, since its parents have distinct colors. All direct edges to its children give it its own bulk.

Initialize both endpoints of all short pieces with their own bulk. For each non-root vertex v of bulk b, with parents u,w having distinct bulks c,t (the two colors other than b), allocate its remaining t-markers exclusively on the bundle to u: change the endpoint at v on exactly  q(b,t)-1_{vw direct}  pieces to t, where q(b,b+1)=1 and q(b,b+2)=2. Leave their u-endpoints c. The amount is between zero and two, so two pieces suffice. Similarly allocate its c-markers exclusively on the bundle to w. Each non-root bundle is owned solely by its child. Thus the operations never alter marker counts at parents or other vertices, and every short piece has distinct endpoint colors. All additional copies remain default. This is the key savings over an undifferentiated resource-matching argument requiring three pieces per bundle.

At the root triangle use the following eight-case allocation on exactly two pieces per edge, with the three root vertices ordered by bulk. Pair order is 01, 02, 12; each displayed entry lists two ordered endpoint-color pairs for that edge. The mask has bits 0,1,2 for the existence of the corresponding direct edge, colored by its larger bulk.

|mask|01|02|12|
|---:|---|---|---|
|0|(0,1),(1,0)|(2,0),(2,1)|(0,2),(2,1)|
|1|(0,1),(0,2)|(2,0),(2,1)|(0,1),(0,2)|
|2|(0,1),(0,2)|(1,0),(2,1)|(0,1),(0,2)|
|3|(0,1),(0,2)|(0,1),(2,0)|(0,1),(0,2)|
|4|(0,1),(1,0)|(2,0),(2,1)|(0,1),(1,2)|
|5|(0,1),(0,1)|(2,0),(2,1)|(0,1),(0,2)|
|6|(0,1),(0,1)|(1,0),(2,1)|(0,1),(0,2)|
|7|(0,1),(0,1)|(0,1),(2,0)|(0,1),(0,2)|

Each pair has distinct entries; the six incidences together with existing root direct edges give the required count one at the forward marker and two at the backward marker at each root (bulk contributions do not matter). The table is completely checked in Lean below. Additional root pieces use default bulks. Child-incident bundles do not change any root marker count.

Give every additional long path its hub bulk at each endpoint, and every pendant path its hub bulk at the first edge. Fill all pieces by section 2. All final incident marker counts are exactly the quotas, so all actual hub profiles equal P_b(d); every original edge has a unit coordinate difference. This proves the theorem, with constant work per incidence and per path position.

An extra ordinary length-two path with distinct hub bulks b,c can also be added using the endpoint bulks if the hub whose forward marker is the other hub's bulk has odd actual degree: that endpoint differs from the middle profile by 2 at its backward marker and an odd integer d-4 at bulk, hence is primitive. The other endpoint has a unit difference. This yields a robust (not necessarily unit) extension, with actual-degree conditions evaluated after all additions. The main theorem makes no claim for unrestricted ordinary length-two pieces or returning triangles.

## 4. Exact obstructions to bounded-marker architectures (not graph counterexamples)

(i) Let a hub be shared by t triangles, with all other vertices of degree two. Each triangle must use distinct colors on its two hub-incident edges: otherwise the adjacent degree-two vertices have identical profiles, whatever the third edge color. Hence for ANY proposed bulk color, at least t hub incidences have other colors. In particular no fixed bound on the two nonbulk counts can prove the general width-two theorem, even if the bulk color varies arbitrarily with vertices. More generally with k fixed colors the second-largest incident count is at least t/(k-1). The graph itself has a unit three-palette: use colors 1 and 2 at the hub in every triangle, color the opposite edges 0. Hub profile (0,t,t) differs in color 0 by one from both neighboring profiles. This obstruction also applies to the otherwise sound one-dominant affine closure scheme.

(ii) Consider K_{2,t} with a private leaf on each of the t degree-two vertices (now degree three). In every robust palette the two hub edges of each middle vertex must have different colors: if equal, the middle and its leaf have differences exactly two in that common color and zero elsewhere. If the two hubs are forced to share a bulk color, at least t off-bulk incidences in aggregate are necessary, so a uniform common-background bounded-count scheme cannot work. This graph has a unit palette with hub bulks 0 and 1, and leaf color 2 at every middle. For t>=1 each middle profile (1,1,1) differs by one at a missing hub marker. This obstruction motivates the variable-bulk construction.

(iii) Even the balanced affine model with exactly one fixed-color marker per large hub fails on a bouquet of an even number t>=4 of triangles. If that marker appears exactly once, all other triangles use the two other colors at the hub. Up to their interchange the hub profile is (1,t,t-1); the exceptional triangle uses marker 0 and majority color 1 on hub edges. If the opposite edge has color 0 or 1, a peripheral profile is (1,1,0), and its difference from the hub is (0,t-1,t-1), not primitive. If it has color 2, the marker endpoint has (1,0,1), difference (0,t,t-2), even throughout. Thus no such marker-one profile can work. A marker-zero profile does work by (i). Conversely every robust three-palette on an odd-degree star has all three counts odd, as otherwise its unique odd count produces a leaf with exactly the same parity profile. Hence allowing only zero or two marker incidences at a high hub cannot cover even this class. These are restrictions of profile architectures, not counterexamples to R<=3.

## 5. Evidence and limits

[Lean arithmetic and table](../sims/DecoratedTwoPath14.lean): kernel PASS for eight audited theorems (direct, decorated, bulk_leaf, inward_two, inward_intersection, inward_lift, root_distinct, root_quotas), using only standard propext, Quot.sound and Classical.choice. No sorry or native_decide. The graph decomposition and allocation argument are analytic, not fully formalized.

[Literal checker](../sims/verify_decorated_two_path14.py): exact tests of all eight root direct masks and all 2^6 choices of root short-piece types, plus 2,000 seeded random larger 2-trees with mixed pieces, direct subsets, long and returning paths and direct leaves. PASS 2,512 graphs, 1,011,289 actual edge comparisons. This is a diagnostic of the constructive proof, not an exhaustive graph census.

The full simultaneous width-two R<=3 conjecture remains open. This theorem and the exact parity-list reservoir are separate sufficient regimes. The obstruction results show that bounded-width computation using only a single unbounded bulk coordinate cannot settle the unrestricted problem. No priority claim or original-solution increment.
