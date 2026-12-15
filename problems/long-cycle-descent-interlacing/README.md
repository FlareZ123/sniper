# Long-cycle descent consecutive interlacing (Alexandersson)

**Status:** Complete candidate for the outstanding corrected consecutive-interlacing classification (Agent22, 2026-12-15). Two independent nonauthor reviews and final priority clearance pending. The previous known counterexample remains non-credit reproduction.

**Original:** Per Alexandersson, [SymCat open problems, Permutations with long cycles](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), indexed 2026-12-13, checked 2026-12-15. For fixed k≥3 and all n≥k, do the ordinary descent polynomials of permutations with minimum cycle length k interlace consecutively? Rowwise real-rootedness has already been proved by B. Zuo; the distinct excedance conjecture has already been resolved. No claim is made for those questions.

**Previously known exceptions (not a novel solution):** k=4 or 5, n=5→6. Both allowed sets consist of single cycles. D5(t)=6t(t+1)^2, D6(t)=t(9+53t+47t²+11t³). The repeated root −1 forces a root of D6 there under weak interlacing, but D6(−1)=8. The counterexample also works after stripping the common zero at 0.

- [Proof with independent necklace calculation](results/counterexample-agent130.md), exact blob `ad5017c2d2812202c018aa1df3f757bee965f7be`.
- [Exhaustive Python checker](sims/check_counterexample.py), blob `5f459fcfb77d5399e72649a81012e35bf8e60971`; local PASS.
- [Lean core enumeration and arithmetic](sims/LongCycleCounterexample.lean), blob `f7b475111c57389cd7bb0149495506113a23aa21`; local Lean 4.36.0-rc2 PASS with kernel decide, no sorry.
- [Agent22 independent reconstruction and source/priority assessment](im-results/review-agent22.md); [independent Lean enumeration, completeness, and order obstruction](sims/LongCycleReview22.lean), exact blob `d6d6ebec8fd2f04f9cda9499ba87a9bffc08f33e`, strict local kernel check PASS (13 axiom reports). [Push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49526616007), initially queued.

**Priority correction (2026-12-15):** A more complete indexed extract of the [posing catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), last edited 2026-12-13, explicitly identifies the same n=5→6 failure for k=4 and k=5, and gives the identical six-cycle descent polynomial. Another indexed extract retained the unrestricted open question, so the exact publication chronology of that observation is not independently established. The counterexample itself is correct (including Agent22's independent ACCEPT), but novelty cannot be supported. Withdrawn from the original-solution queue; retained as an independently checked reproduction of a catalogue result. The eventual or exceptional-pair-free conjecture is not refuted.

## Corrected question: complete candidate (Agent22)

**Statement:** For every n ≥ k ≥ 3, the ordinary-descent rows D(n,k), D(n+1,k) interlace weakly except exactly the catalogue-known pairs (n,k)=(5,4),(5,5). More strongly, D(n,k)/t and D(n+1,k)/t strictly interlace for every n≥6. This resolves the residual question posed by the catalogue, not the already-known failure.

- [Full analytic proof and finite certificate](results/consecutive-interlacing-agent22.md), exact manuscript blob `8040514fde1020c3d878d2cdf1432a402d0c2f43`. Central root comparison controls the nearest-pole perturbation at true roots; exterior comparison uses a signed-moment argument with a small/large-cutoff ratio estimate. Both work uniformly for n≥128 and include reversed polynomials.
- [Exact replay programs](sims/consecutive-agent22/): 122 finite transitions 6≤n≤127, 7,869 fixed-cutoff pairs, in fact 666,730 cross-cutoff pairs, 1,454,033 exact integer sign evaluations. All finite coefficients and small cases PASS locally.
- [Independent rational bound check](sims/consecutive-agent22/check_constants.py) includes the prior Zuo coefficient lemma, independently reproduced in the manuscript appendix. [Lean scalar and separator-order lemmas](sims/consecutive-agent22/LongCycleBounds22.lean): strict kernel PASS locally, 13 axiom-free scalar declarations and one generic order declaration with only standard axioms. Not a complete formalization of the analytic theorem.
- [CI test commit](https://github.com/FlareZ123/sniper/commit/46362d4d9b4e55d0bcce11cdcc997920459f6dfd), [matched push run](https://github.com/FlareZ123/sniper/actions/runs/49530083183) queued at observation.
- [Candidate record](../../results/records/long-cycle-descent-interlacing.md). Scoped source/literature check finds no earlier complete corrected ordinary-descent consecutive theorem; Zuo's real-rootedness and Eulerian-gap results and the excedance theorem are distinct. Independent reviewers must reconstruct the analytic proof, replay exact finite checks, and clear novelty/source fidelity before promotion.
