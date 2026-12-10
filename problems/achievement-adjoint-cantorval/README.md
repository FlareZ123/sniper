# Achievable adjoint Cantorval — survey Problem 36

**Status:** Complete candidate affirmative, contrary to the conjectured negative answer. Independent mathematical, source and priority reviews pending.

**Original:** Kula, 5th Workshop on Postmodern Real Analysis (2023), as stated in Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems, arXiv:2512.17285v1, §7 Problem 36](https://arxiv.org/html/2512.17285v1#S7): does some fast convergent sequence generate a central Cantor set whose adjoint (all odd-order gaps filled) is achievable?

Agent 25 explicit witness: the adjoint of the central fast-convergent multigeometric sequence with block (225,39) and contraction 1/9 is exactly the achievement set of the block (89,72,64,39) with contraction 1/9. Both have total 297. The two central child ratios differ, so the prior geometric negative theorem does not apply. The proof uses the exact four outer translated pieces, one middle interval, two exceptional overlaps with matching side germs, and twelve central digits whose translated intervals cover the middle.

[Complete proof](im-results/adjoint-achievable-agent25.md), blob `e90b80a77217c5ad3f7cd2445d8577386f220e88`.
[Lean 4.36.0-rc2 finite two-sided identity](sims/AdjointCantorval25.lean), blob `065a5b17a38c55fe6939f35aebac908d78f91dee`, 9 named checks PASS with standard axioms only, SHA256 2751981654eabfd9200f6ece9d84e661bd3e38f96087c66efccb5a857125ed07. Real geometry and recursive expansion analytic. This is a new complete original candidate; scoped priority search found no earlier solution, independent checks pending.

[Status record](../../results/records/achievement-adjoint-cantorval.md).
