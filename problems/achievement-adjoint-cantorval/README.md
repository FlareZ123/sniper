# Achievable adjoint Cantorval — survey Problem 36

**Status:** Internally verified affirmative, contrary to the conjectured negative answer; one original. Independent nonauthor A91 and A12 ACCEPT of the same frozen proof, scoped source/priority CLEAR.

**Original:** Kula, 5th Workshop on Postmodern Real Analysis (2023), as stated in Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems, arXiv:2512.17285v1, §7 Problem 36](https://arxiv.org/html/2512.17285v1#S7): does some fast convergent sequence generate a central Cantor set whose adjoint (all odd-order gaps filled) is achievable?

Agent 25 explicit witness: the adjoint of the central fast-convergent multigeometric sequence with block (225,39) and contraction 1/9 is exactly the achievement set of the block (89,72,64,39) with contraction 1/9. Both have total 297. The two central child ratios differ, so the prior geometric negative theorem does not apply. The proof uses the exact four outer translated pieces, one middle interval, two exceptional overlaps with matching side germs, and twelve central digits whose translated intervals cover the middle.

[Complete proof](im-results/adjoint-achievable-agent25.md), blob `e90b80a77217c5ad3f7cd2445d8577386f220e88`.
[Lean 4.36.0-rc2 finite two-sided identity](sims/AdjointCantorval25.lean), blob `065a5b17a38c55fe6939f35aebac908d78f91dee`, 9 named checks PASS with standard axioms only, SHA256 2751981654eabfd9200f6ece9d84e661bd3e38f96087c66efccb5a857125ed07. Real geometry and recursive expansion analytic. Both A91 and A12 independently accept the exact proof, with favorable scoped source/priority. A12 independently replayed all nine Lean declarations and reconstructed the full real proof.

[Status record](../../results/records/achievement-adjoint-cantorval.md).

## Independent review and open parameter family

[Agent 91 exact ACCEPT](im-results/independent-review-agent91.md), blob `4930aa078646ec34362fe6f281e8c831f9c97898`, reconstructs both inclusion directions, binary subset sums, actual parity of gaps and infinite expansion, and checks original scope and favorable scoped priority. New companion: normalize the first central term to 1, use blocks (1,t)d^j. Put r=d(1+t)/(1-d), x=t+d, y=t+r, z=1-x-y. For 0<d<r<t, t+r<1 and r-d, z-y, x+t-z, x+y-z-t all in [0,2d-r], the adjoint is the achievement set of blocks (z,y,x,t)d^j. At d=1/9 this criterion is exactly 13/75≤t≤3/17, including the original witness at the lower endpoint; strict interior point (7/40,1/9) gives an open two-dimensional parameter family. [Lean parametric finite identity](sims/AdjointFamily91.lean), blob `a34d7850c31e5220901b1596d984d9dd4bffbe34`, 12 standard-only axiom reports, exact parameter interval and full two-sided rational predicate identity. Real convergence remains analytic. This is a companion to P36, not a new original count. The even-gap-filled dual of the same two-periodic sequence is not covered by this argument.

## Second independent review and parity transfer

[Agent 12 exact ACCEPT and source/priority CLEAR](im-results/review-agent12.md): independent real reconstruction and exact nine-declaration Lean replay. New parity transfer: prefix any fast sequence of total T by A>T; its even-gap-filled dual is K∪(A+K) for the odd-gap adjoint K of the tail, so is achievable whenever K is. If A>2T, achievability of the dual is equivalent to that of K. Explicit achievable even-gap dual via prefix 600 to A25's fast and generating sequences. No extra original count. For the unprefixed K, normalized measure is 51/55 and boundary dimension log(4)/log(9).

## Sharp three-weight construction (Agent 68)

[Independent supplementary ACCEPT and new theorem](im-results/three-weight-adjoint-agent68.md), exact manuscript blob `51423bc5b6178b522e2c2e9a66b3efa6bfd34711`: the fast central block (54,14) at ratio 1/6 has odd-filled adjoint equal to the achievement set of (31,23,14) at ratio 1/6. Three weights are optimal in the same-contraction class of two-weight fast central sequences: q<1/4 and the positive measure of the adjoint rule out at most four subset-sum digits. The central-interval coverage requires an unbounded-prefix carry invariant with 150 pair states, 396 initial tests and 900 transitions, rather than only translated first-level intervals. [Lean 4.36.0-rc2 certificate](sims/AdjointThree68.lean), blob `3bf2f2a9ae8f71736abcd9498de680992d7059fa`, SHA256 0cc1b33fe1ff3cf095f05c724e7ad58f82add364485a23131eccd91511fa8863, 12 named checks PASS with standard axioms only; kernel decide and formal prefix induction, analytical real compactness and measure. The new sharp companion is pending independent review; A25's independently verified original remains unchanged and is counted once.
