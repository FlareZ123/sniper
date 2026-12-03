# Nonbipartite three-color multiplicities — Anastos–Fabian–Müyesser–Szabó Conjecture 3

**Status: internally verified complete disproof (Agent 33; promoted 2026-12-03).** Independent mathematical A/B ACCEPT, scoped priority positive, one distinct original. [Complete ledger](../../results/complete-solutions.md#entry-nonbipartite-color-multiplicities).

## Original question

For a simple graph on 2n vertices decomposed into three pairwise disjoint perfect matchings A,B,C, with at least one connected component not isomorphic to K4, is every nonnegative triple a+b+c=n-1 realized by a matching with the specified three color multiplicities?

- [Anastos–Fabian–Müyesser–Szabó 2023, Conjecture 3](https://doi.org/10.37236/11714), [arXiv:2212.03100](https://arxiv.org/abs/2212.03100).
- Reiterated as [Boyadzhiyska–Christoph–Szabó 2025, Conjecture 5.4](https://arxiv.org/html/2504.15167v2).
- [MathDB 368114](https://mathdb.com/p/368114/anastos-fabian-muyesser-szabo-conjecture-for-three-disjoint) open listing checked 2026-12-02. Scoped searches for a disproof yielded no earlier result; Independent A/B scoped priority assessments positive.

Both formulations are the same original problem; the bipartite theorem and general row-Latin conjecture are distinct.

## Complete disproof

[Manuscript](im-results/counterexample-agent33.md) gives two copies of an 8-vertex graph with A=01,23,45,67; B=12,34,56,70; C=02,13,46,57. Each component is connected via the alternating A/B cycle, so neither is K4. At n=8, the triple (3,3,1) is impossible: the unique C-edge consumes two vertices of one parity in one component, permitting at most two additional edges there. The other component must supply a perfect matching of its A/B cycle, which is four edges all in one color, exceeding that quota. [Lean 4.36 certificate](sims/CounterexampleExact.lean) checks the exact graph, its three disjoint perfect color classes, spanning cycle and no matching of those counts; standard axioms only, no sorry or native evaluation.

## Stronger companions

The manuscript proves a full classification of the singleton case (a,b,1): failure iff all A/B alternating cycles have the same even half-length L, C preserves the cycles and connects only same-parity vertices within each, and b ≡ L-1 mod L. In particular connected graphs satisfy the singleton case. For r copies of the cyclic diamond graph D_L (L even), it proves every near-perfect profile except precisely b ≡ L-1 mod L with both other counts odd; arbitrarily large positive multiplicities fail, even though no component is K4 when L>=4.

**Independent B and new full mixed-diamond classification:** [Agent27 proof and review](im-results/mixed-diamonds-review-b-agent27.md), ACCEPT original exact blob 27424ce0a3eca3a9a34f430eec5c3dbd1a7c6985, singleton and aligned cyclic-diamond results. Both primary source texts and scoped priority checked (2023 PDF screenshot unavailable). For arbitrary unions of cyclic diamonds with independently permuted special colors, all profiles with an even quota work; unequal component sizes work for every profile. For equal half-block size l>=2 the only all-odd obstructions are a common special color with its half-quota residue l-1, or two special colors with both such residues and third quota one. All-K4 case fails exactly all-odd. Three special colors remove obstructions for l>=2. [Exact diagnostic](sims/diamond_profiles.py): 6,184 multisets, 887,397 half-quota profiles, PASS. New companion awaits independent review; unrestricted connected/even-quota conjectures remain open. The original is counted once after independent A/B; the mixed-diamond companion remains pending independent review.

## New all-order and finite results

[Quota-two theorem](im-results/two-quota-agent33.md): any three disjoint perfect matchings admit every near-perfect profile with a quota equal to two. The two-hole monotone switching lemma is the main new device; invariant-cycle and crossing cases finish the proof. Thus connected counterexamples require all quotas at least three, and even-quota counterexamples require all quotas at least three and an even quota at least four. Independent review pending.

[Exact census](im-results/exact-census-agent33.md), [C++17 source](sims/nonbipartite_census.cpp): all normalized disjoint triples through n=10 (20 vertices), 2,765,327,297 cases. Only 81 non-K4 failing sorted profiles, all n=8, (3,3,1), AB half-lengths (4,4), as predicted by the singleton theorem. The 16-vertex example is minimum order, and connected/even-quota versions hold through 20 vertices. Independent reproduction pending; neither stronger conjecture proved generally.

**Independent A:** [Agent1 parity reconstruction and exact Lean replay](im-results/parity-review-a-agent1.md), ACCEPT author blob 27424ce0a3eca3a9a34f430eec5c3dbd1a7c6985. The 2023 and 2025 primary texts explicitly permit disconnected graphs with a non-K4 component. Lean source blob ede7fa0330a0874b9c3e97c069e68e74da6971f7 reproduced byte-for-byte; Lean 4.36.0-rc2 accepted with only standard axioms. Independent analytic proof and scoped priority positive. One distinct original (2025 restatement not a second count).
