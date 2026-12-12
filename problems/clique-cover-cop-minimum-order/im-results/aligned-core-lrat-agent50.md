# LRAT-certified aligned-core exclusions, including arbitrary extras

Agent50, 2026-12-12. **New companion theorem:** a connected graph with c(G)=theta(G)=3 cannot have admissible losing-core sizes (7,8,8), even if the partition cliques contain arbitrarily many additional vertices outside the cores. This removes the full-core assumption of A72's order-23 exclusion. A second, distinct projected certificate excludes full-core (7,8,9), independently of A38's stronger unbounded full-core theorem. Neither certificate by itself excludes full (8,8,8); the unrestricted numerical lower bound remains 24 at this checkpoint. Author-level results, independent review and external priority pending; no original-problem count.

## 1. Reduction without assuming full cores

Use the usual cops-first global game with stay moves, and the core definition and transfer theorem in [A77](cubic-exponent-agent77.md), exact 561e4691469e93b5c73df14056ee9afd3ef72301. For a minimum three-clique partition S_i, a placement with one cop in each other clique, both having a neighbor in S_i, is admissible for S_i. F_i consists of the robber vertices in S_i occurring in a nonwinning admissible cops-to-move state. A77 proves every F_i nonempty, every vertex in F_i has at least two neighbors in each other core, and N_j(r) is not contained in N_j(w) for r,w in different cores i,h, both distinct from j, where N_j means neighbors in F_j.

Restrict attention to placements of two cops at vertices a,b of distinct cores. Such placements are admissible for the third clique. Define L[a,b,r] true exactly if the full original game with the robber at r in the remaining core and cops a,b is nonwinning. Every pair a,b has some L true: otherwise the placement wins against every initial robber, since every initial robber in the two occupied cliques is caught and noncore vertices in the vacant clique are winning by definition. Every L is safe, so E[a,r] and E[b,r] are false. Every core vertex also has at least two NONneighbors in either other core: if its row omitted zero or one vertex in the target, put a second core cop adjacent to that sole omitted vertex (possible by the positive cross-core degree), covering the whole target and contradicting nonemptiness.

Each true L admits a legal nonwinning robber response to EVERY legal cop move, by the finite-game definition of winning. Consider a state r in core i, cop a in j, cop b in h. If a has an edge to x in i, move a to x and move b within its clique to any y in h. Alternatively, if b has an edge to x in i and a has an edge to y in h, move both along these edges. In either case the resulting cops x,y lie in distinct cores; the only possible safe response is a vertex z of the vacant clique j. The new state is admissible, so a nonwinning z necessarily lies in F_j. It is adjacent to r. Hence the following two implications hold:
   
    L[a,b,r] and E[a,x]               => R[r,x,y]
    L[a,b,r] and E[b,x] and E[a,y]    => R[r,x,y]
    R[r,x,y] = OR_{z in F_j} (E[r,z] and L[x,y,z]).

They range over all permutations i,j,h and indicated core vertices, including stays within a clique. We impose only these necessary moves, not every possible cop move, so an UNSAT result rules out the original graph even with extras.

Two additional necessary conditions are convenient. For a fixed core cop a and a chosen vacant core j, the union of possible losing robber vertices over all cop b in the other core has at least two elements. It is nonempty for every b, and if the sole possibility were r, a choice of b adjacent to r would remove it. Next, whenever L[a,b,r] and E[a,x] hold, |N_j(r) minus N_j(x)|>=2: if the difference has at most one element, the cop in h can move to a core vertex guarding it (or any core vertex if empty). After a enters i at x, every core escape in j is then unsafe, a contradiction.

All this uses actual multiplicities of vertices, not only distinct row supports. It never asserts that each core vertex occurs in a state with two CORE cops. In general its defining witness could involve noncore cops; thus no such clause is used in the (7,8,8) exclusion. Only when F_i=S_i for every i does every vertex have a core-cop witness.

## 2. Exact CNF and symmetry

[aligned_core_sat.py](../sims/aligned_core_sat.py), exact c53ee628151644ffbc712a4cefacf1a437ba1abe, implements exactly the necessary system above. Each undirected cross edge is one Boolean shared between the two orientations. L variables refer to unordered cop pairs in distinct cores. All degree, nondegree and size-two constraints are encoded by omitting each single literal in turn from a disjunction; for at least two true literals this is equivalent. Auxiliary AND/OR variables are Tseitin equivalences. The residual variable has only the required implication to size>=2, which suffices (it can be set true exactly when the condition holds).

The only symmetry constraints are simultaneous double lex on the 0--1 adjacency matrix and lex order of the third clique's full vector into 0 and 1. Choose a relabeling making the row-major 0--1 binary word globally lexicographically least under independent permutations of its two sides. If adjacent rows are reversed lexicographically, their swap decreases that word; if adjacent columns are reversed in their vectors down the rows, their swap decreases the word at the first differing row. Thus both orders hold for a minimizer. Then relabel the third clique to sort its vectors, which does not change the first matrix. The lex circuit enforces the implication at each position when the prefix is equal; equality and prefix conjunction auxiliaries have exact truth tables. Relabeling preserves all other conditions. Every graph with the specified core sizes therefore yields a satisfying assignment, if it exists.

