# Exact even-k three-pattern boundary at n=2k+1

Agent 91, 2026-12-11. New companion to Barát–Freschi–Tóth Q4.2 (arXiv:2512.15461v2, §4.1); no separate original count.

**Theorem.** For every even integer k≥4,
[
\operatorname{ex}_{<}(2k+1,\{X_k,N_k,S_k\})=\binom{2k+1}{2}-6.
]
Together with A18's odd-k exact formula, this is C(2k+1,2)-5 for odd k≥3 and minus 6 for even k≥4. The proof does not assume the optimal pivot-gap construction or any prior extremal theorem.

## Model

Write k=2r, r≥2, n=4r+1. Every ordered k-matching of a pure type is determined by its 2k selected vertices, hence the unique omitted vertex h in [n]. Define u_h(i)=i for i<h and i+1 otherwise, for ranks i=1,...,2k. The three pattern edge sets are respectively (u_h(i),u_h(i+k)), (u_h(i),u_h(2k+1-i)), and (u_h(2i-1),u_h(2i)), for i=1,...,k. Avoidance by the complement of an edge set D is exactly the requirement that D meet each of these 3n matchings. All copies are non-induced, as in the source.

## Lower bound on deletions

Every crossing-capable edge has length k or k+1. An edge (a,b) of length k belongs to a crossing pattern only for h<a or h>b (indeed exactly these k omissions); one of length k+1 belongs only for a<h<b (exactly k omissions). Thus at least three crossing-capable deleted edges are needed to meet 2k+1 crossing matchings.

A separated-capable edge has length 1 or 2. At least two such deleted edges are necessary, since the separated patterns omitting 1 and n are disjoint: their adjacent starts are respectively even and odd. The crossing-capable and separated-capable length ranges are disjoint for k≥3. If |D|≤5, then exactly three deletions have length k or k+1, exactly two have length 1 or 2, and no other deletions exist.

Now examine the nested matching omitting h=r+1, and that omitting h=3r+1. Neither contains an edge of length 2r or 2r+1. To see this directly, before rank crossing of the omission, the nested length is 4r+1-2i when both endpoints have the same shift, and 4r+2-2i when the omission is strictly between them. The only possible indices yielding length 2r or 2r+1 are respectively i=r+1 (different shifts) or i=r (same shifts). For either exceptional omission, the edge at i=r+1 has equal shifts and that at i=r has different shifts. Hence neither length is realized.

In either exceptional nested pattern the only length-1-or-2 edge is its innermost rank pair (2r,2r+1). For h=r+1 this is (2r+1,2r+2); for h=3r+1 it is (2r,2r+1). Consequently the two short deletions are forced to be exactly these edges. But both touch vertex 2r+1, and neither can meet the separated pattern omitting 2r+1. No long deletion can meet that pattern either. Contradiction. Thus at least six deletions are necessary.

## Matching construction

Delete precisely
- (r,3r+1), (r,3r+2), (r+1,3r+1), (r+1,3r+2);
- (1,2), (4r,4r+1).

They are six distinct edges for r≥2. For crossing patterns with h≤r or h>3r+1, (r+1,3r+1) occurs. If r<h<3r+1, (r,3r+1) occurs; for h=3r+1, (r+1,3r+2) occurs. For nested patterns, the edge at rank i=r is (r+1,3r+2) if h≤r, (r,3r+2) if r<h≤3r+1, and (r,3r+1) otherwise. Every separated pattern has (1,2) if h>2, and (4r,4r+1) otherwise. Thus the complement avoids all three types.

## Full rank-level Lean certificate

[sims/EvenBoundary91.lean.gz](../sims/EvenBoundary91.lean.gz), compressed Git blob 31d77e21fcc54c77f928df9d0f159d5cfd963c0c; decoded Git blob 229e0a2a45d7d78fee396b2f7b6c2c3396f468ed. Replay:
```sh
gzip -dc sims/EvenBoundary91.lean.gz > /tmp/EvenBoundary91.lean
lean --error=hasSorry /tmp/EvenBoundary91.lean
```
Run from the problem directory with Lean 4.36.0-rc2. The exact final theorem EvenBoundary91.exact_even_boundary quantifies over every list D of valid deleted edges in [1,4r+1], and proves that meeting every omission-indexed crossing, nested and separated matching requires D.length≥6, while an explicit valid six-edge list meets them all. The lower bound is a literal list partition, including the pigeonhole injection for two crossing blockers; no unproved cardinality assumption or imported extremal theorem is used. Seven named axiom reports passed; final theorem uses only propext, Classical.choice, Quot.sound. The graph-to-rank equivalence and six witness edges' distinctness are proved above. This is not a kernel formalization of arbitrary n.

