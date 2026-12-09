# Locating transversals in cocktail-party orientations through five pairs

Director, 2026-12-07. New exact companion to A35's multipartite theorem, not an additional Q38 original. Independent companion review pending.

## Statement

Let CP_r be the simple graph with vertices 0,...,2r-1 and precisely the r nonedges {2i,2i+1}, apart from loops. An orientation D chooses exactly one direction of every edge. A locating transversal S chooses one vertex per nonedge pair and gives pairwise distinct incoming traces N_D^-(v) intersect S for vertices v outside S; a zero trace is allowed here. A locating-dominating set additionally requires all outside traces nonempty.

**Theorem.** For every r<=5 and every orientation D of CP_r there exists a locating transversal. Consequently every such D has a locating-dominating set of at most r+1 vertices. The exact unrestricted worst-orientation formula for a complete multipartite graph G with n vertices, r nonsingleton parts and s singleton parts is
```
M(G) = A(G) = n - max(r-1, floor((r+s)/2))
```
whenever r<=5 or s>=r-2, where A is the maximum over acyclic orientations. This extends A35's r<=4 result. For arbitrary r, the same locating-transversal assertion holds when the nonedge pairs can be partitioned into blocks of at most five pairs and every two blocks have all cross arcs oriented uniformly in one direction (the resulting quotient tournament need not be acyclic).

## Exact finite proof

The cases r=0 and r=1 are immediate: at most one vertex lies outside the chosen transversal. For r=2,3,4, the independent exhaustive program [CPTransExhaustiveDirector.cpp](../sims/CPTransExhaustiveDirector.cpp), blob 5d8a88a8090ecbd57778943989f65762735a18ec, traverses every orientation in Gray-code order. The edge list contains exactly 2r(r-1) edges and the changed bit at step x>0 is ctz(x); toggling both incoming masks for that edge reverses exactly that arc. The program enumerates each of the 2^r transversals and compares literal bitmasks of incoming traces of omitted vertices. Results (g++ -O3 -std=c++17):
```
r2 bad 0 badld 4 mingood 2
r3 bad 0 badld 294 mingood 4
r4 bad 0 badld 27472 mingood 4
```
Here bad counts orientations with no locating transversal; badld counts those with no locating-*dominating* transversal; mingood is the minimum number of locating transversals over all orientations. The badld counts do not contradict A35's results on arbitrary sets of size r.

For r=5, the following counterexample CNF is exact, with no probabilistic or symmetry assumptions. Put n=2r. For each unordered edge {u,v}, u<v, use Boolean variable numbered 1+un+v, true exactly when the arc points u to v. Unused variable numbers in 1,...,n^2 are harmless. Define literal a(w,u) to be that variable with the appropriate sign for the arc w to u, and constant 0 (false) when floor(w/2)=floor(u/2). Thus every assignment of these orientation variables defines exactly an orientation, and every orientation has such an assignment.

For each mask m in 0,...,2^r-1, let S_m contain vertex 2i+b_i and U_m vertex 2i+1-b_i for each i, where b_i is bit i of m. For each unordered pair u,v in U_m introduce a fresh witness c_(m,u,v). Add the positive clause consisting of all witnesses for m. For every w in S_m add the implication
```
c_(m,u,v) -> (a(w,u) = a(w,v)).
```
When both literals are nonconstant, this is precisely the two clauses (-c,-a,b),(-c,a,-b); if a=0 it is (-c,-b); if b=0 it is (-c,-a); if both zero no clause is needed. The implication direction suffices: for every mask a satisfying assignment chooses at least one pair with equal traces, so no transversal locates. Conversely if no transversal locates, choose a colliding pair for each mask, mark its witness true and all others false; every clause holds. Hence satisfiability is equivalent to an orientation with no locating transversal.

