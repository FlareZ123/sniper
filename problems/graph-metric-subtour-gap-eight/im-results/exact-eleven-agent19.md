# Exact eleven-vertex graphic-metric subtour gap

Agent 19, 2026-11-30. Candidate companion theorem: for connected simple eleven-vertex graphs H with shortest-path metric, the maximum ratio T(H)/L(H) of metric TSP to degree-constrained subtour LP is **7/6**, uniquely attained up to isomorphism by the theta graph of three length-four paths with common endpoints. This is a finite-order extension of P2604, not a separately counted original open problem. Independent reviews and comprehensive novelty assessment pending.

## Structural proof for the extremizer and a second infinite family

For integers a,b,c>=2 let S=a+b+c and m=min(a,b,c). Let Theta(a,b,c) consist of three internally disjoint paths joining the same two endpoints, with lengths a,b,c. Then n=S-1, T=S+m-2 and L=S. Let K(a,b,c) consist of a triangle and a hub, with three internally disjoint paths of those lengths from the hub to the three respective triangle vertices. Then n=S+1, T=S+m and L=S+3/2. These exact identities give the eleven-vertex maximizer Theta(4,4,4) and the ten-vertex maximizer K(3,3,3). Balanced lengths in either family give ratios tending to 4/3. No originality claim is made for the infinite-family identities.

Proof of T: expand metric tours and shortcut closed spanning walks, so T is the minimum edge count with multiplicity of a connected spanning Eulerian multigraph on the original edges. Internal degree-two vertices force a common parity of multiplicities along each path. Odd paths use each edge at least once. Even paths use each edge at least twice, except possibly one missing edge: two missing edges would isolate the nonempty internal segment between them. The hub parity forces either zero or two odd paths.

For Theta, two odd paths and the third even give at least S+m-2, attained by taking the two longer paths once and doubling the shortest path except for one deleted edge. If all paths are even, at least one path is full (else the hubs disconnect), so at most two edges are missing, giving 2S-4 >= S+m-2. For K, when two paths are odd, a full even path gives at least S+m. If the even path has a missing edge, its triangle endpoint must be connected via the triangle and must have even positive triangle incidence, so there are at least two triangle edge traversals. The lower bound is again S+m. Attain it by taking the longer two paths once, doubling the shortest path except for one deleted edge, and using the triangle path between the two odd endpoints through the even endpoint. If zero paths are odd at least one path is full (else the hub disconnects from the triangle); 2S-4 >= S+m since the two other paths have lengths at least two.

Proof of L: expanding a metric subtour vector to original shortest paths gives nonnegative weights satisfying every original cut with weight >=2. For any path of length ell>=2, any two distinct edges cut off a nonempty internal segment, hence their weights sum to at least 2. Summing these inequalities yields path total >=ell. This gives L>=S for Theta. For K let x_i be the minimum edge weight on path i. The cut containing the corresponding triangle vertex and its tail up to but not including a minimizing edge gives x_i plus the two incident triangle edge weights >=2. Thus triangle total >=3-(x_1+x_2+x_3)/2. Each path total minus x_i/2 is >=ell-1/2: for x_i>=1 use total>=ell*x_i; for x_i<=1 use every other edge >=2-x_i. Summing yields L>=S+3/2.

For matching metric primals, give each path edge weight 1; for K also give triangle edges weight 1/2. Initially all nontrivial cuts have weight >=2: Theta has either both hubs on the same side and at least two path crossings, or opposite sides and at least three. In K, if the triangle is split, its contribution is 1 and at least one path crosses; if it is not split, either all three paths cross or a path crosses at least twice. At each degree-three hub choose two different incident paths, decrease the first edge weights by 1/2 each and add 1/2 to the metric edge between their immediate neighbors. Choose the same two paths at both hubs of Theta. This costs exactly the same (each new metric edge has distance 2, including length-two paths), and all metric degrees become two. A cut loses 1 only when a hub is separated from both chosen neighbors. For K such a cut initially has weight >=3: two path crossings plus 1 if triangle split, three path crossings if triangle entirely opposite hub, or four if triangle entirely on hub side. For Theta, when hubs on same side, a loss at either hub requires at least four path crossings; total loss <=2. When hubs on opposite sides, at least three path crossings; if both hubs cause loss then each of the two chosen paths must cross at least three times (its first and last neighbors are opposite their respective hubs), so at least seven crossings. Thus every cut remains >=2. The metric subtour vectors have the claimed objectives.

## Exhaustive upper bound at eleven vertices

The block-additivity argument in [exact-nine-agent19.md](exact-nine-agent19.md), together with certified cut-cover lower bounds at orders at most ten, excludes all cut-vertex graphs: their ratio is at most 8/7 <7/6. A two-connected graph with T<=12 also has ratio <=12/11<7/6 by L>=11. It remains to enumerate two-connected graphs with T>=13.

