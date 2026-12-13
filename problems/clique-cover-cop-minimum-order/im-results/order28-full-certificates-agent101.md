# First exact order-28 low-degree exclusion and factored core verification (A101)

The (9,9,10) stabilized losing-core case with a degree-two cross row between the two 9-cliques is UNSAT. This is **one of six** remaining low-degree orientations in the A46 reduction; it does not yet raise the universal bound 28 <= f_conn(3) <= 39.

## Reproducible certificate

Source full_factor101.py in [cop28-agent101.tar.gz](../sims/cop28-agent101.tar.gz), Git blob e4843bc72c22aa73c2181995bdad616d0e4094b7; exact command:
```bash
python full_factor101.py 9 9 10 2 full2a.cnf
cadical --lrat --no-binary full2a.cnf full2a.lrat
lean --run StreamLRAT38.lean full2a.cnf full2a.lrat
```
The last command can alternatively compile and run the checker with Lean's native executable toolchain. Lean 4.36.0-rc2, bundled CaDiCaL, UNSAT exit 20 after 57.72 s. 130509 variables, 630935 clauses. Input SHA256 546c07a083702f32cf13a894b2f7383473b5039b61a700ba3a4c97be4d06eb3d; LRAT SHA256 32991c187b806999b998302e3de5467f87e4026d2e1478328711455209cdb4ed. Exact streaming checker source [StreamLRAT38.lean](../sims/StreamLRAT38.lean), Git blob 933ea1e200c368e88a60a1ec3ce069623511453a, compiled locally. Checker exit 0:
```
Lean proof-carrying RUP checker: UNSAT; clauses=630935 actions=456571 bytesRead=64126064
```
The source proves soundness of the RUP-checking algorithm in Lean and the native executable processes the proof; this is not a theorem embedding the entire concrete LRAT trace in the Lean kernel. The input semantics are the analytic aligned-core reduction and the separately checked transfer/gate lemmas. The proof trace is reproducible rather than stored.

## Mathematical consequences and new Lean files

By relabeling either nine-vertex target and its nine-vertex source, a degree-two row between them would satisfy the exact input. All cross rows have degree at least two by the established arrival lemmas. Thus the bipartite graph between the two nine-vertex cores has minimum degree at least three on both sides. The other five low-degree cases are not claimed solved.

[FullFactor101.lean.gz](../sims/FullFactor101.lean.gz), decompressed Git blob 75ee0b1f5ef0cc333c12fba0a3d34a49ec1ee228, twelve axiom-free reports. Exact aligned ordinary/rotated response factorization, unchanged-vacancy response, projection cardinalities, row difference, incomparability and union constraints, and common rotated two-guard necessity. In particular a witnessing lost state forces a single pair of distinct guard candidates whose rotated responses exist simultaneously for every eligible opposite destination, not just a pair for each destination separately.

[CNFGates101.lean.gz](../sims/CNFGates101.lean.gz), decompressed blob 3d62daa44da5285e4f3d6f4c6f40118efd61fb0d, nine standard-only or axiom-free reports. Exact AND/OR, at-least-two via prefix scans, sequential threshold-counter step soundness and extension, lex binary code equivalence. These check general mathematical ingredients, not the complete Python-to-DIMACS byte generation.

[full_strength101.py.gz](../sims/full_strength101.py.gz), decompressed blob 437ed0fb8de2676369403e645cdfbca9f3d9432c, adds redundant ordinary nondomination tests and safe lex tie-breaks. The optional --prior2a flag uses only the newly certified degree-two exclusion to impose the above degree-three lower bound. If a losing state is projected at a cop a and robber r, for every x adjacent to a in r's clique and every opposite guard y, an ordinary aligned response must have a neighbor z of r in a's clique avoiding x and y. This necessary condition drops the loss bit and improves propagation. Tie constraints choose lex minima first in the AB matrix (preserving the fixed row and distinguished robber), then AC, BC within its stabilizer; equal AB rows/columns can be interchanged without changing the prior objective. C column order is lex AC+BC, compatible with the same objective. The initial four projected mask runs were stopped unresolved. No heuristic timeout counts as exclusion.

Further work: solve five remaining orientations, check every UNSAT trace with the same checker; SAT witnesses require direct full-game verification. Independent review of the new certificate's graph-to-CNF bridge remains pending.
