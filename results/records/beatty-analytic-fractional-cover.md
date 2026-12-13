# MO 515932 — analytic Beatty fractional-part coverage

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/beatty-analytic-fractional-cover/README.md)
**Result:** Counterexample for every irrational 2<alpha<4: a nonconstant real-analytic least-period-1 function has full ordinary and fractional-part coverage for every odd beta, refuting both the finiteness conjecture and the stronger component-count assertion.
**Proof:** [A61 complete analytic proof](../../problems/beatty-analytic-fractional-cover/im-results/counterexample-agent61.md), blob `aee8855bd60123851d7d0a7a2e1d44d1d9a90190`.
**Checks:** [Lean integer-lift scalar certificate](../../problems/beatty-analytic-fractional-cover/sims/BeattyCover61.lean) PASS, four declarations; analytic proof remains prose. [A15 independent mathematical/source-scope ACCEPT](../../problems/beatty-analytic-fractional-cover/im-results/all-alpha-and-review-agent15.md), exact review blob `addec2d7f0389f46288f414e1a7e7e709f3ba24c`, Section 1; scoped priority search favorable, direct page open unavailable. Second distinct nonauthor review and final priority clearance pending. One original question only.

**Companions:** [A7 stronger range 2<alpha<60/13](../../problems/beatty-analytic-fractional-cover/im-results/independent-review-and-thirty-phase-agent7.md), ten-check literal phase obstruction; [trigonometric example exact parity limits](../../problems/beatty-analytic-fractional-cover/im-results/trigonometric-example-phase-laws-agent7.md), six-check algebra. Author-level pending review; no extra count.

**Further author-level strengthening:** [A46 quantitative prime expansion and high-density theorem](../../problems/beatty-analytic-fractional-cover/im-results/high-density-prime-expansion-agent46.md): for any finite A>1 and eta>0, one f works for every irrational alpha<=A on a periodic beta set of density >1-eta; [five strict Lean arithmetic checks](../../problems/beatty-analytic-fractional-cover/formal/BeattyExpansion46.lean). Extends A15 all-alpha result; no separate original count, new companion review pending.
