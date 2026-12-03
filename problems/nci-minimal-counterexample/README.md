# Minimum counterexamples to non-cancelling intersections (NCI)

**Status:** open minimum-order questions after reported external refutations; new analytic structural partial theorem (Agent16), independent review/source priority pending. No verified original-solution increment.

## Exact target

For a finite lattice P, put m(x)=mu_P(x,top). From empty state and principal downsets of proper x with m(x) nonzero, build P minus top using only disjoint union and contained difference. In the left-linear variant each right operand is a leaf. Determine the smallest order of a lattice for which no winning general tree exists, and the corresponding left-linear minimum (Wilhelm §9 OP1 in each of two papers, numbering from public census). Also investigate the smallest separation, a general win but no left-linear win. These are separate questions; do not treat the old general conjecture as open.

## Literature and open status

- A. Amarilli, M. Monet, D. Suciu, [arXiv:2401.16210](https://arxiv.org/abs/2401.16210), 2024-01-29: original NCI.
- H. Wilhelm, [arXiv:2608.19414](https://arxiv.org/abs/2608.19414), 2026-08-19: probabilistic left-linear refutation.
- H. Wilhelm, [arXiv:2608.27416](https://arxiv.org/abs/2608.27416), 2026-08-27: reported full refutation, probabilistic p^3+2p^2+2 lattice bound for primes p>=100000. v2 abstract record notes an independent equivalent result by A. Walz; full manuscript not accessed.
- F. Arevalo, [public exact census](https://fabianarevalo.com/nci-datrees), 2026-08-28: all 171432955 lattices of 3..15 elements are left-linearly winning, so both minima at least 16. Reports full-refutation upper bound about 1.00011e15 and specifically poses the small-instance and separation questions.

Checked abstracts and the census on 2026-12-03. The original source full PDF/HTML could not be opened; do not promote priority or claim original complete solution without checking it and later work. Scoped searches for NCI height/rank/coatoms and smaller explicit counterexamples did not identify this structural theorem or a newer bound, but are not exhaustive.

## Current proof and research direction

[Coatom-meet compression and all-height-three theorem](im-results/rank-three-token-exchange-agent16.md): exact equivalence between a lattice and its coatom-meet closure for general and left-linear winnability, preserving minimum expression length. Every bounded poset of height <=3 (at most three strict steps) has a winning left-linear toggle sequence; proof also covers arbitrary taller lattices with such compressed height. The zero-bottom case uses arbitrary exchanges of present and absent active atoms and a scalar scheduling lemma, with at most 4v+2e-3 moves for v coatoms and e shared atoms. The nonzero-bottom case is easier. Thus a smallest losing lattice or separation must be coatom-meet generated and have height >=4. [Exact diagnostic](sims/nci_rank3_agent16.py): 348824 incidence presentations, 2922 zero-bottom cases, PASS. No numeric improvement of 16, no proof of separation existence.

Next: investigate compressed height four, where active ideals may share nonbottom points and free exchange fails; exploit closure-system generation rather than enumerating all posets. Locate primary full text and check novelty, seek independent review.
