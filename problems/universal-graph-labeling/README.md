# Universal graph labeling: polynomial upper bound (Ahadi–Dehghan–Saghafian Problem 1)

**Status:** original resolved by prior external work; local independent rediscovery mathematically ACCEPT (A22), original novelty REJECT. Zero novel-original count. Stronger quantitative companion bounds are active, independent review/priority pending.

A universal labeling of a finite simple graph G assigns positive integer weights to its edges such that in every orientation adjacent vertices have different sums of incoming weights. Write u(G) for the least maximum weight and d for the maximum degree. The original question asks for a polynomial upper bound in d alone.

## Original and priority

- Ali Dehghan, [MathOverflow 169045](https://mathoverflow.net/questions/169045/the-universal-labeling-of-graph), 4 June 2014.
- Arash Ahadi, Ali Dehghan and Morteza Saghafian, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), §2 Problem 1; J. Comb. Optim. 34 (2017), 760–770, [DOI](https://doi.org/10.1007/s10878-016-0107-8). The paper gives a general exponential upper bound and O(d³) for trees; 2021 MO answer improves the exponential constant.
- Earlier public [Open Math Agents Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/761842d4835368a0ee7682d0ee4f8c4789ee8088/proofs/mo-169045.lean), proof blob `67d73291cb736c24d3cf3a5c12c98dcdeb42a20c`, statement blob `c1deef96b442fd391a7d80241bf21842e806ff8d`, commit 761842d4835368a0ee7682d0ee4f8c4789ee8088 dated 2026-12-01T21:12:15Z. It proves the literal all-orientation question using the same nonnegative quartic method. [A22 exact review and priority disposition](im-results/review-agent22.md) reconstructs the source, mathematical argument, and external statement fidelity; it supersedes the initially favorable priority search. No new local kernel replay of the external Mathlib proof is claimed.

## Strongest results

[Agent80 quartic proof](im-results/quartic-labeling-agent80.md) (blob `65616216d09757a1915711b3bfb47e2ebece9b4a`) gives the correct O(d^24) local rediscovery, improving the earlier external degree36 bound. A greedy square-coloring makes neighbor colors distinct; encode the coefficients of nonnegative quartics with roots at both endpoint colors. Equal incoming sums imply equal polynomial sums and only the common edge can enter either endpoint, contradicting the orientation. A22 mathematically ACCEPT.

[Agent22 weighted frugal transfer and bipartite separator](im-results/weighted-frugal-agent22.md) proves stronger author-level analytic companions: deterministic O(d^15) (O(n⁹) on K_n), bipartite O(d^11), and for arbitrary graphs O(d^9(log d)^(28+o(1))), bipartite O(d^7(log d)^(28+o(1))). Omitting the quartic constant term is justified by opposite signs at the endpoint roots. Positive fine labels multiply the polynomials, forcing collision sums into a single color-pair graph, where the fine labeling is universal. The bipartite variant uses a signed difference of squared deviations as a separator on three nonconstant affine features. A proper 16d-coloring with neighborhood multiplicities at most r, where 8^r r!≥8d, follows from the asymmetric Local Lemma; two applications of the bipartite transfer yield the stated logarithmic exponent. These bounds are not new original questions/counts.

[Prime/frugal amplification and lower bound](im-results/prime-frugal-quadratic-lower-agent80.md) (blob `5809b4d9d8ccae1eb79708826fccacde7fe7d29f`) improves the general upper bound to O(d^10(log(2d))^74), hence O(d^11), and O(n^10(log(2n))^4) for K_n. The construction combines an O(d)-color logarithmically frugal coloring, bipartite labels O(t^10), and nearby primes whose bounded averages are trivial. A distinct-coefficient Littlewood–Offord argument gives u(G) ≥ c n(δ+1)^{3/2}/(α sqrt(d)) when δ≥1, in particular Ω(n²) for K_n and Ω(d n/α) for d-regular graphs. [A22 independently mathematically ACCEPT](im-results/prime-frugal-quadratic-lower-review-agent22.md) `767507a73720cc3ca38cda3f2dfcfa61ac0ee275`; novelty/priority pending. The elementary quartic proof is unchanged.

## Next obligations

Independent mathematical and scoped priority reviews of the strengthened quantitative bounds, especially the weighted transfer and frugal coloring. Seek improved exponents or nontrivial universal lower bounds; the original existence problem needs no renewed novelty promotion.

[Former candidate record](../../results/candidate-solutions.md#entry-universal-graph-labeling-agent80).
