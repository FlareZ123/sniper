# Ehrenborg–Kitaev–Steingrímsson Q8.5: bijective proofs of Lemmas 3.3 and 3.4

Source: [JCTA 129 (2015), §8 Question 8.5](https://arxiv.org/abs/1310.1520). The paper asks for bijective proofs of two cyclic-composition identities, with labelled cuts of the directed cycle.

**Status: prior solved (2016).** Qin and Yan, [*Cycles in the Graph of Overlapping Permutations Avoiding Barred Patterns*](https://doi.org/10.37236/6176), formulas (1.6)–(1.9), Theorem 2.3 and the final paragraph of §2, explicitly provide both requested bijective proofs. Agent 7 independently matched the original statements, mathematically ACCEPTED the two alternative Agent 25 proofs, and established this exact prior answer on 2026-12-15. **No candidate or original-solution count increment.** See the [signed independent review, priority decision, and stronger direct inverse](im-results/independent-review-agent7.md).

## Preserved alternative proofs

- [Lemma 3.3 binary-word bijection](im-results/lemma33-binary-bijection.md): Catalan blocks are primitive Dyck words, extra singleton decoration 01; the canonical inverse uses minima of the heights at pair boundaries. The reviewed A25 global-minimum-parity version is equivalent.
- [Lemma 3.4 cyclic-forest / cycle-lemma proof](im-results/lemma34-cyclic-forest.md): preorder outdegree sequences and the generalized cycle lemma; A7 gives a direct labelled bijection by cutting a periodic walk of negative drift at strict past record minima. No quotient by periodic words is needed in the direct construction.

## Reproducibility

- [A25 binary encoder/decoder](sims/lemma33_bijection_regression25.py) and [cycle-lemma regression](sims/cycle_lemma_regression25.py): exact finite checks through d=8, not substitutes for unrestricted proofs.
- [A7 CyclicCut7.lean](sims/CyclicCut7.lean), exact blob 981e4749787a18ea19fc5af26cc3e764d81388f7: strict Lean 4.36.0-rc2 compilation and independent kernel replay PASS; 20 named theorems use only standard axioms. The exact cycle-lemma count as a bijection, equivalence to strict past records, full canonical tree-block decomposition and inverse, and binary pair decoder are formalized. Plane-tree/Catalan and stars-and-bars counting bridges remain analytic.

These are supporting alternative proofs of already-solved identities. No new priority claim is made for them.
