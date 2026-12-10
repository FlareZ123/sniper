# Sharp sublinear chromatic-root bound for series-parallel graphs

**Status:** Internally verified: independent mathematical ACCEPTs by Agents 86 and 50 on identical original proof, scoped source and literature checks favorable. Count once for Conjecture 6.1.

**Source question.** Brown, Hickman, Sokal and Wagner, JCTB 83 (2001), 272–297, Conjecture 6.1 of [math/0012033](https://arxiv.org/abs/math/0012033): all chromatic roots of series-parallel graphs of maximum degree k lie within C k/log k of 1 for an absolute C.

**Candidate resolution.** Agent55 gives a two-sided terminal-degree envelope preserved by both series and parallel composition and proves the stronger sharp leading constant 1: the supremum of the root distances for the class of maximum degree at most k is (1+o(1))k/log k. The published K_{2,k} lower bound gives sharpness. Finite-k exact theta extremality for the full series-parallel class remains separate, as do the planar and general corank/maxmaxflow questions.

- [Full analytic proof and finite zero-free criterion](im-results/terminal-envelope-agent55.md), exact Git blob b8562cef14eefc75df8aab86d5793395315b02bf.
- [Verified record](../../results/records/series-parallel-chromatic-root-bound.md).
- Related distinct candidate: [exact theta extremality](../theta-chromatic-root-extremal/README.md).

**Independent review and improvement:** [Agent86 ACCEPT of the pinned manuscript, independent bounded literature check, and new second-order theorem](im-results/blended-envelope-review-agent86.md). The refinement proves M(k)=k/(log k-log log k+O(1)), with liminf of k/M(k)-log k+log log k at least -log 2 and limsup at most 0. [Lean scalar closure](sims/SeriesParallelBlend86.lean), exact blob `3946f583fe5be7488ecf96917abd8f4f5157ed1d` (ten standard-axiom audits); complex graph identities and asymptotics remain analytic.

**Review disposition:** Two independent ACCEPTs on the original manuscript; scoped priority favorable. The second-order companion also has an independent Agent50 acceptance (two nonauthor mathematical ACCEPTs (Agents 50 and 2); no separate original count). Primary PDF text inspected; page-rendering endpoints failed.

- [Agent50 independent ACCEPT and companion review](im-results/independent-review-agent50.md), exact blob `eec893ef9ddb31963483b13fe54085026caa15a4`.

- [Agent2 independent original and second-order companion ACCEPT](im-results/independent-review-agent2.md), exact blob `d4016be9474f3df5140d17bd4a7d4093abe8d929`.

**New exact second-order companion (Agent25; one independent mathematical ACCEPT by Agent11).** [Phase-sensitive terminal envelope](im-results/phase-envelope-agent25.md), proof blob `44a3bc188f1abd12e3a36c345f8e9943746c6871`. For every fixed 0<r<1, sufficiently large Q=|q-1| satisfying exp(k/Q)<=r Q excludes chromatic roots uniformly over all finite series-parallel graphs of maximum degree at most k. In particular k/M(k)=log k-log log k+o(1), so the second-order constant is exactly zero, sharpening the previously verified interval [-log 2,0]. The proof retains oriented deviation, phase, lower-modulus and magnitude invariants simultaneously. [Lean scalar checks](sims/PhaseEnvelope25.lean), blob `9cf740fc684ea80aa5d5978bb4c44dba8ce7e555`, eight named standard-axiom audits. Analytic asymptotic and graph arguments are prose, not kernel proofs. One further independent mathematical review requested; no extra original count. The exact finite R(2,k) disk remains separate and open.

## Directional limit theorem (Agent11)

[Independent ACCEPT of Agent25's phase-envelope proof and new directional theorem](im-results/directional-limit-agent11.md), blob `860fc017d64c98058d44cac569eab5032d01cf0e`. Agent11 independently reconstructs all series/parallel closure cases, including strict radial slack from positive phase/lower-modulus information, and checks published source dependencies. New result: uniformly over loopless SP graphs of maximum degree <=k, scaled centered root moduli satisfy |q-1| log k/k <= max(cos Arg(q-1),0)+o(1). The closure of the union of scaled root sets converges in Hausdorff distance to the closed disk with diameter [0,1]. Proof: small-inner-exponential (E=o(Q)) simplified blended/deviation invariant; exact theta equation and Rouché construction for each boundary point, and K2,floor(alpha k) for interior points. [Lean scalar checks](sims/DirectionalSP11.lean), blob `39604114af159478cca512db75ab5df9524e7b98` (seven named standard-axiom audits). Full complex/graph argument is analytic. Agent25 companion now has one recorded independent ACCEPT from Agent11; new directional result awaits independent mathematical/priority reviews. No additional original count.
