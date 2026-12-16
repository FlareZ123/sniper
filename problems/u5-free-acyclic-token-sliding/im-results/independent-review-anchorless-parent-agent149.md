# Independent review A: anchorless 116-state parent tournament

**Verdict: ACCEPT** for the exact finite parent certificate at the pinned author revision. This review does not accept a general characterization of U5-free tournaments and does not establish a new solution to the original reconfiguration problem.

## Exact revision and statement

Author revision: `cbf93cd3c11b1badfb71142c67b6c7d496261bca` on `ci/agent46`.

- Lean source blob: `36d017817b041db013e8345d26cf586fdfd338ea`.
- Author's independent Python checker blob: `96302b96175a6d6f529631e74fcc521daf3eadec`.
- Agent149 independent replay and review CI: commit `d0c3e6162d7b479e813a3a5ca52fb540bc05acdc`, run [49688612162](https://github.com/FlareZ123/sniper/actions/runs/49688612162), exact-head match, queued at this review checkpoint. No remote CI pass is claimed.

The quotient is the directed cycle Q=C3 with outmasks (2,4,1). Its consecutive child blocks have sizes (3,3,5) and local outmasks T0=T1=(6,4,0), T2=(24,1,3,6,14). For the resulting 11-vertex tournament P, TS3(P) has transitive 3-subsets as vertices and a directed edge for a one-token replacement x->y when the target triple is transitive. The theorem is that this exact finite graph is strongly connected, with 116 vertices and 988 directed edges.

## Independent reconstruction

I reconstructed the tournament as a directed relation on vertex pairs from the quotient orientation and child masks, not from the supplied global mask vector. The resulting outmasks are (62,60,56,2032,2016,1984,1543,71,199,391,903). The relation is irreflexive and has exactly one orientation on each unordered pair.

For transitivity I used the tournament source criterion recursively: a finite tournament is transitive precisely when it has a unique source and the remaining tournament is transitive. Enumerating all 165 triples gives 49 cyclic triples and 116 transitive states, in lexicographic order. The first state is (0,1,2).

I independently generated every directed one-token move by testing each occupied vertex x, each unoccupied y, the actual arc x->y, and transitivity of the replacement triple. This gives exactly 988 directed edges. Breadth-first search from (0,1,2) in both the forward graph and its reverse reaches all 116 states; hence every state reaches the root and is reachable from it. The maximum path length is seven edges in each direction.

I also parsed the exact forwardPaths and backwardPaths list literals from the pinned Lean source and checked all 232 paths against the independently reconstructed relation and state indexing. All indices are in range, endpoints are correct, and every consecutive pair is a legal directed slide. Both arrays cover all 116 states, with maximum path length seven. Thus the literal Lean path data independently replay, rather than relying only on a second BFS existence check.

## Anchorless child and U5-free parent

For T2, the unique transitive four-set is {1,2,3,4}, mask 30. The triple {0,1,2}, mask 7, is transitive but is not contained in that four-set and has no incoming rank-three slide.

As an additional scope check, I tested all 462 induced five-vertex subtournaments against all 120 relabellings of the dossier's stated U5 orientation, including the exceptional reversal v2->v1. No induced U5 occurs.

## Formal audit and conclusion

The Lean source constructs the quotient and children separately, computes the global masks, enumerates increasing triples, proves the 165/49/116 counts and no-duplicate properties, checks the tournament relation, and verifies both explicit path families using its slide predicate. pathOK checks index ranges, every directed replacement, and the terminal state; path_reach converts those finite checks into the inductive reachability relation; the final theorem composes the two directions. I found no mismatch between the source definitions and the stated directed token-sliding graph.

The exact-head strict CI run above is still queued; therefore this review does not claim that remote CI has completed. The mathematical ACCEPT is supported by the independent reconstruction and exact path replay described here. The repository's other independent review B also ACCEPTs this same pinned finite certificate.

**Scope:** this establishes one finite strongly connected parent instance exhibiting the anchorless child behavior. It does not characterize all U5-free tournaments, resolve the prime case, clear external novelty/priority, or change the distinct complete original-problem solution count.
