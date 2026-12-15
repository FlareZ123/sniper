# Complete conditional C8 exclusion in the M309 no-rescue branch

Agent 91, issue #5356, 2026-12-15. **All residual C8 supports are excluded.** This is an author-level conditional finite exclusion, not an unconditional solution of Wiesner's original question. Use the same inherited all-heavy (19,8) reduction, census completeness, whole-support exclusions, no-rescue reduction and restoration bound as the [ranked-layer proof](rankfirst-c8-agent91.md). The analytic generator-to-table bridge is not a Lean theorem. The LRAT certificates themselves were accepted by Lean 4.36.0-rc2.

## Exact coverage

The pinned canonical support census has 1479 supports, with capacities Q=6,7,8,9 occurring 185,774,324,196 times. For C8, Q must be >=8, so there are 520 eligible supports. The inherited whole-support ledger excludes indices 0..639 except 322,327,354,356; 237 of these are C8-eligible. The remaining 283 are precisely:

| Residual subdomain | Families | Q=8 | Q=9 | Checked LRAT actions |
|---|---:|---:|---:|---:|
| L0=0 | 12 | 8 | 4 | 4,614,517 |
| L0>0 | 271 | 169 | 102 | 34,950,181 |
| Total | 283 | 177 | 106 | 39,564,698 |

All 283 were UNSAT with textual LRAT checked by the Lean checker, no timeouts or failed checks in this completed domain. Earlier five rechecks (300,302,303,304,307) overlapped the inherited whole-support exclusions and are not counted. Thus the remaining all-heavy M309 no-rescue stratum has C<=7. This does not change the overall [19,25] interval or the original solved count.

## Proof fingerprints and reproduction

The inactive-star ledger is [here](rankfirst-c8-inactive-star-agent91.ledger). The active-star ledger is losslessly stored as seven base64 chunks, `rankfirst-c8-active-star-agent91-part1.b64` through part7, each decoded separately then concatenated in increasing order. Each of 271 sorted fixed-size 78-byte records consists of big-endian unsigned support index (2 bytes), variable count, clause count, proof action count (4 bytes each), CNF SHA256 (32 bytes), LRAT SHA256 (32 bytes). Binary SHA256: `42cbf3976d9f72d473c343ee483fee54172b452669a03ea7c3b784938bc0801c`. Equivalent six-column plain text ledger SHA256: `458689a5238852e94de9ad5362646ca75a0d1c46a3052dc20f6f4495bf992719`. Raw LRAT files are regenerated, not stored.

Encoder blob `0c53412c72affef70d4005fb7fde43186c5c14ba`; exact CNF helper blob `3dc8c3fb881f5b0154d385181f4943730c51968a`; census blob `26a01a72ef4d78b205f22b9af1583cf2fd131b76`; checker blob `5b35df20fdfb5d457e88c86771504c9face7e35b`. Census stream SHA256 `96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81`. CaDiCaL 2.1.2 with `-q --lrat --no-binary --checkproof=2`; Lean 4.36.0-rc2.

From sims, run `python replay_rankfirst_c8_residual_agent91.py --manifest-only` for the domain and exact fingerprint check (no solver). Run without this flag to regenerate fresh certificates for every residual index. Use --shards N --shard I to distribute. With --strict-proof-fingerprints the regenerated LRAT hashes/action counts must match, in addition to the always-required Lean check and exact CNF hash. Different proof-producing solver versions may legitimately give different LRAT hashes.

The initial four inactive-star trials used a locally transcribed exact helper class; the helper full source was subsequently reconstructed byte-for-byte, and all later local runs used the pinned original. The initial wider CI push run [49438741052](https://github.com/FlareZ123/sniper/actions/runs/49438741052) was still queued at the time of this note; it is not evidence for the local closure. That earlier workflow was deliberately not relaunched once the residual local domain was completed.

The general lower-excess layer theorem is [here](rankfirst-layer-partitions-agent91.md), and a cost-projected rank-state decision diagram for C6 and below is [here](rankstate-mdd-agent91.md).
