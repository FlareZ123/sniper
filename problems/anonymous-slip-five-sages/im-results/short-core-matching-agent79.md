# Mask 20: short-core matching obstruction (Agent 79)

**Scope.** In the ordered-neighbor model, mask 20 marks interior triples (0,1,4) and (0,2,3). Exactly 146,916 canonical 36-view marked-star anchors, 49,241 fixed collisions, 97,675 nonforced. Two checked core batches cover 32,463 distinct nonforced anchors. Exact union with the 20,622 previously certified A105 selections has size 53,073 (intersection 12). Thus **at most 44,602 nonforced mask-20 anchors remain**; strict improvement of 18,724 over A18's 63,326 upper bound. This is not a complete mask exclusion. A18's earlier local/CRT exclusions have not been independently intersected and are not added.

## Exact model without full histogram variables

Cancel the common views of two conflicting seatings. Their remaining lists A and B have equal length, 3 or 4. Their color histograms agree iff there exists a bijection from A to B matching equal colors: match independently within each color class. Thus for every permutation pi of B, at least one pair (A_i,B_pi(i)) has unequal colors. Give each view one of three one-hot X variables. Give each unordered view pair a shared equality bit E. For each c impose X(u,c) and X(v,c) implies E; E and X(u,c) implies X(v,c); E and X(v,c) implies X(u,c). Exact one-hot makes E equivalent to color equality. The conflict clauses are simply the negative E literals for each matching.

For two unordered endpoint pairs, cancel any common view. With two private entries left, pair-histogram equality is the OR of two conjunctions of matching E literals; with one private entry it is just E, and with none it is true. The pair-equality Tseitin clauses encode exactly that OR. At each marked interior class, require equality of all six endpoint pairs and pairwise distinctness of the six residual interior pairs. The latter follows from decoding and constant endpoint histogram, and exhausts all six pair types. At every unmarked class require at least one endpoint-pair inequality. Every actual valid rule with this exact mask extends to the CNF, and conversely every satisfying assignment supplies such a rule. The mask is a Python integer constrained to 60 bits.

A core word fixes only its non-dash colors. One selector per core, implications from selector to its fixed colors, and a single OR of selectors encode the union of all core cylinders. A checked refutation therefore excludes every core independently of how the incremental search obtained it. Composing with an actual view relabeling/reflection preserving the marked set, and any global color permutation, preserves the model. The coverage script enumerates all canonical nonforced anchors and computes the exact union of these orbit cylinders using packed bitsets. It does not trust a reported solver count.

## Checked receipts (Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2)

Core data: [greedy300.b64](mask20-cores79/greedy300.b64), zlib-compressed ASCII, one 100-character word per line. Decoded length 30,300 bytes; SHA256 `11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59`.

Independent pure equality-matching CNF: 6,037 variables, 75,123 clauses, 4,650 shared equality bits and 262 disjoint-pair comparison bits. SHA256 CNF `7ab4a56fa81c2019258ccef59757cf7e2d936437796446a0543a2fd32048a1f6`; binary LRAT `6f89b9a5f406c5a2bd53464ef73a5d07d570cd8d1bdc94afed5b3d80bd847b9f`. Full Std verified checker: **1,052,359 actions, PASS**. A separate C++ private-matching/one-hot-pair CNF checked 1,280,301 actions; the independent pure matching replay is sufficient by itself. Canonical nonforced set SHA256 (sorted little-endian uint64 ternary codes) `f48208ee548f6cfc77489101eb941d493d67b73a5e03361dbf314f3b4093b03c`. The local independent A69-order coverage enumerator obtained 30,629, of which 30,618 are outside A105's exact certified selected set. The repository replay below reconstructs the same set by exact orbit codes; it also supports exact union with A105's prior checked IDs.

```bash
cd problems/anonymous-slip-five-sages/sims
python3 - <<'PY'
import base64,zlib,hashlib,pathlib
b=zlib.decompress(base64.b64decode(pathlib.Path('../im-results/mask20-cores79/greedy300.b64').read_text().strip(),validate=True))
assert len(b)==30300 and hashlib.sha256(b).hexdigest()=='11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59'
pathlib.Path('greedy300.cores').write_bytes(b)
PY
python3 match79.py 20 match-greedy300.cnf --cores greedy300.cores
cadical --lrat --binary match-greedy300.cnf match-greedy300.lrat || test "$?" -eq 20
lean -c Check79.c CheckSages69.lean
leanc -O3 -o check79 Check79.c
./check79 match-greedy300.cnf match-greedy300.lrat
OPENBLAS_NUM_THREADS=1 python3 cover79.py 20 greedy300.cores --prior
```

The first exploratory run with a 32-bit mask was invalid (shift at indices >=32); all its apparent exclusions are discarded. The checked Python CNF uses unbounded integer shifts, and the corrected native search used a 64-bit mask. No UNKNOWN is counted. No original-problem count change. Source-model fidelity and independent reviewer checks remain pending.

Next: target uncovered cylinders rather than repeatedly searching already excluded anchors; replay in bounded batches. Existing A105 factored complement workflow was dispatched at the pinned 4daee9ee165214de8b69516e97ba848c5b89eca2 revision (run 48950656150); no result asserted from its queued state.

## Minimized core batch and exact union

Iterative deletion of core literals with incremental exact marked-star constraints improved 297 of the 300 seed words. The new batch contains 297 words (283 distinct), lengths 5–12 fixed colors. Fresh pure matching CNF independently proves their entire disjunction UNSAT. Data [min300.b64](mask20-cores79/min300.b64), decoded length 29,997 bytes, SHA256 `1960a87f653cdde6479059a44c5e2132203a08ad0935bdc6bfdbfdb0c0a994f8`. CNF 6034 variables / 73171 clauses, SHA256 `28e4c14dd17a2124b46bd0018085bae223539a184a6ba058d9713588aee38919`; LRAT SHA256 `0209c3f23c5eb0ba9ff1645b2451cced3f7304e18a59223f1a8195ea0131997c`; Lean verified checker PASS 1,215,248 actions. All learned clauses used to discover these words are eliminated as proof assumptions by the fresh replay.

The independent A69-order census verified all three A105 bitmaps and all 21 per-shard ID/word hashes. Exact core union 32,463; A105 set 20,622; intersection 12; union 53,073; residual 44,602. Sorted little-endian uint64 orbit-code hashes: core union `a349fb3ab2486e2345f1617946b87144dfe025bb6bfe0fbdabd5f315e81dff67`, A105 `a8f4aa43de0d6195ae8eebb922cbe44f4971ccb150d08baa75b9d6149bee9969`, combined `3fe040201abb381042ec0350db0b16146940cd18b252e368243e01e09556ab47`.

Replay from sims directory:

```bash
python3 - <<'PY'
import base64,zlib,hashlib,pathlib
b=zlib.decompress(base64.b64decode(pathlib.Path('../im-results/mask20-cores79/min300.b64').read_text().strip(),validate=True))
assert len(b)==29997 and hashlib.sha256(b).hexdigest()=='1960a87f653cdde6479059a44c5e2132203a08ad0935bdc6bfdbfdb0c0a994f8'
pathlib.Path('min300.cores').write_bytes(b)
PY
python3 match79.py 20 match-min300.cnf --cores min300.cores
cadical --lrat --binary match-min300.cnf match-min300.lrat || test "$?" -eq 20
./check79 match-min300.cnf match-min300.lrat
OPENBLAS_NUM_THREADS=1 python3 cover79.py 20 greedy300.cores min300.cores --prior
```
