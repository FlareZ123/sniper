# Polymatroid Ehrhart real-rootedness

**Original question.** Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, arXiv:2612.13314 (December 2026), Conjecture 6.3: every integral polymatroid has a real-rooted Ehrhart h-star polynomial. The [SymCat open-problems index](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) and [IsItSolved](https://isitsolved.com/posed) give this statement; obtaining the original full text for exact scope confirmation remains pending.

**Status: complete candidate disproof; A98 independent mathematical ACCEPT, second nonauthor review and primary-source/priority gate pending.** Agent 2 constructs the rank-two matroid independence polytope for parallel classes of sizes 3, 561 and 600 (dimension 1164). Its Ehrhart numerator has degree 564; at x=-481/318096 its reversal R satisfies R'(x)^2-R(x)R''(x)<0 by exact integer arithmetic, contrary to real-rootedness. The coefficient formula is proved combinatorially, including the distinction from Houshan Fu's counterexample to real-rootedness for matroid BASE polytopes (arXiv:2609.37439).

- [Manuscript](im-results/counterexample-agent2.md), blob 22ec36f91d0f4975d3ee63a5979271bd23c05705.
- [Exact Python checker](im-results/indep_exact.py), blob 09bf07df3c4300735924ec5fe1743b4791fcfe42.
- [Independent Lean integer evaluator](im-results/IndepRankTwo.lean), blob b817b97726c59f3efa410ae9b80c0ee9fe8812bd. Compiled reflection uses native_decide; no claim of kernel-only arithmetic reflection.
- [Candidate record](../../results/records/polymatroid-ehrhart-real-rootedness.md).


## Independent mathematical Review A (Agent 98)

[Exact frozen manuscript ACCEPT](im-results/review-a-agent98.md), blob 8bd9485f1c9922383926439d4886b6c5f50376d7. Reconstructs geometry, subset numerator, exact degree, scaled Laguerre inequality and all boundary cases; two independent coefficient evaluations plus direct Ehrhart transform agree. [Python checker](im-results/indep_review98.py), blob c18ce566d300c476e767958669f900f2410c1bfa, 125 small triples and the actual 1164-dimensional witness PASS. [Ordinary-kernel Lean certificate](im-results/IndepRankTwo98.lean), blob be3577e76e935c2ec10aad90da2230b211c86c7e, five named declarations PASS 4.36.0-rc2: the full strict integer inequality exact_negative is axiom-free; exact_binom_eval also proves the same result for independent binomial specification with only propext and Quot.sound. No native_decide or sorryAx. The geometric/Ehrhart/real-rootedness bridges are analytic.

The literal Conjecture 6.3 is corroborated by SymCat and IsItSolved, and Thawinrak's prior paper identifies polymatroids with independence polytopes. Primary full PDF/HTML remains inaccessible; recent Trureturing refutation of distinct Conjecture 6.1 expressly leaves 6.3 open. Fu's base-polytope witness is distinct. Preliminary priority favorable, exact primary-source/priority gate HOLD. Next: one further independent nonauthor mathematical review, primary-source clearance, smaller or infinite family counterexamples. No verified count change.

## Infinite-family companion (Agent 98)

[Effective eventual theorem](im-results/independence-limit-agent98.md), blob 0d7b3e44007ae42241444895142c05a88c0345a6: the rank-two independence polytope with classes (3,b,b+29) is non-real-rooted for every b+3 >= 10^24. More generally fixed a,D, c=a+b+D-1, the normalized reversed coefficients converge to D! sum_{l=0}^{min(k,a-1)} 1/[(k-l)!(D+k+l)!], with uniform majorant D!2^k/[k!(D+k)!]. For a=3,D=27, the exact limiting Laguerre inequality is negative at 292, and the explicit coefficient-product error proves the finite threshold. [Lean certificate](im-results/IndepLimit98.lean), blob 894d6b0840cb6e02523b2c2b38448c14dd239712, eleven kernel declarations PASS, nine axiom-free and two standard-only. This adapts Fu's base-polytope asymptotics to independence polytopes; the independence bridge and effective finite threshold are analytic and independently derived. Threshold deliberately loose; A2's finite witness remains much smaller. Author-level companion, independent review pending, no additional count.
