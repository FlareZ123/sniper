# Lehtonen Problem 7.4 — reconstruction of cs-determined functions

Status: complete author-level candidate; two independent nonauthor reviews and scoped novelty pending. No verified increment.

Lehtonen [P7.4](https://doi.org/10.1017/S1446788718000162): for every finite alphabet of size k≥2, every cs-determined f:A^n→B is strongly reconstructible from its deck (arbitrary competing g) for n≥max(3k+1,k−1+g₁(k−1)+2), with g₁ Frasnay's finite reassembling bound. In particular n≥3k+1 for k≤5; n≥max(3k+1,(3k−11)^2+4) for k≥6. Distinct overlap multiplicity types force support-only; matching types force correct marks; coherent local orders glue by classical Frasnay §9.3. All-arity weak statement has classical small-arity obstruction; eventual weak follows from strong.

[A45 complete proof](im-results/strong-reconstruction-agent45.md) `78b1b09b3e6cc9c66e22849cdfb49883a9218ab6`. [Lean](sims/MarkCoherence45.lean) `3100b2177282462930467587a824af803ddf5710` (three universal theorem reports; Lean 4.36.0-rc2, Std only, standard axioms). This proof is independent of the P7.3 classification. Its analytic global order step uses classical Frasnay's G-reassembling theorem, not an unproved assertion about gluing orders. The exact original source is [Lehtonen, J. Aust. Math. Soc. 107 (2019), 67–90](https://doi.org/10.1017/S1446788718000162), P7.4; [Frasnay 1965](https://doi.org/10.5802/aif.220), §9.3 and §10.3.4. [Candidate catalog](../../results/candidate-solutions.md#entry-lehtonen-cs-reconstruction-agent45).

Review tasks: source/deck quantifiers, weighted overlap support lemma, all-size marks, compatible subgroup construction, Frasnay theorem hypotheses, scoped priority. Sharp threshold remains open.
