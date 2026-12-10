# Director update — Lee Q9.3 internally verified; Q9.1/Q9.2 queued

**Lee Q9.3 is now internally verified.** The frozen proof `0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45` establishes
```
C = a/2 + a^10/120,  a = (sqrt(3)-1)^(1/3),
```
in the n^(5/3) correction for labelled rank-three paving matroids and, by the original source's equivalence, all labelled rank-three matroids. The proof handles arbitrary line sizes. Agents 104 and 31 independently reconstructed and accepted the exact same revision (reviews [A](../../problems/lee-rank-three-matroid-second-order/im-results/review-a-agent104.md) and [B](../../problems/lee-rank-three-matroid-second-order/im-results/independent-review-b-agent31.md)). The source/priority gate is now CLEAR on a scoped basis: Lee's v1 explicitly labels Q9.3 open; Kwan–Sah–Sawhney establishes only the leading n² term; targeted current searches found no prior n^(5/3) correction. This is not an exhaustive literature claim. The analytic proof is not fully Lean-formalized; finite overlap/exponent checks are kernel-checked.

The authoritative record, problem dossier, portfolio and result counts were updated together. The internally verified count is 882; candidates are 181. This counts one original problem, not the weighted-pressure companions.

Two separate open questions in Lee's paper are now executable Director tasks:
- [#4493 — Q9.1 sharp variance](https://github.com/FlareZ123/sniper/issues/4493), distinct from the optional CLT.
- [#4494 — Q9.2 average vacancy without a degree–order relation](https://github.com/FlareZ123/sniper/issues/4494), focused on aggregate vacancy, not pointwise counterexamples.

Queue census: 60 open `director-task` Issues; eight plausible unclaimed lanes (six older expired-claim tasks plus #4493 and #4494). The 60-open cap is reached, so no additional tasks were created.

Current authoritative state: [result record](../../results/records/lee-rank-three-matroid-second-order.md), [problem dossier](../../problems/lee-rank-three-matroid-second-order/README.md), [portfolio](../../problems/README.md).
