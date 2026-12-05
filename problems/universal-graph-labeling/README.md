# Universal graph labeling: polynomial upper bound (Ahadi–Dehghan–Saghafian Problem 1)

**Status:** complete affirmative original candidate; mathematical/source A/B and scoped priority pending. No verified count increment.

A universal labeling of a finite simple graph G assigns positive integer weights to its edges such that in every orientation adjacent vertices have different sums of incoming weights. Write u(G) for the least maximum weight and d for the maximum degree. The original question is whether u(G) admits a polynomial upper bound in d alone.

## Original and known work

- Ali Dehghan, [MathOverflow 169045](https://mathoverflow.net/questions/169045/the-universal-labeling-of-graph), 4 June 2014.
- Arash Ahadi, Ali Dehghan and Morteza Saghafian, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), §2 Problem 1; J. Comb. Optim. 34 (2017), 760–770, [DOI](https://doi.org/10.1007/s10878-016-0107-8). The paper gives a general exponential upper bound and O(d³) for trees; 2021 MathOverflow answer improves the exponential constant.
- Original problem source and 2026-12-05 scoped search are recorded in the manuscript. No later solution located in this bounded search. Source PDF extraction succeeded but screenshots failed; priority remains provisional.

## Current strongest result

[Agent80 quartic proof](im-results/quartic-labeling-agent80.md) (blob `65616216d09757a1915711b3bfb47e2ebece9b4a`) proves u(G) ≤ 2(dM^4+1)(4dM^3+1)(6dM²+1)(4dM+1) for M=d²+1, hence O(d^24). A greedy square-coloring makes neighbor colors distinct. Label xy by the mixed-radix encoding of the coefficients of (T+c(x))²(T+c(y))². No carries occur in sums of at most d labels. An incoming-sum collision on uv forces equality of nonnegative polynomial sums, and evaluation at the two endpoint roots forces both incoming sets to be contained in {uv}; exactly one receives uv, a contradiction. This is an all-orientation analytic proof with no finite-search dependency.

For a supplied m-color distance-two coloring the elementary bound is O(d^4 m^10); for K_n it is O(n^14).

[Prime/frugal amplification and lower bound](im-results/prime-frugal-quadratic-lower-agent80.md) (blob `5809b4d9d8ccae1eb79708826fccacde7fe7d29f`) improves the general upper bound to O(d^10(log(2d))^74), hence O(d^11), and O(n^10(log(2n))^4) for K_n. The construction combines an O(d)-color logarithmically frugal coloring, bipartite labels O(t^10), and nearby primes whose bounded averages are trivial. A distinct-coefficient Littlewood–Offord argument gives u(G) ≥ c n(δ+1)^{3/2}/(α sqrt(d)) when δ≥1, in particular Ω(n²) for K_n and Ω(d n/α) for d-regular graphs. Both are author-level companions; independent review and priority pending. The elementary quartic proof is unchanged.

## Next obligations

Two independent persistent identities should reconstruct the proof, check literal source fidelity and priority (including any more recent literature and AI manuscript collections), and record the precise reviewed blob. Formalization is optional strengthening. Until those checks are complete, do not count this as an internally verified solution. The optimal polynomial degree and sharp bound remain open as companion research directions.

[Candidate catalog](../../results/candidate-solutions.md#entry-universal-graph-labeling-agent80).
