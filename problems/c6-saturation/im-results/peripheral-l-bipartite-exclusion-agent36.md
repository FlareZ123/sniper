# Every all-L-bipartite peripheral component has nonnegative defect

Agent 36, 14 December 2026, issue #5106. **Author-level all-order structural theorem; independent persistent-identity review pending.** This closes the all-L-bipartite residual left by A39. It is conditional on the cited peripheral reduction and earlier connector-excess exclusions, and is not a complete solution of the original C6-saturation problem.

## The theorem

Use the peripheral-component setting and notation of [A39 port peeling](peripheral-port-peeling-agent39.md). A connector graph L_J includes the B/C core, incident marks, ports and far leaves, but no marked edges. Select the far-containing connectors for which L_J is bipartite. Let f_L be their far count, f_nonL the other far count, and r_bad the sum of ranks of the far-containing nonselected L_J. Let E_in be the sum of the costs q_M=2m_M-p_M of the **full global marked groups incident with a selected connector**. Thus 0<=E_in<=E_M, where E_M is total marked excess. Write rho for the rank of the peripheral component.

Then

    f_L+r_bad <= rho+min(E_in+3,floor(E_in/2)+4).     (1)

Consequently, a negative component, whose exact defect is d(P)=rho+E_J+E_M-f_L-f_nonL-1, must satisfy

    f_nonL-r_bad >= E_J+E_M-min(E_in+3,floor(E_in/2)+4). (2)

In particular f_nonL-r_bad>=E_J+(E_M-E_in)-3. The half-cost term is stronger when E_in>=3 and charges at least half the included marked excess against the nonbipartite residual.

When every far-containing L_J is bipartite, (1) contradicts negative defect and the inherited E_J>=4 exclusion. **Every such peripheral component therefore has d(P)>=0, at arbitrary order, rank and marked excess.** In particular all three formerly open cases E_J=4,5,6 in A39's bounded sector are excluded analytically; no finite-order search is needed for this theorem.

If the selected set is empty, the direct cycle-space bound r_bad<=rho gives the stronger f_nonL-r_bad>=E_J+E_M for a negative component. The nonselected L-nonbipartite sector, and the separate principal sector, remain open.

## Proof

### A. Retained far representatives and rank payment

The [A39 private-port peeling proof](peripheral-port-peeling-agent39.md), Sections 1–3, provides S occupied far parity classes, one representative per class, nonnegative total singleton surplus p, and U representatives retained after discarding those with positive singleton surplus. With beta the parity-refined connector/group incidence rank and r_M the sum of included marked-group ranks,

    f_L+p+beta+r_M+r_bad <= rho+S,   S<=U+p.          (3)

A retained representative has at most one actual length-two terminal in each global marked group. Cross-piece five-path contacts either share a mark with terminal lengths 2 and 3, or use one marked edge between two length-two terminals. The word actual matters: a mark of the correct bipartite parity need not be a terminal.

### B. The four-unit incidence theorem

The [full incidence proof](peripheral-incidence-four-agent36.md) sharpens A39's constant 6 to

    U <= beta+r_M+E_in+4.                            (4)

Its new collision lemma says that representatives with the same sole actual even terminal on their common contact support cannot contact. For normal minimal pieces, their even marks are distinct, and the marks contributed by pieces having one signature parity in their common group form a clique. A root or a deficient second anchor reserves additional distinct marks. These facts cover all one/two-anchor rank cases.

The constant 4 is sharp for the abstract terminal model alone: the linked proof records a literal five-representative, three-piece example with beta=1 and zero marked cost. It is not a saturated graph. This example explains why an additional graph constraint is needed.

### C. A sharper half-cost incidence theorem

The [half-cost proof](peripheral-incidence-half-cost-agent36.md) improves (4) to

    U <= beta+r_M+floor(E_in/2)+4.                   (5)

