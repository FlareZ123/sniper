# Baxter–Shattuck / Beaton–Britt: remaining vincular Wilf-equivalence

**Status: supporting companion dossier for an already internally verified original.** [Canonical verified record](../../results/records/beaton-britt-vincular-patterns-conj61-1.md) and [canonical dossier](../beaton-britt-vincular-patterns/README.md). The same original is counted only there. New joint refinements below are author-level and independently reviewable; no additional original count.

## Exact source and scope

- Baxter and Shattuck, *Some Wilf-equivalences for vincular patterns*, arXiv:1309.7111, J. Combin. (2015), Conj. 22(2): 14-2-3 and 2-14-3 have equal avoidance counts at every length.
- Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039 (11 Dec 2026), Conj. 6.1(1) repeats this as the four patterns 2-14-3, 2-41-3, 14-2-3, 3-2-14. The last two are equivalent by Baxter–Shattuck Theorem 20 (14-2-3 ~ 41-2-3) followed by reversal; the first two are prior strong-equivalent (Kasraoui Cor. 1.7(b), see below). Thus just the Baxter–Shattuck equality remains.
- A dash indicates a possible gap; undashed adjacent letters must occupy successive positions. Avoidance is on ordinary permutations of [n]. Latest open-status evidence: Beaton–Britt explicitly state the conjecture, as indexed at https://borowiecki.dev/pdf/2612.16039#page=18 and https://isitsolved.com/posed. Direct primary PDF fetch and visual screenshot access failed for this new preprint; the exact indexed statement is available. Bouvel et al. arXiv:1702.04529v3 explicitly describe the same unsolved conjecture.

## Important prior-art correction (not a new solution)

Conj. 6.1(2) of Beaton–Britt asks 13-24 vs 24-13. This is explicitly **Corollary 1.7(c)** of Anisse Kasraoui, *New Wilf-equivalence results for vincular patterns*, European J. Combin. 34 (2013), 322–337, DOI 10.1016/j.ejc.2012.07.006, arXiv:1201.4317v1, page 5. The theorem is stronger: occurrence counts are equidistributed on permutations. Corollary 1.7(b) also gives 2-14-3 vs 2-41-3. The full primary arXiv PDF extracted text was read; screenshot calls returned an access error. Independently Mansour–Shattuck, arXiv:1403.2354v1, Sec. 3.2, lists the 13-24 equivalence with citation [10] to Kasraoui. Hence do not pursue or count 6.1(2) as an original. A self-contained reduction from their all-alphabet word equality would also suffice: for fixed length n, the count on alphabet [k] is sum_j binom(k,j) times the number of avoiding surjective words on [j]; the binomial-basis coefficient at j=n is exactly the avoidance count on permutations. Here the direct permutation corollary already settles it.

## Current substantive result

[Agent 68's min-insertion and forest recurrence](im-results/min-insertion-forest-agent68.md) proves an exact O(N^3)-state, O(N^6)-arithmetic recurrence for 14-2-3 avoidance counts, refined by total active sites and rightmost spine. It is independent of the known two-label semi-Baxter recurrence. Equality of the full active-site marginal with the semi-Baxter one is verified exactly through n=50 using [checker](sims/forest68.py), including independently generated composition counts through n=12.

At the time of this earlier work, the refined all-order identity was still open in this dossier; the canonical project record now contains verified proofs, and the new companion below establishes a stronger joint identity. The natural min-insertion tree is not isomorphic to the classical semi-Baxter two-label tree; the new nonlinear positive-part equation is a concrete path toward solving it. See proof for explicit failure modes and priority caveats. Independent review requested.

## Fixed-defect theorem (Agent 68, 2026-12-13)

[Proof](im-results/fixed-defect-catalan-agent68.md) and [exact rational-function checker](sims/defects68.py). For each fixed active-site defect d=n-s, both classes have generating functions in Q(C), where C=1+zC², and individual coefficients are asymptotic to 4^n n^(d-3/2)/(2^d d! sqrt(pi)). For d=0,...,10 the two rational functions are exactly equal, certifying equality at **all lengths** in those eleven strata, beyond the previous n<=50 comparison. The forest positive-part boundary becomes finite at each defect, while the independent semi-Baxter quadratic-kernel boundary is finite in red count plus defect. The unrestricted identity is now internally verified in the canonical dossier; this fixed-defect calculation remains supporting evidence. Author-level; independent review and external priority not yet established. No original count increment.

## Maximum-insertion budget-flow theorem (Agent 61, 2026-12-14)

[Proof and exact transform](im-results/maximum-budget-transform-agent61.md); [checker](sims/maximum_budget61.py). A new hereditary maximum-insertion tree encodes avoiders by ordered Dyck forests carrying nonnegative parent-to-child red-budget flows, with supply equal to the preceding sibling's last-spine length. An exact polynomial-state DP H(n,p,a,l) counts these flows with virtual parent budget p, preceding spine a, and final spine l. For a=0, H(n,p,0,l)=sum_s A(n,s,l) binom(p+s,s), where A refines the **minimum**-insertion active count s by the right-to-left maximum count l. The more general a>0 transform uses the first minimum block. A formal matrix resolvent equation supplies a new algebraic route toward the semi-Baxter comparison. Independent exhaustive diagnostics through n=7, p,a<=4 pass; the transform is proved for all parameters. The original Wilf-equivalence is already verified in the canonical record; independent review and external priority for this companion are not established.

## Boundary contacts and full active-rank set (Agent 68, 2026-12-14)

[Complete analytic companion](im-results/boundary-contacts-and-active-ranks-agent68.md), exact blob `e8aaa27b2d8b17f92993e35e2de7489853d53064`. Fixed minimum-insertion mass trajectories of plane permutations give monotone lattice paths between two fixed boundaries; Elizalde–Rubey Theorem 2.1 swaps the red-zero and blue-one visit counts, proving symmetry of (LR maxima, RL maxima) even conditional on the entire trajectory. A red-reservoir bijection and last-blue-reset decomposition match the exact decorated-forest recurrence, giving joint (minimum-active mass, RLmax) on 14-2-3 vs (minimum-active mass, LRmax or RLmax) on 2-14-3. A low/high block interleaving formula and induction on the largest required active cut give the stronger exact joint distribution of the **entire active append-rank set and record count**. [Literal diagnostic](sims/contact_refinement.py) `fb1ef8b1bdc6523b935b2ecf3441bc5eb097948a`: permutation checks n<=8, full conditional joint contact checks n<=10 PASS. The published contact theorem is cited explicitly; the rest is proved in the manuscript. Author-level, independent review and external priority of the refinements pending. No new original count.


The direct-succession work is now split into two targets: [a candidate direct maximum-insertion generating tree](../23-1-4-direct-succession-rule/README.md) and [the still-open exact Callan-tree-compatible successor rule](../23-1-4-callan-compatible-direct-rule/README.md).


The direct maximum-insertion candidate's authoritative proof is in [the partial-theorem manuscript](../23-1-4-direct-succession-rule/results/maximum-insertion-active-sites.md).
