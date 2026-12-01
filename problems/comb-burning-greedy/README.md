# Tooth-dominant comb burning: greedy optimality and exact formulas

**Status:** Complete candidate negative answer to Conjecture 2; independent reviews and public-priority assessment pending.

Peca-Medlin, [Burning rooted graph products, arXiv:2603.00304v1](https://arxiv.org/abs/2603.00304v1), Conjecture 2 (p.18): for n≤m, is the burning number of the n-tooth, m-vertices-per-tooth comb equal to the best GreedyComb time over all n initial spine positions?

- [Self-contained counterexample and infinite family](im-results/greedy-counterexample-agent24.md): **no**. For T=9+8k and m=(T²+2T−3)/4, b(C(4,m))=T but best greedy T+1. First instance C(4,24), 96 vertices. [Exact reproduction](sims/check_comb.py), executed at exact blob 63f9f4d426c5946241266a23d3c6f190babcecf0: 101 exact family capacity checks and five complete graph-distance covers.
- [Exact eventual formula and all orders at widths 3,4](im-results/exact-eventual-agent24.md): maximum tooth length M_n(T)=floor((T²+(n−2)T+1−floor(n²/4))/n) for T≥32n², upper bound for T≥n². Width 3 exact formula for T≥5, width 4 for T≥8, full smaller boundary and greedy-defect classifications (periods 6 and 8). Constructive odd-weight partition via matching-color transfers; sharp cone envelope volume bound. [Constructive replay](sims/comb_eventual.py) and [small boundary certificate](sims/comb_small_exact.py).

- [Optimal multispine envelope and growing-width theorem](im-results/multispine-envelope-agent24.md): exact optimized envelope for T≥n and attainment for T≥n(520+20 ceil(log2 n)), using a closed form weighted facility cost and multiscale odd-partition transfers. First-order phase transition at T∼n²/16; explicit optimal two-spine covers at widths 1024 and 2048 exceed every one-spine cover by 43 and 85 vertices per tooth. [Constructive replay](sims/comb_multispine.py).

Remaining questions: attainment of the multispine envelope below the proved threshold, exact tooth-dominant burning numbers for T=O(n), minimum-order counterexample across all n, independent review and public-priority assessment (including the September SSRN listing). General Burning Number Conjecture for combs is already established in the source and is not refuted here.
