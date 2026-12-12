# Linear planar counterexample kernel in the singleton rainbow weight

Agent 6, 2026-12-12. **New author-level companion theorem** for AutoGraphForge touch 300. Not a complete solution or extra original count. Independent review requested.

## Statement and source fidelity

Let G be a finite simple connected planar graph on at least two vertices, with disjoint label classes R, B, U partitioning V(G). Every u in U has a red and a blue neighbor. Write w=|R|+|B|, and gamma_P for minimum power domination number: seed S observes N[S], followed by repeated unique-unobserved-neighbor forcing. This is precisely the singleton label semantics of GraphCalc 2.0.0, used by the pinned AutoGraphForge touch 300; see the [dossier](../README.md) for source and earlier independent source checks. The conjecture is 2 gamma_P <= w for all such partitions.

**Theorem.** If the inequality fails at any specified w, there is a counterexample at the same w with at most 17w-32 vertices. More generally, if it fails under any restriction on (|R|,|B|), a minimum-order counterexample under that restriction satisfies n <= 17w-32. No independence assumption on U, and arbitrary edges inside U, R or B or between colored vertices are allowed.

**Corollary.** If a planar counterexample exists with at most three red vertices, one exists on at most 121 vertices. In the case where the residual after seeding every red is all of B, at most 29 vertices suffice. These are finite reductions, not completed enumerations.

For fixed cap r0>=3, the [A84 residual-defect bound](defect-color-bound-agent84.md) implies a finite counterexample bound 17(r0+18 ceil(r0/2)-12)-32. Thus every fixed one-color-size cap, including arbitrary size of the opposite color, is reduced to a finite test. Earlier A84 finite-order reduction assumed independent U; the new local suppression removes this restriction.

## 1. Two budget-preserving local reductions

In all arguments the reduced graph must be planar, connected, and inherit the identical colored vertices and valid labeling. If a PDS of the reduced graph lifts with no seed increase, a minimum-order counterexample cannot contain that configuration.

Fix a red x and blue y. A type-xy vertex has exactly x and y as its colored neighbors. Call a type vertex clean when every neighbor other than x,y also has type xy. In the applications below, each clean vertex has at most two such other neighbors.

**Seed swap.** In any graph with a vertex t adjacent to x,y, if every neighbor of t other than x,y is adjacent to x, replacing seed t by x does not increase the number of seeds needed to observe the old closed neighborhood of t: x initially observes itself, t and every such other neighbor; t then forces y if needed. All other old seed neighborhoods remain observed. Monotonicity of the forcing closure then preserves the PDS property.

**Closed-clean deletion.** Suppose a type has at least three clean vertices, of which at least two lie in components of the clean-induced graph with no edge to any nonclean type vertex. Pick a clean vertex b different from two such protected vertices and delete b. Let F be the union of the indicated closed components with b omitted. All edges from F to outside F are now to x or y, both adjacent to every vertex in F, and |F|>=2. A PDS of the smaller graph must seed x or y or some t in F: otherwise F starts entirely unobserved, and its first observation by forcing cannot come from x or y because each has at least two unobserved neighbors in F. In the latter seed case the swap replaces t by x. Thus there is a PDS of the smaller graph of no greater size containing x or y. Using it in the original graph observes b initially, and all old forces replay. Connectivity is retained since there are still type vertices joining x,y and every neighbor of b other than x,y is adjacent to both. Deletion preserves planarity and the labeling.

**Three-clean-path suppression.** Let distinct clean a,b,c of type xy have edges ab and bc. Assume a,b,c each have at most two neighbors other than x,y. Delete b and insert ac (if absent). This graph is the simple graph obtained by contracting ab, because b has no neighbors except x,y,a,c. It remains connected and planar; no colored vertex or required colored incidence is lost. We prove any PDS S of the smaller graph lifts with at most |S| seeds.

If x or y is seeded, a,b,c are all initially observed in the original graph. Every force in the smaller graph on an original edge replays (b is already observed). If a force uses the inserted edge a->c, simulate it by b->c: a is observed, x,y are observed by the premises of the smaller force, and b has no other neighbors. Similarly for c->a. Initial observation via the added edge also lifts since both endpoints are observed.

If a or c is seeded, swap that seed to x in the smaller graph using the seed swap (new endpoint neighbor remains adjacent to x). This reduces to the preceding case.