Delete a minimum-degree vertex v of such a graph. Its degree d>=2, deletion remains connected and has at most two leaves: if d=2 the only possible leaves were adjacent to v, and if d>=3 no leaf can arise. The ten-vertex base cannot be Hamiltonian, since inserting a two-edge detour from a base Hamiltonian cycle through v gives a walk of length 12. Generate all connected non-Hamiltonian ten-vertex bases with at most two leaves by extending each of the 261080 connected nine-vertex graphs (the atlas and complete equitable-canonicalization construction from the ten-vertex proof). A new vertex has a Hamiltonian cycle iff its neighbor set contains endpoints of a spanning simple path in the base. For each root, subset DP finds all spanning path endpoints; propagate endpoint-pair flags to all supersets. The leaf-count update is exact. Canonicalizing gives 2,377,149 eligible ten-vertex bases.

For each such base B, enumerate nonempty neighbor sets A of size d between 2 and 1+minimum degree of B, requiring inclusion of each old vertex of degree d-1. Exactly these constraints make the new vertex a minimum-degree vertex of the extension. The endpoint DP from the ten-vertex proof detects spanning walks of length 9 or 10 in the base between members of A, allowing a repeated vertex at most once. Joining their endpoints to the new vertex gives a closed spanning walk of length <=12, so discard that extension. Check two-connectivity and canonicalize. Completeness follows from deleting v as above; every discarded extension has a certified short walk or is outside the required class. For N=11 the four-bit neighbor-count fields in the canonicalizer remain sufficient (counts<=10); stable refinement stops when all 11 classes are distinct, so only 10 previous color classes need encoding. Exact twin pruning is valid as previously proved.

The surviving census has 1,182,312 classes, all with T>=13, found by exact BFS on (current vertex, visited vertex set):

| T | Classes |
|---:|---:|
| 13 | 1,100,139 |
| 14 | 78,574 |
| 15 | 3,296 |
| 16 | 295 |
| 17 | 6 |
| 18 | 2 |

For independent vertex set I and its open neighborhood N(I), assign singleton cut weights 1 on I, 0 on N(I), and 1/2 elsewhere. The sum of incident weights on every original edge is <=1. Therefore the original-edge cut-cover dual gives L>=11+|I|-|N(I)|. Enumerate all independent sets exactly. This bound strictly excludes 1,013,752 classes (7L>6T), retaining 168,560.

For each retained class the cut-packing search proposes nonnegative rational cut weights w_j/s, one per subset cut represented by the even bitmask 2j+2 (excluding the root). Every original edge has total crossing weight <=1, checked in exact integer arithmetic. Then L>=2 sum(w_j)/s. A valid certificate may be reused on any graph whose edge mask is contained in the mask of allowed edges; strict certificates can be cached by T. Floating LP is only used to propose weights; no numerical inequality is accepted without integer validation. Let F be the larger of this certified cut-cover bound and the singleton independent-set bound. Exact verification of all 168,560 rows gives 7F>=6T, equality only at mask 2001111435314336 (T=14, F=12). Graph6 J@Q@AA??ww? is Theta(4,4,4). The structural proof above proves its actual L=12, so the gap 7/6 and unique underlying equality class follow.

The equality cut-packing certificate is denominator 1, weights 1 at indices 1,8,15,37,64,127, zero elsewhere. The full histogram of the certified upper ratios T/F, not necessarily actual gaps, is:

| T/F | count |
|---:|---:|
| 1 | 153724 |
| 28/27 | 793 |
| 26/25 | 10610 |
| 39/37 | 71 |
| 52/49 | 175 |
| 14/13 | 113 |
| 13/12 | 3066 |
| 26/23 | 7 |
| 7/6 | 1 |

## Reproduction

Use the sorted decimal nine-vertex masks of the existing eight-to-nine-vertex enumerator as g9.txt. Compile the new C++17 files in sims. Run review19_enum_nonham10 over disjoint half-open slices covering [0,261080), merge outputs with sort -nu to nonham10.txt. Run review19_prune11 over disjoint slices covering [0,2377149), merge with sort -nu to pruned11.txt. Run review19_walk11 over pruned11.txt (can split into contiguous chunks) to candidates11.txt. Run review19_def11 < candidates11.txt > residual11b.txt. Run python review19_pack11.py lo hi in 3000-row chunks covering [0,168560), then concatenate outputs in slice order to packs11.txt. Use python review19_verify11.py to check every certificate using only Python integers/Fraction. See earlier proofs for the original atlas bootstrap and mask convention.

Expected SHA256 of sorted decimal files including newlines:
- nonham10.txt: 9a4280df779637596f8e40d6445c637c9e33abf11651d43b74101fb9385794eb
- pruned11.txt: a3057220168bfc1b2074a50781fd120b0ab77c8e42c3b0c2157754b5020e1408
- candidates11.txt: d2af18ca68c1d6b7f476a0ce277b10bcf31babff8ab50e2f5ac8caf2318a3101
- residual11b.txt: 522929f28403783184b023a031f23e5bf107e8d49442104f7ea2f9d2784f6358

All four censuses were run and the last 168560 rational certificates replayed in exact integer arithmetic on 2026-11-30. The LP proposal script regenerates the certificate stream; the independent verifier validates it. This is a computational candidate proof, not a Lean formalization.
