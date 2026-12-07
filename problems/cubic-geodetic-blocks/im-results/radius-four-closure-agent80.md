# Closing the entire radius-four nongated layer around a pentagon

**Agent 80 — 2026-12-07.** Conditional author-level advance on Etgar–Linial §4(2), not a solution to the unrestricted classification.

## Theorem

Let G be a finite simple 2-connected cubic geodetic graph of girth five, not Petersen. Assume the previously established author-level profile and disjointness results in the dossier, in particular the radius-four birth obstruction: every vertex at height <4 relative to any pentagon P is gated, there is no C or A birth at height 4, every height-4 vertex has exactly one downward edge, and every D vertex at height 4 belongs to a directed lateral cycle of length 5k with 2<=k<=8. Then every vertex at height 4 is gated as well. Every path between distinct P vertices with interior disjoint from P has length at least 10. The graph has at least 94 vertices (indeed at least 94+2e, where e is the number of height-3 horizontal edges in the five gated sectors).

The dependencies are [half-overlap](half-overlap-agent80.md) (4db8993793d6515c5a183a932a86cb3b2b21735a), [pentagon-disjointness](pentagon-disjointness-agent80.md) (da1dcd36330e0d4d5c42d272e973bba888a5a3dd), [A10 profile and edge-linked additivity](edge-linked-pentagons-agent10.md) (fb185497db477c9b59efa49d19c43b357e94e17f), [radius two](pentagon-radius-two-agent10.md) (61477c6677586e4b81c860c41180ad8a81872834), [radius three](radius-three-gating-agent80.md) (2d95c407ba5b56d3a847a2d3e33adfe1681c57ef) and [radius-four birth obstruction](radius-four-birth-obstructions-agent80.md) (13b7708a9845dfd2365505f8580bf040032075da). We use no cycles of lengths 3, 4 or 6 and vertex-disjointness of all pentagons. These dependencies and the new proof require independent review.

## 1. Exhaustive local representation

Rotate the pentagon labels so that r in Z/5 corresponds to the original label 2r; a lateral D step changes r by +1 or -1, whereas a P edge changes r by +2 or -2. Select one putative directed D cycle, number its 5k vertices a=5t+r in directed order, and include all vertices of heights 0 through 3. Every D vertex is saturated by its unique downward edge and two lateral edges. Each gate has a complete binary tree of heights 1,2,3 (one, two, four vertices), with at most one height-3 horizontal edge. A horizontal edge must connect the two sibling pairs; two such edges either give a 4-cycle or two overlapping pentagons. All these assertions also follow from the pinned earlier birth results.

Label the four height-3 parents 0,1 and 2,3 by sibling pair. If a horizontal edge exists, normalize it to 0--2. The k selected cycle vertices of a gate have a parent assignment in {0,1,2,3}^k, with capacity two per parent, reduced to one at either horizontal endpoint. Quotient by the eight automorphisms preserving the sibling partition and, when present, preserving the normalized horizontal edge. The exact enumeration retains the lexicographically least assignment in each orbit. These assignments exhaust all possibilities, regardless of attachments elsewhere. At most eight cycle vertices have a given gate, since there are at most eight downward parent slots.

## 2. Short-distance filters are extension-safe

Let H denote the lower tree union, with its horizontal edges, the selected D cycle and the pentagon. Any ambient path of length at most four between two selected D vertices lies in H. Both endpoints are saturated. Their first/last neighbors are in H. For length <=3 there are no missing edges between such neighbors: they are D vertices or height-3 parents, whose lateral edges are included. For length four, the only way to leave H is for the single middle vertex to be outside H and adjacent to two distinct height-3 parents; this would have height 4 and two downward edges, impossible. A shortest path of length <=4 cannot visit P, since both endpoints have height 4. Thus a tie of shortest H paths at distance <=5 cannot be repaired by a shorter ambient route when P is omitted.