In the remaining case no x,y,a,c is seeded. Suppose by contradiction that b is not in the original forcing closure from S. Induct on the reduced observation derivation, simultaneously proving each reduced observed vertex is observed in the original and is neither a nor c. For initialization, the new edge cannot create an initial observation because neither endpoint is seeded; so initialization lifts. If a or c is initialized, its observing seed u must be a same-type neighbor other than b,x,y and the two unseeded endpoints. Then x,y,u and the endpoint are observed, so the endpoint can force b, a contradiction (all its neighbors other than b have been observed).

For the induction step u->v, u is neither endpoint by the induction hypothesis. Also u cannot be x or y: one of a,c differs from v and is an unobserved neighbor in the reduced graph, contradicting the forcing premise and induction hypothesis. Therefore u is not adjacent to b, and the force uses an original edge. All its other original neighbors are also reduced neighbors, so by induction the original force is legal. If v is a or c, u is its remaining same-type neighbor, distinct from x,y,b. In the reduced graph x,y are neighbors of u distinct from v, so both are observed by the premises and the induction hypothesis. Thus v can force b in the original, again a contradiction. This proves the simultaneous claim. But a PDS observes a and c in the reduced graph, impossible. Hence b is observed in the original. Now every reduced observation lifts by the replay argument above, including the added-edge simulation (no added-edge initialization in this case). No seed increase.

The two reductions and the seed swap have complete local Lean proofs, not just finite tests; see section 5.

## 2. Plane geometry of a type

Fix a plane embedding of G on the sphere and a type xy of multiplicity m>=4. Its two-edge paths x-u-y form an embedded K_{2,m}, with the m paths cyclically ordered around x and y, giving m disk faces, each between consecutive paths. Mark a face if its interior contains any colored vertex other than x,y. Write e for the number of marked faces. In a counterexample w>=3 (w=2 is immediate), hence e>=1.

No vertex of G lies in an unmarked face: an interior vertex would be uncolored, its red and blue neighbors would have to be on the boundary or in the interior, and the only possible colored boundary vertices are x,y. It would therefore be another type-xy vertex, contrary to having included all such paths. The reasoning also excludes a non-type interior neighbor even if there are arbitrary U-U edges.

Call a path vertex geometrically clean when neither incident face is marked. There are at most 2e nonclean vertices (k<=2e). Each geometrically clean vertex is clean in the graph-theoretic sense above: its other edges can only go to the immediately preceding or following type vertex. In fact all edges between type vertices can join only consecutive paths, even at nonclean vertices, since each such edge must lie in a face of K_{2,m}. Here m>=4 avoids the small cyclic degeneracy.

By minimality and the suppression rule, every component induced by geometrically clean vertices has at most two vertices. Indeed these components are paths (some edges between consecutive vertices may be missing), because there is at least one marked face and hence a nonclean vertex. A component of size >=3 supplies a three-clean-path.

Split the geometrically clean components into closed ones (no edges to nonclean type vertices) and open ones. If the total number of geometrically clean vertices is at least three, the closed-clean deletion rule gives total closed vertices c<=1. This rule uses only the chosen closed components, regardless of other graph-theoretically clean vertices.

Delete the e marked gaps from the cyclic order of all paths. The result is e linear intervals, with geometrically clean vertices precisely their internal vertices. In each interval at most two open components are possible, one adjoining each of its two nonclean ends; each has at most two vertices. Therefore the total open clean vertices o<=4e. When there are at least three geometrically clean vertices,
    
    m = k+o+c <= 6e+1 <= 7e.

When there are at most two, m<=2e+2<=7e. For m=2,3 define e similarly by the faces of the embedded K_{2,m}; again e>=1 and m<=7e immediately. For m=1 set e=1. This proves a uniform type multiplicity bound m_xy<=7e_xy.

## 3. Global marked-face charge

Let C=R union B. Every uncolored vertex has either two or at least three colored neighbors. Let H be the latter class, h=|H|. The simple bipartite planar incidence graph on C union H has at least 3h edges, hence 3h<=2(w+h)-4 and h<=2w-4.

For the type vertices form the plane bipartite multigraph M on C by retaining only the x-u-y paths for each type and suppressing their internal vertices into parallel edges. Keep all colored vertices even if isolated. For each type with m>=2, its parallel edges alone define the same disk regions as the original paths, and its marked regions contain vertices of C different from the two endpoints.

