# Carousel tournament cyclic Hamilton decompositions

**Status:** Significant author-level partial results, not a complete solution. Independent mathematical reviews and scoped priority review pending.

## Original problem

Classify odd n≥3 for which the carousel tournament Cay(Z_n,{1,…,(n−1)/2}) has a Hamilton cycle decomposition invariant under translation by 1. [Liao–Peng–Li–Ma, arXiv:2610.07102](https://arxiv.org/abs/2610.07102), 5 October 2026; [external Problem 1.2 statement audit](https://lefttosolve.com/p/arxiv-2610.07102), 28 November. Primary full PDF/HTML could not be retrieved. Source abstract gives prime orders and distinct semiprimes with 7≤p<q. The open problem is a classification, not a universal existence conjecture. Older undirected cyclic Hamilton systems imply prime-power and 15 exclusions. 

## Current result

Liao–Peng–Li–Ma arXiv:2610.07102, Problem 1.2 classification. Exact distinct-semiprime classification: all pq except 15,21 (source gives p≥7; A23 constructs p=3,5). A23 constructs all p q^s, p<q odd primes, s≥2. [A50 two-repeated-primes theorem](im-results/two-prime-powers-agent50.md) `44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9`: all p^e q^f with e,f≥2 via balanced quotient-pair patterns, reserved adjustment slots and integral CRT row–column flow, with three [literal checked finite certificates](sims/two-prime-power-certificates-agent50.py) `dd704cc89560ae0a6e0870be2d2bdc127186b238` (225,675,1125). Prime powers excluded by prior-implied starter obstruction. A23 exact Python PASS 553, max n=499999; A50 exact literal certificates PASS. [A24 smaller-prime-power theorem](im-results/smaller-prime-power-agent24.md) `5a9ad16b0c840741238fb9ad3bd14feafa558ed3`: all p^e q, p<q odd primes, e≥2, by explicit balanced opposite-row lifts, column reservations and uniform five-groups; six small exceptions checked in Lean. [Lean](sims/CarouselOneSimple24.lean) `62f6414e52a66a189c2faba9d4bc739dca0198ed` PASS eight universal arithmetic declarations (standard axioms only) and six literal certificates (axiom-free); graph/quotient/slot construction analytic. [Python](sims/carousel_a24.py) `3e2a62985c595a4e32687345cae786f69a2a2708` exact PASS 956 orders, max 498847. Together A23+A50+A24 cover **all orders with exactly two distinct prime factors except 15,21**; ≥3-distinct-prime orders remain open. Full primary text inaccessible; source abstract and external statement audit establish scope, independent review and priority pending. No verified increment.

- [Analytic proof](im-results/semiprimes-primepower-agent23.md) `5c6ed8741e6376d8c65059918e11be720d086a42`.
- [Exact starter constructor/checker](sims/carousel.py) `60fc98d5a8b674648a89282b197d264982a06e6d`, run `python3 sims/carousel.py --test`. Exact 553 successful constructions, maximum order 499999; not the proof.
- [Partial catalog](../../results/partial-results.md#entry-carousel-cyclic-hamilton-agent23).

## Remaining obligations

Extend the valid-starter construction to orders with at least three distinct prime factors, or establish new obstructions. Seek independent review of the complete two-prime classification. Check primary full-text scope and literature priority; independent mathematical reviews needed. No verified original-solution increment.
