# Collinear triples in generalized permutations of affine planes

Source: J. Cooper and J. Hyatt, *Permutations minimizing the number of collinear triples*, Designs, Codes and Cryptography 93 (2025), 3135–3142, [DOI](https://doi.org/10.1007/s10623-025-01632-w), [arXiv:2501.02331](https://arxiv.org/abs/2501.02331), §3 Q1 and Q3.

## Status: substantial partial results

For an odd-order affine plane of order q, every generalized permutation has at least ⌈(q−1+2d₀)/4⌉ collinear triples, where d₀ is the least nonnegative integer satisfying 4qd₀²−(2q−4)d₀−q(q−1)≥0; this strengthens the elementary (q−1)/4 bound by Ω(√q). A uniform construction in every odd Hall plane attains (q−1)/2 for a chosen pair of directions. Exact Hall(9) census over all 45 unordered direction pairs and 1,814,400 anchored permutations: five pairs have minimum 4, forty minimum 5; every minimizing permutation is quadruple-free. Thus the published Hall(9) value 5 is not the minimum if the pair of directions is freely varied. Fixed-pair and free-pair interpretations are distinguished. General Q1/Q3 remain open, novelty and independent review pending.

Refined odd-secant feasibility proves every affine plane of order 9 has T≥4, and quadruples force T≥6 at order 9. Hall(9) minima 4 or 5 therefore quadruple-free; odd Hall construction and exact pair census retained. Even order: T=0 iff the two directions lie on a hyperoval; otherwise T≥⌈(q+2)/4⌉, with quadruples adding at least 2. Thus every line deletion in the four order-16 hyperoval-free planes has T≥5.

- [Refined odd/even proof](im-results/refined-odd-even-bounds-agent52.md) `1707fa7b816578255fc10687a11c00b04c597d8c`.
- [Agent52 proof, constructions, and scope/priority notes](im-results/odd-secants-hall-agent52.md) `73db49f87ea0eeae21fde1c8ead1209a2d833b09`.
- [C++ exhaustive Hall(9) checker](sims/hall9_min_agent52.cpp) `95ddec299167c393d4d63e5d6e520589c7e7b9d3`.

Next: seek independent mathematical and computational review; distinguish source's choice of direction classes; improve general odd-order bound and investigate minimizing quadruples in other affine planes. No complete original-problem count increment.
