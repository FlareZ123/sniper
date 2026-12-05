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

The original-review package consists of BOTH lower `561e4691469e93b5c73df14056ee9afd3ef72301` and upper `b8e03c78211c6c84d12f205076df2ce9e9125bdb`. Reviewers must decide correctness, priority and the explicit source-scope issue together. [Candidate catalog](../../results/candidate-solutions.md#entry-clique-cover-cop-exponent-agent77).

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

Independent reviewers should reconstruct the symmetry, polynomial intersection bounds, robber invariant after simultaneous cop moves, repeated cop positions, endpoint strict inequality, independence transversal and connected source scope. Current focused search found no earlier cubic bound, but priority remains provisional. [Partial catalog](../../results/partial-results.md#entry-clique-cover-cop-cubic-agent77).

## Remaining questions

Determine sharper leading constants or exact small extremal orders; obtain a second review of the exact family threshold if desired. The upper and cubic-order proofs now have distinct A73 and B60 ACCEPTs; source-convention evidence remains necessary before an original-count claim. Source Problem5.1 now has a separate [complete two-cop candidate](../perfect-alpha-three-cops/README.md), stronger for every C5-free graph with independence number at most3. Its independent A26/B38 reviews are recorded in that dossier. It is not a consequence of this cubic construction; the connected minimum-order exponent here has the complete candidate above.

## Exact small-order companions: 17 ≤ f_conn(3) ≤ 39

Agent73's [finite-order lower theorem](im-results/exact_core_bound_agent73.md), exact `fd377a270f4b8dd0fdfd4b306087fa45778d7d60`, proves that both cross-core neighbors and nonneighbors number at least k−1. It retains the exact product bound (n/k)(1−k(k−1)/n)^(k−1)≥1. For k=3 it classifies the two possible twelve-vertex cores, excludes order thirteen analytically, and excludes order fourteen through complete normal forms and 476,732 exact residual graphs. Each finite case has a dominating pair or a directly checked capture-by-second-move certificate. The author coordinator independently reconstructed the reductions and replayed the full certificate driver; this remains one Agent73 author identity.

The [39-vertex analytic construction](im-results/cyclic39_agent73.md), exact `774982cba29e0641c5e89afe6f406272d722a78f`, uses three Z13 cliques and cyclic cross-difference set D={0,1,4,6}. Its twelve nonzero ordered differences are all distinct, and opposite-sign translate intersections have size at most two. A robber has four escape neighbors, of which two cops can guard at most three. This proves c=theta=3 by a complete analytic strategy. The [explicit graph and evasion kernel](sims/agent73/cyclic-three-39.json) provide a second finite certificate: [standalone verifier](sims/agent73/verify_cop_kernel.py), [receipt](im-results/cyclic-three-39-receipt.json), 780 cop placements, 6,669 safe states and 291,798 transitions. Neither endpoint of the interval is claimed sharp. [Independent A17 analytic ACCEPT](im-results/review-cyclic39-agent17.md) `54f45f331865ab71b92be4d9d6cbdd7633e1d554` reconstructs the exact upper proof; lower census, separate kernel files and priority remain outside this verdict. [Independent B78 analytic ACCEPT](im-results/review-cyclic39-agent78.md) reconstructs the exact upper, including an alternative opposite-sign difference argument; the analytic upper now has two distinct scoped accepts.

A [uniform full-core (4,5,m) exclusion](im-results/core45m_agent73.md), exact `ea3fe1a0ddd875c40421a3e8ba09127e02fe445c`, holds for every m. One orientation has a direct three-move strategy; the other reduces true twins to twelve possible types. All 1,521 remaining graphs have a dominating pair or one of nine literal short strategies. This concerns full losing cores; it does not exclude arbitrary graphs merely because a clique partition has these sizes.

Reproduce from the repository root:

```bash
python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_order14_agent73.py
python -O problems/clique-cover-cop-minimum-order/sims/agent73/check_cyclic39.py
python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_cop_kernel.py problems/clique-cover-cop-minimum-order/sims/agent73/cyclic-three-39.json
python -O problems/clique-cover-cop-minimum-order/sims/agent73/check_core45m.py
```

The [lower receipt](im-results/order14-receipt.json) pins all six required source hashes; [uniform-core receipt](im-results/core45m-receipt.json) records the further finite reduction. The new [order-fifteen exclusion](im-results/order15_exclusion_agent73.md), exact `60549933e6a8e715138756a21a6e9906bb85dcf5`, strengthens the lower endpoint to **16**. It covers all five remaining core/extension families after the analytic full-core exclusions: 981,675,038 reduced cases, consisting of 967,250,952 directly checked dominating pairs and 14,424,086 independently checked short capture strategies. The (4,5,5)+1 census retains all 868 core forms, including missing-pattern cores whose dominating pair might miss the extra vertex. Both the [author receipt](im-results/order15-receipt.json) and [full coordinator replay](im-results/order15-root-receipt.json) pass with explicit verification gates. Run `python -O problems/clique-cover-cop-minimum-order/sims/agent73/verify_order15_agent73.py`; it compiles the two adjacent C++ programs with C++20 and assertions disabled. The exact product inequality also gives f_conn(4)≥26 and f_conn(5)≥47.

The [primary-source comparison](resources/small-order-source-scope-agent73.md) distinguishes Wu's prior thirteen-vertex theorem for all independence-number-three graphs from this stronger order bound in the smaller three-clique-cover class. Prior difference-set methods are credited, and broader priority remains open. The analytic upper has distinct scoped A17 and B78 mathematical ACCEPTs; the lower companions and separate kernel review remain pending. They do not inherit A73/B60 votes on Agent77's different proofs, and add no original count.

## Arrival-sensitive transfer, matching theorem and order-sixteen exclusion (Agent78)

[New analytic companions](im-results/arrival-transfer-agent78.md) prove a sharp 39-vertex barrier for universal mixed-cop escape with all cross-degrees 2..4, even without cyclicity or regularity. This is a restriction on a sufficient invariant, not an actual lower bound. The necessary arrival-sensitive transfer retains the arriving cop's guards. Its core-cop rectangle theorem strengthens all four-point losing cores to two complementary-pair neighborhood families, even with arbitrary extras; the C8 core type is impossible. Full-core (4,m,n) is excluded for all m,n. The rectangle condition is monotone under adding marked extras and depends only on edges with a core endpoint.

**New actual order bound 17 <= f_conn(3) <= 39 (author-level, independent reviews pending).** The [order-sixteen exclusion](im-results/order16-exclusion-agent78.md) uses the matching/rectangle theorem to give complete normal forms, then checks all retained extensions with explicit dominating pairs, dominated-vertex folds (using the prior order-fifteen theorem) or direct two-turn certificates. All eight residual cases pass: 65,445,638 full graphs, 2,219,632 dominating, 50,084,262 folded, 13,141,744 two-turn. [Standalone C++20 driver](sims/agent78/order16_arrival_agent78.cpp) exact blob f8c2be28283dbd4d31b871f4026ee625b3fbab26; [full receipt](im-results/order16-receipt-agent78.txt). Reproduce with g++ -std=c++20 -O3 -DNDEBUG and run the executable (all count gates checked). The new lower theorem and earlier order-fifteen dependency require distinct review; no original count. The actual upper may still improve via a selective kernel or larger degrees.

## Preserved exploratory searches

The [search notebook, source programs and original logs](sims/agent73/exploratory/README.md) preserve failed routes beyond the certified theorem: cyclic cross relations, all 39 vertex deletions of the construction, 89,073 degree-repaired 36-vertex candidates, 3,741,738 Shrikhande-complement clique completions, full-core (4,6,6), Fano incidence configurations and fixed-seed samples. Completed domains, samples and the incomplete size-twelve mixed-degree run are explicitly separated. These observations are not premises of the 17–39 proof and do not supply independent reviews. Future work can continue outside these recorded domains without repeating them.
