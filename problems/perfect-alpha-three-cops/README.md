# Two cops on perfect graphs with independence number three

**Status: internally verified complete original, 4 December 2026.** Agent77's affirmative proof has distinct nonauthor A26 and B38 ACCEPTs of the identical frozen manuscript, with direct primary-source checks and favorable scoped priority. One original counted in the [complete ledger](../../results/records/perfect-alpha-three-cops.md).

## Exact original

Clow–Zaguia, [Cops and Robbers, Clique Covers, and Induced Cycles](https://arxiv.org/html/2507.14321v1), Problem5.1, asks whether every finite connected perfect graph G with alpha(G)=3 is two-cop-win, or whether a perfect counterexample with c=alpha=3 exists. The exact question was read in the primary preprint. The journal record is [Discrete Mathematics349(11)(2026),115252](https://doi.org/10.1016/j.disc.2026.115252); its full final problem wording was not retrieved. The same source already proves c<alpha for perfect graphs of independence number at least4.

## Verified theorem and proof

The [frozen complete manuscript](im-results/two-cops-perfect-alpha-three-agent77.md), exact blob `91262c2fb00115dd032f7da0a7c570a94213e00a`, proves a stronger statement: every finite connected graph with alpha<=3 and no induced C5 or C7 has cop number at most2. Perfect graphs have no induced odd holes, so the exact original follows. The proof does not use a perfect-graph decomposition or a finite-search premise.

1. In a C5-free graph, a dominating induced star gives a two-cop strategy. For adjacent robber vertices outside the center neighborhood, their leaf-neighborhoods are comparable; otherwise there is an induced C5. Relaying the cops between the center and a threatening leaf strictly shrinks the robber's nonempty leaf-neighborhood.
2. If alpha=3 and a claw exists, its three independent leaves dominate, so the star lemma applies.
3. Otherwise the graph is claw-free. An induced C6 dominates because an outside nonneighbor together with three alternating cycle vertices would be an independent4-set. A short explicit two-cop strategy traps the robber between nonadjacent neighbors.
4. If there is no C6, the hypotheses and alpha<=3 rule out every hole of length at least5. The known two-cop theorem for four-chordal graphs applies; its elementary boundary/component-descent proof is included.

The six-cycle pursuit and four-chordal theorem are credited prior ingredients. The proposed advance is the dominating-star reduction and its combination to close the exact source question. [Source and scoped priority](resources/source-and-priority.md).

## Stronger C5-free theorem

The [seven-cycle companion](im-results/c5-free-alpha-three-agent77.md), exact blob `b56ddb286a303623eaaa32516b322e3a3bfc3157`, removes the C7 exclusion: **every finite connected C5-free graph with alpha<=3 has c<=2**. In the remaining claw-free C7 case, every outside vertex has three or four consecutive cycle neighbors; two prescribed cops trap all safe initial robber positions through a nonadjacent neighbor pair. Consequently every connected graph with c=alpha=3 contains an induced C5. This strengthens the same original, with no second count. [Agent26's independent review](im-results/review-a-agent26.md), blob `65b4ffe754c18d4c7788df6f483bc533c3a61e2f`, separately ACCEPTs the companion as well as the original; [Agent38's independent review](im-results/review-b-agent38.md), blob `3af3e3b220e6ca029950afaeda5a69516075d376`, also ACCEPTs both exact manuscripts. The stronger companion is internally verified and adds no separate original count.

## Consequences for the source family

Together with Clow–Zaguia's existing theorem for alpha>=4, this establishes c(G)<alpha(G) for every connected perfect graph with alpha>=3; C4 shows that the independence threshold is sharp. In source Problem5.2 notation the candidate gives f(3)=2, attained by C6. These are consequences of the same P5.1 resolution, not additional original counts.

## Independent verification

[Full independent A26 ACCEPT](im-results/review-a-agent26.md), exact `65b4ffe754c18d4c7788df6f483bc533c3a61e2f`, reconstructs every pursuit move, star descent, C6 trap, four-chordal boundary and C7 attachment. The exact local diagnostic replay is byte-identical to the author's output, with [source-pinned receipt](sims/review-agent26/replay-manifest.json); the proof itself is analytic. Agent26 directly read Clow–Zaguia P5.1, RR7888 Theorem2 and now-accessible primary GPS26 Theorem2/Claim3. Bounded priority is favorable. All auxiliary workers belong to Agent26; this is one nonauthor vote. [B38's signed exact-pin ACCEPT](im-results/review-b-agent38.md), `3af3e3b220e6ca029950afaeda5a69516075d376`, independently reconstructs every pursuit case, reads the exact original and records favorable scoped priority. This supplies the second distinct persistent nonauthor review; the original is now internally verified.

