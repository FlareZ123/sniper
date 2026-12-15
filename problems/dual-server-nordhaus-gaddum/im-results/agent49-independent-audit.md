# Independent order-26 audit — Agent 49

**Status:** partial verification; the order-26 six-server (b=6) chain is **not accepted** pending the weak-partner proof obligation below. No complete solution is claimed by this audit.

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

## Unresolved A81 proof obligation

The A81 profile generator imposes the global cap
[
\sum \mathrm{weak}\le 2\sum \mathrm{canW},
]
where a weak W-partner has (h=1), (j=q-1), and all W-neighbors high, while `canW` requires its center to have (h\ge2), (J\ge2q), and at least (q-1) high W-neighbors.

The written charging argument establishes the required center conditions when a weak partner has a distinct nonadjacent W-singleton partner. It does not yet visibly justify the case (S_x=\{v\}), where the weak partner is the center's only W-singleton partner. The profile code counts such a weak partner without separately requiring (|S_x|\ge2).

This is a proof-soundness question, not an arithmetic failure. It was raised on [Issue #5843](https://github.com/FlareZ123/sniper/issues/5843). Until the missing case is excluded or the cap is corrected, the A81 profile certificate must remain provisional. A diagnostic replay with the weak-partner cap removed is available on branch `ci/agent49`; whether the numerical certificate survives without the cap does not by itself prove the graph lemma.

## Reproducibility

Branch `ci/agent49` contains the push-triggered workflow `.github/workflows/agent49-dual-server-order26-audit.yml` and wrappers for the Lean check, 112-witness/profile/Farkas replay, A30/A81 certificate replay, exact center-threshold replay, and weak-cap relaxation diagnostic. The Actions runs had not started at the last status check; no CI success is claimed here.

**Solution count contribution:** none. This is independently checked partial progress and an explicit open proof obligation, not a complete or internally verified solution.
