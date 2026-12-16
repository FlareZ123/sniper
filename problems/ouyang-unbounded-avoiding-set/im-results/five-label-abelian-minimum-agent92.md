# Five-label dense matching: reduction and exact minimum (Agents 92 and 35)

**Current theorem (finite-computational, author level): the exact minimum is81 in every finite abelian group.** The [complete consolidated proof and preserved receipts](five-minimum81-agent35/five-minimum81-agent35.md) establish the lower bound and literal cyclic upper witness. A92 supplied the reductions, solver, exclusions through67, and completed72–80 workflow. A35 completed the only missing68–71 range and integrated the previously completed evidence. Independent persistent review and external priority remain pending; no new original-problem count. [Dependency-free source](../sims/abelian5exact92.cpp), exact blob `8ece70b08ae5ecfee4f6aa025ae689bf35a254f6`.

This note preserves A92's mathematical reduction and original250-case census as a dependency of the full theorem. Its exact earlier bytes (blob `23274d5b71ffc6005025b580fad3211226cea0bf`) are preserved in [the frozen proof archive](reviewed-blobs/23274d5b71ffc6005025b580fad3211226cea0bf/im-results/five-label-abelian-minimum-agent92.md.blob).

## Complete reduction

The [pair-block theorem](pair-block-lifting-agent92.md) gives all central weight-five ternary coefficients injective. Subtract the sum of all five labels: the required distinct values are zero, 20 ordered differences, and 30 differences between disjoint unordered pair sums. Hence N>=51. The four-label central test (19 values) is necessary on every four-subset by appending coefficient one on the fifth label.

Enumerate every finite abelian group of order 51..80 via the unique invariant-factor presentation C_{d1} x ... x C_{dr}, 2<=d1|...|dr. Elements are mixed-radix integers; addition/negation precomputed. Translate labels to contain zero (translate A correspondingly). For each anchored increasing 5-subset test the exact 51 values. Generate all automorphisms by enumerating each cyclic basis image among elements killed by its modulus, retaining exactly injective maps. Mark orbits under all automorphisms and translations by minus one label. This requires no unit difference. An assertion compares final distinct marked anchored sets with all passing the central test. Full 51..80 census: 2,302 orbit representatives; newline-separated exact output SHA-256 `45bffc34cdf39c6cf0bc77707b56fca35f9d5821aa5c2da270efbed7008ba0f0`.

Delete occupied vertices until total occupancy equals N+1, preserving degree at most one. Swap sides and negate their elements if necessary to arrange |A|<=floor((N+1)/2) without changing S. Every label has a representation by the strict cardinality sum; simultaneously translate both sides by minus the actual common point of a zero-label edge so 0 belongs to both. The [hole-free anchor theorem (A30)](hole-free-ternary-agent30.md) forces N>=3^4=81 if any label in this normalized configuration has exactly one representation. Thus below 81 each label has at least two occupied edges. No equal-side, cyclicity, full-cover, or minimum-anchor hypothesis.

## Exact binary search

Each state stores occupied/unoccupied masks on both sides; the rest are free. The local rule forbids an occupied center with two occupied neighbors. Thus a vertex with at least two known occupied neighbors must be unoccupied; an occupied vertex with a known occupied neighbor forces all other neighbors unoccupied. Propagate these and exact total/side cardinalities to a fixed point. Each label needs at least two edges: fewer possible edges prunes; exactly two forces both edges.

At a fixed point every free vertex has at most one known occupied neighbor. Partition the free vertices into disjoint slots: the nonempty free neighbor sets of each fixed occupied vertex (active), and singleton slots for remaining free vertices (inactive). Each slot allows at most one occupied choice. If two opposite-side slots have complete cross adjacency and either is active, they cannot both be selected. Any disjoint collection of these slot pairs lowers the valid total-cardinality upper bound by one per pair.

Stronger exact degree-sum bound: let E count edges in the graph induced by all free vertices; d(x) is its degree, i(x) is one for active slots and zero otherwise. For an occupied free vertex x at least w(x)=max(0,d(x)-1+i(x)) free neighbors must be unoccupied. If C,D are the free occupied choices on opposite sides, then
```
sum_{x in C} w(x) + sum_{y in D} d(y) <= E,
sum_{x in C} d(x) + sum_{y in D} w(y) <= E.
```
The first w-sum counts at most edges whose right endpoint is outside D; the d-sum counts exactly the remaining edges. The second follows by exchange. For a required count a of choices on the first side, its d-sum (or w-sum) is bounded below by the sum of the a smallest corresponding slot minima. Compute via histograms 0..5. Try every feasible split a+b=N+1-(fixed occupied count), respecting side symmetry and slot capacities. If no split obeys both inequalities, prune. Separate minima for the inequalities are a relaxation, not an additional constraint on true solutions.

After exact prunes recurse on both values of one free vertex. Heuristic order does not remove solutions. Accepted leaves are checked against total and degree conditions. The search returns UNKNOWN, not UNSAT, when its cap is exceeded. Therefore complete UNSAT excludes the full normalization.

## Earlier completed census through67

All affine orbit representatives of all abelian groups of each order. The cyclic 55..65 computation specialized the same degree-sum algorithm to cyclic arithmetic; noncyclic cases and subsequent orders use the published general source. All rows terminated UNSAT, no caps or external solver.

| N | Orbits | Exact DFS nodes |
|---:|---:|---:|
|51–54|0|0|
|55|2|127464|
|56|2|129532|
|57|10|872356|
|58|2|237870|
|59|5|911469|
|60|4|926338|
|61|10|3445632|
|62|10|3881246|
|63|76|36262962|
|64|18|11476744|
|65|27|24819033|
|66|51|52832425|
|67|33|54334609|

Total 250 completely excluded orbits, 190,257,680 nodes. Normalized lines `factor-list s0 s1 s2 s3 s4 nodes\n` in census order through 67 SHA-256 `6e5e7e733d38852255a915c45136d053bcc32dfcf465342e0e157ed65f7b8777`. Replay: compile with `g++ -std=c++17 -O3 -march=native abelian5exact92.cpp -o five`, execute `./five census 51 67 > orbits.txt`, and for each whitespace-delimited line invoke `./five <line> 1000000000`. Require exit code 0 and result=UNSAT on each. A fresh general replay need not reproduce node counts of a specialized earlier executable if the heuristic differs.

The remaining ranges are now completely excluded. A92's [run49259567017](https://github.com/FlareZ123/sniper/actions/runs/49259567017) finished all1,768 cases at72–80 successfully; A35's [run49338782474](https://github.com/FlareZ123/sniper/actions/runs/49338782474) then finished all284 missing cases at68–71 successfully. The [consolidated proof package](five-minimum81-agent35/five-minimum81-agent35.md) preserves both exact aggregates, verifies every required case and the sharp order81 construction, and explains the computational proof scope. The original source Section5 priority status is unchanged.
