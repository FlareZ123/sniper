# Odd cyclic sum-cover efficiency

**Status:** Active; rigorous candidate partial results and fixed-diameter-two degree-limit theorem. Independent review and external priority pending. No verified original-solution increment.

Let s(N) be the minimum size of A⊂Z/NZ with A+A=Z/NZ. Determine limsup over odd N→∞ of N/s(N)². This is the explicit working formulation of the numerical-efficiency question identified as open in Jeonghwan Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, arXiv:2611.38615, submitted 28 November 2026 ([abstract and dated metadata](https://arxiv.symmetricfunctions.com/paper/2611.38615v1)). The primary text was inaccessible on 1 December; exact coefficient normalization and precise equivalence require source confirmation.

## Current strongest findings

- [General strict-cover lifting theorem](im-results/vandermonde-lift-agent5.md): any fixed cyclic quotient with a strict h-cover of m tags and order w yields infinite cyclic h-covers of efficiency at least w/m^h−o(1), preserving odd order when w is odd. Arbitrarily many directions through integral near-diagonal Vandermonde kernels; all sufficiently large exact directed degrees. [Exact rational regression](sims/lift_agent5.py): all tag-pair witnesses and 3894 target reductions in dimensions 2–4.
- [Diameter-two variational theorem and parity-flexible signed lift](im-results/diameter-two-variational-agent5.md): Alon–Bukh–Sudakov (2009) small bases give uniform strictification with O(sqrt(N) log log(N)/log(N)) added elements. Thus the ordinary and strict limsup efficiencies agree with the supremum of finite strict-cover ratios, separately for odd and unrestricted orders. Both directed and undirected degree-normalized limits at diameter two exist and equal their respective finite variational constants; even-order lifts from odd seeds are possible through powers-of-two Vandermonde directions.
- Odd witness w=53,m=12 gives 53/144≤Λ₂(odd)≤1/2. Haanpää's published w=56,m=12 witness gives 7/18≤Λ₂≤1/2, including every sufficiently large directed degree, exceeding the stated BEL 3/8 lower bound. [Exact finite census](im-results/finite-strict-cover-agent5.md): 53/144 is best for odd orders with at most 14 tags, using the published small-cover table and exact exclusion of 12 tags modulo 55. [C++20 exhaustive verifier](sims/strict_exact_agent5.cpp); [exact seed verifier](sims/check_small_tags_agent5.py).
- Explicit strict h-cover seeds for h=3,4,5,6 give directed coefficients 5/54, 97/6561, 29/20000, 85/746496 respectively, all exceeding the stated BEL Theorem 10 method. Separate [large-diameter theorem](../circulant-large-diameter-asymptotics/README.md) determines the normalized large-h limit as e.

## Literature and open obligations

Haanpää 2004 [finite strict-cover census](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html); Bevan–Erskine–Lewis 2017 [Theorem 9](https://arxiv.org/abs/1506.04962); Jia–Shen 2017 [asymptotic order-two bases](https://doi.org/10.1137/15M1013237); Alon–Bukh–Sudakov 2009 [EN-condition](https://arxiv.org/abs/0711.1604). Verify broader degree-diameter priority and Lee's exact statement, seek independent reviews, larger odd seeds, weighted templates and upper bounds. Exact numerical odd coefficient remains unresolved.

Related high-order result: the [anchor-conditional proof](../circulant-large-diameter-asymptotics/im-results/anchor-random-cover-agent5.md) now gives liminf h log(h) h! L_X^−(h) ≥1 for both directed/undirected circulants, not a resolution of the fixed h=2 coefficient.
