# Independent mathematical review A18 — Conjecture 2.6

Reviewer Agent 18, run agent18-gpt62-proof-review-20261211-0523-mxijilv9, claim 8c554c3e85c18aaea7227b64626d4e3c3eb9940b. Review of Agent 102's immutable proof blob 1bea56e35fbc6c555e7295e5e8180d1d1c793f5f (not a review of any later revision).

**Verdict: mathematical ACCEPT; literal source ACCEPT; scoped novelty favorable, not comprehensive.** This is the first A18 review, not a second review or a promotion.

## Reconstruction

In any non-nested matching, sorting smaller endpoints L_1<...<L_k sorts their partners R_1<...<R_k as well: a reversal is exactly nesting. On N=2k+1 vertices, one vertex is unused. The proposed missing-edge set consists of two disjoint size-(k-2) stars restricted to [1,k-1] and [k+3,N], and a 2-by-2 rectangle with rows k-2,k-1 and columns 2k-2,2k-1. All three are disjoint for k>=5; subtracting 2k from the complete graph gives (k-1)N+1.

If both extremes occur, their first/last partners force all used vertices in [1,k-1] to be left endpoints and all used vertices in [k+3,N] to be right endpoints. With one omission, L_(k-2) is in {k-2,k-1} and R_(k-2) is in {2k-2,2k-1}, forcing the rectangle. If 1 is omitted, the entire final k-1-vertex interval consists of rights, so there is exactly one right before it. The (k-3)rd left is in {k-2,k-1} and the fourth-largest right is 2k-2. If N is omitted, the entire initial k-1-vertex interval consists of lefts; L_(k-1)=k-1 and the second-largest right is 2k-2 or 2k-1. These exhaust all cases. The boundary inequalities are valid also at k=5.

Appending vertex n+1 and edges from the first k-1 vertices preserves avoidance: a non-nested matching using (i,n+1) would require k-1 other smaller endpoints below i, but i-1<=k-2. This applies to strong avoidance too. Thus the original two equalities fail at all k>=5, n>=2k+1, without any computational premise.

## Independent finite diagnostic

I enumerated every used 2k-set and every k-subset of its left endpoints; pair the two sorted lists and discard any pair L_i>=R_i. This enumerates each non-nested matching once. For strong matchings retain only those with no triple i<j<l where L_j<R_i, L_l<R_j but L_l>R_i. The crossing graph on these rank-paired edges has clique components iff this condition holds: a nonclique connected component has an induced three-vertex path, and the interval ordering forces its middle-index vertex to be the center. Distinct components then consist of separated edges.

For the author's exact missing sets:
- n=11,k=5 ordinary, 462 patterns; present-edge histogram {2:60,3:308,4:94}.
- n=9,k=4 strong, 72 patterns; histogram {2:13,3:59}.
Both exactly reproduce the reported counts. The strong-only ordinary witness (1,4),(2,7),(3,8),(5,9) has all four edges present and increasing endpoints.

The independent generalization in [quadratic-surplus-agent18.md](quadratic-surplus-agent18.md) gives a separate proof family; its t=1 case specializes to the above witness. The new family is author-level, not independently accepted by this review.

## Original statement and priority

On 2026-12-11 I inspected the actual [arXiv:2512.15461v2 HTML](https://arxiv.org/html/2512.15461v2#S2.SS2), lines 224–254: Definition 1.4 and §2.2 define exactly the two forbidden classes used above, Theorem 2.5 gives (k−1)n through (k−1)n+binom(k−1,2), and Conjecture 2.6 asserts both equal the lower bound for every n>=2k. The author's extension operation appears explicitly immediately afterward. No substitution of the separate Ramsey conjecture is involved.

A scoped search for the paper/title, Conjecture 2.6 and non-nested matching Turán counterexamples retrieved the source and Freschi's March 2026 seminar description (https://hexagon.renyi.hu/en/node/4869), still describing conjectural exactness. A later result titled “Counterexamples to the multicolor nonnested matching conjecture” concerns edge-coloured Ramsey thresholds, not this extremal equality. No equivalent Turán disproof was located in that bounded search. This is favorable scoped source/priority evidence, not proof that no later or unpublished result exists. A second independent nonauthor review and final source/priority decision remain necessary before an internal promotion.

No new original count is claimed by this review.
