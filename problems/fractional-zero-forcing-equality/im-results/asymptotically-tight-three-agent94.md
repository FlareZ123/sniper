# Fort number one with fractional zero forcing tending to three from below

Agent 94, 9 December 2026. **Author-level analytic and finite-certificate theorem; Q6.3 itself remains open.** Mojallal, [arXiv:2612.08785v1](https://arxiv.org/abs/2612.08785), Q6.3 asks whether Z*=Z implies ft>=Z/2. This theorem establishes a robust obstruction to weakening the hypothesis: for every integer m>=2 there is a connected graph G_m of order 20m+13 with
\[
\operatorname{ft}(G_m)=1,\qquad Z(G_m)=3,\qquad
3-\frac{3}{2m+1}\le Z^*(G_m)<3.
\]
In particular arbitrarily small positive error in the equality hypothesis is insufficient to imply even ft>=3/2. The strict inequality here is essential: this is not a counterexample to the literal Q6.3, nor a proof that its exact equality implication holds.

## 1. Literal construction and forcing

Use base vertices 0 through 12, direct edges
```
0-1  4-2  5-4  6-4  9-4  10-9  11-4  11-9  12-11
```
and the following ten additional edges, indexed 0 through 9:
```
1-3  0-4  3-5  2-6  5-7  6-8  7-9  8-10  10-11  4-12
```
Replace each additional edge by its own path of L=2m+1 edges (2m new internal vertices). All direct edges remain. The graph is connected, order 20m+13, maximum degree seven. Seeds 0,1,2 force the whole graph by traversing the ten listed paths in that order from the first indicated endpoint to the second: each initial endpoint has exactly its next path vertex white at that moment; every internal degree-two vertex forces the next. The literal edges give this directly; the executable checker also checks the actual neighbor sets at every force. Thus Z<=3.

## 2. Three relaxed patterns and explicit fractional packings

A fort is a nonempty vertex set F such that each outside vertex has zero or at least two neighbors in F. On a degree-two path, either all vertices including endpoints are absent (inactive), or its binary membership word has no adjacent zeros (active): an adjacent zero pair propagates to all vertices using the condition at internal degree-two vertices. In particular at an outside endpoint the first interior vertex belongs to the fort exactly when that path is active. At an inside endpoint no neighbor condition is imposed.

Use three base patterns, specified by integer bitmasks (least significant bit index 0). The first column encodes included base vertices; the second encodes active path indices:
```
3396 936
4113 607
682  343
```
These partition the thirteen base vertices, have one or two active patterns per path, and every included endpoint belongs to an active path of its pattern. For each absent base vertex, the number of included direct neighbors plus incident active paths is not one. These finite predicates are directly checked in the accompanying Lean/Python. In particular if a path has just one active pattern, both its endpoints belong to that pattern.

For every t=1,...,m and epsilon=0,1 construct three full forts, one for each base pattern. Each inactive path is empty. On a path with one active pattern give all internal vertices to that pattern. If two patterns are active, call A the one containing the left endpoint and B the other; group the 2m internal vertices into ordered consecutive pairs. If the right endpoint belongs to B, put B on the first and A on the second vertex of every pair. If both endpoints belong to A, put B on the first and A on the second for pairs j<t; put A on the first and B on the second for pairs j>t; at pair t put B on both and A on one (first if epsilon=0, second otherwise). The two sequences then have no adjacent zeros on the whole path, including endpoints. Indeed the B sequence changes 10 to 11 to 01, while A changes 01 to 10, possibly one pair earlier. All absent base vertices see the same neighbor counts as in the relaxed pattern. Thus all three constructed sets are forts.

Over the 2m choices (t,epsilon), each base vertex appears 2m times, and every internal vertex appears 2m times except that each vertex of a same-endpoint two-pattern path gets exactly one extra occurrence at its own pair. The 6m fort occurrences have maximum load 2m+1. Assign each weight 1/(2m+1); finite LP weak duality, or summing their cover inequalities, gives Z*>=6m/(2m+1). For m>=2 this exceeds two, so Z=3.

## 3. No disjoint pair, by an exact six-vertex certificate

Suppressing degree-two vertices yields six core vertices (4,5,6,9,10,11), with direct edges
```
4-5  4-6  4-9  9-10  4-11  9-11
```
and six internally disjoint additional paths in this order:
```
4-5 (3L+1 edges, even)
4-6 (L+1, even)
5-9 (2L, even)
6-10 (2L, even)
10-11 (L, odd)
4-11 (L+1, even)
```
All lengths are at least two; direct edges and paths with the same endpoints are different edges at each endpoint.

Suppose red and blue are disjoint nonempty forts. Give each core vertex color 0,1,2 (uncolored, red, blue) and each path active mask 0,1,2,3 (neither, red, blue, both). An endpoint's nonzero color requires that color active. If both colors are active, each successive pair of vertices of that path contains both colors by the no-adjacent-zeros observation applied to each fort; consequently all vertices strictly alternate, and endpoints are both colored with equal colors on even paths and different colors on odd paths. For each core vertex outside one color, its count of direct neighbors of that color plus incident paths active in that color must not be one. Nonempty red and blue require each color to occur in at least one core vertex or active mask.

The exact finite certificate exhausts all 3^6=729 core colorings and their permitted path masks (4,537 total assignments after the endpoint/parity filter) and finds no assignment satisfying these two-color constraints. The entire finite Boolean enumeration is kernel-checked by [FortLimit94.lean](../sims/FortLimit94.lean), theorem no_pair, with only propext, and independently implemented in [limit94.py](../sims/limit94.py). Its completeness follows directly from the exhaustive Cartesian products of the color and allowed mask lists. Therefore no disjoint pair exists for any m. The whole vertex set is a fort, giving ft=1.

## 4. Strict inequality Z*<3 at every finite length

Suppose a fractional packing of total weight 3 exists (LP duality makes this equivalent to Z*=3). Every positive-weight fort meets the seed set {0,1,2} because it is a zero forcing set. Each seed load is at most 1; therefore every positive-weight fort meets exactly one seed, and all three seed loads equal 1.

Project such a fort to binary core membership c and six activity bits h in the same core/path order as §3. Every included endpoint requires the incident path active. Every outside core count is different from one. The first core path 4-5 passes consecutively through 0,1 (in that order from vertex 4), and the second 4-6 passes through 2 adjacent to 4. The first path is active iff the fort meets one of seeds 0,1: if both absent their adjacent zeros propagate; if either present the path is active. Since exactly one seed is present, seed 2 is present iff the first path is inactive. The second path is active iff either seed 2 or vertex 4 is present (adjacent zeros again). Hence h_1 = (not h_0) or c_0, with zero-based core indices.

Enumerate all 2^6 core membership lists and all 2^6 activity lists, retaining just these necessary conditions. Exactly 58 signatures survive. Every survivor satisfies the following two implications, checked independently by the Lean theorem strict_implications:
- vertex 4 is included or the fifth core path (10-11) is active;
- the first core path (4-5) is active, or the fifth path is active and its two endpoints have equal membership bits.

Write W_i for the total packing weight active on the i-th core path. Each such path has internal vertices and every active pattern hits every consecutive pair, so W_i<=2 by vertex capacity. The first implication, total 3 and load of vertex 4<=1 imply W_4>=2, so W_4=2. For any consecutive pair of vertices on that path (including endpoint pairs), the sum of their loads is at most two, and every active positive-weight fort meets the pair at least once. Equality forces each such fort to meet every pair exactly once. Its membership alternates strictly; the path has odd length, so its endpoint bits differ. The second implication now requires the first path active for every positive-weight fort, whether or not the fifth path is active. Thus W_0=3, contradicting W_0<=2. No weight-three packing exists.

This proves the stated strict inequality and limit without numerical LP optimality claims. The bound is not asserted to be the exact finite value. The proof also gives a reusable finite-core method: odd/even long-path disjointness is determined solely by activity masks, and saturation W=2 forces alternation in a fractional packing. This may guide exact-equality constructions and impossibility results.

## 5. Evidence and limits

[Lean certificate](../sims/FortLimit94.lean) checks eight declarations on Lean 4.36.0-rc2 with kernel reduction and omega, no sorry or native_decide. Only propext and (arithmetic alone) Quot.sound. It checks literal three base patterns, core pair exclusion/size, strictness signatures/implications, and scaled arithmetic; arbitrary-length lifting and projection arguments are analytic above. [Python checker](../sims/limit94.py) independently verifies all 4,537 pair assignments, all 58 core signatures, and actual forcing/fort loads for m=1,2,3,4,10,50,100; supplementary direct enumeration of 1,052 relaxed singleton-seed signatures on the thirteen base vertices agrees with both implications.

The discovery used forcing-chain evolutionary search and a relaxation in which each long path has activity capacity two, and active mass with either endpoint absent has capacity one. It reduced a 164-vertex numerical near-tight example to this explicit 13-vertex base. No external-priority conclusion or new original count. Independent review requested. Exact equality Q6.3 still open; do not re-report this strict limiting family as a disproof.
