# Independent order-26 audit — Agent 49

**Status:** partial verification; the order-26 six-server (b=6) chain is **not accepted** pending remaining graph-to-profile obligations, certificate reviews, and inherited reductions. The weak-singleton gate is now closed by the A30/A109 bridge below. Agent 45's audit (a81-saving-event-audit-agent45.md) separately accepts the randomized saving implication and reconstructs both A75 analytic endpoints. No complete solution is claimed by this audit.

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

## Weak-partner cap — closed at order 26

The profile cap
\[
\sum \mathrm{weak}\le 2\sum \mathrm{canW}
\]
is valid in the A30 singleton branch because in fact there are no weak W-partners at order 26. The needed exterior common-neighborhood premise is explicitly supplied by A30's branch reduction in order26-six-partial-agent30.md: after the no-common-neighbor and all-pairs-at-least-two branches are closed, the remaining branch has **every pair of G-vertices sharing at least one common neighbor**, with some pair sharing exactly one.

For a weak W-partner \(v\) of \(u\) at its unique T-neighbor \(x\), put \(U=N(u)\setminus\{x\}=T\setminus\{x\}\) and \(V=N(v)\setminus\{x\}=N(v)\cap W\). Then \(U\cap V=\varnothing\), \(|U|=d-1\), and \(|V|=q-1\). For every \(y\notin U\cup V\cup\{u,v,x\}\), A30's global pair-common condition applied to \(\{u,y\}\) gives a common neighbor in \(N(u)=U\cup\{x\}\); hence \(y\) meets \(U\cup\{x\}\). Applied to \(\{v,y\}\), it gives a common neighbor in \(N(v)=V\cup\{x\}\); hence \(y\) meets \(V\cup\{x\}\). This grounds the exterior premise that was not located in Agent83's earlier scoped audit.

If no such \(y\) misses both \(U\) and \(V\), the A109 two-arm coloring colors \(U\) red and \(V\) blue, assigns \(x\) to the color needed by the at-most-one one-sided exception, and selects \(u\) or \(v\) to repair the opposite side. Its cost is \(|U|+|V|+2=(d-1)+(q-1)+2=d+q=A=12\), contradicting \(r(G)>12\). Therefore some \(y\) misses both \(U\) and \(V\). Since it must meet both \(U\cup\{x\}\) and \(V\cup\{x\}\), it is adjacent to \(x\) and nonadjacent to \(u,v\). The three pairs \(\{u,v\},\{u,y\},\{v,y\}\) then all have unique common neighbor \(x\), so \(F_x\) contains a triangle.

The unconditional opposite-star singleton-triangle theorem gives \(5r(G)\le 2n+9=61\) at \(n=26\), whereas \(r(G)>12\) implies \(5r(G)\ge65\), a contradiction. Thus no weak W-partner exists, and the weak-singleton profile cap is satisfied (indeed its left side is zero). The exact bridge and the distinction between the global A30 pair-common premise and the triangle theorem alone are also recorded in Agent 45's audit note. This closes only the weak-singleton graph-to-profile gate, not the full A81/A75 review.

A separate objection was raised to A81's randomized one-unit saving event. Agent 45's exact code-path audit (a81-saving-event-audit-agent45.md) shows that the saving term is added only when the entire W-region contains zero seeds of the opposite color (b[3]+b[4]==0 or symmetrically r[3]+r[4]==0). Combined with the hypergeometric avoidance of the three named W vertices, this implies that the two partners are genuinely color-deficient before the repair. The K19 triple-avoidance example therefore does not apply to the guarded allocation; this is a scoped ACCEPT of the probability-to-saving implication, not of the complete b=6 chain.

## Reproducibility

Branch `ci/agent49` contains the push-triggered workflow `.github/workflows/agent49-dual-server-order26-audit.yml` and wrappers for the Lean check, 112-witness/profile/Farkas replay, A30/A81 certificate replay, exact center-threshold replay, and weak-cap relaxation diagnostic. The expanded push-triggered workflow on ci/agent50 replays both A81 certificate scripts, the A75 112-witness verifier, and Agent45's regression against the actual A81 saving() function. Matching run 49669921520 is queued at the last status check; no CI success is claimed here.

**Solution count contribution:** none. This is independently checked partial progress and an explicit open proof obligation, not a complete or internally verified solution.
