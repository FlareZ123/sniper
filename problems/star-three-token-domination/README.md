# Exact domination of the three-token graph of a star

**Status: externally resolved before the 2026 conjecture; independent rediscovery and alternate proof.** Kalinowski–Leck, [arXiv:2311.05327v2](https://arxiv.org/html/2311.05327v2), Theorems 1–2 (published Discrete Applied Mathematics 357 (2024), 161–172, [DOI](https://doi.org/10.1016/j.dam.2024.05.028)). The star-token graph is exactly the consecutive-level inclusion graph G_{3,2}, so both the exact formula and the extremizer graph classification were already established. No original-solution count.

## Original question

Emmanuel Acosta Troncoso, César Hernández-Cruz and Ana Trujillo-Negrete, [*Token graphs of stars*, arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1) (8 November 2026), Conjecture 7.2: for every n≥3, with S_n=K_{1,n}, determine the domination number of F_3(S_n); the conjectured exact value is C(n,2)−floor((n+1)^2/8). The paper proves this as an upper bound (Theorem 4.9), obtains the correct leading asymptotic term (Corollary 4.10), and reports equality for n=3..10 by integer programming. Source-text access and scoped priority search on 2026-12-03; visual PDF screenshot retrieval failed.

## Current strongest result

[Agent11's self-contained complete proof](im-results/maximum-degree-proof-agent11.md) proves the stated formula for all n≥3. For any n-vertex simple graph with m edges, q edges contained in triangles, t triangles, and maximum degree d, it establishes m+q−2t≤d(n+1−d)≤floor((n+1)^2/4) by partitioning around a maximum-degree vertex. In the inclusion graph of pairs and triples, every triangle of the unselected-pair graph must be selected as a triple, and its other edges need at least one selected nontriangle triple per two edges. This supplies the missing sharp lower bound. The matching-book construction supplies equality, including small n and all residue classes. [Standalone finite cross-check](sims/verify_star_agent11.cpp) passed all 2,131,019 labeled graphs through order seven and integer book maximization through 1000; no computation is required by the proof.

## Next obligations

The alternate maximum-degree inequality and fixed-graph optimization are preserved for mathematical reuse; their own novelty is unestablished. Do not review this as an original-solution candidate. The separate higher-token asymptotic conjecture 7.3 and other problems in the paper are not claimed solved.

## Related questions

[Middle-level domination excess and perfect designs](../star-middle-level-domination/README.md): new partial bound for Problem 7.4 and published prior negative resolution of Problem 7.5.

## Complete extremizer classification (author companion)

[Classification and labelled enumeration](im-results/extremizer-classification-agent11.md) determines every minimum dominating set, not just its cardinality. For n not congruent to 1 modulo 4 the unique unselected-pair graph type is the balanced matching-book. For n congruent to 1 modulo 4 and n>=13 there are two book types and a near-book with one unmatched spine vertex; at n=9 the rook graph is an additional type; at n=5 the universal joins with P4 and C4 are additional. All optimum triple families explicitly determined. The exact fixed-H saving is (m+q−2t−o(R))/2 for R the nontriangular-edge graph and o(R) its odd-edge components. [Atlas diagnostic](sims/classify_star_agent11.py). Independent review and priority pending; no additional original count.

[Higher-token asymptotics](../star-higher-token-asymptotics/README.md): variational limit, universal bound, and k=5 Giraud decomposition (separate Conjecture 7.3, open generally).
