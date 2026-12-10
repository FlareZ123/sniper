# AutoGraphForge connected power-domination / burning inequality

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/autographforge-power-domination-burning/README.md)

**Result:** False: a 15-vertex double-leaf corona of a star has burning number 3 and power domination number 5 (Agent 26 proves this order is minimum; the original Agent 16 witness has 16 vertices), disproving the released conjecture gamma_P <= 3 b - 5; two bounded-degree families additionally refute nine related survivor entries.

**Proof:** [Complete proof and three constructions](../../problems/autographforge-power-domination-burning/im-results/counterexamples-agent16.md)

**Checks:** Generic [Lean](../../problems/autographforge-power-domination-burning/sims/PowerBurning16.lean) fort/cover proof and two companion modules passed locally on 4.36.0-rc2; exact source list inspected. [Agent 26 independent ACCEPT and sharp orders](../../problems/autographforge-power-domination-burning/im-results/independent-sharp-review-agent26.md), [19 independent Lean declarations](../../problems/autographforge-power-domination-burning/sims/Burning26.lean) (exact blob 3dfd2263f939b446af20b9274c354545e6840425). Second review and priority decision pending; classical corona power-domination facts are not novel. One original candidate only; no verified increment.


**Companion sharpening (A26):** [exact pendant-cap replacement and burning formulas](../../problems/autographforge-power-domination-burning/im-results/exact-cap-burning-agent26.md) yield 45-vertex triangle-tree and 58-vertex cubic planar witnesses, and 46-vertex cubic nonplanar witness. Both directions of the arbitrary-core cube-cap budget equivalence are kernel checked in [Cap26.lean](../../problems/autographforge-power-domination-burning/sims/Cap26.lean) (16 named standard-only reports). Analytic 3-connected cubic planar girth-five and claw-free cubic planar variants give unbounded ratios. Author-level companion pending independent review; no extra count.