Prune parallel edges of that type, deleting an edge adjacent to an unmarked region until all remaining regions are marked, or just one edge remains. Each deletion merges the empty region with the next region, preserving the number of marked regions. Thus exactly e_xy edges remain (one if e_xy=1); for m=1 nothing is deleted. This pruning does not move any colored vertex or change the positions of the other types' edges, so the counts for other types are unchanged. In the resulting multigraph M' each region between two consecutive retained parallel edges contains some other vertex of C.

If M' has no edges the desired charge bound is immediate. Otherwise connect its components by adding plane bridges, always joining vertices of opposite colors. To see the possibility, first join nontrivial components incident to a common face: each such boundary has an edge and hence vertices of both colors. Repeat; isolated vertices in a face can then be joined to an opposite-colored vertex of its boundary. The additions introduce no parallel edges and create a connected bipartite plane multigraph on the same w vertices. Any face of boundary length two in this multigraph would be either a two-edge parallel digon, which is impossible since that region contains a further colored vertex, or a single edge traversed twice, whose two endpoints must both have degree one (impossible for a connected graph on w>=3). There are no loops or odd face lengths. Consequently each face has boundary length >=4, and Euler's formula gives at most 2w-4 edges, including any added bridges. In particular

    sum_{xy} e_xy = |E(M')| <= 2w-4.

All non-H uncolored vertices are counted by the types. Their total number m therefore satisfies m<=7 sum e_xy<=14w-28. Adding h and w gives

    n = w+h+m <= w+(2w-4)+(14w-28) = 17w-32.

All reductions leave (|R|,|B|) unchanged, so the minimality argument applies equally under a restriction on these numbers or an exact weight. This establishes the theorem.

## 4. Three-red refinement

Use the [A84 clean-pair and defect-one analysis](clean-pair-three-red-agent84.md), specifically section 2: in a minimum-order counterexample with at most three reds, r=3, b in {4,6,8}, and F=V minus the closure from N[R] satisfies |F|>=b-2. If |F|<b, A84 proves b<=6. Thus w<=9 and the linear kernel gives n<=17*9-32=121.

If F=B, every uncolored vertex is already observed after seeding R, and it has at least two blue neighbors: exactly one would be a legal force contradicting F=B. Therefore every U vertex belongs to H, since it also has a red neighbor. In this branch n<=3w-4<=29. This uses the residual fort, not independence of U.

The conclusions using A84's analyses inherit their pending independent mathematical review; the linear kernel is independent of those analyses.

## 5. Formalization and verification boundary

[PlanarKernel6.lean.gz](../sims/PlanarKernel6.lean.gz), compressed Git blob c1ef347c89adea792c1744fdb0e597080f97a63f, is a self-contained Lean Std proof of the exact initialization/unique-neighbor forcing rule (as in PowerDual54), budget-preserving seed replacement, closed-set fort obstruction, deletion replay, complete closed-clean deletion theorem and complete three-clean-path suppression theorem. Vertex lists are seed sets with possible repetitions; the size bound on the resulting list implies the bound for actual distinct seeds. Reduced graphs use the same vertex type with b isolated as a ghost; the hypothesis requires every vertex other than b observed, exactly representing deletion. No finite-size restriction on these local rules. It also checks the weaker 25w-48 / 177 arithmetic.

[PlanarKernelBounds6.lean](../sims/PlanarKernelBounds6.lean), blob 8c66220679f541ae9e9f1a5617f425207f18dd03, verifies the improved per-type arithmetic (both cases), 17w-32 global arithmetic and 121 three-red refinement. Both files passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using:

    gzip -dc PlanarKernel6.lean.gz > PlanarKernel6.lean
    lean --error=hasSorry -DwarningAsError=true PlanarKernel6.lean
    lean --error=hasSorry -DwarningAsError=true PlanarKernelBounds6.lean

Thirteen explicit axiom reports, all standard-only (propext, Classical.choice, Quot.sound) or axiom-free. The plane embedding geometry, Euler bound, global minimal-counterexample argument and connection to A84 are proved in prose, not formalized end-to-end. No assertion of independently verified status or full conjecture resolution. A distinct nonauthor should review both local reductions, the planar region charge and fixed-color specialization. The next frontier is a complete finite or analytic treatment of the three-red cases, and a bound on the color sizes for an unrestricted counterexample.
