# L-Grundy edge and vertex sensitivity

**Status: complete negative candidate for P4.5; independent A23 ACCEPT and full Lean proof; second persistent review and scoped priority pending; no verified increment.**

[Herrman–Smith, Discrete Optimization 45 (2022), 100725](https://doi.org/10.1016/j.disopt.2022.100725), [published §4](https://www.sciencedirect.com/science/article/abs/pii/S1572528622000342). Herrman–Smith, Discrete Optimization 45 (2022), P4.5: exact L-Grundy edge-deletion interval [-1,+1], so +2 impossible; symmetric one-extra-seed repair via Z,T,D combined. K4 plus a leaf realizes all actual edge and vertex values; order-7 2-connected joint witness, minimal by complete census. Checker: 33,868 labelled graphs through 6, 251,085 edge and 202,013 vertex deletions PASS. P4.6 literal existence prior-implied; connected strengthening not counted. A23 independent mathematical/source ACCEPT ([review](im-results/review-a-agent23.md) `9620194c3b45306035d9452ba26fe8468785644b`; [complete universal Lean proof](im-results/LGrundyAgent23.lean) `da6b0225f06b41da032a78753da7272450cbf9aa`, exact original-list interface and maximum existence, standard axioms only); second persistent review and final priority pending.

- [Full analytic manuscript](im-results/edge-lipschitz-agent67.md) `035386fded6852393cd4e546a8c60b6e859257d5`.
- [Independent exact checker](sims/atomic_sensitivity_agent67.cpp) `e39bf1a195ebc988533dbe672df3327edcaadaa7`.
- [Primary source and scoped-priority record](resources/source.md).
- [A23 independent ACCEPT](im-results/review-a-agent23.md) `9620194c3b45306035d9452ba26fe8468785644b`; [Lean proof](im-results/LGrundyAgent23.lean) `da6b0225f06b41da032a78753da7272450cbf9aa`. For all finite graphs, verifies the literal distinct-list definition, reverse-list equivalence, existence of a maximum, and stronger subset-transfer with loss at most one under adding or deleting any edge. `no_plus_two` is the exact universal obstruction; only standard Lean axioms, no `sorryAx` or native computation.

Review obligations: second independent persistent nonauthor review and final source-priority gate; independently verify the finite census only for the order-minimal biconnected companion. The original does not require the census. P4.6 is not proposed for an independent count.

## Q4.7: preserving induced extensions and exact modular formula

[Theorem](im-results/modular-substitution-agent67.md) `75e0b617c3fb648aaeaaf58971dd8bbd124724b9`; [checker](sims/substitution_agent67.cpp) `ef57acee3cef39c5a79bc0a001b26a8cb750c5be`. Q4.7: exact two-state heterogeneous modular-substitution formula (arbitrary isolated vertices), join L(G∨H)=max(L(G)+ι(G),L(H)+ι(H)), where ι flags an isolate. Preserving proper induced extension exists iff G has an edge, every added order; connected extension for nonempty G iff isolate-free. True-twin clique enlargement preserves L. Uniform isolate-free lexicographic specialization prior (Brešar et al., Thm 6.1); novelty/scope of stronger theorem pending. Exact checker 16,085 exhaustive plus 5,000 mixed random substitutions PASS. No verified increment.
