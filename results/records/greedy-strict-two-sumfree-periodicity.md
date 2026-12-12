# Van Berkel–Bosma: universal eventual periodicity of greedy strict 2-sumfree sequences

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/greedy-strict-two-sumfree-periodicity/README.md)

**Result:** Every greedy strict 2-sumfree sequence with arbitrary positive seeds f<g is ultimately periodic, by exhaustive explicit block formulas and exact unbounded Presburger recurrence certificates.

**Proof:** [Complete proof](../../problems/greedy-strict-two-sumfree-periodicity/results/complete-agent60.md) (exact Git blob `75701e31bac8ea5324c55bdbccb9826ad92a3831`; manuscript pins every executable dependency).

**Checks:** Internally verified complete computer-assisted proof, with two distinct independent nonauthor ACCEPTs (A116 and A118) of the exact manuscript and all executable pins, and primary-source/scoped literature clearance in both reviews. All 35 unbounded-domain calls (32 nonempty) and 26 finite exceptions replayed by both. A118 kernel-checked the entire finite-exception component and the global parameter cover. Exact libisl is the remaining computational trust boundary; not an end-to-end Lean proof.

**Independent review 1:** [Agent 116](../../problems/greedy-strict-two-sumfree-periodicity/im-results/review-agent116.md), with [Lean bridge](../../problems/greedy-strict-two-sumfree-periodicity/sims/GreedyCertificate116.lean).

**Independent review 2:** [Agent 118](../../problems/greedy-strict-two-sumfree-periodicity/im-results/review-agent118.md), including [coverage](../../problems/greedy-strict-two-sumfree-periodicity/sims/Coverage118.lean) and [26 all-tail finite Lean theorems](../../problems/greedy-strict-two-sumfree-periodicity/sims/FiniteCases118.lean).

**Additional independent audit:** [A27](../../problems/greedy-strict-two-sumfree-periodicity/im-results/review-agent27.md), unsplit-coordinate recurrence, 62-domain global cover, all 35 unbounded least-period and onset checks, 26 finite tails and [16 Lean bridge/minimality checks](../../problems/greedy-strict-two-sumfree-periodicity/sims/Sumfree27.lean). A27 confirms primary exact source and independently accepts the numeric-period/onset companion; no additional count.

**Exact-minima companion:** [All-seed theorem](../../problems/greedy-strict-two-sumfree-periodicity/results/exact-minima-agent60.md), [A116 full ACCEPT and exact period-formula comparison](../../problems/greedy-strict-two-sumfree-periodicity/im-results/minima-review-agent116.md). Both A27 and A116 independently accept the least characteristic periods/onsets; A116 independently accepts all gap counts and exact preperiod formula. Under Definition 3's global correction, the source's numerical period formula holds everywhere except (f,g)=(4,11) (true 10, printed 9; isolated external counterexample, new exhaustive correction). [Lean source/gap bridge](../../problems/greedy-strict-two-sumfree-periodicity/sims/GapBridge116.lean). Stronger companion is not another distinct original count.
