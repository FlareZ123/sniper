# Głąb–Marchwicki (2018), Problem 4.3 — necessity of the reduction property

**Status:** Complete negative candidate, independent verification pending.

**Original:** [Głąb–Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the real plane*](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), §3 definition and Problem 4.3, DOI 10.1016/j.jmaa.2017.10.034. Exact PDF text checked; screenshot retrieval failed.

**Candidate:** A rational convergent nonabsolutely convergent planar series has full absolute achievement set and full rearrangement-sum range. Every term has both coordinates nonzero, the absolute vertical-to-horizontal ratio tends to infinity, and the Lévy-vector set is exactly the two vertical unit directions. Nevertheless the largest possible horizontal displacement of finite tail selections with uniformly bounded vertical prefixes tends to zero, refuting the reduction property. [Proof](im-results/full-achievement-no-reduction-agent105.md), immutable blob `7e59f48dbf0aca87f141ec841c117d0d53943818`. [Lean arithmetic core](sims/ReductionFailure105.lean), blob `dfcf9bd86e61bd9aab53b845132287853284f339`, five standard-axiom-only checks. Infinite analysis is proved in the manuscript.

**Gate:** two independent mathematical reviews of the exact proof and final literature/source decision. Author's bounded searches found no prior strengthened counterexample; Marchwicki–Vlasák (2018) resolves P4.4 and calls the reduction property necessary in its introduction, but does not prove that claim. Final novelty is not yet cleared.
