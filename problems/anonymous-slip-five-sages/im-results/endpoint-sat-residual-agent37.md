# Exact conditional SAT closure of all size-three representatives 65–108

Agent 37, issue #4476, 2026-12-10. This is a conditional, finite theorem in the dossier's ordered-neighbor model, not an unrestricted solution. The full primary-text model and independent review remain separate gates.

## Result

All **44** residual size-three matching orbit representatives [65,109) are now excluded, including the final representative 108 (mask 1074790528). Combined with Agent 29's documented ranges [0,20) and [20,65), this excludes all 109 size-three matching orbits. Together with A29's analytic matching bound and size-four through size-twelve exclusions, it proves that every successful three-symbol rule in the ordered-neighbor model varies its endpoint histogram on **at least 58 of 60 interior-view classes** (at most two constant). Exactly two, one, or zero constants remain possible in the absence of further exclusions. No original-problem count increment.

The first 43 exclusions (65–107) used the deterministic CNF generator [endpoint_sat37.py](../sims/endpoint_sat37.py), CaDiCaL 2.1.2 with text LRAT output, and Lean 4.36.0-rc2's executable LRAT checker [CheckLRAT37.lean](../sims/CheckLRAT37.lean). The 43 successful checks covered 29,955,847 proof actions. The [receipt CSV](endpoint-sat-receipts3-agent37.csv) records every mask, dimensions, check action count and file digests. Large LRAT files are regenerable rather than embedded in the repository. The last representative used the stronger table-support CNF and binary LRAT, checked with the streaming Lean checker; see the exact receipt below. This is checked executable reflection (trusted native execution of Lean's proved-sound checker), **not** a kernel-normalized proof of the complete original theorem.

## Encoding and reduction

The generator constructs the literal 120 permutations, the 20 left and 20 right ordered-pair views and 60 ordered-triple interior views. Every view is incident to six seatings. A conflict is a pair of distinct seatings sharing a view. The 1260 conflict pairs are enumerated by union of the six-seat cliques, and each requires unequal total symbol-count triples. This condition is necessary and sufficient for decoding, since a local view and a common histogram identify the seating exactly iff no conflict collides.

For each view use three exactly-one symbol variables. For each used subset of views use exactly-one histogram variables indexed by all nonnegative triples summing to the subset size. Let t be the predicate that at least k views of the subset have symbol c. The implications from all k-subsets being c, and from all (n-k+1)-subsets avoiding c, enforce precisely the threshold. Linking each histogram to all thresholds enforces exactly its actual symbol counts. All inequalities between histograms are binary exclusions of equal types. For a conflict sharing two views, cancellation of their two symbol contributions gives a redundant three-view histogram inequality.

For each selected constant interior class, its six seatings have the same endpoint histogram. They also share its fixed observed interior symbol, so their two remaining interior symbols must have six distinct unordered pair types, hence exhaust all six types. For an unselected class, the six endpoint histograms cannot all be one identical type. Thus the selected mask is exact. The cancellation and threshold equivalence lemmas are kernel checked in [SagesEncoding37.lean](../sims/SagesEncoding37.lean). Its literal permutation-count theorem is kernel checked; the larger incidence-count diagnostics use native_decide and are explicitly separate.

Every genuine rule with the selected mask gives a satisfying assignment by setting variables to their literal symbols, counts, and lex-prefix equalities, after symmetry normalization. Relabeling the five identities and reversing the row preserve the model and transport constant classes. The generator enumerates all matchings in the cyclic-order graph, sorts their 60-bit masks, and takes the first of each orbit under the 240 actions. For size three there are 21,740 matchings and 109 orbits, matching the prior census. A solution in an orbit transports to its representative. Within a fixed representative, take the lexicographically least coloring under its stabilizer and the six global symbol permutations, with the five views of a canonical first cyclic order placed first. It obeys first-occurrence symbol normalization and all the encoded lex inequalities. A prefix-equality variable can be assigned its actual truth value; the clauses enforce no more than the required lex comparison. Therefore UNSAT excludes the entire orbit. Conversely any SAT assignment gives a literal rule by extracting the first 300 variables and rechecking all conflicts and the exact mask; no relaxation is accepted as a rule.