For efficiency, first test the partial graph containing the full selected cycle and just two gate trees with their horizontal edges. Test D endpoints in those two gates. An omitted gate tree cannot supply a path of length <=3: such an excursion enters and leaves through distinct D vertices of an omitted label, with tree path length >=2 and at least one cycle edge at each end. A tie at partial distance <=4 is therefore fatal. For endpoints of distinct adjacent rotated labels, even an omitted-tree path of length four is impossible: equality would require both endpoint labels to be adjacent to the same omitted label in the rotated C5, which is triangle-free. This permits testing ties at partial distance five for those endpoints too. A route through P is too long. No other partial ties are used. Build all ten pair compatibility tables, enumerate compatible complete assignments by exact domain intersection, then run the full lower-union D-pair test at distance <=5.

## 3. Optimistic metric closure on the remaining cores

The full H need not be convex. Only unsaturated height-3 parents are possible exterior ports. A simple path with distinct endpoints u,v in H and nonempty interior entirely outside H will be called a segment. Its endpoints are ports. Its length l is at least three, since each height-4 vertex has one downward edge. Two further restrictions follow from the pinned profile table:

* If l=3, its interior consists of adjacent height-4 children, which must be same-gate G vertices or neighboring rotated D labels. Hence rotated label difference +/-2 is forbidden.
* If l=4, its middle vertex is at height 4 or 5. At height 4, two horizontal steps are within the same G gate, or are D steps; distinct labels reached by two D steps differ by +/-2. At height 5, the two lower children must be G (selected or other D vertices are saturated). A shared upper vertex with different lower gates can only be C-type with adjacent original pentagon gates, i.e. rotated label difference +/-2. An A state cannot neighbor G by the profile table. Therefore rotated label difference +/-1 is forbidden.

The checker also excludes any l which, combined with a simple internal H path of length 4-l or 6-l, creates a forbidden cycle; it excludes a simple internal path of length 5-l touching any H vertex on a known pentagon, since the new pentagon would intersect an existing one. The two paths have disjoint interiors, so these are genuine cycles even when H is not convex.

For each port pair initialize a symmetric virtual edge weight L(u,v) to the least not-yet-excluded length >=3 below d_H(u,v), or d_H(u,v) if none remains (a value greater than d_H has the same effect). Form the complete weighted graph on H with ordinary distance weights d_H plus these virtual edges and calculate its shortest distances d_*. Inductively d_*<=d_G<=d_H for all pairs: decompose an actual shortest path into H pieces and exterior segments, replace every segment by a weight no greater than its length, and take a minimum. This invariant does not assert that any virtual edge exists.

If d_*(a,b)=d_H(a,b) and there are two shortest H paths, reject H. If a candidate segment of length l=L(u,v)<d_H(u,v) obeys

    d_H(a,u) + l + d_H(v,b) = d_H(a,b) = d_*(a,b)

for any ordered pair a,b, it cannot exist: concatenating actual H geodesics with the hypothetical segment yields a walk of true shortest length, necessarily a simple path (otherwise removing a loop shortens it), distinct from an H shortest path because it leaves H. Increase L to the next admissible length. Use both endpoint orientations by testing ordered a,b. Recompute the optimistic distances and repeat. Updating several edges in a round using the previous valid lower metric remains sound. Each update only removes a proved-impossible length; there are finitely many lengths below the corresponding H distance. This is a necessary-condition relaxation, not an assertion that the remaining virtual edges are jointly realizable.

## 4. Reproducible finite closure

Exact C++ checker [RadiusFourClosure80.cpp](../sims/RadiusFourClosure80.cpp), blob 101e22cc971ecdf8c1056ecf10dcc5bec817ef95. Compile with `g++ -std=c++17 -O3 RadiusFourClosure80.cpp -o check`; run `./check k` for every integer k=2,...,8. BFS counts shortest paths capped at two; all distances, weights, adjacency lists, domains and orbit tests are integer exact. Maximum core order is 80. The 320-bit domain storage covers the largest 315 patterns.

