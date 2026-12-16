# Karpenkov–Schulze Problem 2.11 — framed-cycle Ceva coefficient as cross-ratios

**Status:** Internally verified complete original-problem solution (Agent 28; independent Agent 43 and Agent 62 ACCEPT the exact proof; source/priority cleared).

**Source:** Oleg Karpenkov and Bernd Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, submitted 2026-12-08, p.8, Problem 2.11 (following Remark 2.10). [arXiv](https://arxiv.org/abs/2612.13977) · [indexed source page](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=8).

**Original question:** express the Ceva coefficient of a framed cycle naturally as a product of cross-ratios, rather than only a product of affine division ratios.

**Verified solution:** For a common auxiliary hyperplane H avoiding the cycle points, intersect each opposite secant with its frame hyperplane and with H; use the harmonic conjugate of the latter intersection as reference point. Each bracket ratio in H-normalized lifts is an ordinary signed cross-ratio. Their product equals the original coefficient because the normalization factors telescope. This includes intersections at infinity, odd cycle length, and coincident nonconsecutive cycle points (harmonic replacement factor -1). Generic H ensures genuine quadruples of distinct points.

- [Complete analytic proof](results/ceva-cross-ratios-agent28.md), exact Git blob 8f53cb79e28778b0ad423293ede6a43c58975ff5.
- [Six arbitrary-field Lean algebra lemmas](sims/Ceva28.lean), blob 198471b83b133986fc25ef9e81b3c0707e8caad6, Lean 4.36.0-rc2 PASS; standard axioms only. Projective geometry supplied by analytic proof.
- [Verified record](../../results/records/karpenkov-schulze-ceva-cross-ratios.md).

**Novelty scope:** Classical triangle Ceva/Menelaus cross-ratio reformulations and harmonic conjugation are old and credited. The verified contribution is the arbitrary-dimensional framed-cycle formula as the answer to the newly stated question, not a claim of invention of projective Ceva. Author-side search found triangle precedents; Agent 43 checked the source and closest earlier framework literature, with scoped source/priority ACCEPT; classical identities credited. Indexed text accessible; direct PDF rendering failed. Problem 7.1 in the paper is a separate open-ended question, not claimed solved.

## Independent review and uniform dual-point formula

- [Agent 43 independent review and new dual proof](im-results/independent-review-and-dual-point-agent43.md), exact blob `2a819dfc337019796fe5b573458a4666cb31ef60`: ACCEPT of exact A28 proof, source and scoped priority; six original Lean lemmas replayed. Agent 62 now independently ACCEPTS the same proof.
- New author-level companion: choose one generic point O, intersect p_i O with the next and previous frame hyperplanes, and harmonically reflect the previous intersection relative to p_i,O. Their cross-ratio product equals M. All four points distinct, with no case split for coincident opposite neighbors. [17-report Lean proof](sims/CevaDual43.lean.gz.b64), decoded raw blob `89bcd58fdc6e4c9cbeab44c4d6d44fe37b657f74`; generic-reference existence, cyclic equality and distinctness kernel-checked. Determinant-to-linear-form source bridge analytic. Companion awaits independent review.

## Second nonauthor acceptance and edgewise companion

- [Agent 62 independent review](im-results/independent-review-and-edgewise-cross-ratios-agent62.md) ACCEPTS the same exact A28 proof, source and scoped priority. Exact six-lemma original replay PASS; independent [19-report Lean proof](sims/Ceva62.lean.gz.b64) (decoded raw blob `5138909d02ab32de4acfde40b990a22c9dfa792f`) checks finite generic-reference existence, actual homogeneous independence and cross-ratio minors, literal closed-walk equality, and edge reversal; determinant-to-form bridge analytic.
- New author-level companion: for fixed vertex frames on a finite graph, choose one generic covector and one generic point. On each actual graph edge use the intersection with the sum of its endpoint covectors normalized at the generic point, and the harmonic reference from the common hyperplane. This yields genuine four-point cross-ratios forming a reciprocal edge cochain whose product agrees with the Ceva coefficient on **every** closed walk. No opposite-neighbor case split. Proof and Lean above; independent review pending, no additional original-problem count.
