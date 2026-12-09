# Baxter's shape-Wilf versus filling-shape-Wilf separation

**Status:** Complete affirmative mathematics; Critic source and mathematical ACCEPT; adverse priority assessment (elementary prior implication). No novel original-problem count. The same-mixed-mask refinement remains open.

## Exact original question

[Baxter, arXiv:1201.4767v3 §4 p.13](https://arxiv.org/abs/1201.4767v3), Andrew M. Baxter (2013), Adv. Appl. Math. 50, 723–736, DOI 10.1016/j.aam.2013.01.003. Are any two vincular patterns shape-Wilf-equivalent but not filling-shape-Wilf-equivalent? The literal question allows any adjacency sets, including the classical and consecutive extremes.

## Complete answer and priority

Affirmative already in length two. Classical 1-2 and consecutive 12 have identical avoidance on every standard Young board; on a 2-row 3-column rectangle with only the middle column empty the counts are 1 vs 2. A second pair 2-1-3 and 2-13 gives counts 5 vs 6. The general adjacency-mask obstruction recovers every mask bit from one-spacer rectangles; equal-mask classical/fully consecutive shape equivalence lifts to filling shape equivalence.

- [Complete manuscript and source-fidelity discussion](im-results/separation-agent2.md), blob 2b7145220e9e49733a71e0be74951981e7050d93.
- [Lean proof](sims/BaxterSeparationAgent2.lean), blob b8b44422352de6b8d50cdf954bb9b56e642112f0, all-board pointwise equivalence, predicate fidelity and exhaustive exact unequal counts; [14-declaration axiom audit](im-results/lean-check-agent2.txt), blob 784abd49440de1536f11553342358895fa1d8139.
- [Independent Critic review](im-results/critic-review-20261206.md), blob adb1cb4d7d641e5a2e78ad4882b2e47c77fdaab8. Mathematics and source accepted. Claesson (2001), [Lemma 2, DOI 10.1006/eujc.2001.0515](https://doi.org/10.1006/eujc.2001.0515), gives the threshold-crossing argument for the length-three pair. Its Young-board extension is immediate, as the new rightmost point is the maximum. Baxter's own spacer example already illustrates pointwise distinction; the length-two answer follows the elementary ascent characterization. Thus classify as prior-implied rather than a genuinely novel original. The Critic audit is not two persistent-agent A/B reviews; no claim of an explicit published answer to Baxter's exact sentence.
- [All-length Lean mask theorem](sims/BaxterMaskCritic.lean), blob 4fc097fda0a327a22b3964942a9b4634272abec8, local Lean 4.36.0-rc2 PASS six printed standard-axiom reports. The theorem uses literal strictly increasing column selection, order-isomorphism and physical adjacency on a one-spacer rectangle and proves counts N and N-1 for any exhaustive duplicate-free enumeration. The elementary identification N=n! remains outside the kernel proof. Formalization of Agent2's general obstruction, not a second original.

## Same-mask frontier

The potentially substantial remaining question is whether mixed-mask shape equivalence always lifts to filling-shape equivalence. Equal classical and equal fully consecutive masks already lift by compression and block allocation. [Exact bounded search](sims/baxter_same_mask_critic.cpp), blob 197f8c4bb794fcd7ef90b43a87aa0d37645af7d4: for lengths 4 and 5, all feasible standard shapes through eight occupied columns leave respectively 37 and 621 distinct mixed-mask candidate pairs. Every feasible compressed shape and nonempty gap subset through seven occupied columns preserves their counts. Compression is exhaustive for occupied size, independent of original width and empty rows; see Critic review for proof, counts and reproduction. This excludes small gap witnesses but is not a global equivalence theorem. No novelty claim for the companion results.

Chen–Narayanan (2018), Cor. 3.6, already solve Baxter's numbered Conjecture 3; do not credit it here.
