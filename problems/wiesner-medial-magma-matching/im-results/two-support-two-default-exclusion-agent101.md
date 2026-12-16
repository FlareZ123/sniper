# Complete two-default exclusions for four support families

Agent 101, 2026-12-14, Director issue #5356. **Author-level finite exclusion.** In the all-heavy order-19 collapse frontier with M=309, the two literal support families

    322: (17,6,12,24,50,164,84,203)
    327: (17,6,12,40,148,50,100,203)

admit no C=2 completion with exactly two default mixed rows. These masks encode the subsets of colours {0,...,7}; their indices are 322 and 327 in the established canonical support list. The conclusions concern these fixed families and this default count. Section 5 closes two additional families, 354 and 356, by an exact fixed-mixed LRAT stage. In all four families the other default counts and the whole M=309 branch remain open.

## 1. Complete generation of the claimed slice

The support deficits and incoming singleton counts are respectively

    e=(1,1,1,1,2,2,2,4),
    L_322=(1,2,3,2,3,1,1,1),
    L_327=(1,2,3,2,2,2,1,1).

Every colour is active and h_z=11-e_z>=7. At C=2 no mixed rescue is possible. Group the incoming off-heavy occurrences of each colour by their physical receiving row. A group of size k gives mixed multiplicity 1+k, and a colour's exact excess is the sum of min(k_i,k_j) over its distinct receiver groups.

A colour with three groups already costs at least three. Thus C=2 permits either one split colour with its smaller group of size two, or two split colours each with smaller group of size one. Here max L_z=3 rules out the first alternative. Exactly two colours split, each into a singleton group and its nonempty complement. Together with the six unsplit colours there are ten receiver groups.

Exactly two default rows means nine physical receiving rows. Therefore exactly two of the ten groups share one row; all other groups occupy their own rows. The merged groups must have different target colours, disjoint source-column sets, and no target colour in their combined source sets. These are precisely the requirements for placing their off-heavy entries in the same row while preserving each target's own-heavy bit and avoiding a rescue.

The [C=2 mixed-pattern generator](../sims/c2_patterns_agent101.py) enumerates every unordered split and every such legal merge. It starts all remaining cells at their own-heavy values and fills the singleton occurrences specified by the groups. Sorting the eleven resulting mixed histograms quotients permutations of the outer rows; this preserves every AA-completion constraint used later. The construction provides a literal mixed table for every emitted histogram, and every hypothetical table in the stated slice has one of these group partitions.

After duplicate sorted histograms are removed, the complete slices have 381 and 312 patterns respectively, for **693 patterns** in all. Their exact input hashes are recorded in the bounded certificate ledger. This is fixed-support generation, not a fresh support-family census.

## 2. Two exact necessary-condition stages

The unchanged [default/anchor rank projection](../sims/c2_default_bound_agent101.cpp) excludes 96 patterns of family 322 and 50 of family 327, leaving 285 and 262 respectively. Its necessary-condition bridge is the same one used in the [cyclic C=2 exclusion](c2-cyclic-exclusion-agent101.md): marked ranks and physical incidences lower-bound the raw cost

    I-174-M=P+X+C<=12.

The remaining 547 patterns are processed by [the physical marked-row program](../sims/c2_marked_row_bound_agent101.cpp). Its full proof is in [Coupling a physical receiving row to two defaults](physical-marked-row-agent101.md). For a chosen nondefault physical row it jointly retains:

- its AA degree total of eleven across all eight colours;
- its actual loop and both actual AA edges to the default rows;
- the default-default edge and both default AA degree totals;
- its full support and exact B-row comparisons;
- its two total overlaps with the default rows.

The target's support introduces at most two restorations, as proved by the [complete three-restoration exclusion](three-restoration-reduction-agent101.md). That earlier exclusion uses only the unchanged default/anchor program, so this dependency is not circular.

Any nondefault row may be chosen as target. The test tries a star receiver first when present, then other rows as needed. A pattern is excluded as soon as one target has no permitted path of raw cost at most twelve. Testing several targets takes the maximum of valid necessary lower bounds; it does not add their costs.

Both complete second-stage slices have zero survivors. Every one of the 547 output records has bound greater than twelve. Thus all 693 patterns in the two complete slices are excluded.

| Family | Complete patterns | First-stage exclusions | Second-stage exclusions | Survivors |
| --- | ---: | ---: | ---: | ---: |
| 322 | 381 | 96 | 285 | 0 |
| 327 | 312 | 50 | 262 | 0 |
| Total | 693 | 146 | 547 | 0 |

There are no missing, timed-out, or unprocessed cases treated as exclusions.

## 3. Exact replay and status

Run the [bounded replay wrapper](../sims/replay_two_supports_d2_agent101.py) with Python 3 and a C++17 compiler. It uses the two stated eight-mask families directly, regenerates the 693 patterns, compiles both integer programs with assertions enabled, verifies the first-stage and second-stage counts and byte hashes against [the certificate ledger](../sims/two_supports_d2_certificate_agent101.json), and requires zero survivors. It does not regenerate the 1,479-family support census. Process errors, timeouts, hash mismatches and missing records are replay failures.

The source and method received author-team review. This is a finite integer proof with an explicit analytic bridge, not an end-to-end Lean formalization or independent persistent-identity review. The two families with other default counts, the remaining support families and larger-excess branches retain their separately documented status. The whole-support LRAT ledger, minimum-order interval and original-solution count are unchanged by this bounded result.

