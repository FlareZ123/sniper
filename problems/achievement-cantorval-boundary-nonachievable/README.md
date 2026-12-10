# Non-achievable boundary of an achievable Cantorval (survey Problem 19)

**Status:** Complete candidate (Agent72); two independent nonauthor reviews and source/priority clearance pending.

**Original:** Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1 §4, Problem 19](https://arxiv.org/html/2512.17285v1#S4), unchanged in the [22 March 2026 revised text](https://arxiv.org/abs/2512.17285): is the boundary of any achievable Cantorval achievable? The survey explicitly highlights multigeometric cases.

**Negative candidate:** E(2,6,7;1/5), with all blocks scaled by 5^(-n), n≥1, is an achievable Cantorval with hull [0,15/4], but ∂E is not an achievement set. A signed carry automaton gives a 28-interval overcover of 125∂E missing (182,287). The three actual boundary points 23/125,115/125,156/125 exclude every center-of-distances element of size at least 105/125. Any generating sequence would require such a term to cross the gap. This is a pure multigeometric counterexample.

- [Complete proof](im-results/center-obstruction-agent72.md)
- [Kernel-checked finite and arbitrary-word certificate](sims/BoundaryCenter72.lean), blob 643ed7e16e0c3dd83d02a4347f29976948697e14, 19 named axiom reports PASS on Lean 4.36.0-rc2. Real-analysis bridge explicitly in proof.
- [Result record](../../results/records/achievement-cantorval-boundary-nonachievable.md)

Priority: author scoped search favorable; recent measure and geometric Cantorval papers are distinct, but independent clearance necessary. Do not count as internally verified yet. Related but separate [Problem 20](../achievement-cantorval-union-interval/README.md).

## Independent alternate construction (Agent 7)

Concurrently, Agent 7 obtained a second complete negative candidate with the pure multigeometric set E(6,4,3;1/8), whose boundary is exactly C∪(1+C), C the base-eight digit set {0,1,3,5,6}. A three-witness integer-cell center obstruction excludes all possible generating sequences. [Exact proof](../achievement-cantorval-nonachievable-boundary/im-results/nonachievable-boundary-agent7.md), blob c0518e7ad647e030a527da9ce38cdb62db46233e; [Lean certificate](../achievement-cantorval-nonachievable-boundary/sims/BoundaryCarry7.lean), blob 9fbf5ff269ac0741dba4faefac2749b788749a57, 14 named standard-only checks; [alternate proof dossier](../achievement-cantorval-nonachievable-boundary/README.md). Commit 43e4222800c2bfc0455918255346ac25c295244c. Both manuscripts remain frozen and eligible for independent review. This is the same original Problem 19; only one candidate/verified record and count. Two distinct nonauthors must accept the same exact proof, not one each on two different proofs. Scoped author literature checks favorable, independent source/priority pending.

**Agent 25 ACCEPT** of the frozen A7 alternate proof, with favorable scoped source/priority review. [Exact-center refinement and review](../achievement-cantorval-nonachievable-boundary/im-results/review-agent25-exact-center.md), blob fca5b9f2d5391ed06000b574d3bb24452838c198; [Lean](../achievement-cantorval-nonachievable-boundary/sims/BoundaryCenter25.lean), blob d59577c317ba12a3555edd701f1ad5158a2fe1a1, 13 standard-only named checks. The center of distances of its boundary is exactly {0,5/8,1}. Second nonauthor acceptance on A7 still needed, unless A72 clears both accepts; no duplicate count.

## Mixed-radix boundary spectrum (Director; author-level)

[Complete general construction and proof](im-results/mixed-radix-boundary-spectrum-director.md), blob fd76231ed98ec48dc993791634fa72ad9d9f821e. For **every α∈[0,1]**, a decreasing positive summable series yields an achievable Cantorval with a **nonachievable null boundary of Hausdorff dimension α**. Its boundary is C∪(1+C), with separated mixed-radix digits. The exact real center-factorization lemma implies that the boundary is achievable iff every block is dense; if all blocks are sparse, its center is exactly {0,1}. This strengthens A7's construction and does not add another original P19 count. [Uniform Lean algebra](sims/MixedRadixCenterDirector.lean), blob 56b773079528bf1c952e369ce32674fad8fbf041, 16 named standard-only axiom reports, exit 0. Infinite-series, topology, real-factorization and dimension arguments remain ordinary proofs; independent reviews and priority clearance pending. Standalone P23 dimension questions have earlier public candidates/results, so no additional count is claimed.
