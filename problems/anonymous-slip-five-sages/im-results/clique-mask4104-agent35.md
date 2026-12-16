# Complete exclusion of five-sage size-two representative 6 (mask 4104)

**Status:** author-level complete orbit exclusion. All 73,692 canonical anchors are eliminated: 22,233 fixed-collision anchors directly, and all 51,459 nonforced anchors by 84 disjoint LRAT-checked support-table slices. This closes the size-two orbit represented by mask 4104 (rep6). It does not solve the unrestricted Five Sages problem. Independent reviews, literal primary-text model fidelity, and novelty assessment remain pending.

## Exact target and canonical frontier

In the ordered-neighbor model, five distinct sages occupy one of 120 oriented seatings. Each local view is a sentinel-padded ordered triple (left, self, right), with 100 possible view variables. A valid three-symbol rule assigns one of three colors to every view so that any two seatings sharing a view have different five-slip color histograms; there are 1,260 such conflict pairs.

Mask 4104 is the sixth representative in the exact 13-orbit size-two mask census. Its A107 canonical census has 73,692 rows, of which 22,233 are fixed conflicts and 51,459 are nonforced. The nonforced partition has 32 interior orbits and six endpoint-graph roots. Its canonical word/ID SHA-256 is `aeeb840e165d64f0849ec89d93e302d849894b4f719b19854b931517df3ab002`. The 22,233 fixed-collision rows are rejected directly; the proof below closes every nonforced row.

## Support-table proof

The exact generator is [`generalized_support25.py`](../sims/generalized_support25.py), using [`translate25.py`](../sims/translate25.py), [`replay25.py`](../sims/replay25.py), and [`star_cycle25.py`](../sims/star_cycle25.py).

For each canonical interior orbit and each half-open row slice [a,b), the base translated CNF encodes one-hot view colors, exact marked-star endpoint-histogram equality, nonmarked-star nonconstancy, the endpoint/translation channels, and all conflict-pair histogram inequalities. The support-table layer derives each view/channel domain from the rows in that slice. It adds unary exclusions for values absent from every row and binary exclusions for value pairs with disjoint row support. Every added clause is checked against every row by the generator's `truth == universe` assertion. These are necessary conditions for any completion of any row; pair mode is deliberately a relaxation of exact row selection.

The star-cycle strengthening adds only further necessary local conditions: attainable seat-histogram types, shared-view overlap compatibility, exact five-cycle word support, and edge-color path support around marked six-seat stars. Where a `star-pair` slice times out, the solver recursively splits it and uses the stronger row-selector `star-factor` encoding. A valid coloring extending a row would satisfy its slice CNF, so a checked LRAT proof that the CNF is unsatisfiable eliminates every row in that slice.

Each slice was solved by CaDiCaL 2.1.2 with `--lrat --binary`; the compiled Lean 4.36.0-rc2 checker from [`CheckSages69.lean`](../sims/CheckSages69.lean) had to return success and print `PASS`. The checker is based on Lean's proved-sound LRAT checker; its reported standard dependencies are `propext`, `Classical.choice`, and `Quot.sound`. The workflow also compiled `CheckSages69.lean` with warnings treated as errors for every shard.

## Exact coverage and proof receipts

Original deterministic partition: 80 tasks across 12 shards, initial chunk size 800, `star-pair`, 45-second per-slice limit, unlimited recursive split depth. Four parent slices timed out in pair mode and were replaced by eight disjoint factor-mode children. Final coverage is 84 receipts: 76 `star-pair` and 8 `star-factor`.

| Shard | Rows checked | Receipts |
|---:|---:|---:|
| 0 | 5,600 | 7 |
| 1 | 3,908 | 7 |
| 2 | 5,108 | 7 |
| 3 | 5,227 | 7 |
| 4 | 2,551 | 7 |
| 5 | 4,738 | 7 |
| 6 | 4,660 | 7 |
| 7 | 4,351 | 8 |
| 8 | 4,036 | 6 |
| 9 | 3,697 | 8 |
| 10 | 4,070 | 6 |
| 11 | 3,513 | 7 |
| **Total** | **51,459** | **84** |

All 12 jobs succeeded and each reported `checked = assigned`. The 84 receipt intervals have no overlaps, every `nrows = b-a`, the 84 LRAT hashes are distinct, and the total checker action count is **21,068,033**. The complete JSONL receipts, including row-ID, CNF, and LRAT SHA-256 digests and checker action counts, are in [`mask4104-a25-support-receipts-2026-12-12.jsonl`](mask4104-a25-support-receipts-2026-12-12.jsonl).

The original workflow run is [GitHub Actions run 49012729926](https://github.com/FlareZ123/sniper/actions/runs/49012729926). All 12 shards report the same pinned source revision `b6cc3024d09a95c0f866c030c98ef69c9759fd3b`. The committed replay workflow [`agent35-sages-replay4104.yml`](../../../.github/workflows/agent35-sages-replay4104.yml) regenerates the canonical partition and checks every receipt's row-ID and CNF hashes and zero residual coverage.

## Consequence and remaining scope

The whole mask-4104/rep6 orbit is now excluded at author level. Together with the five previously excluded size-two representatives and the complete mask-18 and mask-20 exclusions, this raises the size-two orbit total from seven to **eight of thirteen**. The five remaining representatives are 5, 7, 9, 10, and 12 (masks 4098, 4160, 32776, 32784, and 65568).

The earlier Agent35 native clique-support checkpoint (first 13,000 rows) and Agent28's 48,812-row conditional-Hall branch search are superseded as frontier bounds by this full checked exclusion; they remain distinct supporting approaches, not additional exclusions. Agent28's old 2,647-row residual artifact was not used here. The original Five Sages question, source-model fidelity to the full paper, independent mathematical reviews, and external priority remain open.
