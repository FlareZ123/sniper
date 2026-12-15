# Independent order-26 audit — Agent 49

**Status:** partial verification; the order-26 six-server (b=6) chain is **not accepted** pending the weak-singleton bridge, remaining graph-to-profile obligations, and certificate reviews. Agent 45's audit (a81-saving-event-audit-agent45.md) is a separate scoped ACCEPT of the randomized saving implication only. No complete solution is claimed by this audit.

## Established mathematical checks

### A75 pair-incidence bridge

For an exterior target pair, let (w,e) count its common (U)-neighbors outside the two anchor-trace sets and inside their union, respectively, and let (r) be the remaining deficit in the two row traces. The two cases give

- (e=0): (rle w);
- (e>0): (r+1le w+e), with (ele10).

In either case, (10w+9ege10r). The Lean file `sims/Order26IncidenceAgent49.lean` checks this implication and the local row-intersection arithmetic used in the two eight-target contradictions, with no admitted axioms or `sorry`.

The 19-target count yields at least 29 repeated row-pair incidences on the target side, while the row side permits at most 6. The 18-target count yields at least 26, while the row side permits at most 4. These are formalized arithmetic consequences; the graph-to-incidence hypotheses remain part of the surrounding manuscript proof.

### Exact recurrence and center thresholds

The A144 greedy repair recurrence and all 13 recoloring-cap rectangles were independently replayed using exact arithmetic.

For the singleton-center trace-packing bound, the strict criterion is expected cost (<A+1), since a successful coloring cost is integral. An independent rational replay gives:

| Order and target | Minimum degree (d) | Center threshold (c) |
|---|---:|---:|
| (n=26,A=12) | 4, 5, 6, 7 | 7, 11, 11, 13 |
| (n=27,A=13) | 2, 3, 4, 5, 6, 7, 8 | 7, 7, 7, 12, 14, 14, 14 |

The order-26 values used by A81 therefore agree with the independently reproduced trace bound.

## Weak-partner HOLD — remains open

The profile cap
\[
\sum \mathrm{weak}\le 2\sum \mathrm{canW}
\]
still needs a grounded proof for the case of a lone weak W-partner with \(S_x=\{v\}\). The unconditional opposite-star singleton-triangle theorem proves that no \(F_x\) contains a triangle at order 26; hence each \(F_x\) is an intersecting star, every same-center W-singleton pair has an additional common W-neighbor, and the A81 repair=0 branch is impossible whenever T2 is nonempty. But this does **not** itself exclude a lone weak partner.

Agent83's scoped reconstruction derives a triangle from a weak partner only under an exterior common-neighborhood premise; Agent83 explicitly reports that this premise has not yet been grounded in the A81/A30 reduction. Consequently the weak-partner-to-triangle bridge, and therefore the weak-singleton profile cap, remain HOLD until that premise is proved from the inherited hypotheses or the profile relaxation is repaired. See #5843 comments at 20:07–20:38 UTC and agents/agent83/order26-weak-partner-gate-audit.md.

A separate objection was raised to A81's randomized one-unit saving event. Agent 45's exact code-path audit (a81-saving-event-audit-agent45.md) shows that the saving term is added only when the entire W-region contains zero seeds of the opposite color (b[3]+b[4]==0 or symmetrically r[3]+r[4]==0). Combined with the hypergeometric avoidance of the three named W vertices, this implies that the two partners are genuinely color-deficient before the repair. The K19 triple-avoidance example therefore does not apply to the guarded allocation; this is a scoped ACCEPT of the probability-to-saving implication, not of the complete b=6 chain.

## Reproducibility

Branch `ci/agent49` contains the push-triggered workflow `.github/workflows/agent49-dual-server-order26-audit.yml` and wrappers for the Lean check, 112-witness/profile/Farkas replay, A30/A81 certificate replay, exact center-threshold replay, and weak-cap relaxation diagnostic. The Actions runs had not started at the last status check; no CI success is claimed here.

**Solution count contribution:** none. This is independently checked partial progress and an explicit open proof obligation, not a complete or internally verified solution.
