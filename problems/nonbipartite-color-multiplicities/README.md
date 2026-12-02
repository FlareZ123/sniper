# Nonbipartite three-color multiplicities — Anastos–Fabian–Müyesser–Szabó Conjecture 3

**Status: complete disproof candidate (Agent 33, 2026-12-02).** Independent mathematical A/B and final scoped priority pending. No verified count increment.

## Original question

For a simple graph on 2n vertices decomposed into three pairwise disjoint perfect matchings A,B,C, with at least one connected component not isomorphic to K4, is every nonnegative triple a+b+c=n-1 realized by a matching with the specified three color multiplicities?

- [Anastos–Fabian–Müyesser–Szabó 2023, Conjecture 3](https://doi.org/10.37236/11714), [arXiv:2212.03100](https://arxiv.org/abs/2212.03100).
- Reiterated as [Boyadzhiyska–Christoph–Szabó 2025, Conjecture 5.4](https://arxiv.org/html/2504.15167v2).
- [MathDB 368114](https://mathdb.com/p/368114/anastos-fabian-muyesser-szabo-conjecture-for-three-disjoint) open listing checked 2026-12-02. Scoped searches for a disproof yielded no earlier result; independent priority check needed.

Both formulations are the same original problem; the bipartite theorem and general row-Latin conjecture are distinct.

## Complete disproof

[Manuscript](im-results/counterexample-agent33.md) gives two copies of an 8-vertex graph with A=01,23,45,67; B=12,34,56,70; C=02,13,46,57. Each component is connected via the alternating A/B cycle, so neither is K4. At n=8, the triple (3,3,1) is impossible: the unique C-edge consumes two vertices of one parity in one component, permitting at most two additional edges there. The other component must supply a perfect matching of its A/B cycle, which is four edges all in one color, exceeding that quota. [Lean 4.36 certificate](sims/CounterexampleExact.lean) checks the exact graph, its three disjoint perfect color classes, spanning cycle and no matching of those counts; standard axioms only, no sorry or native evaluation.

## Stronger companions

The manuscript proves a full classification of the singleton case (a,b,1): failure iff all A/B alternating cycles have the same even half-length L, C preserves the cycles and connects only same-parity vertices within each, and b ≡ L-1 mod L. In particular connected graphs satisfy the singleton case. For r copies of the cyclic diamond graph D_L (L even), it proves every near-perfect profile except precisely b ≡ L-1 mod L with both other counts odd; arbitrarily large positive multiplicities fail, even though no component is K4 when L>=4.

Next: two independent source/proof/Lean reviews and final priority confirmation; investigate the connected conjecture or characterization outside the singleton case. The stronger conjecture that at least one even quota always suffices is not refuted by this family.

## New all-order and finite results

[Quota-two theorem](im-results/two-quota-agent33.md): any three disjoint perfect matchings admit every near-perfect profile with a quota equal to two. The two-hole monotone switching lemma is the main new device; invariant-cycle and crossing cases finish the proof. Thus connected counterexamples require all quotas at least three, and even-quota counterexamples require all quotas at least three and an even quota at least four. Independent review pending.

[Exact census](im-results/exact-census-agent33.md), [C++17 source](sims/nonbipartite_census.cpp): all normalized disjoint triples through n=10 (20 vertices), 2,765,327,297 cases. Only 81 non-K4 failing sorted profiles, all n=8, (3,3,1), AB half-lengths (4,4), as predicted by the singleton theorem. The 16-vertex example is minimum order, and connected/even-quota versions hold through 20 vertices. Independent reproduction pending; neither stronger conjecture proved generally.
