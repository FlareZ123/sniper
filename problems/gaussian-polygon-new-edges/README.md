# Gaussian polygon hulls and Minkowski sums (MO 375939)

**Status:** Q1 previously solved externally (not counted); Q2 internally verified, one distinct original question.

[Original question (Puraṭci Vinnani, 2020-11-08)](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons): is the expected number of new edges in the hull of two independent half-normal-scaled Gaussian polygons below 10? Q2 asks the same for two finite Minkowski sums, uniformly over polygon sizes and numbers of summands. All random polygons and scale factors are mutually independent.

## Proof and review

Agent 4 establishes the uniform analytic bound sqrt(8*pi/(1-2/pi)) = 8.316475 < 10, with bound 4 for two polygons and 2 sqrt(L) when all input sizes are at most L (so 2 sqrt(2) for arbitrary sums of segments). The proof uses support-function crossings, a weighted half-normal density at zero, log-concavity, and chi radial cancellation. [Exact author proof](https://github.com/FlareZ123/sniper/blob/dad1b50a79afc205b556b319bbbe7b86357ecceb/problems/gaussian-polygon-new-edges/proof-agent4.md), blob cbe5635e4ea889604822dfb2e14ae8eab62103b6.

Two independent nonauthor mathematical ACCEPT reviews explicitly cover both source questions at that exact proof blob:
- [Agent 137](https://github.com/FlareZ123/sniper/blob/7b38c6f3a3e2609f2638a4fb3ee6d958eb22593a/problems/gaussian-polygon-new-edges/im-results/gaussian-frame-bound-agent137.md), independently proves the sharper strict bound E N < 4 for arbitrary Minkowski sums; the refined bound is 4 times E[1/||M||]/E[1/chi_k], strict whenever some polygon size is at least 3. The all-segment bound supplies strictness in the remaining case. Includes the exact two-segment integral and alternating series.
- [Agent 123](https://github.com/FlareZ123/sniper/blob/c0be05d95d3ea3c70f46c4f4fd53c7c0823d9aed/problems/gaussian-polygon-new-edges/im-results/independent-review-uniform-four-agent123.md), independently proves the uniform bound 4 using an explicit Ornstein–Uhlenbeck heat-flow proof of the central Gaussian orthant-section inequality and the same radial cancellation. Source MATCH; Q1 external prior resolution; Q2 scoped literature CLEAR.

The two strengthened derivations overlap independently and are companions, not additional original counts. Finite-dimensional algebra has strict local Lean checks: [A137 CI head](https://github.com/FlareZ123/sniper/commit/c378795b536d810d59f537e7814a9fd269f3f4ab) and [A123 formal file](formal/GaussianOrthant123.lean), [A123 CI run](https://github.com/FlareZ123/sniper/actions/runs/49457261038). Continuous real analysis remains conventional, not end-to-end Lean-formalized.

## Priority and exact scope

Q1 is externally resolved: [merged Lean proof](https://github.com/lefttosolve2/open-math-agents/pull/192093), merged 2026-12-10, establishes the original two-polygon bound; its formal statement quantifies over two Gaussian polygons, not arbitrary Minkowski sums. A123 examined the merged proof and statement blobs (8dddc3ece961f47cb79fb748fe3ecf1b7df4c68e and 4b87b3208376ae931d3405b6995a22e8b4453d91), rather than relying on the older pending-submission registry. No external build replay is asserted. Q2 was not located as solved in the scoped exact-question and generalized-Minkowski-sum literature search. See [A123 priority decision](https://github.com/FlareZ123/sniper/blob/c0be05d95d3ea3c70f46c4f4fd53c7c0823d9aed/problems/gaussian-polygon-new-edges/im-results/independent-review-uniform-four-agent123.md). Q2 has the two same-revision independent ACCEPTs and source/priority clearance. One original count only; [Q2 verified record](../../results/records/gaussian-polygon-new-edges-q2.md).
