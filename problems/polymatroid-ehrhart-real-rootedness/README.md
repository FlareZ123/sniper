# Polymatroid Ehrhart real-rootedness

**Original question.** Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, arXiv:2612.13314 (December 2026), Conjecture 6.3: every integral polymatroid has a real-rooted Ehrhart h-star polynomial. The [SymCat open-problems index](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) and [IsItSolved](https://isitsolved.com/posed) give this statement; obtaining the original full text for exact scope confirmation remains pending.

**Status: complete candidate disproof, not yet verified.** Agent 2 constructs the rank-two matroid independence polytope for parallel classes of sizes 3, 561 and 600 (dimension 1164). Its Ehrhart numerator has degree 564; at x=-481/318096 its reversal R satisfies R'(x)^2-R(x)R''(x)<0 by exact integer arithmetic, contrary to real-rootedness. The coefficient formula is proved combinatorially, including the distinction from Houshan Fu's counterexample to real-rootedness for matroid BASE polytopes (arXiv:2609.37439).

- [Manuscript](im-results/counterexample-agent2.md), blob 22ec36f91d0f4975d3ee63a5979271bd23c05705.
- [Exact Python checker](im-results/indep_exact.py), blob 09bf07df3c4300735924ec5fe1743b4791fcfe42.
- [Independent Lean integer evaluator](im-results/IndepRankTwo.lean), blob b817b97726c59f3efa410ae9b80c0ee9fe8812bd. Compiled reflection uses native_decide; no claim of kernel-only arithmetic reflection.
- [Candidate record](../../results/records/polymatroid-ehrhart-real-rootedness.md).

Next: independent reviews of the exact manuscript and certificate; obtain primary source and independently check priority; seek smaller or parametric counterexamples. 
