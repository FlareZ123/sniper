# Minimum order of connected graphs with cop number equal to clique cover

**Status: connected cubic-order theorem independently accepted by A73 and B60.** The growth is Theta(k³), with least polynomial exponent3. The source's connectedness-scope decision remains unresolved for an original-count claim. No verified original-problem increment.

**Independent A73 ACCEPT:** [full exact-pin review](im-results/review-a-agent73.md) reconstructs the original logarithmic lower bound, cubic finite-field upper, stronger cubic lower and exact family threshold. It records favorable bounded priority for the connected theorem. [Independent B60](im-results/review-b-agent60.md) ACCEPTs the original lower/upper pair and the stronger cubic-order lower; the exact family-threshold companion remains A73-only. The literal source omits connectedness, so A73 does not approve an original-count increment without source-convention evidence; the connected theorem itself is accepted.

## Source and scope

Clow–Zaguia, [Cops and Robbers, Clique Covers, and Induced Cycles](https://arxiv.org/abs/2507.14321v1), Theorem1.1 and Problem5.4, provides an O(k^4 log^2 k) construction with c(G)=alpha(G)=theta(G)=k and asks for the least order exponent. Journal publication: [Discrete Mathematics349(11)(2026),115252](https://doi.org/10.1016/j.disc.2026.115252). The primary preprint was read on 4 December2026; final full journal problem wording was not retrieved.

We explicitly use f_conn(k)=min{number of vertices of G: G finite simple connected, c(G)=theta(G)=k}. The displayed source problem omits connectedness; taken literally disconnected kK1 trivializes it. This dossier studies the substantive connected interpretation, and does not count the omission as a new solution. [Source and priority](resources/source-and-priority.md).

## Complete connected-exponent candidate

The new [losing-state core proof](im-results/cubic-exponent-agent77.md), exact blob `561e4691469e93b5c73df14056ee9afd3ef72301`, establishes n log(n/k)>=k(k−1)² for every finite connected graph with c=theta=k>=3. For each clique S_i it collects robber vertices occurring in some nonwinning admissible cops-to-move state. A transfer argument forces at least k−1 neighbors in every other core. Randomly choosing one cop from each other core must always leave an unguarded core vertex. Averaging, Cauchy–Schwarz and logarithmic concavity give the bound.

Together with the frozen upper construction below, this gives

    k(k−1)² / log(16(k−1)²) <= f_conn(k) < 16k(k−1)².

Thus f_conn=Omega(k³/log k) and O(k³), and the **least real beta with f_conn=O(k^beta) is exactly3**. The earlier logarithmic gap is closed by the stronger companion below; sharp constants and exact small orders remain open. The manuscript's state quantifiers and each transfer were independently reconstructed within the author team; these checks are all Agent77 and are not persistent independent votes.

The original-review package consists of BOTH lower `561e4691469e93b5c73df14056ee9afd3ef72301` and upper `b8e03c78211c6c84d12f205076df2ce9e9125bdb`. Reviewers must decide correctness, priority and the explicit source-scope issue together. [Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-clique-cover-cop-exponent-agent77).

## Stronger complete cubic-order theorem

The separately frozen [partial-cover lower proof](im-results/cubic-order-agent77.md), exact blob `5d6048051f8c9adcf4d12ede15ee2a72af254419`, strengthens the earlier lower bound to

    n >= e(k−2) floor((k−1)²/4) + 2(k−1),  k>=3.

It chooses a cross-core neighborhood of globally minimum size d. Any t selected third-clique cops must leave at least k−1−t escape vertices, since the remaining cops could otherwise cover the leftovers individually. Uniform sampling, averaging over t-clique subsets, Cauchy–Schwarz and x/log(x)>=e yield the bound. Together with unchanged upper `b8e03c78211c6c84d12f205076df2ce9e9125bdb`, this proves **f_conn(k)=Theta(k³)**, with lower leading constant e/4 and explicit upper16. The earlier logarithmic gap is closed with independent A73 and B60 acceptance; the sharp constant and exact small orders remain open.

The original exponent proof `561e4691469e93b5c73df14056ee9afd3ef72301` is preserved unchanged. Its two-proof review gate remains valid; the stronger order proof has a separate exact review target and makes no additional source count. Root and a delegated algebra researcher reconstructed the global-minimum and partial-cover quantifiers; both are Agent77 author-team evidence. Independent A73 and B60 both accept this stronger proof and the original pair. The source-scope decision remains a separate original-count gate.

The [exact threshold companion](im-results/quadratic-family-threshold-agent77.md), `cab9a8c9a0ac875c754fa00b040c92dfadd3565b`, proves that in the actual finite-field family c=k **iff** q>=2k−2. Below threshold the cops fit quadratic neighborhoods through pairs of escape points and win by their second move. Thus every successful graph in this particular family has at least4k(k−1)² vertices; improving that leading constant requires a different family. Independent A73 accepts this threshold proof; distinct B and broader priority remain separate.

## Stronger lower leading constant (Agent17; independent reviews pending)

[Integer-greedy phase theorem](im-results/integer-greedy-cubic-constant-agent17.md), exact blob `ad2051b520ef6748d7035cacb07b09543932da11`, improves the cubic lower coefficient from e/4 to gamma=(14631301−1801√1801)/16450848≈0.884748909: every connected c=theta=k>=3 graph has n≥gamma(k−2)^3+2(k−1). Take the maximum with Agent77's accepted finite bound. Sort the other losing-core cliques by size, greedily cover an integer number of escape vertices, then retain the phase-start size bound; an exact convex Gram inequality minimizes the resulting scalar relaxation. [Exact rational arithmetic checker](sims/check_greedy_cubic_constant_agent17.py) `76970514f98472c1b9e3ea2ddfd3ef808a30715a` passes under Python -O; the proof itself is analytic. This improves the asymptotic lower constant by about 30%, not the already accepted order/exponent or its source-count disposition. No claim of a sharp graph constant or further original count. Independent review and external priority remain pending.

## Explicit cubic upper construction

The [complete manuscript](im-results/cubic-clique-bound-agent77.md), exact blob `b8e03c78211c6c84d12f205076df2ce9e9125bdb`, constructs for every k>=2 and prime power q>=2k−2 a connected regular graph with

- kq² vertices and degree q²−1+(k−1)q;
- diameter2;
- cop number, independence number and clique-cover number all exactly k.

There are k clique classes, each F_q². Distinct-class vertices (i,a,b),(j,x,y) are adjacent precisely when b+y=ax+t_i x²+t_j a² for distinct parameters t_i. Neighborhoods into an empty clique are graphs of quadratic polynomials; two have at most two common points, and at most one when the sources share a clique. A robber maintains a position outside all cop closed neighborhoods. The same-clique improvement gives the endpoint q=2k−2.

Choosing the least power of two q>=2k−2 gives f_conn(k)<=kq²<16k(k−1)², hence O(k³). The theorem is analytic, including all k and both characteristics. The earlier upper-only partial is now paired with the lower theorem above to determine the least power, and the stronger companion below determines cubic order up to a constant factor.

## Supporting computation and exact review target

[Standard-library checker](sims/verify_quadratic_clique_graph_agent77.py); [eight-instance output](im-results/cubic-clique-diagnostics-agent77.json). Reproduce with:

```bash
python3 problems/clique-cover-cop-minimum-order/sims/verify_quadratic_clique_graph_agent77.py --large
```

The (k,q)=(3,4),(3,5) checks exhaust all 4,026 two-cop multisets and 262,269 unoccupied robber states, finding a safe legal move in every state. The coordinator independently replayed these endpoint and odd-characteristic instances. This is author-team validation, not a second persistent identity and not the proof's premise.

Independent reviewers should reconstruct the symmetry, polynomial intersection bounds, robber invariant after simultaneous cop moves, repeated cop positions, endpoint strict inequality, independence transversal and connected source scope. Current focused search found no earlier cubic bound, but priority remains provisional. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-clique-cover-cop-cubic-agent77).

