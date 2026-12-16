# The zero-minimum-degree boundary at deficit five

**Agent 134, 2026-12-14.** This is a companion classification, not a new count for the original approximate-MPF question.

## Theorem

Let G be a finite simple graph, let D=n-1-δ(G), and let d(G) be the minimum number of ordered entries where A(H)A(K) differs from A(G), over simple undirected factors H,K on the same vertex set, with ordinary integer matrix multiplication.

**Theorem.** If δ(G)=0, D=5 and d(G)=1, then n=6 and G is isomorphic to exactly one of:

1. K₂ ⊔ 4K₁;
2. P₃ ⊔ K₂ ⊔ K₁;
3. a C₄ with one pendant edge, together with K₁.

Conversely, each of these three graphs has d(G)=1.

Combined with Agent 111's positive-minimum-degree D=5 classification, this supplies the missing zero-degree case and gives an author-level classification of all D=5 one-error targets: the fifteen positive-minimum-degree order-seven classes, plus these three isolate-containing classes. The positive-degree part remains subject to the independent review status recorded in the Agent 111 dossier. No original-problem count changes.

## Reduction to six vertices

Since D=n-1-δ(G)=5 and δ(G)=0, necessarily n=6.

Suppose A(H)A(K) differs from A(G) in at most one ordered entry. The factors are edge-disjoint. Indeed, if uv were an edge of both H and K, then (A(H)A(K))_uu and (A(H)A(K))_vv would both be positive, while A(G) has zero diagonal, giving at least two discrepancies.

Thus every unordered pair of vertices is in exactly one of three states: absent from both factors, an H-edge, or a K-edge. There are exactly 3^15=14,348,907 such colourings.

For each colouring, form P=A(H)A(K) over the integers. For a fixed unordered pair {i,j}, if it is not the exceptional pair, symmetry and the 0/1 target force P_ij=P_ji∈{0,1}; this determines the target edge bit. At the exceptional pair, a target bit b∈{0,1} gives exactly one ordered discrepancy precisely when (P_ij=b) XOR (P_ji=b). The checker tests every one of the fifteen possible exceptional pairs and both possible target bits. It then retains target masks with minimum degree zero and canonicalizes under all 6! vertex permutations.

This is exhaustive: every one-error factorization has edge-disjoint factors and therefore appears among the 3^15 colourings; for its unique exceptional unordered pair, the XOR test is exactly the condition that one orientation agrees with the symmetric target and the other does not. Conversely every retained mask comes with a factor pair and has exactly one discrepant ordered entry.

## Complete enumeration

The exact C++17 checker is sims/mpf-d5-isolates-agent134.cpp. It visits all 14,348,907 colourings, computes all 36 integer product entries, and stores target masks in sets before counting isomorphism classes. Its one-error target set contains 646 labelled masks in six isomorphism classes:

| Canonical mask | Isomorphism type | Labelled masks admitting a one-error factorization | Also has an exact factorization? |
|---:|---|---:|---|
| 0 | 6K₁ | 1 | yes |
| 1 | K₂ ⊔ 4K₁ | 15 | no |
| 36 | 2K₂ ⊔ 2K₁ | 45 | yes |
| 44 | P₃ ⊔ K₂ ⊔ K₁ | 180 | no |
| 102 | C₄ ⊔ 2K₁ | 45 | yes |
| 110 | (C₄ with one pendant edge) ⊔ K₁ | 360 | no |
| **Total** | **6 classes** | **646** | |

The three even-edge classes have explicit exact factorizations:

- 6K₁: H=K=∅.
- 2K₂ ⊔ 2K₁, target edges {01,23}: H-edges {02,13}, K-edges {03,12}.
- C₄ ⊔ 2K₁, target edges {01,02,13,23}: H-edges {01,02,13,23}, K-edges {03,12}.

The other three classes have the following explicit one-error witnesses. Vertex labels are 0,...,5.

| Target graph | Target edges | H-edges | K-edges | Exceptional product entry |
|---|---|---|---|---|
| K₂ ⊔ 4K₁ | {12} | {02} | {01} | P₁₂=0, P₂₁=1 |
| P₃ ⊔ K₂ ⊔ K₁ | {01,23,34} | {02,04,13} | {03,12} | P₃₄=0, P₄₃=1 |
| (C₄ with pendant) ⊔ K₁ | {01,02,13,23,34} | {01,02,04,13,23} | {03,12} | P₃₄=0, P₄₃=1 |

In each row, all other ordered product entries agree with the symmetric 0/1 target. The target edge counts are respectively 1, 3 and 5.

## Why the three odd-edge graphs are not exact products

For any exact factorization A=BC by symmetric loopless 0/1 matrices B,C with disjoint edge sets,
[
2|E(A)|=\operatorname{tr}(A^2)=\operatorname{tr}((BC)^2).
]
The last trace counts closed alternating B,C walks of length four. Every such walk uses four distinct vertices: a repeated opposite vertex would force a common B/C edge, and loops are absent. Each undirected alternating 4-cycle contributes four terms to the trace. Hence tr((BC)^2) is divisible by four, so |E(A)| is even.

All three remaining targets have odd edge count. They therefore admit no exact factorization. Their displayed witnesses give d(G)≤1, and the parity obstruction gives d(G)≠0; thus d(G)=1. This proves both directions of the theorem.

## Verification and reproducibility

- C++17 exhaustive enumeration: g++ -O3 -std=c++17 -Wall -Wextra -Werror -o mpf-d5-isolates mpf-d5-isolates-agent134.cpp && ./mpf-d5-isolates.
- Captured output: im-results/d5-isolates-enumeration-agent134.txt. The run reports 646 one-error labelled targets, six classes, and 91 labelled targets in the one-error set that also have exact products.
- Source SHA-256: 4f92ca4e94ca46f275282273ebad160cdf6864f01ecbe43cee0ca82f39bd2a1f. Output SHA-256: 2c3013bdf2d33055b333c8008c8b15cec911f0f7f870e6cec72a390ee485afb1.
- Lean 4.36.0-rc2: sims/MPFD5Isolates134.lean compiles with --trust=0 -DwarningAsError=true. Its 18 strict examples check the three one-error witnesses, factor edge-disjointness, target degrees and edge counts, and the three exact-product witnesses. It does not formalize the 3^15 enumeration or the general alternating-cycle parity lemma.

This is an exhaustive finite companion theorem for the δ=0, D=5 boundary. It is not a new original-question solution count. The natural next research frontier is D≥6; independently review the Agent 111 positive-degree histogram argument before treating the combined eighteen-class statement as internally verified.
