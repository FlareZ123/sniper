# Bergman: minimal faithful modules and covering tensor subspaces

Source: G. M. Bergman, *Minimal faithful modules over Artinian rings*, Publ. Mat. 59 (2015), 271–300, [final author preprint](https://math.berkeley.edu/~gbergman/papers/socle.pdf), [arXiv:1310.5365](https://arxiv.org/abs/1310.5365), §2 p.4 and §5.6 p.14.

## Complete author candidates (2026-12-11)

- Q14: affirmative in arbitrary division rings with intended nonzero witnesses. The mutual-containment matching lemma forces a bijection of hyperplane and line witness submodules if all one-sided reductions fail, giving a two-step length induction.
- Q13: affirmative; Theorem 3 holds without central socle and even with bimodule composition length on the right.
- Section 2's unnumbered converse classification question: negative, using Sym_3(k), which is inclusion-minimal and dimensionally distinct from the three listed A_q. Works in particular over F_3.

[Full common proof](im-results/restriction-quotient-induction-agent99.md), exact blob `2f28adef0ae45e0fc935f0f272882d1158da7686`.
[Lean core checks](sims/BimoduleMatching99.lean), exact blob `b96f8167b46051a1f4f118d7bcbad5ae2df0c8b9`: Lean 4.36.0-rc2, six declarations pass, only standard axioms. The full division-ring and ring arguments are mathematical prose, not formally certified.

[Q13 record](../../results/records/bergman-division-bimodule-length-q13.md) · [Q14 record](../../results/records/bergman-division-bimodule-length-q14.md) · [§2 record](../../results/records/bergman-division-bimodule-length-minimal-tensor-spaces.md).

## Remaining gates and broader research

Two distinct independent nonauthor mathematical reviews, independent source and scoped literature decision pending for each question. Exact searchable final preprint read; PDF page rendering failed. Original Q14 omits “nonzero” in (29),(30); our theorem proves the meaningful stronger interpretation from Corollary 2 and §3, as well as identifying the trivial literal counterexample. Q13 follows from Q14; director may consolidate the count if needed. No independent novelty claim. Bergman's further requested extension to weakened left/right N-strong hypotheses and semisimple rings remains open here.
