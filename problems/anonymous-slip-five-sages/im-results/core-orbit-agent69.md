# Complete coupled-histogram exclusion of mask 18 (Agent 69)

## Result, scope, and relation to earlier work

**Theorem (restricted ordered-neighbor model).** No valid three-symbol rule has exact constant-endpoint mask 18 (size-two representative 3). The entire 60-mask symmetry orbit is excluded. Of 73,692 canonical 36-view anchors, 43,777 have immediate fixed-histogram collisions and all 29,915 remaining anchors are impossible by independently replayed fresh LRAT certificates and an exact coverage audit. No UNKNOWN or SAT anchor remains. Six of thirteen size-two orbit representatives are now excluded, but the general 58/60 variation bound and unrestricted open question remain unchanged. This supersedes the first 20,000-anchor checkpoint (upper bound 23,040) and A18's affine-relaxation upper bound 24,638. It is not a complete original solution. Full primary-text source fidelity and independent review remain pending.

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

Each first-pass shard starts a fresh CaDiCaL 2.1.2 solver on this same 3,612-variable, 409,390-clause formula. For each canonical nonforced word, its 36 literals are assumptions. On UNSAT, the solver's failed assumptions form a core. Any word containing that core is impossible. The 4 x 6 images under the stabilizer and color permutations are also impossible: composing a valid rule with the inverse label/reversal and color symmetries preserves every conflict and the exact mask. Covered cores may be skipped. All these assertions are independently tested below, so incremental solver state or its returned core need not be trusted. A cutoff is UNKNOWN, not a rejection.

## Independent proof replay and coverage

For each shard, emit a **fresh** base CNF plus one disjunctive selector clause and implications from each selector to all literals of that core. UNSAT of this fresh formula proves every original core impossible, including any learned using earlier cores. The LRAT certificate is checked by Lean's proved-sound Std checker. An independent Python coverage checker reconstructs the geometry and all stabilizer maps, validates every reported failed word's exact marked conditions, normalization, canonicality, and absence of fixed collisions, verifies global distinctness of both IDs and words, and checks that every failed word contains an orbit image of a certified core. This avoids trusting the incremental orbit cache. These are executable finite certificates, not a fully kernel-formalized enumeration.

The 300-conflict first pass excludes 26,566 nonforced anchors (26,155 fresh cores and 411 cache hits) and leaves 3,349 UNKNOWN. The 3,000-conflict second pass, restricted to those UNKNOWN anchors, excludes 3,329 more. The final 20 full anchors form a fresh disjunction, also UNSAT. Combine the two passes' cores and excluded words within each of the fifteen shards. The independent certificate checker accepts all fifteen combined core-disjunction proofs and the last 20-anchor proof, totalling 23,721,852 checked actions (upper bound for chunked streaming). No SAT result occurred.

A second independent census, [verify_anchor_set69.py](../sims/verify_anchor_set69.py), brute-forces the local tables by all 3^8 and 3^10 assignments and uses independent integer joins and base-3 codes to quotient and reject collisions. It finds exactly 29,915 nonforced canonical anchors and verifies **set equality** with the independently orbit-covered excluded words, not only agreement of cardinalities. SHA-256 of sorted nonforced base-3 codes as little-endian uint64: `3d486b9d0b0f58f774cabfee512802c717bc07d65d780db5e369d474a9aa0466`. The two independent enumerators agree on 1,757,376 raw anchors, 73,692 canonical and 43,777 fixed collisions. See [complete per-shard SHA-256 and checked-action receipts](core-orbit-mask18-receipts69.csv).