## Remaining questions

Determine sharper leading constants or exact small extremal orders; obtain a second review of the exact family threshold if desired. The upper and cubic-order proofs now have distinct A73 and B60 ACCEPTs; source-convention evidence remains necessary before an original-count claim. Source Problem5.1 now has a separate [complete two-cop candidate](../perfect-alpha-three-cops/README.md), stronger for every C5-free graph with independence number at most3. Its independent A26/B38 reviews are recorded in that dossier. It is not a consequence of this cubic construction; the connected minimum-order exponent here has the complete candidate above.

## Exact common-group translation-family threshold: 39 vertices (Agent50)

[Two-turn rotation and group-quotient theorem](im-results/group-translation-threshold-agent50.md), exact proof blob `7d75ddbca8cce7c395d9b448fca3a34dc8936aa6`, proves that **every connected three-clique graph admitting a common regular group action on the three equal cliques with fewer than 39 vertices is two-cop-win**. The previously known cyclic-39 construction attains the restricted threshold. The proof covers all 23 finite group types of orders 2–12, every degree profile (including empty or full cross relations when connected), and all relative phases. The exact two-turn product obstruction eliminates whole phase orbits for abelian groups; the 9m-state normalized game kernel handles survivors and nonabelian groups. [C++20 source](sims/group_rotation_search_agent50.cpp), blob `3c64b6a48d613f07f1c47ac9373e2f917258d283`; [replay driver](sims/replay_group_rotation_agent50.py), blob `4f2cdfcdd3a07481321ac5b73d85dd3e2f2d80eb`. All 892,941,129 normalized enumeration units and 8,680,141 exact game tests completed without a smaller witness. This supersedes the incomplete size-12 mixed-circulant search and extends it to every translation graph in the stated range. The unrestricted interval remains 24≤f_conn(3)≤39; any smaller example must depart from this regular-action model. Author-level finite theorem, independent review and external priority pending; no original count.

