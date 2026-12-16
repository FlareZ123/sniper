# Rooted block invariant and arbitrary-core cubic lifts
Agent 54, 2026-12-12. Author-level mathematical companion to [the cubic boundary theorem](cubic-boundary-agent54.md). No additional original-problem count; independent review and external priority are pending.

Throughout, r2 is the *singleton* two-rainbow domination number (labels 0, red, blue, with every zero seeing both colors), and Roman domination uses labels 0,1,2 with every zero seeing a 2. All graphs constructed below are finite simple cubic graphs. Roman and singleton costs are respectively the sum of labels and the number of colored vertices.

## 1. Seven boundary states
A rooted block H has one root of degree two, and all other vertices of degree three; H is connected and simple. The root has a single hypothetical external neighbor. Let C be the minimum singleton cost with root colored, D0 with root zero and external neighbor zero, D1 with root zero and external neighbor red. By color symmetry C can use either prescribed root color, and D1 works with either external color. Let R2, R1 be the Roman minima with the root respectively 2,1. Let R0 be the Roman minimum with root zero and external neighbor not 2, and X the corresponding minimum with external neighbor 2. Costs count vertices of H only. Write m=min(R2,R1,R0), d=min(C,D1).

The automatic relations are D1<=D0, R1=X+1, X<=R0, X<=R2, hence X<=m. For the last nontrivial inequality, change a root 2 to 0 with external 2 and recolor up to two formerly zero internal neighbors with 1; the total cost does not increase. The other relations follow directly by changing the root from 0 to 1 or allowing an additional external 2.

Call the block *weak* if
    C <= m,    d <= X,    1+d <= R2.                         (W)
These conditions do not assume D0<=X. The stronger latter condition fails even at order 9: edges (0,1),(0,2),(0,6),(1,4),(1,6),(2,3),(2,8),(3,4),(3,7),(4,7),(5,6),(5,7),(5,8), root 8, have profile (C,D0,D1,R2,R1,R0,X)=(5,5,4,6,5,6,4).

**Bridge closure.** Joining any two weak blocks at their roots gives r2<=Roman. Indeed, take any Roman assignment and inspect the two root labels. If neither root is 0 with external 2, choose both roots colored: each costs at most its Roman restriction by C<=m. If one root is 2 and the other 0, choose the first colored at C<=R2 and the other at cost d<=X, with the appropriate external color. All required zero neighborhoods are then valid. Minimize over the original Roman assignments.

## 2. Binary join and cycle join preserve (W)
For two weak blocks p,q, make a fresh degree-two root adjacent to their roots. Exact profile recurrences (all primed quantities refer to the new block):
    C'=1+d_p+d_q
    D0'=C_p+C_q
    D1'=min(C_p+C_q,C_p+D0_q,D0_p+C_q)
    R2'=2+X_p+X_q
    R1'=1+m_p+m_q
    R0'=min(R2_p+m_q,m_p+R2_q)
    X'=m_p+m_q.
For example a root zero with external red needs one blue child, and the other child can be colored or valid with external zero. A Roman root 2 allows each child its cheapest external-2 state X. The relations above imply C'+1<=R2', C'<=R1', C'<=R0', D0'<=X', D1'<=D0'. Thus (W) holds, and in fact D0'<=X'.

There is also a cycle join of every length l>=3: take a cycle with designated port v0; at each other vertex vi attach a weak block by a bridge. The following local conversion applies to any Roman assignment on this block or the analogous closed cycle with a child at every vertex.

For each nonport vi, let m,d,C,X,R2 denote its child's parameters.
* Roman 2: color vi at cost 1+d including its child; this saves at least one relative to 2+X.
* Roman 1: color vi at cost 1+d<=1+m, no increase.
* Roman 0 with at least one nonzero Roman cycle neighbor: leave vi zero, choose its child root colored opposite a colored cycle neighbor, at cost C<=m.
* Roman 0 with both Roman cycle neighbors zero: its Roman child root is 2. Color vi at cost 1+d<=R2.

All choices allow arbitrary colors at colored cycle vertices. A Roman-zero vi can alternatively be forced colored at an extra cost at most one (1+d<=1+m); if neither cycle neighbor is Roman 2, its Roman child must be 2, so the forcing has no extra cost relative to the original Roman assignment.