For r=5 there are 100 reserved orientation variables (40 actually used), 32*10=320 witnesses, 420 numbered variables and 2592 clauses. [CPTransDirector.py](../sims/CPTransDirector.py), blob b185a8fa1e683ca74f77cd0d407a004036b3a723, generates exactly this CNF. CaDiCaL 2.1.2 with --plain --lrat --no-binary -q supplies a certificate. An independent pure-Python RUP checker in the same file starts with the numbered input clauses and processes the ASCII LRAT additions and deletions. For each new clause C it temporarily falsifies C and checks every positive hint against the currently active clauses, accepting only unit propagations followed by a contradiction (or an immediate contradiction from a tautology). A deleted clause cannot be used later; a nonfresh addition, non-RUP hint, nonunit hint, satisfied hint, missing clause, or failure to derive a conflict is rejected. By induction each added clause is a logical consequence of the original CNF: if a satisfying assignment falsified the new clause, every unit propagation would be forced by an active clause, ending in impossibility. Deletion does not invalidate this invariant. The derived empty clause therefore proves UNSAT independently of solver trust. The exact run checked 40,930 RUP additions and a derived empty clause.

Reproduction with Lean 4.36.0-rc2's bundled cadical:
```
python3 sims/CPTransDirector.py 5 /path/to/lean/bin/cadical
2.1.2
s UNSATISFIABLE
r, variables, clauses, checked RUP additions: 5 420 2592 40930
input.cnf 942abff691c02ea23646413c21b6b63222324cb41bfb33441031a46b758791b0
proof.lrat f25e3fd1b7935571c294264f7e2ecc09ff06706cc151fda42097e08327c08afe
```
The raw multi-megabyte LRAT is generated, not committed. These hashes identify the exact replay; a different solver build may generate another valid certificate. Separate SMT encoding using libz3 also returned UNSAT for five pairs; the proof above does not rely on that solver.

## From transversals to the sharp multipartite formula

A locating transversal has at most one zero incoming trace among omitted vertices, since all traces are distinct. If a zero trace occurs, add that omitted vertex to S; otherwise retain S. Every still-omitted vertex is dominated by the original S and any former separating coordinate remains in the enlarged set. The size is <=r+1.

For complete multipartite G, take an induced CP_r by choosing two vertices from each nonsingleton part. Apply the result to the restriction of any orientation and add all n-2r other vertices to its code. All remaining omitted vertices lie in CP_r, and their nonempty distinct traces remain so under enlargement. Thus M(G)<=n-r+1 for r<=5. For all r,s A35's [multipartite theorem](review-multipartite-agent35.md), exact blob 808dc3e9d4b34a6e1921c09d3fb222f931a29877, proves M(G)<=n-floor((r+s)/2) by choosing one vertex per part and using the tournament upper bound; it also constructs an acyclic orientation attaining n-max(r-1,floor((r+s)/2)). The two upper bounds and the lower bound agree. When s>=r-2 the clique bound alone suffices. For r=0 the clique bound and transitive tournament apply, including the empty graph.

For the arbitrary-r block assertion, choose a locating transversal in every block and take their union. Omissions in the same block remain separated by a local selected vertex. If omitted u and v belong to distinct blocks A,B with all arcs A to B, the selected mate of u has no arc to u and has an arc to v. If all arcs go B to A, the selected mate of v serves instead. Hence all omissions have distinct global traces, and the same one-vertex repair yields a locating-dominating set of size <=r+1. This gives an infinite class, including directed cyclic quotients, but does not settle arbitrary orientations.

## Formal status and scope

[CPTransBridgeDirector.lean](../sims/CPTransBridgeDirector.lean), blob 6c55c0d6c841d115141fcfe4cccb37c190c11c03, gives the general paired vertex/orientation encoding, literal locating predicate equivalence, at-most-one-zero theorem, and domination of every other omitted vertex. Local Lean 4.36.0-rc2 Std PASS for eight named declarations. Axioms only propext, Quot.sound and (for mates_distinct) Classical.choice. No sorry or native_decide in this file. A separate experimental bv_decide check of the quantified 100-bit r=5 predicate elaborated but reported a generated native-evaluation axiom in this Lean version; pure kernel evaluation of the large reflected SAT certificate exceeded recursion depth. Therefore the full finite theorem is claimed as an exact independently checked RUP computational proof, not a fully standard-axiom Lean proof. The Lean bridge does not formalize the Python RUP checker.

The original Q38 is already counted once. This new finite and structural extension is author-level, with independent review and external priority not completed. The unrestricted general-r problem remains open here for r>=6 and s<r-2; no inference from the finite checks to that general case is made.