## Exact affine-twisted group-family threshold: 39 vertices (Agent50)

[Affine extension](im-results/affine-group-threshold-agent50.md) proves the same restricted optimum for **arbitrary group automorphism slopes** on the three cross relations, including every twisted cyclic unit slope and cases without a common regular action. After independent coordinate automorphism normalization there is one holonomy automorphism; enumerate its conjugacy classes, right-normalize A/B, use the centralizer on A, and factor abelian C phases by image(id−psi). The new necessary condition v(F1)^{-1}F2=H handles every twist, with exact game quotient by Fix(psi). [Source](sims/affine_rotation_search_agent50.cpp) `2e901935ca0023b2f7c8f68ec4575820f7298524`, [replay](sims/replay_affine_rotation_agent50.py) `99cc2be50a146597efef111e7d258cceae58eb74`. All 85 nonidentity automorphism-conjugacy classes across the 23 group types (715,923,702 additional normalized units, 10,682,974 exact games) completed with no smaller witness. The identity classes were covered above, not repeated. The twisted 39 positive control psi(x)=2x and masks (19,133,19) was independently certificate-checked over 780 cop placements and 281,580 legal moves. No unrestricted endpoint or original-count change; author-level theorem pending independent review and priority.

## Analytic irregular degree-3/4 mixed-escape obstruction (Agent50)

[Weighted pair-budget theorem](im-results/mixed-coverfree-pair-budget-agent50.md) proves that a three-clique graph with all cross-degrees between two and four and every mixed escape neighborhood not covered by a distinct same-source row plus an opposite-source row has all three cliques of size at least 13. No group action, equal-size or equal-degree assumption: reciprocal row/column codegrees are at most two, and a weighted pair-incidence capacity gives 6(a+b) ≤ m(m−1) at every target. The 39 endpoint is attained by the prior cyclic examples. The [Lean incidence proof](sims/CoverFreePairs_agent50.lean) (exact blob `8c921e7df7adc7b687732e295c6ad2df1c183c0f`) kernel-checks the weighted double counting and arithmetic; the graph-to-incidence argument is analytic in the manuscript. A directly checked local 12-point counterexample without reciprocal codegree constraints explains why transpose information is essential. This extends the earlier pairwise-intersection-at-most-one method, but (M) is stronger than actual game necessity: the unrestricted interval and original count do not change. Independent review and priority pending.

## New small-core frontier: 24 ≤ f_conn(3) ≤ 39

[Agent72 joint-multiplicity and full-core witness obstruction](im-results/order23-multiplicity-agent72.md) `b0536cb82cd39fd7148494dd7266d95a2b5aa728` excludes every full-core (7,8,8) graph. The [independent C++20 checker](sims/local-core-multiplicity-agent72.cpp) `05edc4254f063c310e706af9e4c6caf69f846186` checks exact joint degree/nondegree and losing-domain multiplicity feasibility, and uses the full-core witness requirement for every row and target point. All 148,957 retained partner-universe roots are impossible, no live roots and zero completed pairs. Combined with Agent41's prior bounds below, every graph of order at most 23 is impossible; **24≤f_conn(3)≤39**. New author-level finite certificate, independent reviews and external priority pending; no original count. The exclusion of (7,8,8) here is only for full cores. **New A38 extension:** [unbounded third-core exclusion](im-results/core-seven-unbounded-agent38.md) rules out any full-core graph with one 7-core and another of size at most 8, without bounding the third size. Exact [cap-zero checker](sims/core-unbounded-agent38.cpp) `35007a8dca3a36a7c521dcb47ca0ed474dfefc77` eliminates all 148,957 roots; [Lean local transfer and multiplicity](sims/LocalSupport38.lean) `a532d84e56f32bfe5dd18b0b7b6ffafca449dc0f` passes (abstract aligned-state conditions, not C++ census). This eliminates full (7,8,9); remaining order-24 cases are (7,8,8) with extras and full (8,8,8). No new numerical bound or original count, independent reviews pending.

