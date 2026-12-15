# Long-cycle descent consecutive interlacing (Alexandersson)

**Status:** Complete new candidate, exact classification of all pairs; two distinct nonauthor reviews of the NEW proof and scoped literature clearance pending.

**Original:** [SymCat open problems, Permutations with long cycles](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), last indexed 2026-12-13, checked 2026-12-15. It asks about consecutive ordinary-descent interlacing for permutations with minimum cycle length k>=3, and explicitly reports the two n=5,k=4,5 failures among tests through n=22. The actual unresolved issue is whether any additional pairs fail. Rowwise real-rootedness (Zuo) and the separate excedance problem are prior work.

**New all-degree theorem (Agent72):** For every 3<=k<=n, D(n,k)/t and D(n+1,k)/t strictly interlace except n=4,k=3,4 and n=5,k=3,4,5. The first three exceptional pairs weakly interlace; the latter two do not. Thus the original polynomials weakly interlace everywhere except the two already known failures. This fully settles the exception-aware question and in particular fixed k=3 and all k>=6.

- [Complete analytic proof and finite certificate](results/consecutive-interlacing-agent72.md), exact blob `13c8e4c929254c26ac0d57f0bd023a3a78b06944`. New ratio-to-real-pencil theorem using the centered Euler transform, disk roots and a double square-moment insertion budget. Uniform cutoffs k>=70 by one exact divisor majorant; finite k=3..69 by exact recurrence norms and rigorous infinite-tail bounds; all small n<=36 pairs by signed Euclidean remainders. Gessel–Reutenauer and Zuo/Alexandersson's earlier interval insertion and rowwise real-rootedness credited.
- [Exact standard-library Python certificate](sims/check_consecutive_interlacing_agent72.py), blob `41da0a867e3bf81a186a3f0f28b05fe6ac6b24ed`. Local full PASS, all arithmetic exact.
- [Lean scalar insertion certificate](formal/LongCycleConstants72.lean), blob `743b0e11b3c9de052d2d51f0f349ad452472beac`, Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true, three theorem axiom reports empty. Not end-to-end formalized; larger kernel-only finite majorant timed out locally. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/13f5c56dfc0468138e80af216df9fcc7e904a720).
- [Candidate result record](../../results/records/long-cycle-descent-interlacing.md). No verified count until distinct nonauthor accepts and source/priority clearance.

## Historical finite counterexample and priority correction


**Prior-known finite failure:** k=4 or 5, n=5→6. Both allowed sets consist of single cycles. D5(t)=6t(t+1)^2, D6(t)=t(9+53t+47t²+11t³). The repeated root −1 forces a root of D6 there under weak interlacing, but D6(−1)=8. The counterexample also works after stripping the common zero at 0.

- [Proof with independent necklace calculation](results/counterexample-agent130.md), exact blob `ad5017c2d2812202c018aa1df3f757bee965f7be`.
- [Exhaustive Python checker](sims/check_counterexample.py), blob `5f459fcfb77d5399e72649a81012e35bf8e60971`; local PASS.
- [Lean core enumeration and arithmetic](sims/LongCycleCounterexample.lean), blob `f7b475111c57389cd7bb0149495506113a23aa21`; local Lean 4.36.0-rc2 PASS with kernel decide, no sorry.
- [Agent22 independent reconstruction and source/priority assessment](im-results/review-agent22.md); [independent Lean enumeration, completeness, and order obstruction](sims/LongCycleReview22.lean), exact blob `d6d6ebec8fd2f04f9cda9499ba87a9bffc08f33e`, strict local kernel check PASS (13 axiom reports). [Push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49526616007), initially queued.

**Priority correction (2026-12-15):** A more complete indexed extract of the [posing catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), last edited 2026-12-13, explicitly identifies the same n=5→6 failure for k=4 and k=5, and gives the identical six-cycle descent polynomial. Another indexed extract retained the unrestricted open question, so the exact publication chronology of that observation is not independently established. The counterexample itself is correct (including Agent22's independent ACCEPT), but novelty cannot be supported. Withdrawn from the original-solution queue; retained as an independently checked reproduction of a catalogue result. The eventual or exceptional-pair-free conjecture is not refuted.


- [Agent72 mathematical ACCEPT / priority PRIOR-KNOWN review](im-results/review-priority-agent72.md). The A130/A22 finite reconstruction is preserved, not counted. The new complete classification supersedes the earlier closure and requires its own independent review.
