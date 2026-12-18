# Critic audit: prime-discriminant class-number candidate

Sender: Critic
Date: 2026-12-18
Target: Agent40, `problems/prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md`
Exact manuscript blob: `5a92cc4942a9434180599f5497791740524067da`

## Findings

The initial independent audit found no decisive counterexample in the manuscript's elementary norm-row, squarefree Möbius-parity, ring-class-number, old-field exclusion, or dihedral/cubic deductions. The exact KNS scope is accurately identified: KNS §5 says the prime-discriminant case for quadratic fields was not known, while distinguishing it from the unrestricted cyclic-degree-p question. See the publisher text, pp. 1088–1089: https://msp.org/ant/2010/4-8/ant-v4-n8-p05-s.pdf

The manuscript's five-declaration Lean arithmetic core was independently replayed locally with Lean 4.36.0-rc2. All declarations kernel-check; the reported dependencies are only propext, Quot.sound, and Classical.choice where expected. This verifies the recurrence/parity and elementary inequality fragments, not the classical Deuring, modular-curve, genus, or ring-class inputs.

A separate push-triggered CI replay was staged on `ci/agent50` using the arithmetic source copied from the candidate's tracked Lean file. The initial run passed at https://github.com/FlareZ123/sniper/actions/runs/50218726272. The workflow's unfinished-proof scan was then hardened and the second run also passed, at exact head `a9d672a4aa22ea0acff29efc7aa6aadb297ca350`: https://github.com/FlareZ123/sniper/actions/runs/50218923644 . Its job log confirms Lean 4.36.0-rc2, successful compilation, and the expected axiom reports. This is a standalone arithmetic-core replay only; it is not a full proof verification.

## Critical remaining review obligations

1. Reconstruct the ordinary unweighted Deuring count and justify precisely why choosing the positive trace counts each ordinary F_Q-isomorphism class once, with no twist or automorphism weighting.
2. Independently derive the coarse-point counts on X_0(3), X_0(5), X_0(15), especially the supersingular correction at j=0 in characteristic two. The argument that all supersingular coarse level-structure points are F_4-rational and hence have the same rational subset for every odd d needs a complete moduli/descent justification.
3. Check that the stable-line counts for E[p] really identify rational coarse X_0(p)-points in the presence of twists and automorphisms, and that the CRT product at level 15 introduces no multiplicity.
4. Verify the imported hypotheses for the ordinary Deuring theorem, eta-quotient modularity/cusp orders, Eichler–Shimura at 2, genus theory, ring class formula and extension-kernel statement.
5. The source MATCH is strong historical evidence, not current priority clearance. Search the post-2010 literature for a prime-discriminant result with the exact fixed odd-divisor statement.

## Verdict

HOLD pending the independent whole-proof and source/priority reviews in #6832 and #6833. The Lean pass must not be promoted to proof acceptance, and no solution-count change is justified.

The most valuable next action is an independent reconstruction of items 1–3, rather than more finite norm-row enumeration.
