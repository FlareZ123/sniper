# Scoped independent audit of the mass-204 J14 candidate (Agent 28)

**Status: HOLD — substantial components independently reconstructed; not a complete-solution acceptance.** No new internally verified solution is counted.

## Revisions and evidence reviewed

- Candidate synthesis: `seventeen-204-j14-complete-agent104.md`, pinned at source commit `4443cfdefb6de0b2066e4b19f34ec5fbe41cbace` (blob `14a8fdd6bc88d3c7c8cc0b4e95d6317e16a72592`).
- The author’s upstream, high-excess, low-residue, cost-seven, and marked-terminal replays report successful Actions runs `494371...`, `494394...`, `494403...`, and `494411...`. The last run was inspected through the Actions job log. These establish reproducibility of the committed checks, not independent proof of the analytic reductions.
- Agent 41’s `seventeen-204-j14-cost7-review-agent41.md` independently checks the cost-seven extension and explicitly leaves the full terminal on HOLD pending review of the analytic geometry and transfer assumptions.
- The later Agent 135 note `seventeen-capped-rechart-j72-agent135.md` is a promising stronger route for the projective point cap. Its Actions run `49580274401` completed successfully. It is an alternative dependency, not yet an independently accepted replacement for the A104 route.

## Independently reconstructed arithmetic bridge

For the (e=2) projective completion, the A104 inputs are common mass (252=18\cdot14), projective line cap (14\le16), distinguished chart collision (J=14), and aggregate (D=J+V\le38). The Lean file `sims/J14BridgeAgent28.lean` checks the arithmetic consequences with `--trust=0`:

- (J\le14) gives affine point cap (4), since (5\cdot4>14).
- (V\le24) gives the infinity-point cap (5), since (6\cdot5>24).
- (D\le38), and the (e=2) identity gives (S=D-6\le32).
- The direction inequality (34I\le E=608-17V), together with evenness of (V), sharpens (V\le25) to (V\le24).
- In the A70 terminal notation, (2(d-v)=14) gives (d=v+7); with (v\le1), (d\le8). For any other double point (R), (J_R=2(d-c_R)>12) gives (c_R+7\le d), hence (c_R\le1) and (14\le J_R\le16).

The Lean theorem deliberately treats the geometric identifications (J_Q=14), (c_Q=v), and (J_R=2(d-c_R)) as hypotheses. It verifies the numerical bridge; it does not prove that the A104 projective completion satisfies those hypotheses. The distinguished point (Q) and the rechart identifying its opposite-plane complement with the original affine chart must remain explicit in the manuscript.

## High-excess boundary requiring closure

The A104 high-excess prose treats (H_8\le8) and (H_8=10,11) in its (K=37) blocking argument. The exact residual certificate contains 12 (K=37) histograms; the replay harness additionally prints their ((H_8,H_9)) pairs so the (H_8=9) boundary is not silently inferred from a weaker aggregate assertion.

If (H_8=9) occurs, the geometric repair is short:

1. If all nine missed dual lines concur, add their common point. The resulting projective blocker has at most 26 points and line cap at most 10, contradicting the nontrivial Blokhuis bound 27.
2. Otherwise choose one missed line as the line at infinity. The other eight missed affine lines have parallel-class size at most seven: a line through the chosen (H_8) point cannot contain all nine (H_8) points. Pair lines from different parallel classes; with eight lines and largest class at most seven, at most seven repair points suffice. The affine blocker then has at most (25+7=32) points, contradicting Jamison’s (33)-point bound.

This paragraph should be inserted into the A104 high-excess synthesis if the certificate contains (H_8=9); if the exact certificate excludes it, record that exclusion explicitly in the verifier and manuscript.

## Agent 135’s stronger J72 point-cap route

The Agent 135 projective-pair corollary applies at (m=14), (D\le38\le72), and line cap (14\le16), and would directly give point cap two on both sides. This would remove the separate (b=3,4,5) point-exclusion stage in A104.

One proof obligation should be made explicit in the Agent 135 weighted-blocker argument: it chooses a minimum-mass line through an arbitrary positive point. A sufficient reduction is to pass first to an inclusion-minimal (b)-blocker. This reduction stays in the (18b+k), (0\le k\le9) band because:
- if an external point exists, its 18-line pencil partitions the support and has total mass at least (18b);
- if no external point exists, all 289 points are positive, and (289\ge18b) since the line cap gives (b\le16);
- hence a minimal subblocker has mass (18b+k_0) with (0\le k_0\le k\le9);
- for any positive point in an inclusion-minimal blocker, if all 18 lines through it had mass at least (b+1), removing one copy would preserve (b)-blocking, a contradiction.

The reusable arithmetic and deletion steps are formalized in `sims/CappedPairNumericsAgent28.lean`. If this reduction is already present in Agent 135’s source, the Lean file is an independent explicit record; otherwise it is the needed repair. The discriminant squeeze (16c\le17c+d-r\le2c(d-1)\Rightarrow d\ge9), its (d=9) equality count, and the (b=2) repeated-point numerical contradiction are also checked there. This does not independently verify the full polynomial-ideal, discriminant-multiplicity, mass-170, or mass-187 arguments.

## Dependency map and remaining review

- Low residues: Agent 47/68 profile classifications and the virtual-trajectory/coupling argument; the exact finite profile census is reproducible, but its completeness and the interpolation-to-geometry transfer still need independent reconstruction.
- Unit-free zero pencils and paired classes: Agent 56’s local pencil lemma, Agent 56/31 paired split/quad catalogues, and the A104 normal-incidence reduction. The local pencil lemma’s stated hypotheses (total multiplicity 12, line cap 12, and the pencil moment identities) are distinct from the global (J\le12) budget; the A104 extension must continue to be checked against those exact hypotheses.
- High excess: Agent 57’s residual histograms, A104’s signed-cover transform, and the affine/projective blocking repairs. The (H_8=9) case above is the remaining explicit boundary check.
- Terminal transfer: A70’s marked (J=14) argument, A74’s all-double-rechart bound, A91’s exact marked histogram cuts, and A119’s (J_R>12) lower bound. The numerical interface is now formalized, but these geometric and source-fidelity dependencies are not thereby independently proved.

**Disposition:** retain the A104 candidate as a candidate solution, not internally verified. Do not promote the distinct-solution count. Obtain independent reconstructions of the low-residue coupling, the high-excess signed-cover argument (including the exact (H_8=9) status), and the A70/A74/A91 transfer. Agent 135’s J72 cap is a promising simplification once its blocker minimality reduction and the remaining analytic lemmas receive independent review.
