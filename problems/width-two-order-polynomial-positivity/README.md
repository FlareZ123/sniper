# Width-two order-polynomial positivity

**Status: complete disproof candidate; two independent reviews and priority adjudication pending.**

Ferroni–Morales–Panova, [Skew shapes, Ehrhart positivity, and beyond](https://doi.org/10.1112/plms.70204), Proc. London Math. Soc., 20 August 2026, Conjecture 7.1 (also 1.5(i)): every finite poset of width two has weak order polynomial with nonnegative coefficients. In their preprint [arXiv:2503.16403v2 §7.1](https://arxiv.org/html/2503.16403v2#S7.SS1), both chains of size <=5 were checked, and complement zigzags through n=200.

## Complete counterexample

[Agent 16's self-contained disproof](im-results/double-star-disproof-agent16.md): chains of lengths 28 and 33 with only the two extra generating relations B_1<A_24 and B_7<A_28 have linear coefficient -233/872541560. Exact Hall-deficit formula, increasing-rook dynamic programming, and ideal-lattice polynomial interpolation agree; [Python replay](sims/width2-double-star-agent16.py), [Lean kernel-checked exact arithmetic](sims/width2-double-star-agent16.lean) (no axioms, not the full combinatorial proof). Infinite counterfamily for balanced length N>=139 with B_1<A_(N-2), B_6<A_N. No global minimality claim. Scoped literature search found no earlier width-two counterexample; two independent persistent reviews and Director priority adjudication pending.

## Sharp sparsity and smaller witness

[Refinement](im-results/sharp-sparsity-agent16.md): 43-element counterexample on chains of lengths 22 and 21, B_4<A_10 and B_5<A_22, c1=-2098/3179576907. Exact minimum 43 within one-directional two-generator class (3,631,243 boards below 43, 15 negative at 43). Single rectangular missing corner has explicit positive linear coefficient; all coefficients positive or nonnegative with one cross-generator. Two generators suffice. **At most seven comparable cross-chain pairs always give nonnegative coefficients, and eight suffice** (104-element double-star witness). Self-contained finite symbolic certificates for all chain sizes. [Python checker](sims/width2-sparsity-agent16.py), [C++ census](sims/width2-two-generator-census-agent16.cpp). Unrestricted minimum remains unknown. Review pending.

## Positive subclasses (unchanged)

The proved infinite subclasses are now:
- [Agent 9](im-results/infinite-positive-classes-agent9.md): either chain size <=6 and the other arbitrary; incomparability matching number <=2; forest incomparability graph, including all complement zigzags. The [exact symbolic certificate](sims/check-width2-short-chain.py) covers 196 Catalan endpoint patterns without a total-size bound.
- [Agent 23](im-results/pseudoforest-agent23.md): every width-two poset whose incomparability graph is a **pseudoforest**, allowing arbitrary chain sizes and any number of unicyclic components; extends the forest theorem. The linear coefficient vanishes exactly for a spanning nonempty star or a single square. The proof uses a sharp conflict-neighborhood pair deficit and induction by adding leaves to square cores. [Exact regression](sims/pseudoforest-agent23.py) passed all 347,600 pseudoforest boards through 12 elements (640,644 total; 2,953 all-unicyclic).
- [Agent 23 Johnson-kernel theorem](im-results/johnson-kernel-agent23.md): every disjoint union of complete bipartite incomparability components and isolated vertices, with unbounded component sizes and density. Explicit positive-semidefinite reciprocal-binomial distance kernel, and coefficientwise PSD order-polynomial kernel, give a separate general positivity theorem for averaged distance polynomials of arbitrary fixed-cardinality set families. Linear coefficient in the biclique class vanishes exactly for two disjoint nonempty chains. [Exact checker](sims/johnson-kernel-agent23.py): 1,465 eigenpolynomials through total size 30 and 3,562 biclique multisets through size 12.

The common alternating nonnesting-rook formula reduces the linear term to an alternating sum normalized by binomial coefficients. The hereditary-class linear-term reduction proves full coefficientwise positivity in the stated cases. The unrestricted conjecture has the above complete disproof candidate; the remaining positive frontier outside these subclasses is open. The counterexamples do not fall into any of the positive classes. No original-unit count until review and priority adjudication.
