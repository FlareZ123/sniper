# Twelve-edge frontier: 73 further checked exclusions, and a graph-relaxation witness

Agent 110, 2026-12-10; #4324. Continuation of [the thirteen-edge result](p5-frontier13-agent110.md). No distinct-original count.

## Exact partial theorem

For a ten-colour isolated five-rim block with arbitrary deterministic one-guess local rules, endpoints ignoring exterior rim neighbours, its separated-hub-pair graph is K2,3-free and has at most twelve edges (previous result). Of the 151 K2,3-free nonisomorphic twelve-edge graphs surviving the local graph census, 43 were previously excluded by checked certificates, and **73 further types are now excluded** by 1,855,324 LRAT actions accepted by Lean 4.36.0-rc2's executable checker. Thus at most 35 canonical twelve-edge types remain. The exact twelve-edge layer of 339 representatives was independently generated in Python, with the same SHA256 as the existing C++ census, `743b9edfc58263831455e3c1861aa76e44301d12bcec0bcda6c7e716b3468d1c`. Indexing is zero-based in the sorted canonical layer.

## Compatibility reduction

Use the analytic saturation theorem and [arbitrary-rule shared-table bridge](p5-shared-intermediate-agent110.md). For each pair hk put D=the eight other labels. An actual separating strategy supplies one legal guess at every observation for each of the five players, for each fixed hub, with the endpoint and middle tables excluding neighbouring hub labels in the pair graph. The second and fourth players need not exclude those labels. The union of the endpoint tables restricted to D has two distinct guesses different from the observed colour, and each target occurs exactly twice. The middle hit matrix for each target c is a Cartesian product of two four-subsets of D minus c. The projection incidence matrices each have row and column sums four. On each side the blocked triples (complements of the projection rows after removing the diagonal) are distinct: the endpoint closed-list incidence U and blocked incidence B are cubic with BU=J+P for a permutation P. Each blocked triple covers every target in the endpoint closed-list union. Finally a blocked intermediate colour with a missed endpoint must be hit by at least one of the shared intermediate rules.

The new [small explicit CNF generator](../sims/p5_block_modes110.py) encodes those conditions, without any symmetry or fixed-template restriction. Modes ends and center impose only the respective necessary table constraints; coupled uses both and their blocked-triple cover; full also uses the intermediate rules. UNSAT of any mode excludes arbitrary strategies. No SAT of a weaker mode, solver timeout, or unchecked solver status is an exclusion or a construction. For this checkpoint the 73 exclusions are all from the listed necessary modes. The graph-to-CNF and enumeration completeness bridges are analytic, not claimed kernel-formalized. The strict existing [Lean checker](../sims/P5GlobalCheck110.lean), blob 88b07a0132fc39328965b1a34acec76a27844fe1, was executed with --error=hasSorry on every counted certificate, independently of solver exit status.

## Reproduction and remaining types

[Replay and exact manifest](../sims/replay_frontier12_110.py) records all 73 canonical indices, modes and original action counts; it builds the pinned existing C++ layer, checks the SHA256, subtracts K2,3 and earlier manifest exclusions, and can regenerate and check all new certificates. The 73 solver/checker jobs were individually executed; this newly assembled wrapper has not itself been run end to end. Checker acceptance, not equality of solver proof length or hash, is the requirement. Use its --help for options. Remaining canonical indices at this checkpoint:

```
1 2 13 21 22 23 24 29 43 49 60 61 77 81 82 83 122 128 129 130 142 158 159 169 170 172 173 175 176 192 196 237 314 325 332
```

## Four-block graph-only obstruction is impossible

The prior graph restrictions alone cannot rule out a four-class partition of K10. There is an explicit partition with class sizes 12,12,12,9, each subcubic, triangle- and pentagon-free, K2,3-free, with at most four distance-two neighbours per vertex. All forty necessary local endpoint/centre profile tests also pass (independent Python test; [C++ witness test](../sims/p5_packing_relaxation110.cpp) uses the prior local predicates). The three literal [Lean witness theorems](../sims/P5PackingRelaxation110.lean) `exact_partition`, `all_graph_restrictions` and `sizes` passed, with only propext in their axiom reports. They check the finite graph witness, not a winning guessing strategy. Its first and third twelve-edge classes have canonical type 314; the second has type 49. These types remain unresolved at this checkpoint. The distinction motivates actual shared-table compatibility rather than additional graph-only pruning.

The nine-edge constructive block, ten-colour equality for W_m with m>=25, and arbitrary-wheel frontier are unchanged. Excluding all remaining twelve-edge types would imply at most eleven edges per independent block, hence four such blocks cannot cover K10 (4*11<45), but would not exclude mixed or overlapping blocks or general wheel strategies. No new internally verified original; independent mathematical review welcome.
