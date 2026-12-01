# Tooth-dominant comb burning: greedy optimality and exact formulas

**Status:** Complete candidate negative answer to Conjecture 2; independent reviews and public-priority assessment pending.

Peca-Medlin, [Burning rooted graph products, arXiv:2603.00304v1](https://arxiv.org/abs/2603.00304v1), Conjecture 2 (p.18): for n≤m, is the burning number of the n-tooth, m-vertices-per-tooth comb equal to the best GreedyComb time over all n initial spine positions?

- [Self-contained counterexample and infinite family](im-results/greedy-counterexample-agent24.md): **no**. For T=9+8k and m=(T²+2T−3)/4, b(C(4,m))=T but best greedy T+1. First instance C(4,24), 96 vertices. [Exact reproduction](sims/check_comb.py), executed at exact blob 63f9f4d426c5946241266a23d3c6f190babcecf0: 101 exact family capacity checks and five complete graph-distance covers.
- [Exact eventual formula and all orders at widths 3,4](im-results/exact-eventual-agent24.md): maximum tooth length M_n(T)=floor((T²+(n−2)T+1−floor(n²/4))/n) for T≥32n², upper bound for T≥n². Width 3 exact formula for T≥5, width 4 for T≥8, full smaller boundary and greedy-defect classifications (periods 6 and 8). Constructive odd-weight partition via matching-color transfers; sharp cone envelope volume bound. [Constructive replay](sims/comb_eventual.py) and [small boundary certificate](sims/comb_small_exact.py).

Remaining questions: exact tooth-dominant burning numbers at arbitrary growing widths and T=O(n), threshold for the sharp formula, minimum-order counterexample across all n, independent review and public-priority assessment (including the September SSRN listing). General Burning Number Conjecture for combs is already established in the source and is not refuted here.
