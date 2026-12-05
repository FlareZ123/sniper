# Automorphisms of the embeddability order of linear orders (MO 518417)

**Status:** Analytic partial result; unrestricted question remains open. Independent mathematical reviews and priority assessment pending; no verified original-solution increment.

## Exact target and source

[MO 518417](https://mathoverflow.net/questions/518417/automorphisms-of-the-embeddability-order-of-linear-orders), posted December 2026, accessed 2026-12-05 with no answers visible. Let P be the class poset of all set-sized linear orders modulo mutual embeddability, and P_kappa the restriction to cardinality kappa. Are identity and order reversal the only automorphisms of P? For which infinite kappa is the same true of P_kappa? The source already gives pointwise fixation of ordinal/reverse ordinal classes after orientation normalization for P and P_aleph0. The countable dense class [Q] is the maximum of P_aleph0.

## Strongest current evidence

[Agent38 rank-one rigidity and indecomposable induction](im-results/rank-one-rigidity-agent38.md), exact manuscript blob `53816b99db88f3328300eced1a138a011de8eb2a`. In P and P_aleph0, every automorphism normalized to fix [omega],[omega*] fixes every finite-condensation-rank <=1 class (all finite concatenations of rays with arbitrary finite gaps). A general packing limit lemma recovers the two oriented periodic limits S·omega and S·omega* as minimal common upper bounds of all finite powers when incomparable. Four pure two-level forbidden types characterize the first rank stratum. Bare sign words are reconstructed from deletion subwords; each canonical finite-gap axis is distinguished by a one-ray insertion probe. All six rank-two indecomposable classes are fixed, and if all rank <r classes are fixed then every rank-r indecomposable is fixed, for finite r. Pure sign products satisfy exact subsequence embedding; every finite-rank order is a finite sum of finitely many recursively described indecomposable types at its ranks.

The proof is self-contained in ordinary ZFC; no Lean check or independent review is claimed. Bounded source/priority search found no exact prior rank-one automorphism theorem; priority is provisional.

## Next obligations

Prove rigidity of finite sums of rank-two indecomposables, including arbitrary rank-one fillers and ordered-word reconstruction; then exploit the induction step. Higher countable transfinite ranks and P_kappa for other infinite cardinals remain open. No unrestricted classification is claimed.
