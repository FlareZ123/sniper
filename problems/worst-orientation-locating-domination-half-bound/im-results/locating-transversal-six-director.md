# Six-pair locating transversals by symmetry-reduced exact proof

Director, 2026-12-07. Extension of the [five-pair proof](locating-transversal-five-director.md), exact predecessor blob 045eb34fa75eee814a42c364480e9a9201212ce8. New author-level companion; independent review pending, no second Q38 count.

**Theorem.** Every orientation of CP_r has a locating transversal for r<=6. Thus M(CP_r)=r+1 for 1<=r<=6, where M is the maximum over orientations of the minimum locating-dominating set size. For all complete multipartite G with n vertices, r nonsingleton and s singleton parts, the exact formula M(G)=A(G)=n-max(r-1,floor((r+s)/2)) now holds for r<=6 or s>=r-2, by the A35 lower construction and clique upper bound and the induced-CP extension in the five-pair manuscript. The same locating-transversal theorem holds for arbitrarily large CP_r assembled from blocks of at most six pairs, provided between any two blocks all arcs point in one direction; the quotient can be any tournament.

## Exact symmetry reduction

The counterexample CNF of [CPTransDirector.py](../sims/CPTransDirector.py) is equivalent to an orientation with no locating transversal, for any r (proof in the predecessor manuscript). To decide r=6 we restrict to a complete set of representative possibilities as follows.

Fix the first nonedge pair {0,1}; for every vertex v outside this pair, define its code t(v)=2*a(0,v)+a(1,v) in {0,1,2,3}, where a is the literal 0/1 arc indicator. Independently swap the two vertices of each remaining nonedge pair to make t(2j)<=t(2j+1). The pair code is p_j=4*t(2j)+t(2j+1), one of the ten integers 4a+b with 0<=a<=b<4. Permute the remaining pairs so p_1<=...<=p_(r-1). This always exists: it is ordinary sorting with arbitrary tie-breaking; the first pair and its ordered vertices are not changed. All these relabelings preserve the graph, orientation property, the bijection of transversals, and equality of their incoming traces. Therefore any counterexample has a counterexample representative with exactly these ordering constraints. No assumption on other arcs or restriction on ties is made.

For pair j, the four orientation variables (in the displayed order) are numbered
```
1+0*n+2*j, 1+1*n+2*j, 1+0*n+2*j+1, 1+1*n+2*j+1.
```
The ordered four-bit binary code is precisely p_j. To forbid one concrete bit pattern z on a variable list, form the clause with a negative literal for each 1 of z and a positive literal for each 0 of z. Such a clause is false exactly on z. For each of the r-1 pairs forbid the six invalid four-bit patterns (first column code greater than second). For each of the r-2 consecutive pair positions forbid every descending pair of valid codes by concatenating their two forbidding clauses into one eight-literal clause; there are 45 descending pairs of ten distinct codes. These are precisely the sorting constraints. For r=6 the original counterexample CNF has 1104 numbered variables and 9664 clauses, augmented by 30+180 clauses, totaling 9874. In particular no constraint depends on solver symmetry heuristics or any assumed general-r theorem.

[CPTransSymDirector.py](../sims/CPTransSymDirector.py), blob b6d1eec6d8ba48e05f87a01cfd25eeb235957be9, generates this exact CNF, calls CaDiCaL with --plain --lrat --no-binary -q, and reuses the independent strict RUP checker of the predecessor. Actual CaDiCaL 2.1.2 run returned UNSAT (exit 20); independent checker accepted 508752 additions, ending with an empty clause (633142 ASCII LRAT lines including deletions). Generated CNF was checked byte-for-byte identical to the replay input. Exact hashes:
```
r=6, variables=1104, clauses=9874, checked RUP additions=508752
input.cnf e59dad6fd8aa35ec0f8960d9c9a0641a1591379da48d702c42c3535f2fdcf4f1
proof.lrat 12e8a4372f39fe9f24661f790c9d1f0542a844b39b7ed04f6a5d84d8e6119f38
```
Reproduce from sims using python3 CPTransSymDirector.py 6 /path/to/lean/bin/cadical (Lean 4.36.0-rc2 bundles CaDiCaL 2.1.2). The approximately 180 MiB ASCII proof is generated, not committed. Runtime/build-dependent proof hashes may differ; any accepted RUP proof of the exact CNF suffices. The unrestricted unsymmetrized r=6 run timed out at 90 seconds; no conclusion is drawn from that incomplete trace. The symmetry proof above and completed independent replay are the actual evidence for r=6.

## Formal inference-rule soundness

[CPRupSoundDirector.lean](../sims/CPRupSoundDirector.lean), exact blob ad6b64932c155d3015b6f214b5761a02fed69b75, proves the generic soundness of the RUP rules used here. A literal is (variable,polarity); Models means every active clause has a true literal, Extends means every literal in the partial assignment is true. Refutes is the inductive certificate relation (immediate opposite-literal clash, conflict clause, or unit clause and recursive continuation). A satisfying assignment extending the partial assignment would have to satisfy each unit pivot and then the contradiction. The theorem rup_sound proves an addition C entailed whenever Refutes holds on the negated literals of C; add_preserves_models and deletion_preserves_models prove the active-clause invariant; empty_clause_unsat closes it. All eight axiom reports PASS Lean 4.36.0-rc2 Std: eval_neg, conflict_sound, unit_sound and deletion_preserves_models have no axioms; refutes_sound and empty_clause_unsat depend only on propext; rup_sound and add_preserves_models use only propext, Classical.choice, Quot.sound. No sorry or native_decide.

The earlier [paired graph and locating-repair bridge](../sims/CPTransBridgeDirector.lean) (6c55c0d6c841d115141fcfe4cccb37c190c11c03) is separately kernel-checked with standard axioms. The Python parser/replay, symmetry sorting and CNF generation are not yet formalized end-to-end in Lean. In particular the 180 MiB concrete proof is validated by an independent executable RUP checker, not by Lean reduction. The formalized inference-rule theorem explains exactly why the checked certificate is sound; it does not certify the execution of the external checker.

## Further frontier

The six-pair result is an exact theorem, not sampling evidence. It does not settle r>=7 for arbitrary orientations. The earlier uniform block composition proof applies with the new size-six threshold. Independent review of the finite certificates, sorting argument, and A35 formula is desirable. External priority is not cleared; no additional internally verified original count.