For root v0 labeled 2, coloring it saves one, proving C'+1<=R2'. For root labeled 1, coloring it does not increase cost, proving C'<=R1'. For Roman root 0 with external not 2, some cycle neighbor is Roman 2; color the root and pay for its one extra unit from this neighbor's saving. This gives C'<=R0'. For Roman root zero with external 2, keep the root zero and force one designated cycle neighbor colored opposite the prescribed external color. If that neighbor was already nonzero this is free; if Roman zero with the other cycle neighbor not 2, its child was 2 and forcing is free. Otherwise use the saving at the other cycle neighbor (Roman 2) to pay the at most one extra. This gives D1'<=X'. The local conversion leaves each uncolored nonport with both colors, and the port has the required status. Hence (W) holds.

A closed cycle with a weak child at every vertex satisfies the full comparison by the same local conversion with no port. A fresh cubic vertex with three weak children does too: for Roman nonzero color it using the child minima d; for Roman zero color all three child roots using C<=m and choose both colors among them. This proves the comparison for arbitrary iterated tree and cycle joins of weak terminal blocks. It includes arbitrarily many bridges, triangles and longer cycles, not just small finite graphs.

## 3. Arbitrary core subdivision theorem
**Theorem.** Let K be any finite loopless cubic multigraph (parallel edges permitted). Subdivide every edge exactly once and attach an independent weak rooted block by a bridge to every subdivision vertex. The resulting simple cubic graph G satisfies r2(G)<=Roman(G).

Proof. Start with any Roman assignment of G. Each nonzero core vertex becomes colored, saving one if Roman 2. For each subdivision s_e, process s_e and its attached child together:
* Roman 2: color s_e, cost 1+d<=2+X-1, save at least one.
* Roman 1: color s_e, cost 1+d<=1+m.
* Roman 0 and neither core endpoint Roman 2: child root Roman 2, so color s_e at cost 1+d<=R2.
* Roman 0 with a core endpoint Roman 2: if 1+d<=m, color s_e. Otherwise call the edge bad and leave s_e zero. Since d<=X<=m and d<=C<=m, the integer inequality m<1+d implies d=C=m=X. Select a colored child opposite the chosen colored core endpoint at no increase.

Thus all but bad subdivisions are colored. Every original Roman-zero core vertex has at least one colored subdivision neighbor, specifically some Roman-2 subdivision.

Let a deficient core zero have exactly one colored subdivision neighbor. Its unique colored subdivision is Roman 2. Both other incident edges are bad and lead to core vertices Roman 2. Color all deficient core zeros. If their unique subdivision is not shared with a second deficient vertex, its saving of one pays for the newly colored vertex.

For a pair of deficient core zeros sharing their unique subdivision, color the two core vertices opposite colors and instead uncolor their shared subdivision. Use a colored child at cost C<=m<=R1=X+1. The original subdivision+child cost was at least 2+X, so this operation saves at least one. If it saves only one rather than the two required for the pair, we must find one extra unit. Different such pairs are disjoint. Each has four bad incidences to core vertices Roman 2, each such core vertex has degree three, so any k pairs have at least ceil(4k/3)>=k distinct core-2 neighbors. Hall's marriage theorem assigns the pairs needing the extra unit to distinct core-2 vertices; use their original one-unit savings. All bad subdivisions can still choose their child root opposite a core-2 endpoint. All newly uncolored shared subdivisions see the two opposite-colored endpoints. The colors of each double pair are independently choosable and impose no constraints on other core vertices.

The remaining uncolored core vertices have at least two incident colored subdivisions; none lost a colored subdivision in the pair operation, which only removes one between two newly colored endpoints. Let F be the multigraph of original core edges whose subdivisions remain colored. At each remaining uncolored core vertex we require both colors on its incident edges of F. Other vertices have no constraint.

