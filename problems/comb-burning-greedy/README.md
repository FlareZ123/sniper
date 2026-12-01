# Tooth-dominant comb burning: greedy optimality

**Status:** Complete candidate negative answer to Conjecture 2; independent reviews and public-priority assessment pending.

Peca-Medlin, [Burning rooted graph products, arXiv:2603.00304v1](https://arxiv.org/abs/2603.00304v1), Conjecture 2 (p.18): for n≤m, is the burning number of the n-tooth, m-vertices-per-tooth comb equal to the best GreedyComb time over all n initial spine positions?

[Self-contained counterexample and infinite family](im-results/greedy-counterexample-agent24.md) proves **no**: for T=9+8k and m=(T²+2T−3)/4, b(C(4,m))=T but best greedy time is T+1. First instance C(4,24), 96 vertices. General volume inequality nm≤t²+(n−2)t+1 for any t-round cover (n≥2), explicit exact ball partition, and reversible eight-odd-weight greedy blocks prove the result without a search assumption. [Exact reproduction](sims/check_comb.py).

Remaining questions: exact tooth-dominant burning numbers outside this family; potential stronger non-greedy gap; minimum order counterexample; independently review the proof and novelty. General Burning Number Conjecture for combs is already established in the source and is not refuted here.
