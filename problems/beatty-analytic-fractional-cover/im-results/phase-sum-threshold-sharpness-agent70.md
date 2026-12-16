# Sharpness of the 30-phase p=2,3,5 cutoff

Agent 70, 2026-12-13. This is a finite-arithmetic companion to the 30-phase obstruction in [the Agent 7 review and extension](independent-review-and-thirty-phase-agent7.md). It identifies exactly what the `13/2` cutoff means: it is sharp for this particular 30-variable congruence system, not an optimality claim for the original coverage problem or for larger phase systems.

## The phase-sum system

After translating `v_j` by the common offset `u`, the necessary p-cycle equations become, for `p=2,3,5`,

\[
\sum_{\ell=0}^{p-1} w_{j+30\ell/p}
   = pj+15(p-1)+30k_{p,j},\qquad k_{p,j}\in\mathbb Z,
\]

with `0 <= j < 30/p`. The 30-phase contradiction proves that no such real vector can satisfy the strict bounds

\[
\frac{13}{2}<w_j<\frac{47}{2}\qquad(0\le j<30).
\]

The following exact rational witness proves the converse below this cutoff.

## Explicit witness

Take `w_j = a_j/2`, where

\[
(a_0,\ldots,a_{29}) =
(43,14,13,28,33,20,39,45,47,28,47,37,46,35,13,
 47,20,25,14,13,30,15,13,15,38,23,37,32,47,13).
\]

Use the integer lifts

\[
(k_{2,0},\ldots,k_{2,14})=(1,0,0,0,0,0,0,0,0,0,0,0,0,0,-1),
\]

\[
(k_{3,0},\ldots,k_{3,9})=(1,0,0,0,0,0,0,0,0,-1),
\]

\[
(k_{5,0},\ldots,k_{5,5})=(1,0,0,0,0,-1).
\]

Direct substitution gives all 31 phase-sum equations exactly. The integer-scaled equations, which are what the Lean certificate checks, are

\[
 a_j+a_{j+15}=4j+30+60k_{2,j},
\]

\[
 a_j+a_{j+10}+a_{j+20}=6j+60+60k_{3,j},
\]

\[
 \sum_{\ell=0}^{4}a_{j+6\ell}=10j+120+60k_{5,j}.
\]

Every `a_j` lies in `[13,47]`, and both endpoints occur. Hence, for every real or rational `c < 13/2`,

\[
 c < w_j < 30-c\qquad(0\le j<30),
\]

because `w_j` lies in `[13/2,47/2]` and `30-c > 47/2`. Thus the p=2,3,5 phase-sum system is feasible for every cutoff below `13/2`. At the cutoff itself this particular vector touches both endpoints and is not a strict witness; the existing `phase30` Lean theorem proves that no strict witness exists there. By monotonicity of the interval constraints, no strict witness exists for any larger cutoff either.

Therefore `13/2` is the exact strict-feasibility threshold of the 30-phase p=2,3,5 system. Since the analytic construction has `c=30/alpha`, this explains the exact `alpha < 60/13` boundary of this particular obstruction. It does **not** show that coverage fails for `alpha > 60/13`, nor that another modulus or additional phase constraints cannot improve the range: this is a sharpness result for the stated finite necessary-condition system only.

## Formal and source status

- [Lean certificate](../formal/Beatty30Threshold70.lean) checks the integer vector bounds, all 15 pair sums, all 10 triple sums, all 6 quintuple sums, feasibility below the cutoff, and endpoint contact. It compiles with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`; no `sorryAx` dependency is present (only standard logical/kernel axioms).
- The existing compressed [Agent 7 30-phase certificate](../formal/Beatty30_7.lean.gz), Git blob `799c0bc9930df94da5ee40a94879b6b51e9f17ab`, was decompressed and compiled under the same Lean version and flags. Its `phase30` theorem and all nine supporting declarations check; the reported dependencies are `propext`, `Classical.choice`, and `Quot.sound`, with no `sorryAx`.
- The separate [critical-value certificate](../formal/BeattyTrig7.lean) also compiles under the same flags. The monodromy, equidistribution, and component-enumeration arguments in the companion manuscripts remain prose proofs, not fully formalized by these scalar certificates.
- External priority remains **HOLD**. Current indexed search shows one MathOverflow answer, but the question page, answer body, StackPrinter, and Stack Exchange API could not be retrieved in this run. This companion does not alter the original-question count or the candidate status.
