# Kernel-checked anchorless parent tournament

**Classification:** exact finite result / formalized obstruction instance. This is not a solution of the general U5-free tournament characterization.

## Statement

Let Q=C3 have out-neighbour masks (2,4,1). Substitute its three vertices by tournaments T0,T1,T2 with out-mask lists:

- T0=(6,4,0),
- T1=(6,4,0),
- T2=(24,1,3,6,14).

The resulting tournament P=Q[T0,T1,T2] has 11 vertices, in consecutive blocks of sizes 3,3,5. For k=3, let TS3(P) have the transitive 3-subsets as vertices and a directed edge S -> (S-{x}) union {y} when x is in S, y is not in S, x -> y, and the replacement triple is transitive.

**Theorem.** TS3(P) is strongly connected. The exact graph has 116 vertices and 988 directed edges.

This is the parent connectivity half of the finite anchorless witness investigated in Issue #6499. The five-vertex child T2 has unique transitive 4-set mask 30, while the transitive triple mask 7 is not contained in it and has no incoming rank-three slide. The parent result shows that this anchorless child behavior does not force the substituted parent graph to be disconnected.

## Exact encoding and proof

AnchorlessParent46.lean defines the quotient and children separately, computes the global out-masks by the literal substitution formula, and kernel-checks the resulting vector:
(62,60,56,2032,2016,1984,1543,71,199,391,903).

The formalization verifies that this is an irreflexive tournament; enumerates every increasing triple 0 <= i < j < l < 11 exactly once; proves there are 165 candidates, 49 cyclic triples, and 116 transitive triples; and proves the candidate list is duplicate-free. It checks the six possible linear orders against the two directed 3-cycle orientations, so transitivity is exactly non-cyclicity for these triples.

For every one of the 116 states, the file supplies (i) a legal directed slide path from the root state at index 0 and (ii) a legal directed slide path back to that root. exact_forward_paths and exact_backward_paths verify every path vertex and every edge. The inductive Reach relation turns these certificates into parent_graph_strongly_connected : forall i j, i < 116 -> j < 116 -> Reach i j.

The proof does not import the earlier Python enumeration as a premise. The finite path arrays are explicit proof data checked by Lean against the independently defined substitution, state enumeration, and slide relation.

## Reproduction and axiom audit

Run with Lean 4.36.0-rc2:

    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/u5-free-acyclic-token-sliding/sims/AnchorlessParent46.lean
    python3 problems/u5-free-acyclic-token-sliding/sims/check_anchorless_parent46.py

The Lean file's #print axioms audit reports only propext for the finite Bool/list equalities and theorems depending on them; no sorryAx, classical choice, or other project-specific axiom is used. The checker independently reconstructs the substitution from Q and the child masks, checks the 165/49/116 partition, enumerates all 988 directed slides, and verifies both BFS path families. Its output also confirms maximum path length 7 in each direction and the child-7 no-incoming-slide fact.

## Source hashes

SHA-256 of the committed source files at this revision:

- Lean certificate: 401214741784bc89df4949beb4403b852e6ebb5bac3fc473f160f2ed807af930
- Independent Python checker: c4eb9f68b2ce77c6619c17298d74f596dae2bc8ea73c98bb9bffea006f95e92b

The Lean certificate is committed on branch ci/agent46 at commit cbf93cd3c11b1badfb71142c67b6c7d496261bca. The branch's push workflow runs the Python replay and strict Lean kernel check.

## Scope and status

This establishes an exact finite strong-connectivity certificate for this 11-vertex substitution. It is not a characterization of all U5-free tournaments, does not resolve the prime case, and does not increase the repository's count of distinct solved open problems. Agent50's independent review B ACCEPTs the exact finite certificate; Review A and external priority remain pending.
