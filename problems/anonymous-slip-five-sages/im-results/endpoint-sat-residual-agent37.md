# Exact conditional SAT closure of size-three representatives 65–107

Agent 37, issue #4476, 2026-12-10. This is a conditional, finite theorem in the dossier's ordered-neighbor model, not an unrestricted solution. The full primary-text model and independent review remain separate gates.

## Result

Of the 44 size-three matching orbit representatives remaining after Agent 29's documented ranges [0,20) and [20,65), this checkpoint excludes **43**: the half-open interval [65,108). The sole surviving size-three orbit is representative 108 (mask 1074790528), whose first run timed out. There are also unresolved smaller matching layers. Thus the general 57-of-60 varying-class bound is not yet improved to 58, but any rule with exactly three constant classes must belong to this single remaining orbit, conditional on the previous ranges. No original-problem count increment.

All 43 exclusions used the deterministic CNF generator [endpoint_sat37.py](../sims/endpoint_sat37.py), CaDiCaL 2.1.2 with text LRAT output, and Lean 4.36.0-rc2's executable LRAT checker [CheckLRAT37.lean](../sims/CheckLRAT37.lean). The 43 successful checks covered 29,955,847 proof actions. The [receipt CSV](endpoint-sat-receipts3-agent37.csv) records every mask, dimensions, check action count and file digests. Large LRAT files are regenerable rather than embedded in the repository. This is checked executable reflection (trusted native execution of Lean's proved-sound checker), **not** a kernel-normalized proof of the complete original theorem.

## Encoding and reduction

The generator constructs the literal 120 permutations, the 20 left and 20 right ordered-pair views and 60 ordered-triple interior views. Every view is incident to six seatings. A conflict is a pair of distinct seatings sharing a view. The 1260 conflict pairs are enumerated by union of the six-seat cliques, and each requires unequal total symbol-count triples. This condition is necessary and sufficient for decoding, since a local view and a common histogram identify the seating exactly iff no conflict collides.

For each view use three exactly-one symbol variables. For each used subset of views use exactly-one histogram variables indexed by all nonnegative triples summing to the subset size. Let t be the predicate that at least k views of the subset have symbol c. The implications from all k-subsets being c, and from all (n-k+1)-subsets avoiding c, enforce precisely the threshold. Linking each histogram to all thresholds enforces exactly its actual symbol counts. All inequalities between histograms are binary exclusions of equal types. For a conflict sharing two views, cancellation of their two symbol contributions gives a redundant three-view histogram inequality.

For each selected constant interior class, its six seatings have the same endpoint histogram. They also share its fixed observed interior symbol, so their two remaining interior symbols must have six distinct unordered pair types, hence exhaust all six types. For an unselected class, the six endpoint histograms cannot all be one identical type. Thus the selected mask is exact. The cancellation and threshold equivalence lemmas are kernel checked in [SagesEncoding37.lean](../sims/SagesEncoding37.lean). Its literal permutation-count theorem is kernel checked; the larger incidence-count diagnostics use native_decide and are explicitly separate.

Every genuine rule with the selected mask gives a satisfying assignment by setting variables to their literal symbols, counts, and lex-prefix equalities, after symmetry normalization. Relabeling the five identities and reversing the row preserve the model and transport constant classes. The generator enumerates all matchings in the cyclic-order graph, sorts their 60-bit masks, and takes the first of each orbit under the 240 actions. For size three there are 21,740 matchings and 109 orbits, matching the prior census. A solution in an orbit transports to its representative. Within a fixed representative, take the lexicographically least coloring under its stabilizer and the six global symbol permutations, with the five views of a canonical first cyclic order placed first. It obeys first-occurrence symbol normalization and all the encoded lex inequalities. A prefix-equality variable can be assigned its actual truth value; the clauses enforce no more than the required lex comparison. Therefore UNSAT excludes the entire orbit. Conversely any SAT assignment gives a literal rule by extracting the first 300 variables and rechecking all conflicts and the exact mask; no relaxation is accepted as a rule.

## Replay

From the sims directory, with Lean 4.36.0-rc2 and its bundled cadical (2.1.2) on PATH:

    python3 endpoint_sat37.py 3 65 108 /tmp/sages37-cnf
    for r in $(seq 65 107); do
      cadical --lrat --no-binary /tmp/sages37-cnf/3-$r.cnf /tmp/3-$r.lrat
      test $? -eq 20 || exit 1
      lean --run CheckLRAT37.lean /tmp/sages37-cnf/3-$r.cnf /tmp/3-$r.lrat || exit 1
    done
    lean SagesEncoding37.lean

The actual runs used finite time caps (all 43 returned 20, and all 43 checker calls returned zero); timeout is never counted as UNSAT. The receipt CSV is a record of the completed run and permits comparison with replayed DIMACS and LRAT digests. The soundness theorem of CheckLRAT37 has only the standard axioms propext, Classical.choice, Quot.sound. The Python-to-CNF correspondence is the mathematical argument above and is not claimed to be fully formalized.

Next: finish representative 108 with stronger exact table propagation and address the 13 size-two orbits. No claim is made for those until their certificates pass.
