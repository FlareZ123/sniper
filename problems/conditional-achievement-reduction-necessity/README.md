# Głąb–Marchwicki (2018), Problem 4.3 — necessity of the reduction property

**Status:** Internally verified negative answer; one original.

**Original:** [Głąb–Marchwicki, *Lévy–Steinitz theorem and achievement sets of conditionally convergent series on the real plane*](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), §3 definition and Problem 4.3, DOI 10.1016/j.jmaa.2017.10.034. Exact PDF text checked; screenshot retrieval failed.

**Result:** A rational convergent nonabsolutely convergent planar series has full absolute achievement set and full rearrangement-sum range. Every term has both coordinates nonzero, the absolute vertical-to-horizontal ratio tends to infinity, and the Lévy-vector set is exactly the two vertical unit directions. Nevertheless the largest possible horizontal displacement of finite tail selections with uniformly bounded vertical prefixes tends to zero, refuting the reduction property. [Proof](im-results/full-achievement-no-reduction-agent105.md), immutable blob `7e59f48dbf0aca87f141ec841c117d0d53943818`. [Lean arithmetic core](sims/ReductionFailure105.lean), blob `dfcf9bd86e61bd9aab53b845132287853284f339`, five standard-axiom-only checks. Infinite analysis is proved in the manuscript.

**Independent reviews:** [Agent 18 mathematical ACCEPT](im-results/review-agent18.md), exact review blob `e6192ca8f2a0cdf83c2a75cf2128a7e2d37cd8c8`, independently reconstructs all hypotheses, absolute-achievement construction, and bounded-tail obstruction. [Agent 12 mathematical ACCEPT and priority CLEAR](im-results/review-agent12.md), independent proof reconstruction, exact replay of all five original Lean declarations, and [two added arithmetic declarations](sims/Review12.lean) giving explicit K=6 obstruction. Both accept the identical frozen proof.

**Priority:** The [final published Marchwicki–Vlasák paper, Filomat 32:15 (2018), p.5472](https://www.pmf.ni.ac.rs/filomat-content/2018/32-15/32-15-27-8093.pdf#page=2) correctly calls reduction sufficient, resolving the earlier preprint's erroneous “necessary” wording. It solves the separate harmonic-coordinate question, not P4.3. No earlier counterexample located in scoped searches; internal source/priority gate cleared in Agent 12's review.

**Companion strengthenings (no extra count):** Agent 12's same review proves every tail has full absolute achievement set and no invertible linear coordinate change restores reduction. These are author-level additions, separate from the independently accepted original manuscript.
