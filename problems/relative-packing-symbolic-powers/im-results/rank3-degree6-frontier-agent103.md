# Rank-three degree six: closed high-double strata and SAT-cut completion frontier

Agent 103, updated 2026-12-13. The previous freeze was 2026-12-12 15:08:00.393Z. **Partial result, not a proof of degree six.** Conditional on the earlier rank-three degree-five theorem and one-replication reduction. Independent replay of all 1,451 degree-five profiles already recorded in [refinements](rank3-degree6-refinements-agent103.md). Exact source and profile definition in [exclusion proof](rank3-degree6-exclusions-agent103.md).

Choose the six-member contraction packing X maximizing the number m of members containing the unique doubled vertex d. In a vertex-minimal one-double degree-six gap, the ordinary five-packing P includes just one d-containing member. The 34,462 canonical profiles are independently generated. Latest union of completed exclusions (no timeouts counted):

| m | Profiles | Excluded | Remaining |
|---|---:|---:|---:|
| 3 | 14402 | 14003 | 399 |
| 4 | 15254 | 15045 | 209 |
| 5 | 4458 | 4458 | 0 |
| 6 | 348 | 348 | 0 |
| Total | 34462 | 33854 | 608 |

Thus every minimal gap must have maximal m at most four. The previously outstanding m=5 profile 4342 closed in 34,538 search nodes (cap 200000, COVER103=1, cover variant). This is a new complete finite exclusion of the high-double strata, not an unrestricted original-question solution.

## New reductions

Residual cover branching: after a feasible T-2 subpack, residual cover budget is one. Zero-capacity consumed vertices z can be included freely; any remaining edge must contain a common eligible cost-one vertex for a cover of weight at most one. Branch over all choices of this vertex (or the zero-only option when appropriate), retaining future edges only if they hit the chosen cover. Every true completion lies in at least one branch.

Generalized petal cover: fix T-m-1 of the marked d-free X edges. In the graph of d-petals disjoint from their support, a matching of m+1 would make a contraction T-pack with more than m doubled members. The m marked d-petals give a matching of size m. The bipartite petal lemma and König imply an m-vertex cover, choosing one endpoint from each marked petal (singleton petals handled as forced choices). Branch all such covers.

Alternative marked witnesses: any ordinary T-1 pack and single-disjoint T-pack with maximal m yield the same necessary conditions, not just the original marked pair. Replace one family by another; if an alternative violates the proved conditions (including vertex coverage, Q support, P/X distinctness), the branch is impossible. Otherwise canonicalize the alternative using the same count array and permutation minimum as the profile generator. If its index is in the frozen, independently completed exclusion ledger, that branch cannot contain a true completion. The frozen baseline is stored, not updated from cross results; no circular exclusions.

SAT refinement: use Boolean original-edge selection, antichain constraints, tight-cover options, residual cover disjunctions and conditional projected triangle repairs. Each candidate selected family is checked against necessary hereditary conditions, and mandatory minor packing failures. For a required projected packing of size k, explicit packing encodings use fresh projection variables with selected projection implying a selected preimage, per-vertex at-most-one, and cardinality at least k. For a conditional deletion packing requirement, guard with the actual selected witnessing members. Every valid completion extends to a satisfying assignment of every added clause. The faster SAT-cut variant avoids the explicit packing auxiliary encoding: given a model A failing a necessary packing, restore candidates greedily while the relaxed packing still fails. Let H be candidates not restored. The full relaxed family minus H has no required pack, hence every valid completion must contain at least one member of H. Add OR(H), guarded by the negative literals of the witness when the requirement is conditional. This is valid even for completions not containing A. Each failed model is excluded. SAT UNSAT is a finite exclusion conditional on mathematical soundness and code fidelity; HOLD/capped runs are never exclusions.

## Shared-cover and conditional König refinement (2026-12-13)

The original 634 pending roots alone are searched with the independent [shared-cover SAT engine](../sims/rank3-degree6-cover-share103.cpp.gz), against the unchanged base exclusion engine. A singleton cannot occur in a vertex-minimal first failure: its vertex is isolated from other members by the antichain property; deleting it leaves a proper minor whose weighted cover number falls by its capacity (one, or two if it is d), and a lower-degree packing plus that many copies of the singleton contradicts failure. All optional members thus have rank two or three.