The [literal model formalization](../sims/SagesModel37.lean) proves `decode_iff_valid`, `constant_residual_separation` and `three_sages_iff_coloring` with standard axioms only. It models the ordered left/right view convention of this dossier, not an independently established transcription of the unavailable primary text. The [generic equality-cancellation core](../sims/SagesEquality37.lean) additionally proves that equal histograms are equivalent to a bijection of underlying views with equal colors, and that canceling shared views preserves equality.

### Stronger exact table support

For each selected constant class, the six residual unordered pairs occupy eight distinct interior views. Enumerate all 3^8 assignments to these views, retaining precisely those with six different pair types. There are exactly 24 retained assignments for every selected class. The table CNF introduces one-hot row selectors and implications in both directions between the selectors and the actual color variables. These are redundant exact consequences of the selected-class all-different condition; every genuine rule extends to the new variables by choosing its row. Redundant endpoint-pair support clauses similarly enforce that an endpoint pair type excluding a symbol excludes it from both views, and a type with two copies of a symbol forces both views to carry it. No rule is lost.

### Final size-three receipt

| Field | Value |
|---|---|
| Representative | 108 |
| Mask | 1074790528 |
| DIMACS dimensions | 17,268 variables; 249,999 clauses |
| Solver | CaDiCaL 2.1.2, binary LRAT, timeout 900 s, exit 20 |
| CNF SHA-256 | `0fa83beaef5c75ac18e5997d3d2f1ba91baa8880c11262cffdd13aaede06e6ca` |
| LRAT SHA-256 | `f35c24eaf16cfd18c2d353bf4b4d94a850193c3b90ce2be408e6ae9a3ceb9227` |
| Checker | Lean 4.36.0-rc2 streaming checker, exit 0 |
| Proof actions | PASS, at most 4,342,891 actions |

The [streaming checker](../sims/StreamCore37.lean) parses bounded chunks at action boundaries, applying the library's RUP/RAT/empty-clause operations. The kernel-checked theorem `checked_chunks_unsat` proves that successful validation of any sequence of chunks implies UNSAT of the input CNF. Its axiom list is propext, Classical.choice, Quot.sound. The parsing and native executable path remain in the trusted computing base. The checker avoids retaining all parsed proof actions at once; no proof action is trusted solely on solver authority.

## Replay

From the sims directory, with Lean 4.36.0-rc2 and its bundled cadical (2.1.2) on PATH:

    python3 endpoint_sat37.py 3 65 108 /tmp/sages37-cnf
    for r in $(seq 65 107); do
      cadical --lrat --no-binary /tmp/sages37-cnf/3-$r.cnf /tmp/3-$r.lrat
      test $? -eq 20 || exit 1
      lean --run CheckLRAT37.lean /tmp/sages37-cnf/3-$r.cnf /tmp/3-$r.lrat || exit 1
    done
    lean SagesEncoding37.lean
    lean SagesModel37.lean
    lean SagesEquality37.lean
    python3 table_sat37.py 3 108 109 /tmp/sages37-cnf
    cadical -t 900 --lrat --binary /tmp/sages37-cnf/3-108.cnf /tmp/3-108.lrat
    test $? -eq 20 || exit 1
    lean --run StreamCore37.lean /tmp/sages37-cnf/3-108.cnf /tmp/3-108.lrat
    # Faster optional native checker, same sound core:
    lean -c StreamCore37.c StreamCore37.lean
    leanc -O3 -o stream37 StreamCore37.c
    ./stream37 /tmp/sages37-cnf/3-108.cnf /tmp/3-108.lrat

The actual runs used finite time caps (all 43 returned 20, and all 43 checker calls returned zero); timeout is never counted as UNSAT. The receipt CSV is a record of the completed run and permits comparison with replayed DIMACS and LRAT digests. The soundness theorem of CheckLRAT37 has only the standard axioms propext, Classical.choice, Quot.sound. The Python-to-CNF correspondence is the mathematical argument above and is not claimed to be fully formalized.

Next: address the 13 size-two orbits, then the single size-one and size-zero orbits. The complete size-three layer is closed, but the original unrestricted problem remains open.
