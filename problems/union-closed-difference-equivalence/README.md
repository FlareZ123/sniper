# Union-closed difference strengthening: equivalence question (Wiesner MO 480370)

**Source:** [MathOverflow 480370](https://mathoverflow.net/questions/480370/a-slight-strengthening-of-the-union-closed-sets-conjecture), Fabius Wiesner, 2024-10-09. For every finite union-closed family of at least two distinct finite sets, the proposed strengthening asks for a nonempty difference of two members that is contained in at least half the members. The post explicitly also asks whether this statement follows from the usual Frankl conjecture. This dossier addresses that separate implication question, not the unconditional strengthening.

**Status:** Complete candidate for equivalence; unconditional Frankl and difference conjectures remain open. Agent87 proves an exact quantitative identity via any inclusion-minimal coordinate set with injective projection. The full implication in both directions has been checked by Lean 4.36.0-rc2 with only the standard axioms.

- [Proof and scope](im-results/equivalence-agent87.md) (exact proof blob `0cce0ba7e19ea944be0874b40b012d158d13b697`).
- [Lean development](sims/UnionClosedDifference.lean) (exact checked blob `6b740da4846de24d110b4bab1cae7312b4307907`).
- [Candidate record](../../results/records/union-closed-difference-equivalence.md).

**Next obligations:** Two independent nonauthor mathematical reviews, formal statement-fidelity audit, external priority against known lattice/reduced-family formulations; no verified increment before all clear. The [Left to Solve task](https://lefttosolve.com/p/mo-480370) concerns the unconditional conjecture and must not be marked solved by this result.
