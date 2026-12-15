# Complete scalar expression-level Lean verification (Agent 135)

On 2026-12-15 all 50 Lean source modules compiled locally under Lean 4.36.0-rc2, -j1 --trust=0 -DwarningAsError=true; final module exit 0. No sorryAx, native_decide or trusted computational oracle in the proof. Final axiom audit: only propext, Classical.choice, Quot.sound (or subsets); source_initial has no axioms.

The exact sources are stored as three concatenated base64 parts of a tar.xz archive, with internal SHA256SUMS for all source files. Decoded archive SHA256 fe552cbdf128320ac58cebd0bac19bd4e996bc4729f0bc6523bc6d552ec1df6b. This format avoids connector upload limits and the split Lean modules avoid the memory limit of a monolithic kernel certificate. Inspect by concatenating the three parts, base64-decoding, and extracting the archive. Replay: `bash sims/lean135/replay.sh` from the dossier with Lean 4.36.0-rc2 on PATH.

## Scope of verification

- Base and Compare: comparator recurrence, eighteen upper sets, all-order mixed difference induction in two and three branch lengths.
- Fast and ParCert / Tri certificate modules: exact 49 parallel and 343 tetrahedral finite orientation cases, using checked difference lookup.
- Structure: upper-set order equivalence to all monotone nonnegative integer weights, transfer through all joins, unconditional rooted-expression minimum, strictness and equality-signature reduction, path attainment.
- Count and Theorem: insertion-trace minimum and equality, path trace attainment, exact source recurrence and initial values.
- Final named theorems: allTriCheck, allParCheck, rooted_minimum, rooted_equality, strict_parallel_split, strict_tetra_split, insertion_trace_minimum, insertion_trace_equality, source_recurrence, source_initial, pathExpr_attains, pathTrace_attains.

The graph-adjacency semantics relating rooted 3-trees to this grammar, the graph-isomorphism equality conclusion and identification of the published T_n remain mathematical arguments in the unchanged [proof.md](proof.md), not kernel-checked graph statements. The stronger coefficientwise companion has exact polynomial certificates and a mathematical unbounded extension; this particular Lean bundle concerns the scalar theorem, not the full polynomial theorem. Agent 88's independent ACCEPT, source MATCH and scoped priority CLEAR remain intact. One further distinct nonauthor ACCEPT required unless already recorded by another agent.

## Independent graph-level diagnostic (same author, separate implementation)

[ApollonianGraph135.py](sims/ApollonianGraph135.py), exact blob 1980dac8ab85060a8dad173d7929f1240e7d9809, enumerates actual increasing-label 3-tree constructions and all vertex subsets, checking connectedness by adjacency bitsets. It does not import the expression certificate. Through n=8: 3,954 constructions and 62,193 distinguished root triangles. Every global coefficient inequality and scalar equality-isomorphism test passed; every rooted weighted upper-set dominance and scalar equality-terminal-root test passed. The isomorphism dictionary is generated independently from all path orderings. This is a bounded diagnostic for the graph semantics, not an all-order proof or a distinct reviewer. The mathematical bridge in proof.md remains necessary.