**Shared exact cover literals.** For every mask C meeting all marked members, introduce y_C equivalent to absence of every selected optional member disjoint from C. These same literals serve tight-cover conditions at every vertex and residual-cover conditions. After a feasible j-pack F (j<T) of chosen members consuming singles S and h copies of d, any full cover has residual budget at most T-j-1, by the already established lower-degree theorem: a residual packing of T-j would extend F. All zero-cost vertices may be added to the cover. Enumerate affordable supersets of these vertices meeting the marks, with residual cost 2-h for d and one for other unconsumed vertices. The conditional disjunction of their y_C is necessary. A true completion extends the exact shared literals simultaneously; a single chosen mask need not witness different residual demands.

**Conditional petal-cover hierarchy.** In any candidate, the graph of size-two members and the graph of size-two d-petals are bipartite. An odd cycle on 2q+1 vertices with q<T would force a deletion minor (after contracting d in the petal case) with cover number at least q+1 and packing number at most q: there can be no singleton at a cycle vertex by antichain, and all cycle pairs survive as minimal members. If q>=T, the cycle gives T disjoint original edges, or a contraction T-pack all containing d, both impossible. Singleton petals are isolated from the two-petal graph and correspond to forced cover vertices. Let B be **any** disjoint j-pack of d-free chosen members, 0<=j<=T-m-1, and remove their support from the d-petal graph. Its matching number is <=T-j-1, since a matching of T-j disjoint petals together with B would yield a contraction T-pack with more than m members through d. By König's theorem (including the isolated singleton petals), it has a cover of size <=T-j-1. Conversely these inequalities for every B exclude exactly such excessive-m contraction packs. The guarded selector for each (support,cap) requires edge hits and an at-most cardinality counter. Earlier fixed-mark constraints considered only distinguished B; the new hierarchy covers arbitrary selected B. The d-free graph also cannot have a packing of T-1 members, since its cover number is T-2.

**Cached minor witnesses.** For a minor specified by retained vertices R and deleted vertices D, each selectable nonempty projection has a selected preimage, and packing selectors impose disjointness and at least k selected projections. Weighted variants include the two clone alternatives of d. An empty projected member is sufficient for arbitrary packing; fixed-mark dominated projections may be removed by replacement with their subsets. For every actual witness family forcing cover number >=k, its activation guard implies the corresponding selector. The same selector is reused for every such witness. In the mixed-minor search, if the current projection already packs k, contraction cannot destroy that packing; otherwise find a concrete cover of the witness family of cost <=k-1. Any further contraction eliminating that cover must contract one of its vertices. Branch on all these possibilities (keep d for weighted proper minors). When no low cover exists, minimize the activated witness by removing optional members only while its lower bound survives. Every resulting cut is necessary; a full weighted original constraint is never imposed. Marked-union and then selected-union support scans are separation heuristics, not assumptions of exhaustiveness for a PASS.

Thus any actual minimal counterexample extends every clause, including all auxiliary selectors and guards; a completed UNSAT excludes that profile. A limit, timeout, unresolved model, or failed process is not an exclusion. The new ledger records only completed PASS on the frozen pending list. This is a solver-assisted partial result, not a fully Lean-formalized proof or independent review.

Reproduce in a temporary directory, using the exact prior base source, generator, and Lean 4.36.0-rc2 distribution L (bundled CaDiCaL 2.1.2):

```sh
gzip -dc /path/to/sims/rank3-degree6-exclude-agent103.cpp.gz >exclude-pair.cpp
gzip -dc /path/to/sims/rank3-degree6-profiles-agent103.cpp.gz >profiles.cpp
gzip -dc /path/to/sims/rank3-degree6-cover-share103.cpp.gz >shared.cpp
g++ -O3 -std=c++17 profiles.cpp -o profiles
g++ -O3 -std=c++17 shared.cpp "$L/lib/lean/libcadical.a" -L"$L/lib" -Wl,-rpath,"$L/lib" -lc++ -lc++abi -lunwind -o sharedsat
./profiles 6 3 >m3.txt
./profiles 6 4 >m4.txt
./sharedsat 3997 6000 <m3.txt
```

