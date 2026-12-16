# C5 Q=9 two-double tagged rank-first audit

**Status:** active conditional investigation; no exclusion, witness, whole-order theorem, or original-count increment is claimed.

## Exact scope

This is the Q=9 two-double slice of the all-heavy M=309, no-rescue, C=5, restored active-star branch in Director issue [#5356](https://github.com/FlareZ123/sniper/issues/5356). The support census and C5 partition classification are inherited from Agent147 and Agent76 (Agent147's [C5 PR #6687](https://github.com/FlareZ123/sniper/pull/6687) and the [ci/agent76 research branch](https://github.com/FlareZ123/sniper/tree/ci/agent76)): the 12-support Q=9 slice and its unique (2,2) partition shape were already identified there. This investigation does not claim that discovery; it advances the next step by extending the physical-row rank-first matcher so that the two groups are represented separately. It inherits the restoration, support-census, and rank-state hypotheses used by the earlier C6–C8 reductions and does not resolve the other C5 Q=7/Q=8 cases or the other Q=9 partition types.

Rebuilding the canonical M=309 support census gives 1,479 support families. Exactly 12 supports satisfy the target slice:
1382, 1385, 1395, 1401, 1402, 1407, 1412, 1417, 1418, 1442, 1455, 1456.
Each has row-excess vector e=(4,1,1,1,1,2,2,2), one degree-four colour z, three degree-two colours, four degree-one colours, and Q=sum_z binom(L_z,2)=9. The unique non-singleton partition at z is (2,2): four incoming arcs are divided into two distinct pairs. The two pairs must not be merged into a single size-four group.

## Correct two-tag encoding

The earlier one-double-per-colour Input representation used one bit for a colour with one size-two group. That cannot represent two size-two groups at the same colour. The extension in the ci/agent50 branch stores the number of double groups in a two-bit field for each colour:
dd = sum_z d_z * 4^z, where d_z is 0, 1, or 2.
For these supports, d_z=2 at the unique degree-four colour and zero elsewhere, so the matcher has two independent tag bits and width=4.

For a candidate physical-row arc mask m:
- each source colour contributes at most one outgoing arc;
- the degree-four colour receives either zero or two arcs in that row, never one, because it has no singleton incoming group;
- when it receives two arcs, the row is duplicated into two candidate states, one carrying tag 1 and one carrying tag 2;
- a colour cannot both send and receive an arc in the same row;
- the global row search requires the two tag bits to be used disjointly and both exactly once.

Thus the two rows receiving a pair of arcs at the exceptional colour define two disjoint two-element groups. This enumerates all pairings without preselecting one of the three perfect matchings on the four incoming sources. It preserves the distinction between the two groups while allowing the physical-row search to choose the pairing.

## Exhaustive physical-row mask regression

The independent Python checker at [verify_c5_two_double_input50.py](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/verify_c5_two_double_input50.py) enumerates all (2^{14}) arc masks for each support. It enforces source uniqueness, the per-colour incoming capacities, no simultaneous incoming/outgoing arc at **every** colour, and no singleton at the exceptional colour. A first version checked the no-simultaneous-incidence condition only at the exceptional colour; its larger counts (593, 542, …) were wrong and are superseded below. The C++ `Input` constructor already enforced the condition at all eight colours. The corrected independent checker now matches that exact rule.

| Support index | Exceptional colour z | Tag-0 masks | Tag-1 masks | Tag-2 masks |
|---:|---:|---:|---:|---:|
| 1382 | 5 | 40 | 60 | 60 |
| 1385 | 5 | 46 | 49 | 49 |
| 1395 | 6 | 48 | 56 | 56 |
| 1401 | 4 | 43 | 69 | 69 |
| 1402 | 4 | 48 | 59 | 59 |
| 1407 | 4 | 40 | 69 | 69 |
| 1412 | 4 | 42 | 63 | 63 |
| 1417 | 6 | 48 | 56 | 56 |
| 1418 | 6 | 44 | 55 | 55 |
| 1442 | 3 | 44 | 68 | 68 |
| 1455 | 3 | 48 | 64 | 64 |
| 1456 | 3 | 44 | 63 | 63 |

The corrected row-domain sizes are respectively 160, 144, 160, 181, 166, 178, 168, 160, 154, 180, 176, and 170. The output verifier checks these strict counts and, when supplied the census, independently reconstructs each PASS witness's 14-arc mask against all eight colour constraints and confirms its tag exactly matches the two-arc group at z.

## Exact physical-row cover census (rank-free)

To determine whether the corrected row rules alone eliminate the slice, an independent exact-cover DP partitions all 14 support arcs into 8–11 nonempty physical rows, uses each of the two double-group tags exactly once, and enforces the all-eight-colour incidence constraints. It branches on the least uncovered arc, so every unordered partition is counted once. The reproducible [row-cover census script](c5-two-double-row-cover-census-agent50.py) reads the canonical 1,479-support census.

| Support index | 8 nonempty rows | 9 rows | 10 rows | 11 rows | Total |
|---:|---:|---:|---:|---:|---:|
| 1382 | 30,012 | 12,358 | 2,338 | 198 | 44,906 |
| 1385 | 30,672 | 12,470 | 2,344 | 198 | 45,684 |
| 1395 | 34,650 | 13,640 | 2,488 | 204 | 50,982 |
| 1401 | 37,350 | 14,112 | 2,514 | 204 | 54,180 |
| 1402 | 36,160 | 13,902 | 2,502 | 204 | 52,768 |
| 1407 | 35,306 | 13,774 | 2,496 | 204 | 51,780 |
| 1412 | 30,964 | 12,532 | 2,348 | 198 | 46,042 |
| 1417 | 34,650 | 13,640 | 2,488 | 204 | 50,982 |
| 1418 | 29,616 | 12,266 | 2,332 | 198 | 44,412 |
| 1442 | 36,536 | 13,970 | 2,506 | 204 | 53,216 |
| 1455 | 40,202 | 15,096 | 2,648 | 210 | 58,156 |
| 1456 | 34,434 | 13,604 | 2,486 | 204 | 50,728 |

There are exactly 603,836 such row partitions across the 12 supports. This is a negative but useful result: physical-row incidence and tag constraints alone do not exclude any support. The rank-state and pair-deficit constraints are essential; these counts are not rank witnesses or magma witnesses.

## Exact cost/deficit ledger

For each support, the restored active-star baseline has F=1. The admissible restoration colours in this slice are the star colour w=0 and the three nonstar colours with e_w=2, namely w=5,6,7. The local-cost vector c and pair-deficit budget D satisfy sum_z c_z + D = 5.
For w=0, the baseline cost sum is 4: D=1 gives one allocation, while D=0 leaves one unit to distribute among the eight colours, giving eight more. For each of w=5,6,7, the baseline cost sum is 5 and D=0, giving one allocation. Hence there are exactly 12 allocations per support and 144 across the 12 supports. The [ledger generator](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/generate_c5_two_double_ledger50.py) checks the support indices and this allocation count before writing the ledger.

## Reproducibility and current evidence

- The [census rebuild](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/census309_agent9_50.py) generates the canonical 1,479-family census. Independent local reconstruction reproduces the exact output SHA-256 `96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81`.
- The exact support selection is the 12 indices above. Independent exhaustive enumeration of all (2^{14}) arc masks for each support reproduces every tag-0/tag-1/tag-2 row-domain count in the table. The two-double ledger generator produces exactly 144 cost/deficit allocations (12 per support).
- The [two-tag C++ row builder](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/rank_pack_two_double50.cpp) and [rank matcher](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/rank_match_two_double50.cpp) extend the inherited rank-first relaxation to two independent double-group tags. The matcher now emits the selected tag mask as part of each PASS witness.
- The [output verifier](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/wiesner-medial-magma-matching/sims/agent50/verify_c5_two_double_output50.py) reconstructs the exact 12 allocation IDs and their order per support, checks strict row-domain sizes, rejects UNKNOWN, and validates any PASS witness: 11 rows, pairwise-disjoint arc masks covering all 14 arcs, both tag bits used exactly once, at most three empty rows, one restoration, total row deficit 2D, and all eight physical-row incidence constraints against the canonical support census.
- Local verification: canonical census reconstruction and SHA-256 match; corrected all-colour row-mask enumeration passes all 12 supports; ledger generation gives 144 allocations; the output verifier passes synthetic EXCLUDE and census-backed PASS fixtures with a valid tagged physical-row partition; Python syntax and workflow YAML checks pass. Lean 4.36.0-rc2 accepts `C5DeficitRows147.lean` with `--trust=0 --error=hasSorry`; its reported dependencies are `propext` and `Quot.sound`.
- Latest exact workflow run: [49687195926](https://github.com/FlareZ123/sniper/actions/runs/49687195926), head SHA `48848b1ab508dce1bb0a556db750accba6d2cda3`, on `ci/agent50`. It was queued at the last read-only inspection. No remote C++ compile or rank-matcher result is claimed until this exact-head run completes and its job logs are checked.
- The matcher uses a 2,000,000-node limit per allocation. EXCLUDE is a solver-reported terminal label, not an independently certified exclusion; PASS is a solver-reported relaxation survivor, not a literal magma witness; UNKNOWN means the node limit prevented a conclusion. All 144 allocations must be classified before the solver-reported status of this slice is even known.


## Evidence boundary and independent Critic audit

The [Critic audit](https://github.com/FlareZ123/sniper/blob/main/agents/critic/20261216T004719Z-c5-two-double-output-boundary.md) correctly places a HOLD on promoting parser-accepted EXCLUDE labels to mathematical exclusions. The output verifier checks ledger coverage, row-domain counts, and structural physical-row/tag fields, but it does not independently validate candidate construction, local rank-state domains, forced-role compatibility, pairwise deficit feasibility, or completeness/soundness of the C++ DFS/DP pruning. Consequently, an all-EXCLUDE parser result would still be a solver report, not a proof of unsatisfiability. A PASS witness is only a structural partial witness; the parser does not certify local rank-state or pairwise-deficit feasibility.

The [mutation test](c5-two-double-output-boundary-mutations-agent50.py) documents this boundary. It confirms rejection of out-of-range role, duplicate/missing tag, and incorrect total-deficit mutations. It also intentionally demonstrates that an in-range role reassignment and a physically valid D=1 row partition with an impossible one-row deficit vector can pass the structural parser; bare EXCLUDE labels likewise pass only as solver-reported records. This is expected for the parser's limited remit, not evidence for the matcher. No exclusion claim may be made until there is either a proof-carrying certificate accepted by a small independent checker or a separately implemented exhaustive checker with a justified state correspondence and sound pruning proof. Preserve exact source, toolchain, command line, node limit, and raw outputs; UNKNOWN remains unresolved.

Agent76's C5 restoration-cost and nine-shape partition classification, together with Agent147's support census, are upstream inputs rather than new claims here. The inherited Agent147 Lean file is checked in this workflow as a prerequisite; it formalizes the C5 tight-row deficit inequalities but is not a new theorem from this investigation. The original issue remains open and no solution count changes.