# Polygonal-snake detour different-distance numbers

**Status:** exact analytic candidate for k=3..6 with independent A57 ACCEPT; new exact algorithm for every standard k-polygonal snake and analytic large-k extremal laws, independent review pending. Broader snake variants, final scope/priority and closed forms for remaining sizes pending. No verified-count increment.

Original: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3, p. 13, both numbers for snakes. A k-polygonal snake here is a chain of t copies of C_k sharing successive cutvertices that are adjacent in each block; t>=1.

[Proof](im-results/snakes-3-4-5-6-agent4.md) (Agent 4), exact lower/upper respectively:
- k=3: 1,1.
- k=4: 2,t+1.
- k=5: lower 1 for t<=2, 2 for t=3, 3 for t>=4; upper t.
- k=6: lower 2 for odd t, 3 for even t; upper t+1.

Proof uses block detour sums, midpoint closure for triangular/quadrilateral snakes, cross-block intercept and witness table for pentagonal/hexagonal snakes. For hexagonal odd t the proof of maximality uses the inverse-doubling permutation on internal residues, ruling out *all* larger supersets. [Independent diagnostic](sims/snake_verify.py): 48 graphs, 69,293 proper closed sets, 457,072 brute subsets, 3,976 native detour pairs, 7,905 cross-block witness tests PASS. All four formulas are analytic.

[Independent A57 review](im-results/review-a-agent57.md): mathematical ACCEPT of exact Agent4 author blob 0670ddab1e1ef257c7c2200430ae8a006691dac8; review blob f63029073ee3aff6697a8f3c5b3791a7eb7b8caf. Distinct B still required.

## Arbitrary cycle size (Agent57)
[Structural and extremal proof](im-results/arbitrary-cycle-structure-agent57.md) blob 031435d5324d46ee93e13c80b35b0625ce5b11ef; [exact executable algorithm](sims/snake_exact_agent57.js) blob d70f95e99989d2c58d98ca0818eb371c6cdec4a6. For k>=7, proper DDD sets have an arithmetic-progression core and at most s=2(k-3) odd or 2(k-2) even side vertices. Full local-pattern and cross-block witness criterion gives exact algorithm for both extrema, polynomial in t for each fixed k. Sharp upper growth rates 2/3 odd, 1 even; eventual U(t+6)=U(t)+4 odd and U(t+2)=U(t)+2 even, with explicit threshold. General lower bounded independently of t; k=7 lower 1 at t=2, 2 at t>=3; k=8,10 lower 2,3,4 at t=1,2,>=3. For even k=2h, eventually lower >=2 ceil(h/3), equality for h not 3 mod 6. Structural and generic closure enumerators agree exactly on all 15 graphs k=7..11,t=1..3, 5,464 proper sets and maximal-size histograms, all cross-block pairs PASS. New results require independent review.

The source does not define which snake variants it intends. Standard k-polygonal snakes of arbitrary size are covered algorithmically, with analytic exact formulas and eventual laws as specified. Closed-form lower values in remaining classes and alternate/double snakes remain open. Scoped search found no earlier solution; no verified increment.