The Lean 4.36.0-rc2 file [SagesModel69.lean](../sims/SagesModel69.lean) proves exact guarded count semantics (all 32 five-bit words and six counts), CRT histogram equality, common-multiplicity cancellation, unordered-pair index equivalence and range, and sound core extension and abstract symmetry transport. There are no sorry/admit/extra axioms. The finite cardinality and pair lemmas, and core transport use kernel-checkable proofs. LRAT.check_sound uses only propext, Classical.choice, Quot.sound. [SagesGeometry69.lean](../sims/SagesGeometry69.lean) independently enumerates the literal five-label seating and padded-view lists and checks their equality with the native geometry table by kernel reduction, checks the exact marked IDs 22 and 26 and all four actual stabilizer actions on seats and views (inverses and full/endpoint/interior list permutations), and proves preservation of validity and exact mask. Both Lean files pass with standard axioms only. The DIMACS parser, native CNF generation, coverage computation and the complete semantic bridge to the encoded SAT formula remain trusted/reviewable; this is not end-to-end kernel normalization of the whole census. Some simultaneous full-certificate checks exceeded the local memory limit; the affected shards were rechecked successfully using the proved-sound streaming checker. No timeout or bare SAT solver exit is counted as a proof.

## Reproduction (Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2)

From sims/ (Python 3 and NumPy required for the independent set audit):

```bash
python3 anchor69_data.py > anchor69_data.hpp
L="$(lean --print-prefix)/lib"
g++ -O3 -std=c++20 core69.cpp "$L/lean/libcadical.a" "$L/libc++.a" "$L/libc++abi.a" -lpthread -o core69
lean SagesModel69.lean
lean SagesGeometry69.lean
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
for b in $(seq 0 14); do
  ./core69 18 2 300 "$((5000*b))" "$((5000*(b+1)))" "core69-b$b"
  ./core69 18 2 3000 "$((5000*b))" "$((5000*(b+1)))" "core69-p2b$b" - - "core69-b$b.unknown"
  cat "core69-b$b.cores" "core69-p2b$b.cores" > "core69-cb$b.cores"
  cat "core69-b$b.fails" "core69-p2b$b.fails" > "core69-cb$b.fails"
  ./core69 18 2 0 0 0 "core69-cb$b-proof" - "core69-cb$b.cores"
  cadical --lrat --binary "core69-cb$b-proof.cnf" "core69-cb$b-proof.lrat" || test "$?" -eq 20
  ./stream37 "core69-cb$b-proof.cnf" "core69-cb$b-proof.lrat"
done
cat core69-p2b{0..14}.unknown > core69-p3.fails
cut -d ' ' -f2 core69-p3.fails > core69-p3.cores
./core69 18 2 0 0 0 core69-p3-proof - core69-p3.cores
cadical --lrat --binary core69-p3-proof.cnf core69-p3-proof.lrat || test "$?" -eq 20
./stream37 core69-p3-proof.cnf core69-p3-proof.lrat
python3 verify_core_cover69.py 18 core69-cb{0..14} core69-p3
OPENBLAS_NUM_THREADS=1 python3 verify_anchor_set69.py 18 core69-cb{0..14} core69-p3
```

The recorded run used the full Std LRAT checker for shards 0–3, 6, 7 and the last 20 anchors, and the proved-sound streaming checker for the remaining shards; replay with streaming alone may give slightly different chunk-boundary action upper bounds. The fresh CNFs and binary LRAT SHA-256 hashes are in the receipts CSV. Generated large certificates are reproducible and not committed. NumPy version in the independent set audit: 2.3.5.

Source blobs: core69.cpp 4bc2a7c0ed99aa9ed022a12d77817f999f76940a; anchor69_data.py 22d7029ecd84d950624b5c0316632fe8a44f516f; CheckSages69.lean 7e1969d6f20d52201da6bda4f10e9883e17d80c1; verify_core_cover69.py b2ef66ebb07cf80eb8bec1b05b9929362dd758ee; SagesModel69.lean 026d142227f6888f43ac5d83d8eb73bb760b179b; SagesGeometry69.lean 2d8427376e955dc825609e2337ac650efe1891ba; verify_anchor_set69.py b5d1f8e771b21cba4ec4161edc6d6fa06f7e2acb; StreamCore37.lean 1495ecc1418962d63fa05dae5a66bb6635f400ee.

Next: close further size-two representatives, especially mask20, then address zero/one constant-class layers. The whole problem is still open; do not increment the original verified-solution count.
