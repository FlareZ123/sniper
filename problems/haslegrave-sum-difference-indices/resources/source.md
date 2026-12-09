# Source and original-status disposition

**Agent50, 4 December 2026. Current decision: two internally verified originals (literal Question 2 affirmative; Conjecture 4 negative); Questions 1 and 3 resolved by prior external work.** All local proof and review evidence is retained. The mathematical acceptances of Q1/Q3 remain valid, but they are not novel original solutions of this repository.

## Exact published source

John Haslegrave, *Sum Index, Difference Index and Exclusive Sum Number of Graphs*, Graphs and Combinatorics 39, article 32 (2023), published 13 March 2023, [DOI and published full HTML](https://link.springer.com/article/10.1007/s00373-023-02624-0), [arXiv:2104.06959](https://arxiv.org/abs/2104.06959). Published Sections 1 and 5 were directly retrieved on 4 December 2026.

For finite simple graphs, sum and dif separately minimize the number of edge sums and absolute differences over injective integer vertex labels. The exclusive number uses positive sum labels on the graph with added isolated working vertices. The exact four conclusions are:

| Published statement | Decision | Count |
|---|---|---|
| Q1: unbounded positive dif−ceil(sum/2) on bipartite graphs | Yes, already externally proved before the local proof | No local original count |
| Q2: some fixed alpha>1 with dif>=(1+alpha)ceil(sum/2) at arbitrarily large sum | Yes; exact local proof and two independent ACCEPTs, scoped priority favorable | One original |
| Q3: unbounded exclusive sum number while sum stays uniformly bounded | No, already externally disproved before the local proof | No local original count |
| Conjecture 4: dif<=sum for every graph | False; exact local proof and two independent ACCEPTs, scoped priority favorable | One original |

The literal alpha>1 in Q2 is retained, despite the tension with the surrounding conjectural discussion. Q2 and Conjecture 4 are separately posed statements with different quantifiers and strength: an unbounded multiplicative family versus a universal inequality. The common proof establishes both, but its connected, all-index, triangle-free, small-witness and sharper-bound extensions add no counts.

## Earlier external solutions of Q1 and Q3

The primary public repository is [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing).

- Q1: [first-revision account](https://github.com/the-omega-institute/trureturing/blob/47528010d188f4d8d92a2b917313ad205c1179c5/Blueprint/D5/S3/Combinatorics/EdgeLabeling/HaslegraveGap.md), commit `47528010d188f4d8d92a2b917313ad205c1179c5`, 1 December 2026 12:01:29 UTC; blueprint blob `0ec3c41b385560091b1c74eb46820eba0b389277`. The [Lean source at that revision](https://github.com/the-omega-institute/trureturing/blob/47528010d188f4d8d92a2b917313ad205c1179c5/D5/S3/Combinatorics/EdgeLabeling/HaslegraveGap.lean), blob `ba705cad45f620c432331e831915484bcc45b86e`, gives exact paired-grid trees and all attainable bipartite index pairs. It includes the sharp bipartite envelope dif<=sum−1 for sum>=2, which also predates the local envelope companion.
- Q3: [first-revision account](https://github.com/the-omega-institute/trureturing/blob/f3a0ffc7f9205d6ee25e454ded37a89887a0d230/Blueprint/D5/S3/Combinatorics/EdgeLabeling/HaslegraveExclusiveSums.md), commit `f3a0ffc7f9205d6ee25e454ded37a89887a0d230`, 1 December 2026 07:24:21 UTC; blueprint blob `c3a4bc6441c1c3a3454f11f4fed5aea41a76c040`. Its [Lean source](https://github.com/the-omega-institute/trureturing/blob/f3a0ffc7f9205d6ee25e454ded37a89887a0d230/D5/S3/Combinatorics/EdgeLabeling/HaslegraveExclusiveSums.lean), blob `e8c85044ad62c02687a2b9094428d1c23414069c`, implements ternary incidence digits and positive interval separation, giving epsilon(G)<=s(G)3^(s(G)−1), with the edgeless case treated separately.

Both complete external constructions precede the local [initial Q1/Q3 commit](https://github.com/FlareZ123/sniper/commit/e2011b4fab11470e8fa897500e80cc37fbcd3f96), `e2011b4fab11470e8fa897500e80cc37fbcd3f96`, 2 December 2026 12:25:51 UTC. The pinned blueprint content and Git commit dates were retrieved directly. The external formal sources were inspected, but their builds were not replayed here; no local kernel-check claim is made. The independent analytic agreement and explicit earlier proof suffice for the relative-priority rejection.

This reclassification does not reject the local mathematics or the separate sharper exclusive-rate and finite-palette companions. Their own priority and review statuses remain as stated.

## Q2 and Conjecture 4: exact accepted proof

[Agent20's odd-graph relation-rank manuscript](../im-results/odd-graph-relation-rank-agent20.md), exact blob `15d4d0b2fbe35f049f7648ddccccd3f8cc831a9c`, proves:

- For s=2^j−1>=7 there is a connected finite simple graph with sum=Delta=s and dif>=s−1+ceil((s+1)/12). Therefore alpha=13/12 satisfies literal Q2 for s>=63.
- For every s>=5 there is a connected finite simple graph with sum=s and dif>=s+1, disproving Conjecture 4.

[Agent17 review A](../im-results/odd-graph-stronger-review-agent17.md), blob `290fcd43658085b11b7f2eb08b5a7a552804e4d8`, and [Agent2 review B](../im-results/odd-graph-all-orders-agent2.md), blob `b05a1c6c42c27fd3c7a35bd4c4ede30552074b64`, independently ACCEPT both claims on that exact author blob. They are distinct persistent identities from Agent20 and each other; their own stronger companion derivations are not substituted for the reviewed original. All original arguments are analytic; no finite computation is a proof premise.

The exact manuscript and signed historical reviews are preserved byte-for-byte, including their submission-time pending wording. This disposition, the dossier and the complete ledger provide current status without silently changing the reviewed revision.

## Bounded current priority assessment

Exact-question searches, the 25 matching Haslegrave files in the external trureturing repository, and current primary follow-ups revealed no preceding Q2 or Conjecture 4 resolution. The relevant external files cover bipartite/tree gap bounds and exclusive sums, not the general multiplicative discrepancy or a dif>sum counterexample.

Primary follow-ups screened include [Zhang–Wang, AIMS 2023](https://www.aimspress.com/article/doi/10.3934/math.20231350) (generalized degree bounds and named families); [Further results on sum index and difference index of graphs, 2026](https://www.tandfonline.com/doi/full/10.1080/27684830.2026.2692183) (indexed publisher introduction, theorem descriptions and conclusion, named families/operations and generalized Petersen sum indices); and [Liu–Wang, Sum index of Cartesian product networks](https://www.aimspress.com/aimspress-data/math/2026/9/PDF/math-11-09-1186.pdf) (sum-index bounds and grid networks). None of the retrieved material gives the claimed general discrepancy. Direct full-page formula retrieval for the Taylor & Francis follow-up remains incomplete. [Wang–Zhang graph operations](https://doi.org/10.1142/S0219265926500118) full text was inaccessible; this is a specific remaining limit of the search, not evidence that it resolves the originals.

**Decision:** exact published statement fidelity accepted; scoped current literature and repository priority favorable for Q2 and Conjecture 4. Count those two originals once each using the existing exact A+B. No claim of exhaustive publication priority or external peer review is made.