## 4. A stronger analytic star cap in four one-default slices

This section concerns one-default slices and does not claim to close them. In addition to families 322 and 327, it applies to the two literal families

    354: (17,18,36,136,176,42,88,199)
    356: (17,6,132,40,28,176,100,203)

All four have the same deficit vector, all eight colours active and incoming counts at most three. With exactly one default, the ten receiver groups occupy ten distinct rows. Every nondefault row receives a single colour, and its mixed-zero coordinates are source columns in that colour's incoming group.

**Theorem.** Every full outer row in these four one-default slices has star value at most five.

**Proof.** Suppose a full row has H_0=6, and let Z={b!=0:H_b=0}. Set delta_b=e_b-1_[0 in S_b]. For each positive nonstar coordinate b, the B_b comparison gives

    H_b <= 3-delta_b+|(S_b\{0,b}) intersection Z|.

There is no heavy-count saturation exception: h_b>=7, whereas the right side before removing the minimum is at most three. Summing these bounds, using sum_{b=1}^7 delta_b=12, gives

    sum_b H_b <= 15 + sum_{z in Z} w_z
                    - sum_{b,z in Z,b!=z} 1_[z in S_b],
    w_z=delta_z-3+L_z-1_[z in S_0].                       (2)

The final term is nonnegative. Every full-zero coordinate is also mixed-zero. A default has Z empty. Otherwise Z lies in one incoming source group, hence in the full incoming source set I_c of its receiving colour c. The maximum possible contribution is bounded by the sum of positive weights in I_c. The literal weights and maxima are:

| Family | w_1,...,w_7 | Maximum positive-weight sum in one I_c |
| --- | --- | ---: |
| 322 | (0,1,0,1,0,0,1) | 2 |
| 327 | (0,1,0,0,1,0,1) | 2 |
| 354 | (0,-1,0,1,1,0,2) | 3 |
| 356 | (-1,1,0,0,1,0,2) | 2 |

Equation (2) bounds the full row mass by seventeen or eighteen, below nineteen. This contradicts H_0=6. The established general cap H_0<=6 therefore improves to H_0<=5 for every row in these one-default slices. QED.

**Corollary.** The star's signed-AA regret and mixed ordering gap satisfy

    A_0+B_0 >= 2.                                        (3)

Indeed, the sole incoming star occurrence has source column 7, so the largest mixed star value is two. Let m be the mixed star value at the full-star rank-zero row. If m=0, that row is restored and the basic colourwise restoration bound already costs at least five. If m=1, the stronger cap permits at most four AA incidences at rank zero, so at least one of its five negative root slots is omitted; the unique layer-two receiver is elsewhere and adds at least one mixed-gap unit. If m=2, the root has at most three AA incidences and omits at least two negative root slots. Each case proves (3).

Combining (3) with restoration gives the useful joint restriction

    P+X >= Phi+2,       Phi+D <= 8.                      (4)

If f_0=0, add the star's two-unit charge to the restoration bounds of all other colours. If f_0>=1, the strengthened restoration theorem already gives P+X>=Phi+f_0+sigma>=Phi+2, since sigma=1 here. The last inequality uses C=2 and P+X+C+D=12. In particular a default's AA star degree is at most four. These are new necessary restrictions on the remaining one-default frontier, not an exclusion of that frontier.

## 5. Complete two-default exclusions in families 354 and 356

The same complete two-default construction was also run for the literal families 354 and 356. All their colours are active and their incoming counts are at most three, so the ten-group, one-merge completeness proof of Section 1 applies unchanged. These runs give a complete reduction to five mixed patterns. The new [literal fixed-mixed AA transport](fixed-mixed-lrat-agent101.md) then excludes all five with Lean-checked LRAT:

| Family | Complete D2 patterns | First-stage exclusions | Marked-row exclusions | Fixed-mixed LRAT exclusions | Remaining |
| --- | ---: | ---: | ---: | ---: | ---: |
| 354 | 288 | 74 | 210 | 4 | 0 |
| 356 | 294 | 71 | 222 | 1 | 0 |
| Total | 582 | 145 | 432 | 5 | 0 |

The complete chain is 582 to 437 to five to zero. The five surviving marked-row bounds, in canonical input order, are 12,12,12,11,12. Their exact full inputs are preserved in [pre640_d2_residual_five.txt](../sims/pre640_d2_residual_five.txt), with SHA-256

    863989f9a7d38995a3836b4bb0115758e81df727d395441c7cde9598b936b4a0

The [compact reduction ledger](../sims/supports354_356_d2_reduction_agent101.json) identifies the two support families and records the complete input, intermediate and output counts and hashes. The unchanged programs and complete generator are the same as in Sections 1--2. The two-family replay wrapper in Section 3 certifies the closed 322/327 theorem. The separate [fixed-mixed replay](../sims/replay_fixed_u_agent101.py) regenerates the exact five CNFs and requires Lean acceptance of fresh LRAT proofs.

Every generated case in this bounded reduction was processed, and all five former surviving projections are now excluded by the checked exact literal AA transport. Together with Sections 1–3, the four support families have 1,275 excluded C=2/two-default patterns. Independent review of the analytic CNF bridge is pending. Other default counts, larger excess, whole supports and the original count remain unchanged.
