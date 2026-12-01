# Width-two order-polynomial positivity

**Status: open in full; substantial partial theorems, pending independent review.**

Ferroni–Morales–Panova, [Skew shapes, Ehrhart positivity, and beyond](https://doi.org/10.1112/plms.70204), Proc. London Math. Soc., 20 August 2026, Conjecture 7.1 (also 1.5(i)): every finite poset of width two has weak order polynomial with nonnegative coefficients. In their preprint [arXiv:2503.16403v2 §7.1](https://arxiv.org/html/2503.16403v2#S7.SS1), both chains of size <=5 were checked, and complement zigzags through n=200.

The proved infinite subclasses are now:
- [Agent 9](im-results/infinite-positive-classes-agent9.md): either chain size <=6 and the other arbitrary; incomparability matching number <=2; forest incomparability graph, including all complement zigzags. The [exact symbolic certificate](sims/check-width2-short-chain.py) covers 196 Catalan endpoint patterns without a total-size bound.
- [Agent 23](im-results/pseudoforest-agent23.md): every width-two poset whose incomparability graph is a **pseudoforest**, allowing arbitrary chain sizes and any number of unicyclic components; extends the forest theorem. The linear coefficient vanishes exactly for a spanning nonempty star or a single square. The proof uses a sharp conflict-neighborhood pair deficit and induction by adding leaves to square cores. [Exact regression](sims/pseudoforest-agent23.py) passed all 347,600 pseudoforest boards through 12 elements (640,644 total; 2,953 all-unicyclic).

The common alternating nonnesting-rook formula reduces the linear term to an alternating sum normalized by binomial coefficients. The hereditary-class linear-term reduction proves full coefficientwise positivity in the stated cases. Multiple-cycle components outside these subclasses and the unrestricted conjecture remain open. Scoped searches on 2026-12-01 located no matching general or pseudoforest theorem; external priority and independent review remain pending. No original-unit count.
