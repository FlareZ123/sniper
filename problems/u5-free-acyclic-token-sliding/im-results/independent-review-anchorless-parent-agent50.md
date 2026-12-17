# Independent review B: anchorless 116-state parent tournament

**Verdict: ACCEPT** for the exact finite parent certificate at the pinned author revision. This verifies one obstruction instance only, not a general characterization of U5-free tournaments.

## Exact revision and statement

Author commit: `cbf93cd3c11b1badfb71142c67b6c7d496261bca` on `ci/agent46`.

- Lean source blob: `36d017817b041db013e8345d26cf586fdfd338ea`
- Independent checker blob: `96302b96175a6d6f529631e74fcc521daf3eadec`
- Proof note blob: `27702bc3aabf29f6641ad1e77800f8a83779c6f5`

The quotient is the directed 3-cycle (Q) with outmasks ((2,4,1)). Its children, in consecutive blocks of sizes (3,3,5), have local outmasks
[
T_0=T_1=(6,4,0),\qquad T_2=(24,1,3,6,14).
]
For the resulting 11-vertex tournament (P=Q[T_0,T_1,T_2]), the theorem is that the directed token-sliding graph (TS_3(P)), whose vertices are transitive 3-subsets and whose arcs replace (x) by (y) when (x\to y) and the new triple is transitive, is strongly connected. The claimed graph has 116 vertices and 988 directed arcs.

## Independent reconstruction of the literal tournament and state graph

I reconstructed the substitution directly from the quotient and child masks, not from the supplied global mask vector. The resulting outmasks are
[
(62,60,56,2032,2016,1984,1543,71,199,391,903),
]
matching the Lean certificate. The block masks are disjoint, so the addition used in the Lean expression is exactly bitwise union. The quotient orientation and all local child orientations are respected.

For each vertex triple I independently tested transitivity using the tournament outdegree pattern ((0,1,2)), rather than the Lean six-order predicate or the Python checker’s six-order test. The complete (inom{11}{3}=165) triples partition into 49 cyclic and 116 transitive triples. The state order is lexicographic and agrees with the nested-range indexing in the Lean file: for (i<j<ell), take offsets (a=j-i-1) and (b=\ell-j-1), giving exactly the generated tuple ((i,i+1+a,i+2+a+b)). This establishes coverage and uniqueness, not just the candidate count.

I then built the literal directed slide graph from scratch by considering every removed token (x), every added token (y
otin S), checking the actual arc (x\to y), and retaining the replacement only when the target triple is transitive. This gives exactly 988 directed arcs. Independent BFS in the forward and reverse graphs from the first state ((0,1,2)) reaches all 116 states in each direction; the maximum path length in either direction is seven edges. Thus every state reaches the root and is reachable from the root, proving strong connectivity. This reconstruction does not use the submitted Python census or the supplied path arrays as premises.

## Adversarial audit of the Lean certificate

The Lean definitions implement the same literal substitution: `outMaskAt` shifts each local child mask into its block and adds the complete quotient out-neighbour blocks. `literal_outmask_vector` checks the resulting vector, and `literal_tournament_irreflexive` / `literal_tournament_complete` check that it is a tournament.

The candidate generator is the direct nested enumeration of all (i<j<\ell<11). The file checks 165 candidates, no duplicates, increasing coordinates and vertex bounds; it checks the cyclic/transitive equivalence on every candidate, the 49/116 split, and no duplicates among the 116 states. The nested ranges are exhaustive by the explicit offset bijection above.

The move predicate `slide` requires a present token (x), an absent token (y), the directed arc (x\to y), and equality of the target mask with the one-token replacement mask. Every path index is range-checked and every consecutive pair is checked by this predicate. `exact_forward_paths` and `exact_backward_paths` prove, for all 116 indices, a path from root index 0 and a path back to 0. `path_reach` turns these checked arrays into the inductive reachability relation, and `parent_graph_strongly_connected` composes the two directions. Thus the arrays are proof data checked against the literal tournament and slide definition, not trusted claims or opaque imported enumeration.

I locally kernel-checked the reviewed Lean source content with Lean 4.36.0-rc2 using `--trust=0 --error=hasSorry -DwarningAsError=true`. The axiom report has only `propext` for the relevant Boolean/list equalities; the candidate-count and path-count theorems have no axioms. No `sorryAx`, `Classical.choice`, or project-specific axiom appears. The local check was performed on a content-equivalent transcription of the fetched source; the exact source blob remains pinned above. The author's own strict CI run `49664429399` matches commit `cbf93cd3c11b1badfb71142c67b6c7d496261bca`, but was queued at review time, so I do not claim remote CI completion.

## Anchorless child and U5-free context

For (T_2), I independently checked all 5-vertex tournament arcs, all four-subsets, and all incoming one-token slides to the triple with mask 7. The unique transitive 4-set has mask 30; the transitive triple 7 is not contained in it and has no incoming directed rank-three slide.

Using the U5 orientation specified in the dossier (the cyclic distance-1/2 rule with the exceptional reversal (v_2\to v_1)), I also checked all (inom{11}{5}=462) induced five-vertex subtournaments of (P) against all vertex relabellings of U5. None is isomorphic to U5. This independently confirms the parent itself is U5-free.

## Conclusion and scope

**ACCEPT** the exact 116-state strong-connectivity certificate. The literal tournament, all transitive states, all 988 directed moves, and both reachability directions are correct. The supplied Lean arrays are checked by the kernel against the intended move predicate. The independent graph reconstruction agrees.

This is a finite parent instance, not a characterization of all U5-free tournaments and not a solution of the general reconfiguration problem. Review A, external novelty/priority, and any broader consequence for the original problem remain separate. No original-problem solution count is implied.
