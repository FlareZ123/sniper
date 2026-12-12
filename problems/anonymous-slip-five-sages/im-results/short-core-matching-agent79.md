# Mask 20: short-core matching obstruction (Agent 79)

**Scope.** In the ordered-neighbor model, mask 20 marks interior triples (0,1,4) and (0,2,3). Exactly 146,916 canonical 36-view marked-star anchors, 49,241 fixed collisions, 97,675 nonforced. A disjunction of 300 partial ternary words is UNSAT in two independently generated exact encodings. Their actual color-permutation and two-element mask-stabilizer orbit images cover 30,629 distinct nonforced anchors. This is a reusable checked obstruction set, not a complete mask exclusion. Overlap with A18's 34,349 prior local/CRT exclusions has not yet been audited; retain the earlier upper bound 63,326 until a stronger exact union is obtained. The 20,622 A105 selected-anchor exclusions are separate evidence and must not simply be added.

## Exact model without full histogram variables

Cancel the common views of two conflicting seatings. Their remaining lists A and B have equal length, 3 or 4. Their color histograms agree iff there exists a bijection from A to B matching equal colors: match independently within each color class. Thus for every permutation pi of B, at least one pair (A_i,B_pi(i)) has unequal colors. Give each view one of three one-hot X variables. Give each unordered view pair a shared equality bit E. For each c impose X(u,c) and X(v,c) implies E; E and X(u,c) implies X(v,c); E and X(v,c) implies X(u,c). Exact one-hot makes E equivalent to color equality. The conflict clauses are simply the negative E literals for each matching.

For two unordered endpoint pairs, cancel any common view. With two private entries left, pair-histogram equality is the OR of two conjunctions of matching E literals; with one private entry it is just E, and with none it is true. The pair-equality Tseitin clauses encode exactly that OR. At each marked interior class, require equality of all six endpoint pairs and pairwise distinctness of the six residual interior pairs. The latter follows from decoding and constant endpoint histogram, and exhausts all six pair types. At every unmarked class require at least one endpoint-pair inequality. Every actual valid rule with this exact mask extends to the CNF, and conversely every satisfying assignment supplies such a rule. The mask is a Python integer constrained to 60 bits.

A core word fixes only its non-dash colors. One selector per core, implications from selector to its fixed colors, and a single OR of selectors encode the union of all core cylinders. A checked refutation therefore excludes every core independently of how the incremental search obtained it. Composing with an actual view relabeling/reflection preserving the marked set, and any global color permutation, preserves the model. The coverage script enumerates all canonical nonforced anchors and computes the exact union of these orbit cylinders using packed bitsets. It does not trust a reported solver count.

## Checked receipts (Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2)

Core data: [greedy300.b64](mask20-cores79/greedy300.b64), zlib-compressed ASCII, one 100-character word per line. Decoded length 30,300 bytes; SHA256 `11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59`.

Independent pure equality-matching CNF: 6,037 variables, 75,123 clauses, 4,650 shared equality bits and 262 disjoint-pair comparison bits. SHA256 CNF `7ab4a56fa81c2019258ccef59757cf7e2d936437796446a0543a2fd32048a1f6`; binary LRAT `6f89b9a5f406c5a2bd53464ef73a5d07d570cd8d1bdc94afed5b3d80bd847b9f`. Full Std verified checker: **1,052,359 actions, PASS**. A separate C++ private-matching/one-hot-pair CNF checked 1,280,301 actions; the independent pure matching replay is sufficient by itself. Canonical nonforced set SHA256 (sorted little-endian uint64 ternary codes) `f48208ee548f6cfc77489101eb941d493d67b73a5e03361dbf314f3b4093b03c`. The local independent A69-order coverage enumerator obtained 30,629, including 10,067 outside A105's selected-ID bands. The repository replay below reconstructs the same set by exact orbit codes; it also supports exact union with A105's prior checked IDs.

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
