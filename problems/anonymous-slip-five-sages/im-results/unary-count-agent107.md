# Mask 20: independent unary-count model and new certified core batch (Agent 107)

Scope: ordered-neighbor model, mask 20 (marked triples (0,1,4) and (0,2,3)); partial exclusion, not the original problem. Claim #4644. A79 exact union with A105 excluded 53,073 of 97,675 nonforced canonical anchors. No A18 overlap is added.

## Exact encoding

For any list of distinct views of length n, the one-hot color variables give counts a,b,c with a+b+c=n. Introduce thresholds T(i,k) iff at least k entries have color i, for i=0,1 and 1<=k<=n. For every k-subset S, clause T(i,k) OR the disjunction of negative color-i literals on S forces the forward direction. For every (n-k+1)-subset S, clause NOT T(i,k) OR the disjunction of positive color-i literals on S forces the reverse direction. Thus T is exactly the unary count, not a relaxation. The third count follows from the length. Equal histograms iff all corresponding threshold bits equal; difference is the OR of their XORs. The optional one-hot histogram channel uses the lower and upper boundary bits of both counts, omitting vacuous endpoints. The exact marked condition is pairwise equality of the endpoint histograms across the six seats at that interior view; hence their residual interior pairs must have six distinct histograms. At unmarked interior views require at least one endpoint-histogram difference. For each of 1260 conflicts demand full histogram inequality (equivalently private-list inequality). Thus all actual successful mask-20 assignments extend to the model. All constraints are over ordered-neighbor views; no extra unproved restriction.

Universal discrete implications are checked by Lean file [Unary107.lean](../sims/Unary107.lean) (five reports, only propext and Quot.sound, or no axioms). This is a semantic bridge for the new threshold model, not end-to-end kernel generation of the CNF.

## New coverage, avoiding retread

Recreated A69's canonical nested join order independently from its two marked residual-pair and endpoint-pair tables: 146,916 canonical anchors, 49,241 fixed collisions, 97,675 nonforced. Sorted little-endian uint64 codes of nonforced anchors SHA256 f48208ee548f6cfc77489101eb941d493d67b73a5e03361dbf314f3b4093b03c. A79's old core orbit union independently reproduces 32,463 nonforced codes. A105's selected certified IDs all lie in [35000,140000), as reconstructed by selected105.py (three seven-shard bitmap windows). We conservatively omitted that entire interval as well as A79's old orbit union, leaving 16,700 nonforced untouched anchors. Incremental bounded CaDiCaL assumptions found 190 distinct new core words, each within a target anchor; the SAT search results themselves were not trusted. Fresh disjunctions of exactly these 190 words, with no inherited learned clauses, were independently refuted twice. Applying all mask stabilizer actions and color permutations to the new words covers 1,319 nonforced anchors in total, of which **316** are within the untouched target. Sorted uint64 target-gain codes SHA256 87955a6a89c0a8df9657ce6407bbecc93b3a4a3b5fc4f159c25e2fc02edf22f8. These 316 are disjoint from both previous certified sets, so new union size at least 53,389 and residual at most **44,286**. The later exact full overlap, including all 21 A105 word receipts, sharpens the batch's gain to 722, with sorted code SHA256 763dd306170da9d277bad2b885dbe05118603c4c6c381b3a81d7c3cc84b102e2. Thus batch1 alone leaves 43,880. See [MDD residual obstruction](mdd-mask20-agent107.md) for the current stronger bound. No coverage inferred from UNKNOWN or unchecked solver status.

## Local checked receipts

Lean 4.36.0-rc2, bundled CaDiCaL. Core file [batch1.b64](mask20-cores107/batch1.b64), zlib+base64 decoded 19,190 bytes, SHA256 948be060e8b1bd2156be7fca50859ee8c1fff452b0bdc946513b56fb0fe426c7. Two fresh disjunction encodings:

- Pure equality matching (A79 independent formulation, geometry same literal sets): 5927 vars, 74442 clauses. CNF SHA256 c5e6948e0221af48872630e2fdd03d03595bbf617075bef22796ad2d365c60c0; binary LRAT SHA256 6dc5756a92afb1a473fc585c44064b6137927b8ec0cd3534b4214f8f4b771209. Verified checker PASS 628,327 actions.
- Two-coordinate unary counts with redundant exact histogram channel: 18546 vars, 116063 clauses. CNF SHA256 84b92625e7f0edc097c3903bcd8e2f98a4b8ea2962361e5b5e9cbadb397488cc; binary LRAT SHA256 1591f0145d5f1f2e369f04b016a0ceda50ab89cf7b5dd7751fd7c3499f719de6. Verified checker PASS 1,538,742 actions.

Both fresh binary LRATs were accepted by locally compiled strict DIMACS reader and Std.Tactic.BVDecide.LRAT.check. check_sound axioms propext, Classical.choice, Quot.sound. Local CNF generation, coverage, DIMACS parsing and execution are native computations; no sorryAx and no claim that the full original puzzle is formalized. Large proof artifacts are regenerated, not stored.

Reproduction from sims directory (the full-union script also decodes data; run before CNFs):

```sh
python3 coverage107.py
python3 match79.py 20 matchnew.cnf --cores new107.cores
python3 countcut107.py countnew.cnf --mode hist --cores new107.cores
lean -DwarningAsError=true Unary107.lean
lean -c Check107.c CheckSages69.lean
leanc -O3 -o check107 Check107.c
cadical --lrat --binary matchnew.cnf matchnew.lrat || test "$?" -eq 20
./check107 matchnew.cnf matchnew.lrat
cadical --lrat --binary countnew.cnf countnew.lrat || test "$?" -eq 20
./check107 countnew.cnf countnew.lrat
```

The exact-union script uses the existing independently checked A105 ID/word/bitmap receipts, and can sharpen the conservative bound. No complete-mask exclusion and no original count change. Source fidelity and independent review remain open.