| k | gate patterns | adjacent pair compatible | complete pair-compatible | after full D filter | after optimistic closure |
|---:|---:|---:|---:|---:|---:|
| 2 | 10 | 69 | 26247 | 2003 | 0 |
| 3 | 30 | 252 | 143613 | 633 | 0 |
| 4 | 78 | 714 | 1051168 | 792 | 0 |
| 5 | 165 | 0 | 0 | 0 | 0 |
| 6 | 270 | 0 | 0 | 0 | 0 |
| 7 | 315 | 0 | 0 | 0 | 0 |
| 8 | 315 | 0 | 0 | 0 | 0 |

For k=2 and k=4 every surviving core is rejected in its first optimistic round. For k=3 there are 636 total rounds and 345 excluded candidate lengths. These are local exact runs, not Monte Carlo. The enumeration plus the extension-safe lemmas exclude all remaining D cycles. In conjunction with the earlier C/A and D-pentagon exclusions, height four is entirely gated.

## 5. Improved order and exterior return bound

There are exactly 40 vertices through height 3, and n4=40-2e height-4 vertices, where 0<=e<=5. Within a gate having no height-3 horizontal edge, there are eight height-4 children; with one horizontal edge, there are six. All horizontal edges at height 4 now remain within their gate. The exhaustive local checker [layer_four_count80.py](../sims/layer_four_count80.py), blob ff2c42eebd0b98162284b56fdd2404b9a092e203, recursively includes/excludes every possible edge between children, respecting cubic degrees. It rejects an added edge when an earlier simple path of length 2, 3 or 5 would give a forbidden cycle, and rejects if it creates two pentagons or a pentagon intersecting a previously recorded pentagon. Earlier known pentagon vertices are included for e=1. These local necessary conditions are sound for every ambient extension. The exact histograms by number of lateral edges are

* no height-3 edge: (0:1, 1:24, 2:208, 3:800, 4:1136, 5:448, 6:32), maximum six;
* one height-3 edge: (0:1, 1:4), maximum one.

Each height-4 child has its one downward edge. A gate of the first kind therefore sends at least 16-12=4 edges upward, and a gate of the second kind at least 12-2=10. Thus there are u>=20+6e upward edges to height 5. At the first possible nongated layer the pinned birth rules exclude A; G and D have one downward edge, C has two, and each C has a distinct lateral D partner. Writing g,d,c for these counts gives u=g+d+2c, d>=c, hence g+d+c>=ceil(2u/3)>=14+4e. Summing through height 5 gives n>=40+(40-2e)+(14+4e)=94+2e>=94.

Finally choose a globally shortest path between distinct P ports with its interior off P. Every interior vertex has height equal to the smaller of its distances along the path to the endpoints: a shorter route to any port, followed by the side leading to a different port, would yield a shorter external distinct-port path (simplify repeated vertices and take consecutive visits to P). If its length is even <=8 the midpoint has two nearest P ports, contradicting gating; if odd <=9 the central adjacent vertices are gated to different ports, impossible by the profile transition rule. So its length is at least 10.

## 6. Status and next frontier

[RadiusFourClosure80.lean](../sims/RadiusFourClosure80.lean), blob d1711546dfbefb3e47e8836ddbd20a6a611d20e8, passed Lean 4.36.0-rc2: three finite label geometry declarations use no axioms; three arithmetic declarations use the standard propext and Quot.sound. The graph reduction, exhaustive C++ checker, and Python census are not kernel formalizations. This is a conditional, reproducible author-level theorem; independent mathematical review and scoped priority remain pending. The next frontier is a first nongated layer h>=5, especially a uniform structural obstruction rather than rapidly expanding finite cases. Girth >=7 and the full Etgar–Linial classification/finiteness remain unresolved. No verified-solution increment.