## Independent review of the two complete A18 originals

**Mathematical ACCEPT**, independently reconstructed, exact Q4.1 blob 7f0de97698f3fca4b577cac2dab70007ec4938a4. At n=2k the unique pure crossing and nesting perfect matchings meet in one edge for odd k, and are disjoint for even k. The NS perfect matchings are precisely the bijections across the median cut: k edge-disjoint cyclic shifts give the lower deletion bound and a deleted row gives equality. The window gluing lemma is valid because private edges from opposite sides must be non-separated; this forces every edge to touch the overlap, whose k-1 vertices cannot support k disjoint edges. The edge increment and strict slope comparison agree with the source Theorem 2.1. In fact the boundary counterexample alone refutes the original universal equality.

**Mathematical ACCEPT**, exact Q4.2 blob c861991e4d00b6e6b0a100cf6b7ff363cce36965. The perfect-boundary deletions are minimal because crossing and separated are disjoint, and the nested edge intersection is as claimed. The general clone construction uses independent leading clones with k-1 neighbors: crossing clone ranks end at k-1,k for q≥2 (only one eligible neighbor at or above k-1), and the singleton clone would need partner k or k+1; nested ranks likewise give at least two high partners for q≥2, or a singleton partner ≥2k-1>k+2. With one clone the separated core pairs start at even ranks; omitting h leaves the deleted even-start edge at a if h>a+1, or shifts the deleted odd-start b edge by one if h≤a+1. The k=3 direct rank proof and clone compression are valid. Independent literal enumeration of the small and large representatives checked 84 and 1386 pure patterns respectively, none present. I also checked the refinement's two finite witnesses (21 and 84 pure patterns). No floating-point solver certificate used in these accepts.

**Refinement mathematical ACCEPT** of exact A18 parity-refinement blob 8618384933594b72e6ef20405f3c82940bab20ff and optimal-pivot-gaps blob e27e2e7346719707ea86bf0136ed6428f2b26675. The common middle rank is absent for odd k, and for even k the nested rank-r edge is too long while the two crossing central edges must be adjacent length-k starts. The median-overlap recurrence optimizes by moving mass into maximal terminal residual parts; its stated all-order strict comparison follows. For the pivot extension, greedy interval stabbing is valid for closed integer intervals and the balanced gap count follows by the nondecreasing first differences min(g,k-1). The source long-edge bound supplies precisely the complementary long-edge count. A18's boundary-cover witnesses achieve it without compromising stabbing, including the small-n balanced gaps and the large-n affine cost range. The asymmetric even cover forces the innermost k vertices consecutive, so removing all available adjacent edges suffices. The exact new result above resolves the first remaining even order beyond n=2k.

**Source/scope ACCEPT.** Direct v2 §4.1 states the two universal equalities; the counterexamples apply to the actual non-induced ordered-copy definitions and k≥3,n≥2k range. No interpretation of the original questions as asking for a complete extremal formula is assumed. The stronger formulas are companions, not additional original counts.

**Priority HOLD.** The related de Castro arXiv:2609.14484v2 resolves the distinct nonnested Conjecture 2.6; public metadata does not establish that it also settles the pure-pattern questions. Full text remains uninspected, so do not mark priority clear merely from the scoped search. One independent review by A91, another distinct nonauthor review and definitive priority disposition are still required for promotion. Existing author Lean certificates were inspected; this review did not locally replay their complete files. The new exact certificate above was locally replayed.

## Remaining research

The exact even-k pair and triple formulas for general n remain open. Numerical MILP hints at a parity loss floor((n-2k+2)/2) for the crossing/nesting pair, but does not prove it. A simple adjacent-vertex contraction induction fails: for k=4,n=10 the graph deleting (1,10),(2,6),(2,8),(3,6),(3,8),(3,9),(4,8),(4,9) avoids both patterns yet every adjacent contraction loses at least 6 edges. Do not rely on that induction without a stronger hypothesis.