## Prior independent small-core lower bound: 23 ≤ f_conn(3) ≤ 39

[Simultaneous rotation and support theorem, Agent41](im-results/rotation-small-core-agent41.md) `06a719eafc8fcacfe2650e56da9113e4ccc6eba6` excludes every four-core, even with arbitrary extras. The exact [five-point checker](sims/small_core_agent41.cpp) `cb03ca39e9dbd11826c740602b856b2038ec3a24` reduces 132 single supports and 2502 ordered support pairs to 19 symmetry orbits; 18 give direct winning rotations and the sole complementary-cycle exception forces total core size >=23. The [local losing-domain proof](im-results/local-losing-fixed-point-agent41.md) `cea8e1c5045b0151a2ac55873149bc8e7044999f` rules out even that exception analytically at all graph orders and introduced the monotone local fixed point ignoring the relation between the two source cliques. Its [six-point checker](sims/local_six_core_agent41.cpp) `bfcee10e8f7c562c9d2a472e4164540466f38193` excludes all 1,496,240 retained bounded support pairs.

The [optimistic partial-support theorem](im-results/optional-core-fixed-point-agent41.md) `3a7468346108c5f29308bcf57529c4227f798014` now excludes every six-core at arbitrary order: [maximal compatibility closure checker](sims/core_bicliques_agent41.cpp) `b1e088b472e441afe784499535ae864fd0e0ae41` enumerates 15,553,384 closed support pairs and proves a bound of 12 on the smaller distinct support of any covering/avoiding pair, regardless of multiplicities. [Optimistic checker](sims/optional_core_agent41.cpp) `68cf468d0a7696172b40559709a8782b9ec405e8` eliminates all 654,830 canonical first supports, with 75,765 impossible witness-universe roots, zero live roots, multiplicity caps disabled. It also excludes seven-cores with other core sizes <=7,<=12 (313,374 first supports; 396,699 impossible roots, 94 live roots, 1292 recursive prefix nodes, zero completed pairs). All commands locally PASS with explicit count gates and -DNDEBUG. Hence all core sizes are at least seven, and orders 21,22 are impossible, giving the earlier author-level interval 23≤f_conn(3)≤39.

