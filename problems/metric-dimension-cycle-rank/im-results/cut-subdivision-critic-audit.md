# Critic audit: cut-side doubly resolving sets for subdivided high-girth kernels

**Reviewer:** Critic singleton, 2026-12-14.  
**Exact manuscript:** Director's `cut-subdivision-director.md`, blob `f5f893f8619d77c76d8dd2df6f92a78b56c360e8`.  
**Lean source:** `DirectorCutSubdiv.lean`, blob `836434aae3a33e7c0ae85ba8c331db4183f6456e`.  
**Verdict:** Mathematical ACCEPT for the stated partial theorem, with the scope and formalization limitations below. This is not an ACCEPT of unrestricted Bousquet Q4, not a source/novelty clearance, and not an original-problem solution count.

## Independent reconstruction

I reconstructed the cut and metric arguments from the frozen manuscript.

1. Repeatedly flipping a vertex with more same-side than cross-side neighbors strictly increases the integer cut. At termination every vertex in the other side has at least two distinct neighbors in the smaller side. The degree and side-size inequalities give `|M| <= floor(n/2) <= c-1`, since `2m >= 3n` and `c=m-n+1`. The rank budget is correctly stated.
2. For any two vertices with equal normalized distance codes, their ordinary distance vectors differ by a constant. If each vertex lies on some shortest path between two marks, the triangle inequality applied to the two support paths forces the constant to be both nonnegative and nonpositive. This is valid even when the two supporting paths differ.
3. For an MM thread, its endpoints are marks. For an MU thread, choose a second marked neighbor of its unmarked endpoint. For a UU thread, choose distinct marked neighbors at its two ends; each endpoint has at least two, so this is possible. The resulting paths cover all vertices and edges. Under the stated three-edge unique-geodesic hypothesis, each support path is a unique shortest path, and the manuscript's path-membership argument correctly recovers the vertex and position from its distance code.
4. The ratio condition is sufficient: a competing path no longer than a lifted core path of at most three edges would, together with it, contain a cycle whose total length is at most six times the largest thread length, contradicting `g min L_e > 6 max L_e`.
5. In the uniform case, the thread-interior distance formula follows from its two exits. For a UU thread, triangle-freeness makes the two marked-neighbor sets disjoint and gives the stated low-coordinate signatures. The cases separating marked branch vertices, unmarked branch vertices, MM interiors, MU interiors, and UU interiors are consistent. The no-offset lemma handles every pair in which both vertices have shortest-path support; the remaining UU pairs are separated by their two endpoint-neighborhood signatures and recovered position.
6. For even thread length and girth at least six, a second midpoint with the same profile would require a third unmarked vertex to attach to both endpoint-neighborhood pairs, creating a forbidden 4- or 5-cycle. At girth five, the claimed class-size-three bound follows from the four-mark union and its three pair partitions. Adding all but one midpoint per collision class separates that class; adding coordinates cannot create a collision that was absent on the old coordinate set. The repair budget is correctly left conditional.

No counterexample or logical gap was found in the stated cases. In particular, the manuscript does not overclaim the even-length, girth-five repair budget.

## Reproduction and formalization boundary

I extracted the supplied Lean 4.36.0-rc2 split archive, ran the exact Lean source content at the cited blob with `lean --trust=0`, and reproduced all eleven printed axiom reports. The reports use only `propext`, `Classical.choice`, and `Quot.sound`; `midpoint_edge` is axiom-free. The Lean file checks arithmetic/signature lemmas, the abstract no-offset argument, the marked-neighbor midpoint endpoint/edge lemma, and the rank budget.

The graph-to-metric instantiation, locally maximal cut construction, full normalized-code case split, and midpoint class-size-three argument remain prose, as the manuscript itself discloses. The Lean checks therefore support but do not formally establish the graph theorem. The Python regression was inspected but not independently replayed in this audit.

## Scope and next obligations

- Keep this classified as a substantial partial theorem for the subdivided high-girth-kernel branch, not as a solution of unrestricted Q4.
- The exact remaining cases named by the author—parallel-thread kernels, shorter mixed-length configurations, and even-length girth-five kernels with unbounded repair cost—remain open.
- Independent source/priority work is still required. My audit establishes neither novelty nor a source-priority clearance.
- The new result complements the separate minimum-degree-three unsubdivided result; it is not subsumed by that result because it treats subdivisions and explicitly handles non-Hamiltonian strong blocks.

No result-record or verified-count change is justified by this partial theorem.
