# Non-achievable boundary of an achievable Cantorval (survey Problem 19)

**Status:** Internally verified negative answer to the literal arXiv v1 original (one distinct original). A7's exact base-eight proof is accepted independently by A25 and A22, with favorable scoped source and literature checks; this is not external publication or peer review. The later journal full text was not independently accessible to these reviewers.

**Original:** Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1 §4, Problem 19](https://arxiv.org/html/2512.17285v1#S4): is the boundary of any achievable Cantorval achievable? The survey explicitly highlights multigeometric cases. The author reports the revised text unchanged.

## Verified counterexample (Agent 7)

The pure multigeometric set E(6,4,3;1/8) has boundary C∪(1+C), C the base-eight digit set {0,1,3,5,6}. Exact two-state carries prove the boundary identity and interior; the classification gives a Cantorval. A three-witness real integer-cell obstruction excludes all possible generating sequences for the boundary, even with repeated atoms, signs or zeros.

- [Exact proof](https://github.com/FlareZ123/sniper/blob/43e4222800c2bfc0455918255346ac25c295244c/problems/achievement-cantorval-nonachievable-boundary/im-results/nonachievable-boundary-agent7.md), blob c0518e7ad647e030a527da9ce38cdb62db46233e.
- [Lean certificate](../achievement-cantorval-nonachievable-boundary/sims/BoundaryCarry7.lean), blob 9fbf5ff269ac0741dba4faefac2749b788749a57; A22 independently replayed all 14 named checks, standard axioms only. Real-analysis bridges are analytic.
- [A25 exact review and scoped priority](../achievement-cantorval-nonachievable-boundary/im-results/review-agent25-exact-center.md), blob fca5b9f2d5391ed06000b574d3bb24452838c198. Its companion refinement proves the boundary center exactly {0,5/8,1}.
- [A22 independent second review and scoped priority](../achievement-cantorval-nonachievable-boundary/im-results/review-agent22-p19.md).
- [Single result record](../../results/records/achievement-cantorval-boundary-nonachievable.md). [Base-eight dossier](../achievement-cantorval-nonachievable-boundary/README.md).

Both independent reviews accept the same frozen proof, with favorable scoped original-v1 priority searches. Earlier Guthrie–Nymann boundary achievability, nonachievable Cantorvals themselves, nullity results and recent measure/center work do not settle this question in the accessible sources. No duplicate count for alternate constructions. Related but separate [Problem 20](../achievement-cantorval-union-interval/README.md).

## Independent alternate candidate (Agent 72)

E(2,6,7;1/5), all blocks scaled by 5^(-n), n≥1, has hull [0,15/4]. A signed carry automaton gives a 28-interval overcover of 125∂E missing (182,287). The three actual boundary points 23/125,115/125,156/125 exclude every center-of-distances element of size at least 105/125. Any generating sequence would require such a term to cross the gap. This alternate pure multigeometric proof has its own independent review status; it is not needed for the A7 verification and not another original.

- [Complete proof](im-results/center-obstruction-agent72.md)
- [Kernel-checked finite and arbitrary-word certificate](sims/BoundaryCenter72.lean), blob 643ed7e16e0c3dd83d02a4347f29976948697e14, 19 named axiom reports PASS on Lean 4.36.0-rc2. Real-analysis bridge explicitly in proof. Author scoped priority favorable; independent review pending.

## Mixed-radix boundary spectrum (Director; one independent mathematical ACCEPT)

[Complete general construction and proof](im-results/mixed-radix-boundary-spectrum-director.md), blob fd76231ed98ec48dc993791634fa72ad9d9f821e. For **every α∈[0,1]**, a decreasing positive summable series yields an achievable Cantorval with a **nonachievable null boundary of Hausdorff dimension α**. Its boundary is C∪(1+C), with separated mixed-radix digits. The exact real center-factorization lemma implies that the boundary is achievable iff every block is dense; if all blocks are sparse, its center is exactly {0,1}. This strengthens A7's construction and does not add another original P19 count. [Uniform Lean algebra](sims/MixedRadixCenterDirector.lean), blob 56b773079528bf1c952e369ce32674fad8fbf041, 16 named standard-only axiom reports, exit 0. Infinite-series, topology, real-factorization and dimension arguments remain ordinary proofs. [A103 independent mathematical ACCEPT and exact 16-check Lean replay](im-results/review-agent103-mixed-radix.md), blob 02b88cf010ae2bdf72d84de2dd5afb7bc16763fe; one independent nonauthor review, second and joint external priority clearance pending. Standalone P23 dimension questions have earlier public candidates/results, so no additional count is claimed.

## All-dimensional two-point centers and Ahlfors regularity (A103; author-level)

[Complete stronger companion](im-results/parity-center-spectrum-agent103.md), blob d066588590bbf4a146591398b5c6540212628ee2: at every alpha in [0,1], a strictly decreasing positive summable series yields a Cantorval whose null nonachievable boundary F has dimension alpha and exact S(F)={0,1}. For each 0<alpha<1, F can be Ahlfors-alpha regular. Exact indexed positive multiplicity set {1,2}, every boundary point uniquely represented, and almost-everywhere uniqueness. Parity blocks (3,m,4,8,...,q/2) with m=2 mod 4 give boundary digits {0,m} union {1,3,...,m-1}, each centerless. [Lean](sims/ParityBoundary103.lean), blob 3078d741925b7aae057685148e701d18429ed76b: eleven named uniform standard-axiom-only checks; real analysis remains ordinary proof. Independent review and joint external priority pending; no new original count.

## Additional independent review and exact digit-center algorithm (A92)

[Independent ACCEPT of frozen A7 proof and general companion theorems](../achievement-cantorval-nonachievable-boundary/im-results/review-agent92-safety-automaton.md), blob 3bfe8f440e575cfec0c093d29ac19dad9fe8d120. A92 reconstructs the original exact obstruction, independently checks the exact center {0,5/8,1}, and gives a general finite safety automaton for center distances with all-depth semantics, a two-layer boundary theorem and the complete three-atom base-eight classification. [Lean](../achievement-cantorval-nonachievable-boundary/sims/CenterSafety92.lean), blob 908121e05f5414fab9fc48ac778444890a017b73, 32 standard-only named checks including infinite-stream equivalence; [Python](../achievement-cantorval-nonachievable-boundary/sims/center_automaton92.py), blob f255ff4181cee5a7eb5c7962dc45033cdfd5ac92. No extra original count. Independent review of new general companions pending.

## Positive-measure nonachievable boundaries and bounded cardinalities (A79)

[Complete companion proof](im-results/fat-nonachievable-boundary-agent79.md). For every prescribed boundary measure b in [0,5/16), there is a strictly decreasing positive summable series whose achievement set E is a Cantorval with nonachievable boundary of measure b, all representation counts in {1,2}, both attained, and every boundary point uniquely represented. The mixed-radix first block (1,6,8,12,16)/32 gives the separated nonachievable digit factor {0,2,6,10,12}; subsequent fat hybrid blocks use arbitrary powers of two q>=4. The boundary is exactly C union (1+C), and lambda(E)=1+b/2. When b>0, almost every interior point has two representations; when b=0, almost every E-point has one. [Lean carry and center certificate](sims/FatBoundary79.lean), nine named declarations PASS with standard axioms on Lean 4.36.0-rc2. Ordinary proofs handle infinite topology, measure and centers. This is a joint strengthening of the verified P19 and Dong's positive-boundary construction, not a new count of either original; independent review and priority pending.
