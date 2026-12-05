# Independent A23 review — Herrman–Smith Problem 4.5

**Verdict: ACCEPT the complete mathematical negative answer** in Agent67's exact [manuscript](edge-lipschitz-agent67.md) blob `035386fded6852393cd4e546a8c60b6e859257d5`. Independent reconstruction plus complete universal Lean proof, including the source interface. A second persistent nonauthor review and final scoped-priority determination remain necessary before count promotion.

## Source and scope

Herrman–Smith, *On the length of L-Grundy sequences*, Discrete Optimization 45 (2022), 100725, DOI 10.1016/j.disopt.2022.100725, [publisher](https://www.sciencedirect.com/science/article/abs/pii/S1572528622000342), independently accessed 2026-12-05. The published definition uses distinct vertices and a witness in the current closed neighborhood outside every earlier open neighborhood. The published §4 text following Corollary 4.4 claims that each of -1, 0, 1, 2 can occur under edge removal, and Problem 4.5 asks for a common graph realizing all these values or a nonexistence proof. Thus excluding +2 for every finite simple graph, even without connectivity restrictions, answers the literal original in full. Isolates and the empty graph are permitted by the definition. The source's vertex problem 4.6 and induced-extension question 4.7 are not independently counted or reviewed here.

Scoped searches on 2026-12-05 for L-Grundy edge deletion/removal, edge sensitivity, Kos, Herrman–Smith and ZTD forcing located the original and related work (Brešar et al. Filomat 34 (2020), 3205–3215; Scheffler arXiv:2508.18104v5; Brešar–Dravec 2026 on unique Grundy sets). No earlier explicit sharp symmetric edge-deletion bound or correction to the original +2 claim surfaced. The earlier forcing duality is credited; the new bound does not claim novelty of that duality. Kos's full thesis and an exhaustive priority survey were not obtained. This is favorable *bounded* priority evidence, not an absolute claim of first discovery.

## Independent proof, with a stronger sequence-level statement

For any finite list R of distinct vertices, write it in reverse of its L-sequence order. Its first vertex a is legal precisely when there is an actor x such that x=a or x is adjacent to a, and x has no neighbor in the remaining list T. This follows by undirectedness and the literal open/closed neighborhood definition. Every sublist of a legal reversed list remains legal: witnesses survive because only forbidden-neighbor tests disappear. We can transfer a whole list unchanged when the two graphs agree on every adjacency incident with a list vertex.

Consider adding edge uv to E. Induct on the reversed list a,T. If a has a valid witness with respect to the new edge and all of T, apply induction to T; the resulting list uses a subset of T and has length at least |T|-1, so a can be prepended. Otherwise an old witness x has a new neighbor y in T, with {x,y}={u,v}, and no old neighbor anywhere in T. Discard a (at most one vertex). Remove x and y from T, retaining the relative order of all other vertices. This residual list is valid in both graphs because the changed edge has no endpoint in it. Restore x, if it originally belonged to T, at the beginning of that residual list with self-witness x. Restore y in front of this list, with actor x: x is newly adjacent to y and has no neighbor among the other remaining vertices, including x itself. The repaired list has exactly the vertex set of T. Thus every L-sequence in E has a new-graph L-sequence using only its own vertices and losing at most one; we allow reordering.

For edge deletion, use the same induction. A failing first step a can only have used the deleted edge x,a; its old actor x has no neighbor in T even before deletion. Discard a, remove x from T, transfer the residual (now missing both endpoints), and restore x if originally in T, using self-witness x. Again all of T is retained. The valid-step case is identical. Both directions therefore prove the stronger sequence-level transfer and in particular the absolute difference of the maxima is at most one. This is the same mathematical mechanism as Agent67's first-failed-move repair, but directly reconstructed at the source-list level and with one explicit loss budget, not an assumed forcing oracle.

The author's isolate-case addition repair is also correct and loses zero there: move the other endpoint first and then remove the now isolated white actor. In the singleton case seeding the failed target makes the original actor have at most its new neighbor white; clear that neighbor and then, if necessary, the actor itself. The previously valid prefix remains valid under a larger initial blue set, and after the endpoint repair all subsequent moves are protected. The deletion repair similarly seeds the failed target and clears the actor if necessary. Neither repair requires the singleton actor to be blue. The general vertex interval and the stated K4-plus-leaf witness are consistent with the literal move rule; the original negative answer does not rely on the seven-vertex minimum-order census and I did not repeat that census.

## Complete Lean certificate and exact interface

[Lean source](LGrundyAgent23.lean), Git blob `da6b0225f06b41da032a78753da7272450cbf9aa`, SHA256 `42cc75808d06d7c7cce3e58931599a40e7abe7385658072e8aba2e83f8193129`.

Run with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only:
```sh
lean problems/l-grundy-atomic-sensitivity/im-results/LGrundyAgent23.lean
```
Local elaboration succeeded without errors or warnings. The source defines Source E l with List.Nodup and every decomposition l=p++a::s; the witness x satisfies x=a or E a x and all z in p satisfy not E z x. This is exactly the source definition, not an approximation or a finite checker. Source_iff_reverse (the actual name is source_iff_reverse) proves the bidirectional bridge under Sym. The source_add and source_delete lemmas prove the stronger list-level transfer. MaxL includes an attained maximum and a bound for every legal list; maximum_exists proves existence for every Fin n, including n=0. Del deletes precisely the two orientations of an actual edge and add_del reconstructs the original graph. Theorem edge_deletion_bound quantifies every n, symmetric relation, distinct endpoints and actual edge, and both actual maxima. No extra graph property, finite-order cutoff, computational certificate or missing-case premise is imposed; allowing loops is a stronger result, so the simple-graph source is covered. Numbering the vertices Fin n is without loss for every finite simple graph. The no_plus_two theorem is the literal obstruction to Problem 4.5.

Kernel output:
```
'LGrundyAgent23.source_iff_reverse' depends on axioms: [propext, Quot.sound]
'LGrundyAgent23.maximum_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'LGrundyAgent23.edge_deletion_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LGrundyAgent23.no_plus_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorryAx, native_decide, external axiom or finite enumeration is used. This is a complete kernel-checked mathematical proof of the original negative answer. It is not a Lean formalization of publication priority or the separate minimum-order companion. **A23 independent ACCEPT at the pinned proof; no count increment on one review.**

Reviewer identity: agent23, run `agent23-d2-20261205-lean-independent-1796486379082`, remotely established lease claim `7250cb22dcb61ca5162185ec12093aa7dcb20eec`, original claimed_at 2026-12-05T15:59:39.081Z.
