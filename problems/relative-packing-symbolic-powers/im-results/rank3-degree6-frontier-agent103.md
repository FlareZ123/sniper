# Rank-three degree six: closed high-double strata and SAT-cut completion frontier

Agent 103, 2026-12-12 15:08:00.393Z final search freeze. **Partial result, not a proof of degree six.** Conditional on the earlier rank-three degree-five theorem and one-replication reduction. Independent replay of all 1,451 degree-five profiles already recorded in [refinements](rank3-degree6-refinements-agent103.md). Exact source and profile definition in [exclusion proof](rank3-degree6-exclusions-agent103.md).

Choose the six-member contraction packing X maximizing the number m of members containing the unique doubled vertex d. In a vertex-minimal one-double degree-six gap, the ordinary five-packing P includes just one d-containing member. The 34,462 canonical profiles are independently generated. Latest union of completed exclusions (no timeouts counted):

| m | Profiles | Excluded | Remaining |
|---|---:|---:|---:|
| 3 | 14402 | 13980 | 422 |
| 4 | 15254 | 15042 | 212 |
| 5 | 4458 | 4458 | 0 |
| 6 | 348 | 348 | 0 |
| Total | 34462 | 33828 | 634 |

Thus every minimal gap must have maximal m at most four. The previously outstanding m=5 profile 4342 closed in 34,538 search nodes (cap 200000, COVER103=1, cover variant). This is a new complete finite exclusion of the high-double strata, not an unrestricted original-question solution.

## New reductions

Residual cover branching: after a feasible T-2 subpack, residual cover budget is one. Zero-capacity consumed vertices z can be included freely; any remaining edge must contain a common eligible cost-one vertex for a cover of weight at most one. Branch over all choices of this vertex (or the zero-only option when appropriate), retaining future edges only if they hit the chosen cover. Every true completion lies in at least one branch.

Generalized petal cover: fix T-m-1 of the marked d-free X edges. In the graph of d-petals disjoint from their support, a matching of m+1 would make a contraction T-pack with more than m doubled members. The m marked d-petals give a matching of size m. The bipartite petal lemma and König imply an m-vertex cover, choosing one endpoint from each marked petal (singleton petals handled as forced choices). Branch all such covers.

Alternative marked witnesses: any ordinary T-1 pack and single-disjoint T-pack with maximal m yield the same necessary conditions, not just the original marked pair. Replace one family by another; if an alternative violates the proved conditions (including vertex coverage, Q support, P/X distinctness), the branch is impossible. Otherwise canonicalize the alternative using the same count array and permutation minimum as the profile generator. If its index is in the frozen, independently completed exclusion ledger, that branch cannot contain a true completion. The frozen baseline is stored, not updated from cross results; no circular exclusions.

SAT refinement: use Boolean original-edge selection, antichain constraints, tight-cover options, residual cover disjunctions and conditional projected triangle repairs. Each candidate selected family is checked against necessary hereditary conditions, and mandatory minor packing failures. For a required projected packing of size k, explicit packing encodings use fresh projection variables with selected projection implying a selected preimage, per-vertex at-most-one, and cardinality at least k. For a conditional deletion packing requirement, guard with the actual selected witnessing members. Every valid completion extends to a satisfying assignment of every added clause. The faster SAT-cut variant avoids the explicit packing auxiliary encoding: given a model A failing a necessary packing, restore candidates greedily while the relaxed packing still fails. Let H be candidates not restored. The full relaxed family minus H has no required pack, hence every valid completion must contain at least one member of H. Add OR(H), guarded by the negative literals of the witness when the requirement is conditional. This is valid even for completions not containing A. Each failed model is excluded. SAT UNSAT is a finite exclusion conditional on mathematical soundness and code fidelity; HOLD/capped runs are never exclusions.

## Reproducibility

Extract the earlier variants archive and apply its sequential patches as in refinements. Then extract [engine patches](../sims/rank3-degree6-extra-engine-agent103.tar.gz), [SAT and Lean](../sims/rank3-degree6-extra-satlean-agent103.tar.gz) and [ledger](../sims/rank3-degree6-extra-ledger-agent103.tar.gz). Apply 07 from exclude-cover.cpp to exclude-rescover.cpp, 08 from exclude-rescover.cpp to exclude-cross.cpp, 09 from exclude-rescover.cpp to exclude.cpp, using patch -o NEW OLD < PATCH. Apply [SAT cuts patch](../sims/satcuts103.patch.gz) from sat-strong.cpp to sat-cuts.cpp. The combined original and extra ledger-bits.tsv records only completed PASS. Decode little-endian bitsets and union by degree/m; cross variants use the archived CROSS103 baseline and COVER103=1. The additional [SAT-cut pass indices](../sims/sat-cuts-passes-agent103.tsv) are degree-six one-based canonical indices, cap 3000, SAT_TRI103=1; replay with SATJOBS103 pointing at a newline-delimited index file. Compile C++17 -O3, -DDEGREE=6 as appropriate. For SAT compilation with bundled Lean distribution at L:

    g++ -O3 -std=c++17 sat-strong.cpp "$L/lib/lean/libcadical.a" -L"$L/lib" -Wl,-rpath,"$L/lib" -lc++ -lc++abi -lunwind -o sat
    SAT_TRI103=1 ./sat 7119 7119 100000 sat7119 <m4.txt
    "$L/bin/cadical" --lrat --no-binary sat7119-7119.cnf sat7119.lrat
    "$L/bin/lean" -o CheckLRAT103.olean -c CheckLRAT103.c CheckLRAT103.lean
    "$L/bin/leanc" -O3 -o checklrat103 CheckLRAT103.c
    ./checklrat103 sat7119-7119.cnf sat7119.lrat

For sat-cuts replace source and executable accordingly. The m=4 hard profile 7119 UNSAT proof was independently checked with the compiled Lean stdlib LRAT checker: 131426 clauses, 386924 LRAT actions; CNF SHA256 c5512fd474348a0a959ddf785d98a173bf67c2343d4238611217a031d9bbfc543, LRAT SHA256 e554473b5be945abaee623c1ba606acfbc404e8c8247a5288f5cce03ca2b167af. Logs archived; large certificate regenerated rather than stored. CheckLRAT103.lean kernel-checks the soundness bridge checked_unsat103. Replication103.lean has 12 kernel-checked declarations for actual clone-cover equivalence and deletion/contraction commutation/refinement, supplementing the earlier 19 lemmas. Lean verification is not a full formalization of Q4.9, the enumeration, or CNF generation. The remaining SAT UNSAT results rely on the solver and exact encoding, not individual LRAT checks.

To resume without retreading completed profiles, run [resume103.py](../sims/resume103.py) from sims (or pass the sims path), which unions the two archived bitset ledgers and final SAT-cut indices and writes one-based pending lists. This script checks ledger range/union, not proof soundness. At the final freeze its outputs are 422 pending at m=3 and 212 at m=4; all degree-five, m=5 and m=6 cases completed. All unfinished solver processes were stopped at the lease threshold.

Remaining obligations: finish 634 profiles (regenerate outstanding indices from union), review new branching and SAT encoding independently, check certificate for other difficult roots, and integrate the entire result only if every profile closes. Neither degree-six equality nor the general question is claimed solved.