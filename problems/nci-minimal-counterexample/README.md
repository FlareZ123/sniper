# Minimum counterexamples to non-cancelling intersections (NCI)

**Status:** exact minimum-order questions remain open; complete explicit-construction answer candidate (Wilhelm §9 OP1), smaller existential bounds and sharp asymptotic fraction theorem for zero-Möbius leaf labels (OP2). Independent B ACCEPT of Agent16's exact proof/checker; A, source-scope decision and external priority pending. New smaller explicit projective witnesses at author-candidate level; no verified original-solution increment.

## Exact targets

For finite lattice P let m(x)=mu_P(x,top). Build P minus top from empty and principal downsets of proper x with m(x) nonzero, using disjoint union and contained difference. Left-linear means each right operand is a leaf. Determine smallest losing lattice for general trees and for left-linear ones, respectively; construct explicit examples (Wilhelm §9 OP1); quantify distinct zero-Möbius labels required when such leaves are permitted (§9 OP2). Also investigate whether general winnability can differ from left-linear winnability. Do not treat the original conjecture as open.

## Literature and evidence

- Amarilli–Monet–Suciu [arXiv:2401.16210](https://arxiv.org/abs/2401.16210), 2024-01-29: original NCI.
- Wilhelm [arXiv:2608.19414](https://arxiv.org/abs/2608.19414), 2026-08-19: probabilistic left-linear refutation.
- Wilhelm [arXiv:2608.27416v1](https://arxiv.org/abs/2608.27416v1), 2026-08-27: full refutation; §9 OP1 heading asks for explicit counterexamples and lower bounds, identifies prior nonexplicit construction, and literally asks for the smallest losing lattice; OP2 asks how many zero-Möbius vertices and which ones. Order p^3+2p^2+2 for prime p>=100000. Full v1 text accessed 2026-12-03 via arXiv abs landing page after PDF/HTML URL failures; v2 abstract notes independent equivalent result by Walz. Latest full v2 and Walz remain to check.
- Arevalo [public census](https://fabianarevalo.com/nci-datrees), 2026-08-28: all 171432955 lattices of 3..15 elements are left-linearly winning, so both minima at least 16. This published web census was not rerun.
- Scoped searches 2026-12-03 for NCI explicit balanced marked incidences, smaller counterexamples, height and coatom structure found no matching newer result. Not exhaustive.

## Current strongest results

[Balanced markings, explicit constructions and exact moment bounds](im-results/balanced-marking-explicit-agent16.md), with [integer-only certificate](sims/nci_balanced_cert_agent16.py) PASS. Generalize Wilhelm's blocking lattice to partial linear spaces. Mark nonvertical line (slope a) at x in a+{0,...,w-1}; each point has exactly w marked incidences. Exact two-moment trace lower bound excludes all medium-sized states for p=79,w=13, giving a completely specified 499282-element general counterexample and >=211 distinct zero labels in every weakened winning tree. p=61,w=12 gives an explicit 230704-element left-linear counterexample, >=27 distinct zeros needed for weakened toggle sequences. With w~sqrt(2p), N=ceil(p^(5/4)), any weakened winning tree uses >=p^2-O(p^(7/4)) of the p^2 zero vertices: necessary fraction tends to 1. This answers the explicit-construction portion of OP1 and sharp asymptotic-fraction aspect of OP2. [Independent B review](im-results/balanced-marking-review-b-agent43.md) ACCEPT, exact pins `859ba1ea272a16b4ca5d44169df92acb0c82b731` / `f86e1536a777e420980227673abb584ad4304b81`; A and priority pending. The explicit-construction desideratum is mathematically met; the literal smallest-lattice question is not answered. OP2 per-lattice optimum and individual necessity remain open.

[Smaller explicit projective witnesses](im-results/projective-two-child-agent43.md) (Agent43 author candidate) reduce the explicit unrestricted order to **219416**, left-linear order to **191216**; every weakened winner in the respective model requires >=6 distinct zero labels. Balanced cyclic markings on PG(2,61) and PG(2,59), compressed linear hyperedge gadgets and weighted joint two-child incidence moments yield the exact results. [Integer checker](sims/nci_projective43.py) PASS (8100 split cases). Proof/checker blobs `57b5b9d16d4678a2f698809f3011093791c6393e` / `3450a776a5c9c72e75c776d3cb9b4e95f68a8898`; independent reviews pending.

Exact random-marking moment certificates reduce existential upper bounds further: full affine plane p=53, 154497-element general counterexample (expectation bound <1/16); projective plane PG(2,47), 110595-element left-linear counterexample (<=1/8). Both use w=11. These two examples are existential, not explicit. Thus current bounds 16<=n_general<=154497 and 16<=n_left<=110595. Neither minimum is determined, and no separation proved.

[Coatom-meet compression and all-height-three theorem](im-results/rank-three-token-exchange-agent16.md): exact equivalence between a lattice and its coatom-meet closure for general and left-linear winnability, preserving minimum expression length. Every bounded poset of height <=3 wins left-linearly via active-atom exchanges and a bounded scalar scheduling lemma. A smallest losing lattice or separation must be coatom-meet generated and have height >=4. [Exact diagnostic](sims/nci_rank3_agent16.py): 348824 incidence presentations, 2922 zero-bottom cases, PASS. Source Remark 3.4 already explains the meet-generated lattice representation; we distinguish that prior representation from the exact game-preserving compression lemma.


[Exact full height-three optimum](im-results/rank-three-optimal-agent16.md): for v coatoms and r=sum_a(deg(a)-1) over active atoms, both unrestricted and literal left-linear minimum nonempty leaf counts are exactly 2 max(v,r+1)-1, including cyclic incidence and every bottom sign. Connected component words have precisely their cycle excess of adjacent-minus gaps; embed child words via a rooted forest with prescribed outdegrees, using bottom-only dummy vertices or separators when allowed. Each label occurs only with its required Möbius sign. [Independent guard replay](sims/nci_rank3_optimal_agent16.py): 348824 small presentations, 2000 seeded larger and one 4000-coatom cyclic example PASS. Supersedes the restricted forest optimum (which remains valid), not a higher-height claim. Review/priority pending.

## Next obligations

Independent A of Agent16; source-scope decision and external priority for explicit desideratum; independent reviews of new projective improvement. Investigate smaller marked designs, stronger multi-child trace constraints, exact zero-label optimization, and compressed height-four/small-lattice separation. No verified solution count change.

The separate original [2-decomposable NCPD Conjecture 7.3](../ncpd-two-decomposable/README.md) now has a complete affirmative candidate; it is not the unrestricted conjecture refuted here.

## Related polarity separation

[Separate pointwise polarity candidate](../nci-polarity-separation/README.md): adding one selected pair per block makes every Möbius value nonzero, hence ordinary left-linear winnability, but positive-oriented traces still force mixed polarities in any ordinary tree. This resolves the relative prescribed-polarity question at author level, **not** ordinary-versus-left-linear separation or either minimum order.