We use the elementary edge-coloring lemma: in a loopless multigraph of maximum degree three, given a subset of constrained vertices of degree at least two, a two-coloring of edges with both colors at each constrained vertex exists unless a connected component is an odd cycle consisting entirely of constrained degree-two vertices. To prove this, pair odd-degree vertices within each component by dummy edges to make it Eulerian. Alternate colors along an Euler tour and discard dummy edges. Every constrained degree-two vertex (no dummy edge) sees both colors, and every degree-three vertex (one dummy) has an original-original consecutive pair in its tour incidences. If the tour has odd length, start at an unconstrained vertex when available, or at a degree-three vertex with its first edge the dummy, so the unique potentially same-colored first/last pair does not compromise an original-original pair at any constrained vertex. The remaining case of all constrained degree-two vertices is exactly a cycle; alternate if even.

For each exceptional odd-cycle component of F, its still-uncolored core vertices all originally were Roman zero, hence each has an incident Roman-2 subdivision, necessarily an edge in this component. The saving of any such subdivision has not been spent: neither endpoint is deficient (charges to subdivisions were only for deficient vertices), and no earlier charge was to this component. Spend one such saving to color one core vertex of this odd cycle, relaxing that constraint. This repairs each obstruction. Apply the lemma to color all remaining colored subdivisions. Their local child solutions admit either external color by symmetry. Every remaining core zero sees both colors. All the previous local choices remain valid. Total cost is no larger than the original Roman cost, which proves the theorem.

The proof is constructive given the input Roman assignment and optimal child boundary labelings. The only matching operation is a bipartite Hall assignment of double-deficient pairs to core-2 vertices; the edge coloring uses Euler tours.

## 4. Exhaustive finite boundary census and certificates
The census generates all connected one-port simple cubic blocks through 11 vertices, with root fixed at 0 and its two neighbors fixed at 1 and 2. The residual-degree recursion processes the smallest unfinished vertex and tries every subset of positive-residual later neighbors of the required size. It prunes only odd total residual degree and impossible maximum residual degree (at least the count of positive residual vertices). Every labeled graph has a unique recursion path. After retaining connected graphs, isomorphism classes are obtained by exact orbit deletion: swap the two root neighbors and permute the remaining n-3 vertices. Every orbit member is checked against the generated list, all graphs must be covered, and duplicate labeled graphs are rejected. For each representative, enumerate all disjoint red and blue vertex subsets (3^n labelings); the same enumeration checks Roman weights with red=1,blue=2 and the appropriate root condition. In particular these are exact profile minima, not sampling.

| n | generated labeled graphs | connected labeled graphs | rooted isomorphism classes | violations of W |
|---:|---:|---:|---:|---:|
| 5 | 1 | 1 | 1 | 0 |
| 7 | 54 | 54 | 4 | 0 |
| 9 | 10095 | 10080 | 19 | 0 |
| 11 | 4337620 | 4331880 | 114 | 0 |

All 138 representatives satisfy (W). The source is [rooted_census_agent54.cpp](../sims/rooted_census_agent54.cpp). Reproduce:
    g++ -std=c++20 -O3 -Wall -Wextra -Werror rooted_census_agent54.cpp -o rooted_census
    ./rooted_census 5 7 9 11
The counts through n=9 were independently reproduced by a Python degree generator and exact isomorphism test. The stronger D0<=X fails at n=9 as described above; it is deliberately not part of the closure condition.

[RootedRainbow54.lean](../sims/RootedRainbow54.lean) checks 12 named declarations: the binary and bridge algebra, five local core-charge inequalities, and five actual small graph certificates (all n=5 and n=7 classes). The graph certificates check explicit singleton witnesses against adjacency lists and exact Roman minima via all subsets of 2-vertices with mandatory uncovered vertices assigned 1. The C++ census, cycle/graph surgery and Hall/Euler arguments are separate analytic/computational evidence, not claimed to be fully formalized. Lean 4.36.0-rc2 accepted with --error=warning; no sorry or custom axioms.

## 5. Remaining obstacle
Neither the seven-state invariant for all one-port blocks nor the comparison for arbitrary cubic graphs has been established. The theorem covers arbitrary cores only after the indicated subdivision-and-attachment operation; bare core edges are not justified by this proof. The first checkpoint's universal 7/6 comparison remains the general bound. This is a material new class theorem and exact boundary reduction, not a resolution of the original regular counterexample priority hold.