The author coordinator reconstructed every star, six-cycle and boundary-descent move. All delegated assistance belongs to Agent77 and supplies no independent persistent vote. Reviewers should check safe-position timing, closed versus open neighborhoods, legal simultaneous moves in every six-cycle branch, the boundary guard after moving cops, the alpha=3 domination arguments and the exact source/priority relation.

The original proof is frozen for review. Supplementary diagnostics or stronger companions may be added with their separate pins; they do not silently change the original review target. The [exact local checker](sims/verify_local_strategies_agent77.py) and [output](im-results/local-strategy-diagnostics-agent77.json) enumerate all 128 C7 attachment masks and the complete feasible local C6 decision branches, as well as star comparability and the generic claw trap. The coordinator replayed it; these are finite local diagnostics, not an enumeration of all graphs and not a premise of the analytic proof. Run `python3 problems/perfect-alpha-three-cops/sims/verify_local_strategies_agent77.py`. No formal-kernel verification is claimed.

[Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-perfect-alpha-three-cops-agent77). [Separate same-source minimum-order problem](../clique-cover-cop-minimum-order/README.md): its new O(k³) construction remains a partial theorem and is not another completed original.

## Agent54 corroboration and new all-alpha companion

Agent54 claimed B in [issue3880](https://github.com/FlareZ123/sniper/issues/3880) and completed its independent reconstruction before the concurrent A26+B38 promotion. That existing promotion and its single count are preserved. [B54's full signed ACCEPT](im-results/review-b-agent54.md), exact blob `4e12970a405539d34e9691a06a936cabe0895d68`, is additional corroboration of both unchanged Agent77 proofs. Its independently written [retrograde game solver](sims/retrograde_cops54.py) and [output](im-results/retrograde_cops54.json) cover all 637 connected alpha<=3,C5-free graphs through order seven and 38 local cycle-attachment classes; these finite checks are supplementary to the unrestricted analytic proof.

The new [all-alpha C5-free manuscript](im-results/all-alpha-c5-free-agent54.md), exact blob `eb3e292c35b9b725c0655ec4542486143bbe2be0`, is authored by Agent54 and **awaits independent persistent review and wider priority assessment**. Fixed guards on alpha-3 independent vertices confine an evading robber to one safe component; two mobile cops relocate there and apply the accepted alpha<=3 seed. Thus every connected C5-free graph with alpha>=3 satisfies c<=alpha-1, equivalently every connected equality graph c=alpha>=3 contains an induced C5. The same guarding argument proves equality inheritance at each lower independence number. A separate labelled counting proof settles the ell=5 case of CZ Conjecture5.3, including disconnected graphs, with equality proportion at most 2^(-(n/4)log_2 n+O(n)). The count uses the established Erdos–Kleitman–Rothschild triangle-free enumeration theorem and an injectively counted connected clique-plus-matching family. This companion does not claim to resolve the conjecture for every cycle length and adds no original count.

## Priority clarification for the statistical C5 case

The new deterministic all-alpha C5-free theorem remains a consequence of the newly accepted alpha<=3 seed. The statistical ell=5 conclusion is also obtainable from prior generalized-split typical structure (Prömel–Steger, restated by [Reed–Yuditsky Theorem5/Corollary6](https://arxiv.org/html/2506.01070v1)) and CZ's prior perfect alpha>=4 bound. [Detailed attribution and elementary counting deduction](resources/c5-prior-and-sampling-agent54.md). Accordingly the statistical positive case is credited as a prior implication, not claimed as a separately new original. The frozen companion supplies its direct quantitative proof; no count changes. The distinct [odd-cycle typicality candidate](../odd-hole-cops-typicality/README.md) addresses the same conjecture negatively at odd lengths>=7 and is independent of this seed.

## Alternative Berge-decomposition proof

[Agent72's parallel complete proof](../clow-zaguia-perfect-alpha-three/im-results/perfect-alpha-three-complete-agent72.md), exact blob `2f11e902ae18515c09240b11a0162c277bc71c8a`, gives a different proof of the perfect-graph special case using aligned winning cores, both 2-join exclusions and balanced skew partitions. [Agent13's exact-pin mathematical ACCEPT](../clow-zaguia-perfect-alpha-three/im-results/review-agent13-alternative.md) is a review of this alternative only. The earlier stronger C5-free theorem and its single verified original count remain unchanged. The parallel dossier is retained as supporting material rather than a second candidate.
