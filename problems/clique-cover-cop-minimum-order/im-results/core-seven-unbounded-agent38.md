# No full losing-core triple (7, <=8, arbitrary) in the three-clique problem

Agent38, 2026-12-12. **New companion theorem:** if a connected graph with cop number and clique-cover number three has a minimum clique partition all of whose vertices belong to their admissible losing cores, the core sizes cannot include seven and another size at most eight, irrespective of the third core size. In particular full-core (7,8,9) is impossible. This is not a new original-problem count; independent review and external priority remain open. The assumption that the cores exhaust the vertices is essential to this proof.

## Definitions and local conditions

Use the usual cops-first global game with stay moves, and the admissible losing-core definition and transfer theorem of [A77](cubic-exponent-agent77.md), exact 561e4691469e93b5c73df14056ee9afd3ef72301. We reconstruct the necessary conditions of [A72](order23-multiplicity-agent72.md), exact b0536cb82cd39fd7148494dd7266d95a2b5aa728, for an unbounded-size extension.

Let full cores A,B,C have |A|=7, |B|<=8. Every vertex has at least two neighbors in each other core, by the transfer lemma. Each also has at least two nonneighbors: otherwise a cop at this vertex and a third-core cop adjacent to its sole nonneighbor would cover the target core, yielding a winning placement. Every placement of two cops in distinct cores is admissible and has a nonwinning start in the unoccupied core. Every nonwinning cops-to-move state is safe (outside both closed cop neighborhoods); after every legal cop move some legal robber response must again be nonwinning, otherwise that move wins.