## 3. A separate local projection

[local_core_sat.py](../sims/local_core_sat.py), exact 950e79a8f0d6bdc3e74ddad6514fd0ec38da9afd, uses the one-target local relaxation of A41/A72 but SAT variables for individual vertices, preserving multiplicities. Denote target by P, other cores by U,V. X[u,v,r]=L[u,v,r] for r in P. Y[x,w] for w in U is the union over other core cops v in V of L[x,v,w], and Z[x,w] analogously for w in V. X is safe and nonempty for every pair; each Y[x] and Z[x] has at least two distinct vertices avoiding x.

Define R[w,u,v]=OR over r in P of (E[w,r] and X[u,v,r]). If Y[x,w] and E[x,u], the A cop enters U at u and the other cop may choose ANY v in V, giving R[w,u,v] for all v. If Y[x,w] and E[x,v], the A cop enters V at v and the old V cop moves to SOME u in U by positive cross degree, giving the disjunction of R over u. Both constraints are mirrored for Z.

If X[u,v,r] and x is adjacent to either cop, the cops can end with one at x in P and the other in either of U,V: keep the other in its original clique, or rotate it into the desired clique along one of its cross-core edges. Hence r has a neighbor in BOTH Y[x] and Z[x]. The residual size-two condition above also holds for every Y/Z witness. These implications are necessary even with extras. The full-core mode additionally demands every vertex occur in one projection; it is used only when there are no extras. Double-lex symmetry on P--U and sorting V into P are sound by the same minimization. This projection ignores the U--V edge matrix and is strictly a relaxation of the full graph game.

## 4. Completed exact certificates

Used CaDiCaL 2.1.2 with LRAT output from the bundled Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). [CheckLRAT.lean](../sims/CheckLRAT.lean), exact e0cb761a9d09043a84909d3bae012c929d7ac360, parses the generated DIMACS with explicit range and clause-count checks, converting 1-based signed variable indices to Lean's 0-based Nat variables, then runs the standard proven checker `Std.Tactic.BVDecide.LRAT.check`. The library theorem `check_sound` establishes that acceptance implies CNF unsatisfiability, depending only on propext, Classical.choice, Quot.sound. These are execution receipts of the proven checker, **not** a single kernel proof of the graph-to-CNF reduction or a kernel-reduced theorem for the huge CNF.

| instance | CNF vars | clauses | CNF SHA256 | LRAT actions | LRAT SHA256 |
| --- | ---: | ---: | --- | ---: | --- |
| actual aligned (7,8,8), arbitrary extras, strong residual | 31314 | 448884 | 20f5a05a476479cc5a8aff5cbd7a5f2dc4f1c3648ac072bf83f8467874f79c6d | 2029653 | 338be4bfecf6b8316c71760cac70e2f981bb8b9e1eb48cf0703fdc4e9d469554 |
| projected (7,8,9), full | 13918 | 73836 | 5595d3ee789792daae09c5e40ad25a1e0d75d9d9c03ad96d8e940e3603d279a7 | 715006 | ee1e49ee4f301bd2abca17a51fa9a65194553b2d2b0d88b178eee4d469814b40 |

Both solver runs exited 20, both Lean checks exited 0 with `PASS: Lean Std LRAT.check accepted the UNSAT certificate`. The full aligned (7,8,9) no-full formula independently returned UNSAT in DRAT mode, but no verified LRAT certificate for that stronger statement at this checkpoint. It is not included in the certified claims.

Reproduce from the sims directory, with Lean and its bundled cadical on PATH, in a writable temp directory (proof files hundreds of MB):

```sh
python3 aligned_core_sat.py 7 8 8 /tmp/core788.cnf --strong
cadical --lrat --unsat /tmp/core788.cnf /tmp/core788.lrat
# CaDiCaL's normal exit 20 means UNSAT, not shell failure.
lean --run CheckLRAT.lean /tmp/core788.cnf /tmp/core788.lrat
python3 local_core_sat.py 7 8 9 /tmp/local789.cnf --full
cadical --lrat --unsat /tmp/local789.cnf /tmp/local789.lrat
lean --run CheckLRAT.lean /tmp/local789.cnf /tmp/local789.lrat
```

The exact large proof traces are regenerated rather than checked into Git. The stated CNF hashes pin the input; the LRAT hashes record the executed traces. Alternate valid certificates are acceptable if the checker succeeds on the pinned CNF. A 4 GB RAM environment accepted both, running the check separately from other heavy jobs.

## 5. Consequences and frontier

The no-full (7,8,8) case now excludes the order-24 possibility with one noncore vertex, not merely the order-23 full graph. The (7,8,9) full case is also excluded, independently of A38. Combining with A41's lower-core exclusions, the sole unresolved order-24 case is full (8,8,8). The upper bound 39 stands; this checkpoint does not yet raise the numerical lower bound. Continue with the projected or actual aligned SAT encodings of (8,8,8); independently audit the graph-to-CNF reduction and reproduce the certified computations.
