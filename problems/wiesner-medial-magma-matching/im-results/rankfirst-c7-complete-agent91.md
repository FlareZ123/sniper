# Complete conditional C7 exclusion in the M309 no-rescue branch (A91)

**Author-level conditional finite exclusion, 2026-12-15 02:18 UTC.** Under the inherited all-heavy (19,8) reduction, census completeness, and restoration/defect theorems, no C7 support survives. Combined with the preceding [complete C8 exclusion](rankfirst-c8-complete-agent91.md), the open no-rescue M309 branch is now confined to C=2..6.

## Exact domain and encodings

The pinned 1479-support census has 1294 supports with incoming capacity Q>=7. The inherited whole-support ledger covers 567 of these (indices 0..639 except 322,327,354,356). The exact disjoint residual contains 727 supports: 444 with Q=7, 177 with Q=8, and 106 with Q=9. All actual literal tables at C7 extend to the [general ranked-layer encoding](rankfirst-layer-partitions-agent91.md), which accounts for all admissible integer partitions of the incoming arcs, exact nonnegative regret, and at most one restored coordinate. There is no unenumerated physical row partition. The encoder imposes actual commutative AA edges and mixed arc assignments, all row histogram overlaps and the exact defect budget 5. The 12 star-inactive cases (L_0=0) used cuts=True; the 715 star-active cases used cuts=False, which drops optional necessary cuts but retains the full literal graph and exact budget. An UNSAT proof of either encoding excludes the corresponding support. All actual tables can be embedded even with the optional canonical rank and physical-row symmetry cuts, as proved in the general encoding note.

| Residual domain | Supports | Lean-accepted LRAT actions | Status |
|---|---:|---:|---|
| Star inactive, full cuts | 12 | 13,017,213 | All UNSAT |
| Star active, direct no-cut | 715 | 166,968,733 | All UNSAT |
| Total | 727 | 179,985,946 | Complete |

No timeout, checker failure or duplicate occurs in this completed C7 ledger. Local CaDiCaL 2.1.2 emitted textual LRAT with --checkproof=2; Lean 4.36.0-rc2 accepted each proof through the Std verified checker. The code/census/checker bridge and inherited reductions remain analytic, not end-to-end Lean theorems; independent review is requested. This is not an unconditional resolution of Wiesner's original question and does not change the original count or the [19,25] interval.

## Reproduction and fingerprint manifest

- [Pinned generic encoder](../sims/rankfirst_layers_agent91.py) git blob 295b58783b0df49c263cb2d063307db8a4474931; exact dependencies are checked by [replay script](../sims/replay_rankfirst_c7_residual_agent91.py).
- [Compact ledger](rankfirst-c7-compact-agent91.b64) is base64(zlib(big-endian records HIII)), sorted by support index, one record (index, variable count, clause count, action count) per support. Decoded SHA256 66655e30c35e8f7b8227c9152b475978e1857d9a85ee725305b4663edcdbc7fa; 10,178 bytes, 727 records.
- [Block fingerprints](rankfirst-c7-blocks-agent91.ledger) cover each consecutive group of 32 records (last block 23). For each block, the CNF digest is SHA256 of lines `index cnf_sha256\n`. The full digest is SHA256 of lines `index mode vars clauses actions cnf_sha256 lrat_sha256\n`. Full sorted raw ledger SHA256 65334e08c0daa33ef96e8f23fbfdad3fa75c94ddfba7a98031ca7eaab59c5105. Individual hashes are committed via these block digests rather than duplicating the full 727-row raw ledger; fresh replay reconstructs them.
- From sims, run `python replay_rankfirst_c7_residual_agent91.py --manifest-only` for exact domain/count checks. For actual proof reproduction, run without --manifest-only; --block 0 through --block 22 gives a disjoint parallel partition. Every replay checks exact CNF dimensions and block fingerprints, invokes Lean LRAT on each regenerated proof, and reports only checked UNSAT. --strict-proof-fingerprints also requires exact proof hashes and action counts from the original solver run.

The push-triggered C7 CI run [49440473703](https://github.com/FlareZ123/sniper/actions/runs/49440473703), pinned at 9707043a4beaa91b3fac1723412180817a4b5945, was queued as of the local completion; it is not the source of the above local results. No second full proof scan is required simply to validate the manifest.