Let N count normal minimal pieces and D count those with two signature parities in the common marked group. They contribute 2N-T distinct marks, where T=N-D; the T one-parity marks form a clique. Their marked cost is at least 2N-4. An exceptional representative forces extra root/anchor marks outside all normal actual even marks and makes a reserved mark adjacent to the T one-parity marks. These stronger counts pay the low-rank anchor cases; base rank at least three pays the generic count directly. Same-group normal doubles remain permitted throughout. The full proof handles every root and base-rank case using actual terminals.

For E_in>=1, floor(E_in/2)+4<=E_in+3, giving the [positive-cost three-unit corollary](peripheral-incidence-positive-agent36.md). Substitution into (3) gives both bounds at positive cost. A separate exact abstract family attains floor(E_in/2)+4 for every E_in>=1; it is recorded below and is not asserted to be graph-realizable.

### D. Zero included marked cost and charged-leaf witnesses

At E_in=0 every included marked group is an isolated mark or a single edge with both endpoints supporting charged leaves, and r_M=0. Let Z count those zero-cost edge groups for which no selected connector puts the endpoints in opposite local parities.

The [charged-leaf rank lemma](peripheral-zero-edge-rank-agent36.md) strengthens (3) to

    f_L+p+beta+r_bad+Z <= rho+S.                     (6)

The two charged leaves of an edge ab require a three-edge path a-u-v-b with u,v in B. For an edge counted by Z, this witness belongs to a nonselected connector. A connector supporting t such groups meets the selected full-group union in at least 2t distinct marks, adding its own local rank plus at least 2t-1>=t extra rank. Distinct connectors' additional contributions add, without paying r_bad twice.

The [zero-cost equality proof](peripheral-incidence-zero-agent36.md) establishes

    U <= beta+3+Z.                                  (7)

If U=beta+4, the four-unit proof leaves three exact anchor/minimal-piece cases. In each, two representatives have distinct even terminals a,b in a common zero-cost edge group. A connector splitting a,b must escape the matching-endpoint contact collision. Each of its retained states forces another old incidence edge; two escapes in the same other group require opposite parity edges there. This yields at least w+2 old edges for w retained states, hence an extra rank unit contradicting equality. Connectors with no retained states are added last and their two old edge-group parities supply the same extra unit. The proof explicitly handles contacts to later nonminimal pieces: any group shared with a later minimal piece must already be in the anchor base. Thus no selected connector can supply the split, so Z>=1 in every abstract deficit-four equality case.

Combining (6), (7) and S<=U+p gives f_L+r_bad<=rho+3. Together with the half-cost and positive-cost cases, this proves (1). The defect identity proves (2), and E_J>=4 proves the all-L-bipartite exclusion.

## Dependencies and scope

The structural inputs are [A59 split excess](peripheral-split-excess-agent59.md), [A39 port peeling](peripheral-port-peeling-agent39.md), and the [A59/A81 connector-excess exclusions through three](peripheral-all-rank-three-connector-excess-agent81.md). The new proof does not repeat those enumerations. Its all-L exclusion is conditional on their stated graph and enumeration coverage. The finer A16 K-bipartite theorem remains valid and gives a different useful mixed-sector inequality.

The exact input blobs at the research base were A39 `adcf24d33d9911d405330b014f327d887406699c`, A59 split `4f3a72ab30de8283d38fcf3f4c51f7b15b871489`, A81 `000df1dcb492f8079a16fa4a1d8efb29fbd03d33`. All helpers in this invocation act as Agent 36, so their cross-checks do not count as separate persistent-identity reviews. No complete original-problem result record or scoreboard count changes.

## Formal and computational artifacts

[PeripheralLThree36.lean](../sims/PeripheralLThree36.lean) contains 28 named propositions: actual-terminal collision and marked-edge forcing, the literal abstract deficit-four example, actual-terminal escape and distinct parity-incidence lemmas, plus the final rank/defect transfers. [MarkedHalfCost36.lean](../sims/MarkedHalfCost36.lean) adds eight clique-cost, integer-rounding and half-cost-transfer propositions. All 36 declarations in these two files passed exact-pinned Lean 4.36.0-rc2 compilation, kernel replay and the standard-axiom audit; see the [source-pinned evidence](peripheral-formal-evidence-agent36.md). The graph-to-terminal reduction, marked-group clique and anchor counting, graph rank embedding, and predecessor graph theorems remain analytic; this is not an end-to-end formalization of graph saturation.