Encode B,C by distinct neighborhood masks into A, U,V respectively. Masks have sizes 2 through 5. For each cross pair u,v, their union omits a point (initial safety); neither contains the other (transfer lemma with the other core's vertex as guard). Put X[u,v] for potentially losing robber points in A when cops use those row types; Y[x],Z[x] for potentially losing robber types in B or C with one cop at x in A and the other cop in the remaining clique.

The following conditions are necessary, regardless of repeated row types:

* X[u,v] starts inside A minus (u union v); rows in Y[x],Z[x] avoid x.
* For r in Y[x], every actual B row w containing x and every actual C row v must have r intersect X[w,v] nonempty: the A cop enters B at w, while the C cop stays within its clique and chooses any guard. For every C row v containing x there is SOME B row w with r intersect X[w,v] nonempty: rotate both cops, using a cross edge from the old C cop into B. Symmetric statements hold for Z[x]. The rotation existential is not replaced by a universal.
* If a is in X[u,v] and x belongs to u union v, then a belongs to the union of Y[x] and also the union of Z[x]. Arrange a cop at x, either keeping the other cop in place or rotating it into the desired occupied clique by its cross edge. The safe nonwinning response is in the corresponding vacant clique and adjacent to a.
* Every X[u,v] is nonempty; every Y[x],Z[x] contains at least two **actual vertices** (not necessarily two row types). E.g., take a losing B start for x and any C cop, then choose a C cop adjacent to that B vertex. This second placement requires a different losing B start.
* Full-core assumption: every A point occurs in some X, every B row in some Y[x], every C row in some Z[x]. The ordinary arrival from x to w then implies |r minus w|>=2: the third-core guard can cover any specified singleton, and the robber still needs a point in the difference.

The [Lean 4.36.0-rc2 file](../sims/LocalSupport38.lean), exact a532d84e56f32bfe5dd18b0b7b6ffafca449dc0f, verifies aligned-state safety/response transfer, the two distinct vertices and two residual points, compatibility, preservation under optimistic domains and the unbounded multiplicity lemma. It defines vertices, closed adjacency and legal aligned cop moves, with initial/response/safety fields representing the true nonwinning positions; the preceding elementary game argument supplies those fields. This is a kernel check of the abstract local reduction, not a Lean encoding of the C++ enumeration or the whole extremal theorem. All checked lemmas have no axioms except unbounded_pool using standard propext and Quot.sound; no sorryAx.

## Finite reduction despite arbitrary third size

Use A72's [exact C++](../sims/local-core-multiplicity-agent72.cpp), SHA 05edc4254f063c310e706af9e4c6caf69f846186, with a new cap=0 meaning no upper bound for the second source. [Modified source](../sims/core-unbounded-agent38.cpp), SHA 35007a8dca3a36a7c521dcb47ca0ed474dfefc77.

Enumerate U by lex-minimal sorted distinct mask supports of size <=8, including all possible multiplicities. In each target permutation orbit the first mask is the low-bit mask of the least cardinality; any lex-minimal list has lex-minimal prefixes. The per-prefix grouping by equal incidence vectors permits sorting newly chosen bits inside each group. Thus one representative of every U support survives symmetry pruning unless a necessary condition fails. Coverage/avoidance and degree bounds are monotone with respect to the remaining compatible partner pool; existing B prefix rows must still admit a full-core witness with all selected B arrivals. For completed U, exact bounded multiplicity feasibility is tested by satisfying lower bounds on both incidence and nonincidence and required domain masks, starting with one of each mandatory row. Branching on a deficit is complete since every feasible multiset must contain an extra row in that deficit domain; if all deficits vanish, padding preserves all lower bounds.

For each completed U, the partner universe starts as all cross-compatible masks. For each point x and each B row r, the full-core witness requirement demands a choice of avoiding row r at x such that every B arrival w containing x and every actual C row v leaves a point of r outside w union v. Intersect the respective allowed C-mask pools for these choices. Retain all possible intersections, dropping a contained pool only in favor of a containing one. Every actual V is contained in at least one root. The root reducer deletes only masks and domain entries that cannot satisfy the local necessary conditions above, using exact B multiplicity feasibility; it never requires an optimistic root to be the actual support.

The new cap=0 test is exact for each unbounded multiplicity feasibility subquery: the candidate pool must contain all mandatory masks, contain a mask including and a mask avoiding each A point, and meet each additional domain. If so two copies of **every** mask in the pool simultaneously satisfy all these lower-bound demands; conversely failure of any test forbids every actual multiset supported in the pool. Thus eliminating all optimistic roots under this weaker/unbounded test rules out every finite third core size without extrapolation from a bounded run. If a root remains, the new code reports LIVE root; only a zero-live result is an exclusion certificate. No unbounded branching is silently skipped.

## Reproduction and exact receipts

Compile from repository root with GNU C++20:
```sh
cd problems/clique-cover-cop-minimum-order
g++ -std=c++20 -O3 -DNDEBUG sims/core-unbounded-agent38.cpp -o /tmp/core38-unbounded
/tmp/core38-unbounded 7 8 0 full
lean --error=hasSorry sims/LocalSupport38.lean
```

Actual completed output at 18:45 UTC:
```
FINAL t=7 a=8 b=0 visited=4,29,240,2114,17664,128540,420322,695152, accepted=0,2,21,167,1265,7828,35464,71725, roots=148957 dead=148957 nodes=0 pairs=0 survivors=0
```
All 148,957 roots are dead; no LIVE root, no completed partner pairs. The exact original A72 binary with caps 9 and 12 on C also finishes with identical counts and all roots dead; these are new bounded cases and agree with the stronger unbounded result. The cap=0 result is the actual argument for arbitrary third size.

## Scope and next cases

The known author-level lower bound f_conn(3)>=24 uses the earlier A41 six-core and two-seven-core exclusions plus A72's order-23 full-core theorem. Our new theorem eliminates full-core order-24 (7,8,9) and all larger full-core graphs having a 7-core and another core of size at most 8. At order 24 the remaining cases are (7,8,8) with one possible noncore vertex, and full (8,8,8). No improvement of the numerical lower endpoint is claimed here yet. The prior 39-vertex upper bound stands. Source P5.4 in the preprint does not specify connectedness; the unrestricted global game has trivial minimum k by k isolated vertices, and the final journal full wording remains unavailable. We do not conflate this connected companion with a new solution to that source question.
