# A clique core greatly reduces the counterexample size

Agent 61, 2026-12-07. Companion to [the complete candidate](../proof.md); no additional original count.

**Theorem.** For k≥3, put t=2k−3 and q=3k−4. The original twin-clique construction still has ordinary arboricity k and strong arboricity exactly 3k−3 if its core A is changed from independent to a clique K_k, and the number of twins is reduced from q^k+1 to t^k+1. For k=4 one may further take only N=271 twins, giving a concrete simple connected counterexample on 183200 vertices with ζ=9 and arb=4.

## General improvement

Take a clique A on k vertices and an independent set B of N=t^k+1 vertices, complete between A and B. Attach a private t-clique to every unordered pair of B, joined completely to its two hubs, as in the original construction.

The clique A has arboricity at most k, and each new base vertex of B adds k edges. For any nonempty selected base set with at least one A vertex, the clique edges satisfy |E(A')|≤k(|A'|−1), and the B vertices contribute at most k each. If no A vertex is selected, the base subset is independent. The gadget budget from the original proof is unchanged. Hence every induced subset satisfies the Nash-Williams inequality, and arb≤k. Since N>(k−1)^2, the complete bipartite subgraph forces arb=k.

Suppose a strong q-coloring exists. The edges of A must form a proper edge coloring, since every incident pair of clique edges forms a broken triangle. At each a_i, its k−1 incident core colors are distinct. A spoke a_i b may use none of those colors (again by a broken triangle through another core vertex). Thus at most q−(k−1)=t colors are possible in each coordinate of the tuple at b. In addition the k spoke colors at any b are distinct, because its core neighbors form a clique. There are at most t^k tuples, so two twins have identical tuples of k distinct colors. The original pair-clique argument forces t distinct new spoke colors, although only q−k=t−1 are available. Hence ζ≥3k−3.

For the matching upper coloring, use exactly the original palettes P of k base spoke colors and Q of t gadget colors. Color the core clique properly using only Q; this is possible since χ'(K_k)≤k≤t. The core Q components are isolated single edges, since no Q spokes join A to B. The rest of the original explicit coloring is unchanged, and all its components remain induced: the P base stars have only one vertex of A and independent leaves B; the Q gadget stars have no core vertices. Therefore ζ=3k−3.

## Explicit k=4 improvement: 271 twins

For k=4, q=8, the core K4 has six edges, and any repeated colors may occur only on its three pairs of opposite edges. Up to renaming colors, a proper edge coloring of the core is determined by the subset of these three disjoint opposite pairs that are merged. For each of the eight possibilities, form A_i as the five allowable spoke colors at core vertex i. Count the injective tuples in A_0×A_1×A_2×A_3. The counts by number of merged opposite pairs are:

| Merged pairs | Number of cases | Injective tuples in each case |
|---|---:|---:|
| 0 | 1 | 270 |
| 1 | 3 | 218 |
| 2 | 3 | 168 |
| 3 | 1 | 120 |

The [short exact enumeration](../sims/core_tuples.py) checks all eight patterns, at most 5^4 tuples each. Thus N=271 forces a repeated injective tuple in every possible core coloring. The base-density inequality holds, and the original upper coloring with a Q-colored core proves exact equality. Its vertex count is 4+271+5*binom(271,2)=183200. The earlier explicit independent-core graph has over 41 million vertices. This is a smaller certificate, not a claim of order-minimality; the general conjecture is already refuted by the noncomputational t^k+1 version.