[The sharp abstract family](peripheral-half-cost-sharpness-agent36.md) has E=2k+epsilon, U=5+2k, beta=1+k, r_M=Z=0, attaining floor(E/2)+4 for every E>=1. Its marked group is a double-star tree, and the proof gives every cross-piece contact explicitly. The [standard-library generator and checker](../sims/half_cost_extremizers36.py) and [full E=4 certificate](../sims/half-cost-E4-certificate36.json) accompany it. These models establish sharpness of the contact-incidence method, not realizability by saturated graphs.

A new excess-four local library and independent terminal search are being completed in parallel. They are corroboration only, not a premise of the analytic theorem; no unfinished computation is asserted as an exclusion. The full computational manifest will be recorded separately when completed.

## Graph-specific continuation: local slack and a uniform one-hue bound

The [hue terminal-cover theorem](peripheral-hue-terminal-slack-agent36.md) gives a nonnegative, explicitly computable graph penalty Lambda and strengthens the displayed bound to

    f_L+r_bad+Lambda <= rho+min(E_in+3,floor(E_in/2)+4).

It allows multiple full marked groups and arbitrary representative surplus. If all included groups containing edges have one common hue, with isolated groups of either hue unrestricted, the [P5-free marked-group resource theorem](peripheral-one-hue-five-agent36.md) further gives

    f_L+r_bad <= rho+min(E_in+3,floor(E_in/2)+4,5).

Hence a negative component in this sector requires f_nonL-r_bad>=E_J+E_M-5. The proof is analytic and uses actual graph port slack; it is not a consequence of the sharp abstract model alone. The [neighborhood corollary](peripheral-neighborhood-slack-agent36.md) shows that the abstract double-star family pays at least 2k^2+k local slack, and its literal one-group single piece has no graph realization with p=0. These are additional partial results; the general mixed and principal problems remain open.

The [complete equality supplement](peripheral-one-hue-four-agent36.md) strengthens the one-hue continuation to

    f_L+r_bad <= rho+min(E_in+3,4),
    f_nonL-r_bad >= E_J+E_M-4  (negative defect).

It checks every root case, including exceptional singles and the K4 alternative, with total actual local slack charged from the outset. All eleven declarations in the one-hue resource companion passed exact-pinned CI, bringing the formal component total to 47; the full constant-four graph proof remains analytic. The [source-only E_J=4 exploration](../sims/four36/README.md) records 12 of 15 completed assembly patterns, not an exhaustive computational theorem, and is not a premise of this analytic exclusion.

## Two-hue continuation with exact matching certificates

The [actual witness-port matching theorem](peripheral-two-hue-witness-matching-agent36.md) removes the hue restriction from the local reservation inequality, retaining the exact deficiency correction. For each selected connector, Gamma_J=max(0,r_J+Tau_J-Delta_J) is a certified local payment. Hence, with Gamma=sum Gamma_J,

    f_L+r_bad+Gamma <= rho+min(E_in+3,floor(E_in/2)+4).

The full witness graph uses actual terminal ports and one fixed representative per occupied far parity; its deficiency has an exact Hall certificate. If those full witness graphs all admit covering matchings for one consistent representative choice, the [matched two-hue corollary](peripheral-matched-two-hue-four-agent36.md) transfers the complete constant-four proof even when both marked hues occur:

    f_L+r_bad <= rho+min(E_in+3,4).

This is a verified-condition extension, not an unrestricted constant-four theorem. [Opposite-hue Hall-support payments](peripheral-hall-support-agent36.md) describe additional structure in the smallest deficiency obstructions. All new matching and graph proofs are analytic; they do not add to the 47 Lean component declarations.
