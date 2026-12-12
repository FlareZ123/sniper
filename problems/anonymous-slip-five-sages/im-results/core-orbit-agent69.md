# Exact coupled-histogram UNSAT cores for mask 18 (Agent 69)

## Result, scope, and relation to earlier work

For the five-sage **ordered-neighbor** model, at least 6,875 distinct canonical 36-view anchors for the exact size-two endpoint mask 18 are impossible beyond the 43,777 immediate fixed-collision exclusions. Thus at most **23,040** of its 73,692 canonical anchors remain. This is at least 1,598 fewer than the earlier 24,638 upper bound (A18's affine-hull work excluded 5,277 nonforced anchors in the *whole* mask). The sets need not be disjoint; this is a strict cardinality improvement, not a claim of 6,875 novel exclusions. Only the first 20,000 canonical indices have been searched here; 734 of these were left unresolved at the conflict limit. No satisfying coloring was found. Mask 18 is not closed, mask 20 is not treated here, and the original question remains open. The source-model fidelity issue in the dossier is unchanged. This is a partial result, not a candidate complete original solution.

Related: [A18's global affine-CRT reduction](affine-crt-agent18.md) (pinned earlier at commit 062e7a8696b6fadeee686e91fd99907a10579792).

## Model and soundness

There are 120 permutations of labels 0,...,4, each with five padded ordered-neighbor triples (one for each position). Enumerate the 100 views lexicographically, then the 1,260 unordered pairs of distinct seats sharing at least one view. A rule is a color in {0,1,2} for each view. Reconstruction of the complete oriented permutation from the local view and common unordered histogram is possible exactly when every conflict pair has unequal five-slip histograms.

For a marked interior view, the endpoint pair type is constant over its six seats. The shared interior view has fixed color too, so unequal whole histograms force all six unordered types of the remaining two interior views to occur exactly once. Conversely, for an unmarked view its six endpoint pairs are not all the same type. Mask 18 marks lexicographic interior indices 1 and 4 (zero-based), namely (0,1,3) and (0,2,3).

The native enumerator constructs the 24 permissible assignments on the eight other interior views per mark by all 3^8 assignments and residual pair exhaustion; for its ten endpoint views it constructs 51 assignments: three monochromatic pair types, plus the 3 mixed types with all 2^10 possible binary assignments, rejecting unequal-to-target pairs. Joining the two marks gives 576 interior rows and 339 endpoint rows, then each mark's color is free. The 1,757,376 raw 36-view words are quotiented by the six global color permutations (first occurrence normalization) and the four-element label/reversal mask stabilizer (lexicographically least normalized word), leaving 73,692 canonical words. If a pair has all private views fixed, equal private color multisets imply an immediate collision after canceling the shared views. The enumerator reproduces 43,777 such exclusions across the full mask.

The exact coupled CNF is not a separate affine projection over F2 and F3:
* Three one-hot variables X(v,c) for every view and 21 one-hot variables H(s,h) for the nonnegative triples summing to five for every seat. For H(s,h), each coordinate c is constrained to equal h_c by all (h_c+1)-subsets of five views (not all X(v,c) true) and (6-h_c)-subsets (not all false), guarded by H. This is exact; every actual rule extends uniquely to these histograms.
* For every conflicting pair and each h, prohibit H(s,h) and H(t,h) simultaneously. Since coordinates lie in [0,5], equality is equivalent to simultaneous equality of mod-2 and mod-3 residues. This representation requires a *single* common assignment. Separate affine hulls are not relied upon.
* For each required pair of views, six one-hot pair-type variables, with a clause for each of the nine ordered color pairs implying its unordered type. The marked views enforce constant endpoint type and exhaustion of residual pair types; for every other interior view, prohibit all six seats having the same endpoint type. These are exact.
* Redundant private-pattern collision clauses and direct five-color-pattern-to-histogram clauses strengthen propagation. Each follows from the preceding constraints. The choice of which conflict pairs get extra clauses depends only on the fixed set of anchor positions, not on their values.

Each shard starts a fresh CaDiCaL 2.1.2 solver on this same 3,612-variable, 409,390-clause formula. For each canonical nonforced word, its 36 literals are assumptions. On UNSAT, the solver's failed assumptions form a core. Any word containing that core is impossible. The 4 x 6 images under the stabilizer and color permutations are also impossible: composing a valid rule with the inverse label/reversal and color symmetries preserves every conflict and the exact mask. Covered cores may be skipped. All these assertions are independently tested below, so incremental solver state or its returned core need not be trusted. A cutoff is UNKNOWN, not a rejection.

## Independent proof replay and coverage

For each shard, emit a **fresh** base CNF plus one disjunctive selector clause and implications from each selector to all literals of that core. UNSAT of this fresh formula proves every original core impossible, including any learned using earlier cores. The LRAT certificate is checked by Lean's proved-sound Std checker. An independent Python coverage checker reconstructs the geometry and all stabilizer maps, validates every reported failed word's exact marked conditions, normalization, canonicality, and absence of fixed collisions, verifies global distinctness of both IDs and words, and checks that every failed word contains an orbit image of a certified core. This avoids trusting the incremental orbit cache. These are executable finite certificates, not a fully kernel-formalized enumeration.

| Canonical index range | Fixed | Fresh UNSAT cores | Orbit cache | UNKNOWN | SAT | Checked LRAT actions | Fresh clauses |
|---|---:|---:|---:|---:|---:|---:|---:|
| [0,5000) | 3063 | 1791 | 17 | 129 | 0 | 769217 | 448352 |
| [5000,10000) | 3246 | 1542 | 8 | 204 | 0 | 1096836 | 443320 |
| [10000,15000) | 2935 | 1802 | 64 | 199 | 0 | 1108409 | 445445 |
| [15000,20000) | 3147 | 1607 | 44 | 202 | 0 | 1005035 | 441501 |
| Total | 12391 | 6742 | 133 | 734 | 0 | 3979497 | |

All four independent LRAT checks passed. Coverage passed on 1808, 1550, 1866, and 1651 distinct nonforced anchors respectively (total 6875). Orbit tests 42984, 37008, 43248, 38568. Counting gives 73692-43777-6875=23040 and 24638-23040=1598.

The Lean 4.36.0-rc2 file [SagesModel69.lean](../sims/SagesModel69.lean) proves exact guarded count semantics (all 32 five-bit words and six counts), CRT histogram equality, common-multiplicity cancellation, unordered-pair index equivalence and range, and sound core extension and abstract symmetry transport. There are no sorry/admit/extra axioms. The finite cardinality and pair lemmas, and core transport use kernel-checkable proofs. LRAT.check_sound uses only propext, Classical.choice, Quot.sound. The DIMACS parser, native generator/coverage execution and semantic bridge above remain part of the trusted/reviewable computation.

## Reproduction (Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2)

From sims/:

```bash
python3 anchor69_data.py > anchor69_data.hpp
L="$(lean --print-prefix)/lib"
g++ -O3 -std=c++20 core69.cpp "$L/lean/libcadical.a" "$L/libc++.a" "$L/libc++abi.a" -lpthread -o core69
lean SagesModel69.lean
lean -c CheckSages69.c CheckSages69.lean
leanc -O3 -o checksages69 CheckSages69.c
for b in 0 1 2 3; do
  ./core69 18 2 300 "$((5000*b))" "$((5000*(b+1)))" "core69-b$b"
  ./core69 18 2 0 0 0 "core69-b$b-proof" - "core69-b$b.cores"
  cadical --lrat --binary "core69-b$b-proof.cnf" "core69-b$b-proof.lrat" || test "$?" -eq 20
  ./checksages69 "core69-b$b-proof.cnf" "core69-b$b-proof.lrat"
done
python3 verify_core_cover69.py 18 core69-b0 core69-b1 core69-b2 core69-b3
```

Source blobs: core69.cpp 4bc2a7c0ed99aa9ed022a12d77817f999f76940a; anchor69_data.py 22d7029ecd84d950624b5c0316632fe8a44f516f; CheckSages69.lean 7e1969d6f20d52201da6bda4f10e9883e17d80c1; verify_core_cover69.py b2ef66ebb07cf80eb8bec1b05b9929362dd758ee; SagesModel69.lean 026d142227f6888f43ac5d83d8eb73bb760b179b.

SHA-256 receipts from the run (large generated certificates intentionally not committed; the commands recreate them):

| b | cores | fails |
|---:|---|---|
|0|8730dcda7f0e4696cf9b86075f99728344d6c8e5693d92b520c2dfd56871f615|a6a2f60f57e5b8f764ff370fcf2615e9214e4f5791e22aeb69f57a84f974a248|
|1|611e96c38ef15fd86b49fa8d470a833f4e7b63e53d9f8013bc90f049f880ac9c|93db199e0b7a27409a5b89cc8f499e561c9670bd160a0be8f14f45724eaae5a7|
|2|1c9fe2c25f2075e673da22f1a21231cde3aa6e1ddbfbd3063e0c1e103f510cdc|c61d081524ab77d683c0a5040c83063ba6328da4dbd9f6a1cf0a584c3e149e58|
|3|78c9442a445e85f2335b74aadb406f5f4aedaee51321f70bab1e22ccca8e8fa4|60673593b414b15f6b18b82f245a4858df59eb8513ff15acdadeb58449d8c873|

| b | fresh CNF | binary LRAT |
|---:|---|---|
|0|8ff496c7b822e1608581ccc2fdf00a17d95a07a7a653dcde0ef488664f48e59f|616325047500ba484be5010fa0a2ca9f905156c74d190c84da19969ac867df34|
|1|939a8fa07a94396da04408c56d0264d57efb5aeed3061c312889f24cafafe601|d59a4306293a841f20fdd20c5435560a19090cca0b9cf5da9dfa3cf35cbbd66b|
|2|57967ead20bf3a7968f035a0c75ea13f78264b5f9e372900e41c7cb580119a5b|888359e3c3dcfa9083c209e973f79d7bf9760d053da8ad7efe7776c3a5b69519|
|3|a35165a08643d53bc781b79719a0523cfbc813c5fff56140ae46403af6762f08|1966eddc6b8fbc701d7ab1babfb05f3246c9399e2fcca39b537763bb139981d9|

Next: sweep [20000,73692), solve the UNKNOWN anchors via a disjunction of full anchors or higher-budget assumptions, and independently replay all new exclusions. A satisfying assignment must pass the literal conflict and exact-mask checks. Do not count this as an original solution.