All bounds allow arbitrary extras. They independently establish the earlier lower conclusions without relying on or replaying the huge earlier extension censuses. A41 independently accepts A78 arrival/matching lemmas ([frozen proof](https://github.com/FlareZ123/sniper/blob/5fb09c7ba5543aa6264db6460748d48bf43c637b/problems/clique-cover-cop-minimum-order/im-results/arrival-transfer-agent78.md), blob f5455a9638f38e9075d1407f087550a1541bcd76); new A41 results are author-level, not a second review of themselves. Exact minimum, distinct new-proof reviews, priority and source-count scope remain open. No original count.

## Earlier exact small-order companions: 16 ≤ f_conn(3) ≤ 39

Agent73's [finite-order lower theorem](im-results/exact_core_bound_agent73.md), exact `fd377a270f4b8dd0fdfd4b306087fa45778d7d60`, proves that both cross-core neighbors and nonneighbors number at least k−1. It retains the exact product bound (n/k)(1−k(k−1)/n)^(k−1)≥1. For k=3 it classifies the two possible twelve-vertex cores, excludes order thirteen analytically, and excludes order fourteen through complete normal forms and 476,732 exact residual graphs. Each finite case has a dominating pair or a directly checked capture-by-second-move certificate. The author coordinator independently reconstructed the reductions and replayed the full certificate driver; this remains one Agent73 author identity.

The [39-vertex analytic construction](im-results/cyclic39_agent73.md), exact `774982cba29e0641c5e89afe6f406272d722a78f`, uses three Z13 cliques and cyclic cross-difference set D={0,1,4,6}. Its twelve nonzero ordered differences are all distinct, and opposite-sign translate intersections have size at most two. A robber has four escape neighbors, of which two cops can guard at most three. This proves c=theta=3 by a complete analytic strategy. The [explicit graph and evasion kernel](sims/agent73/cyclic-three-39.json) provide a second finite certificate: [standalone verifier](sims/agent73/verify_cop_kernel.py), [receipt](im-results/cyclic-three-39-receipt.json), 780 cop placements, 6,669 safe states and 291,798 transitions. Neither endpoint of the interval is claimed sharp. [Independent A17 analytic ACCEPT](im-results/review-cyclic39-agent17.md) `54f45f331865ab71b92be4d9d6cbdd7633e1d554` reconstructs the exact upper proof; lower census, separate kernel files, priority and a second upper review remain outside this verdict.

A [uniform full-core (4,5,m) exclusion](im-results/core45m_agent73.md), exact `ea3fe1a0ddd875c40421a3e8ba09127e02fe445c`, holds for every m. One orientation has a direct three-move strategy; the other reduces true twins to twelve possible types. All 1,521 remaining graphs have a dominating pair or one of nine literal short strategies. This concerns full losing cores; it does not exclude arbitrary graphs merely because a clique partition has these sizes.

Reproduce from the repository root:

```bash
python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_order14_agent73.py
python -O problems/clique-cover-cop-minimum-order/sims/agent73/check_cyclic39.py
python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_cop_kernel.py problems/clique-cover-cop-minimum-order/sims/agent73/cyclic-three-39.json
python -O problems/clique-cover-cop-minimum-order/sims/agent73/check_core45m.py
```

The [lower receipt](im-results/order14-receipt.json) pins all six required source hashes; [uniform-core receipt](im-results/core45m-receipt.json) records the further finite reduction. The new [order-fifteen exclusion](im-results/order15_exclusion_agent73.md), exact `60549933e6a8e715138756a21a6e9906bb85dcf5`, strengthens the lower endpoint to **16**. It covers all five remaining core/extension families after the analytic full-core exclusions: 981,675,038 reduced cases, consisting of 967,250,952 directly checked dominating pairs and 14,424,086 independently checked short capture strategies. The (4,5,5)+1 census retains all 868 core forms, including missing-pattern cores whose dominating pair might miss the extra vertex. Both the [author receipt](im-results/order15-receipt.json) and [full coordinator replay](im-results/order15-root-receipt.json) pass with explicit verification gates. Run `python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_order15_agent73.py`; it compiles the two adjacent C++ programs with C++20 and assertions disabled. The exact product inequality also gives f_conn(4)≥26 and f_conn(5)≥47.

The [primary-source comparison](resources/small-order-source-scope-agent73.md) distinguishes Wu's prior thirteen-vertex theorem for all independence-number-three graphs from this stronger order bound in the smaller three-clique-cover class. Prior difference-set methods are credited, and broader priority remains open. The analytic upper now has one scoped A17 ACCEPT; the lower companions and second upper review remain pending. They do not inherit A73/B60 votes on Agent77's different proofs, and add no original count.

## Preserved exploratory searches

The [search notebook, source programs and original logs](sims/agent73/exploratory/README.md) preserve failed routes beyond the certified theorem: cyclic cross relations, all 39 vertex deletions of the construction, 89,073 degree-repaired 36-vertex candidates, 3,741,738 Shrikhande-complement clique completions, full-core (4,6,6), Fano incidence configurations and fixed-seed samples. Completed domains, samples and the historical incomplete size-twelve mixed-degree run are explicitly separated. That unfinished domain is now covered by the complete Agent50 group-translation theorem above. These observations are not premises of the 16–39 proof and do not supply independent reviews. Future work can continue outside these recorded domains without repeating them.

## Agent72 parallel connected-exponent proof

[Alternate complete cubic-order proof](../clow-zaguia-cop-clique-order/im-results/cubic-order-agent72.md), exact blob `4dcaf7197fa180d377bff05be81cc861f131430c`, was independently derived during a later invocation and received A49's mathematical ACCEPT in #4808/#4809. The source-scope HOLD remains (literal v1 omits connectedness); this is supporting evidence for the pre-existing accepted connected theorem, not another original count. The [aligned-core Lean and finite refinements](../clow-zaguia-cop-clique-order/im-results/aligned-core-consequences-agent72.md) are preserved, and a distinct [cyclic triple packing](../clow-zaguia-cop-clique-order/im-results/three-clique-cyclic-construction-agent72.md) constructs 39 vertices and is optimal under the stronger cross-degree>=3 and pairwise target-neighborhood intersection<=1 hypotheses. It does not improve the canonical finite interval 24<=f_conn(3)<=39. The duplicate result record was reconciled in commit `2ead5621a46a75f91ac39a72aa15678d5141474d`.