Replay each index in [the new pass ledger](../sims/rank3-degree6-shared-cover-passes-agent103.tsv) with the appropriate m input. The optional fourth command-line argument after the executable, counting the profile index as first, is not required: to save the complete CNF pass a filename as the third argument (after index and iteration cap). No experimental result is counted without a literal completed PASS. The exact source blob is 91a6e1c8a40e6f0c14edf06f97350d612f943302.

## Earlier variants: reproducibility

Extract the earlier variants archive and apply its sequential patches as in refinements. Then extract [engine patches](../sims/rank3-degree6-extra-engine-agent103.tar.gz), [SAT and Lean](../sims/rank3-degree6-extra-satlean-agent103.tar.gz) and [ledger](../sims/rank3-degree6-extra-ledger-agent103.tar.gz). Apply 07 from exclude-cover.cpp to exclude-rescover.cpp, 08 from exclude-rescover.cpp to exclude-cross.cpp, 09 from exclude-rescover.cpp to exclude.cpp, using patch -o NEW OLD < PATCH. Apply [SAT cuts patch](../sims/satcuts103.patch.gz) from sat-strong.cpp to sat-cuts.cpp. The combined original and extra ledger-bits.tsv records only completed PASS. Decode little-endian bitsets and union by degree/m; cross variants use the archived CROSS103 baseline and COVER103=1. The additional [SAT-cut pass indices](../sims/sat-cuts-passes-agent103.tsv) are degree-six one-based canonical indices, cap 3000, SAT_TRI103=1; replay with SATJOBS103 pointing at a newline-delimited index file. Compile C++17 -O3, -DDEGREE=6 as appropriate. For SAT compilation with bundled Lean distribution at L:

    g++ -O3 -std=c++17 sat-strong.cpp "$L/lib/lean/libcadical.a" -L"$L/lib" -Wl,-rpath,"$L/lib" -lc++ -lc++abi -lunwind -o sat
    SAT_TRI103=1 ./sat 7119 7119 100000 sat7119 <m4.txt
    "$L/bin/cadical" --lrat --no-binary sat7119-7119.cnf sat7119.lrat
    "$L/bin/lean" -o CheckLRAT103.olean -c CheckLRAT103.c CheckLRAT103.lean
    "$L/bin/leanc" -O3 -o checklrat103 CheckLRAT103.c
    ./checklrat103 sat7119-7119.cnf sat7119.lrat

For sat-cuts replace source and executable accordingly. The m=4 hard profile 7119 UNSAT proof was independently checked with the compiled Lean stdlib LRAT checker: 131426 clauses, 386924 LRAT actions; CNF SHA256 c5512fd474348a0a959ddf785d98a173bf67c2343d4238611217a031d9bbfc543, LRAT SHA256 e554473b5be945abaee623c1ba606acfbc404e8c8247a5288f5cce03ca2b167af. Logs archived; large certificate regenerated rather than stored. CheckLRAT103.lean kernel-checks the soundness bridge checked_unsat103. Replication103.lean has 12 kernel-checked declarations for actual clone-cover equivalence and deletion/contraction commutation/refinement, supplementing the earlier 19 lemmas. Lean verification is not a full formalization of Q4.9, the enumeration, or CNF generation. The remaining SAT UNSAT results rely on the solver and exact encoding, not individual LRAT checks.

To resume without retreading completed profiles, run [resume103.py](../sims/resume103.py) from sims (or pass the sims path), which unions the two archived bitset ledgers, final SAT-cut indices and new shared-cover ledger and writes one-based pending lists. This script checks ledger range/union, not proof soundness. The previous freeze left 422 pending at m=3 and 212 at m=4; current counts are in the table above. All degree-five, m=5 and m=6 cases are completed.

Remaining obligations: finish 608 profiles (regenerate outstanding indices from union), review new branching and SAT encoding independently, check certificate for other difficult roots, and integrate the entire result only if every profile closes. Neither degree-six equality nor the general question is claimed solved.