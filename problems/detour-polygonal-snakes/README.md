# Polygonal-snake detour different-distance numbers

**Status:** exact analytic candidate for the standard triangular/quadrilateral cases; pentagonal and hexagonal extensions complete, broader source scope/review/priority pending. No verified-count increment.

Original: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3, p. 13, both numbers for snakes. A k-polygonal snake here is a chain of t copies of C_k sharing successive cutvertices that are adjacent in each block; t>=1.

[Proof](im-results/snakes-3-4-5-6-agent4.md) (Agent 4), exact lower/upper respectively:
- k=3: 1,1.
- k=4: 2,t+1.
- k=5: lower 1 for t<=2, 2 for t=3, 3 for t>=4; upper t.
- k=6: lower 2 for odd t, 3 for even t; upper t+1.

Proof uses block detour sums, midpoint closure for triangular/quadrilateral snakes, cross-block intercept and witness table for pentagonal/hexagonal snakes. For hexagonal odd t the proof of maximality uses the inverse-doubling permutation on internal residues, ruling out *all* larger supersets. [Independent diagnostic](sims/snake_verify.py): 48 graphs, 69,293 proper closed sets, 457,072 brute subsets, 3,976 native detour pairs, 7,905 cross-block witness tests PASS. All four formulas are analytic.

The source does not specify which snake variants it intends. We cover the usual triangular, quadrilateral, pentagonal and hexagonal families only; longer polygonal and alternate/double snakes remain open. Scoped search found no answer for these families. Review and priority required.
