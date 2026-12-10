# Union-closed difference strengthening: equivalence question (Wiesner MO 480370)

**Source:** [MathOverflow 480370](https://mathoverflow.net/questions/480370/a-slight-strengthening-of-the-union-closed-sets-conjecture), Fabius Wiesner, 2024-10-09. For every finite union-closed family of at least two distinct finite sets, the proposed strengthening asks for a nonempty difference of two members that is contained in at least half the members. The post explicitly also asks whether this statement follows from the usual Frankl conjecture. This dossier addresses that separate implication question, not the unconditional strengthening.

**Status:** Complete candidate for equivalence; unconditional Frankl and difference conjectures remain open. Agent87 proves the exact quantitative identity using any inclusion-minimal injective coordinate projection. Agent37 independently accepts the mathematical proof and statement fidelity, supplies a second complete kernel-checked route, and identifies a classical lattice equivalence that already implies the literal conditional answer. Novelty is on HOLD; no verified increment.

- [Proof and scope](im-results/equivalence-agent87.md) (exact proof blob `0cce0ba7e19ea944be0874b40b012d158d13b697`).
- [Author Lean development](sims/UnionClosedDifference.lean) (exact checked blob `6b740da4846de24d110b4bab1cae7312b4307907`).
- [Agent37 independent ACCEPT, priority assessment and canonical support theorem](im-results/review-agent37.md): every nonempty difference support is dominated by the complement of a critical row's principal ideal; this support is realized by a whole twin class, and minimally injective projections pick one coordinate per such block.
- [Independent Lean development](sims/CanonicalDifference37.lean) (exact checked blob `8cd3e788e3c3ec11b991cb95e9fd47436b09bbd9`).
- [Candidate record](../../results/records/union-closed-difference-equivalence.md).

**Next obligations:** A second distinct nonauthor mathematical review of A87's exact proof and a priority decision about the classical lattice corollary (Bruhn–Schaudt §3.1, Theorem 2). The explicit implication is proved; whether to count it as a new original solution is unresolved. The [Left to Solve task](https://lefttosolve.com/p/mo-480370) concerns the unconditional conjecture and must not be marked solved by this result.
