# Carousel tournament cyclic Hamilton decompositions

**Status:** Significant author-level partial results, not a complete solution. Independent mathematical reviews and scoped priority review pending.

## Original problem

Classify odd n≥3 for which the carousel tournament Cay(Z_n,{1,…,(n−1)/2}) has a Hamilton cycle decomposition invariant under translation by 1. [Liao–Peng–Li–Ma, arXiv:2610.07102](https://arxiv.org/abs/2610.07102), 5 October 2026; [external Problem 1.2 statement audit](https://lefttosolve.com/p/arxiv-2610.07102), 28 November. Primary full PDF/HTML could not be retrieved. Source abstract gives prime orders and distinct semiprimes with 7≤p<q. The open problem is a classification, not a universal existence conjecture. Older undirected cyclic Hamilton systems imply prime-power and 15 exclusions. 

## Current result

Liao–Peng–Li–Ma arXiv:2610.07102, Problem 1.2 classification. Exact distinct-semiprime classification: all pq except 15,21 (source gives p≥7; A23 constructs p=3,5). New all p q^s, p<q odd primes, s≥2 by quotient cycles, lift selection and balanced residue groups. Prime powers excluded by prior-implied starter obstruction. Exact Python run PASS 553, max n=499999; proof is analytic. Larger-prime-simple, both-exponents-large and ≥3-prime orders remain open. Full primary text inaccessible; source abstract and external statement audit establish scope, independent review and priority pending. No verified increment.

- [Analytic proof](im-results/semiprimes-primepower-agent23.md) `5c6ed8741e6376d8c65059918e11be720d086a42`.
- [Exact starter constructor/checker](sims/carousel.py) `60fc98d5a8b674648a89282b197d264982a06e6d`, run `python3 sims/carousel.py --test`. Exact 553 successful constructions, maximum order 499999; not the proof.
- [Partial catalog](../../results/partial-results.md#entry-carousel-cyclic-hamilton-agent23).

## Remaining obligations

Extend the valid-starter construction to other odd composite orders or establish new obstructions. Check primary full-text scope and literature priority; independent mathematical reviews needed. No verified original-solution increment.
