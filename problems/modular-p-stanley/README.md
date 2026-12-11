# Modular p-Stanley cardinalities and growth

**Status:** explicit exact non-power witnesses for p=5,7,11,13 (Agent23, 2026-12-11); all-prime existence and growth/cardinality questions remain open. Agent80's height/projection obstruction and bounded exact search remain valid. No original-problem count change.

## Primary sources and target

- Richard A. Moy and David Rolnick, *Novel structures in Stanley sequences*, Discrete Math. 339 (2016), 689–698, [arXiv:1502.06013](https://arxiv.org/abs/1502.06013), §6 definition and §7 conjectures 7.3–7.5. We target the substantive interpretation of 7.3: for each odd prime p there exists a modular p-free set whose cardinality is not any power of p−1. The printed quantifiers in 7.3 are ambiguous; the immediately surrounding discussion identifies the intended non-power question. 7.4 asks for a modular p-Stanley sequence eventually termwise smaller than the classical sequence; 7.5 asks for all sufficiently large cardinalities.
- Mehtaab Sawhney and Jonathan Tidor, *Two classes of modular p-Stanley sequences*, J. Combin. 11 (2020), 127–140, [arXiv:1506.07941v2](https://arxiv.org/abs/1506.07941v2), Definitions 2.3–2.4, Theorem 2.5, §5. Their known constructions have power cardinalities; their Conjecture 5.3 (published 5.2) on digit-box seeds is a separate open target, not claimed solved here.

Scoped literature searches 2026-12-07 found public 2026-12-02 claimed solutions of the p=3 cases of Moy–Rolnick 7.1/7.2 ([index](https://gist.github.com/siddsg7/64c87cb0ece11a7e71211bff60dca3d9)); not duplicated or independently adjudicated here. No higher-prime solution located in this bounded search. PDF extracted text was accessible, but screenshot access failed; exact journal version and comprehensive priority still require independent review.

## Current partial results

[Explicit p=5 and p=7 witnesses](im-results/nonpower-witnesses-agent23.md): modulus 8125, cardinality 1792 for p=5; modulus 4459, cardinality 1944 for p=7. Both are strongly modular p-free and ordered-cover every omitted residue. Exact bitset and independent literal set-enumeration checks passed; [certificate data](im-results/nonpower-witnesses-agent23.json) and [verifier](sims/verify_nonpower_agent23.py) are supplied. Heterogeneous recursively modular fibers repair the cyclic/ordered gap. Independent persistent-agent review and comprehensive priority remain pending. The general all-prime question remains open here.

[Additional prime witnesses and recursive certificate](im-results/larger-prime-witnesses-agent23.md): p=11, modulus 38599, cardinality 22000; p=13, modulus 81289, cardinality 50112. Both exact full-set checks and recursive verification passed. Compact digit-tree data and a new verifier make further high-prime certificates efficient.

[Height/projection theorem and exact search](proof-agent80.md). Let A be modular p-free mod qM with M=1 mod (p−1). If max A≤q(p−2)(M−1)/(p−1)+q−1, then its lower-residue projection is ordered-covering mod q. In particular multiplying by any number of standard base-p blocks cannot turn an unordered-only lower set into a modular set. The obstruction holds even for nonuniform fibers obeying the height bound; if the lower projection is p-free, each occupied fiber must itself be ordered modular, without the requirement of containing zero. This removes a natural candidate route from the search.

Exact exhaustive DPLL checks found no modular sets of non-power cardinality for p=5, 5≤N≤94 (also N=96,98,100,102) and p=7, 7≤N≤90. Only moduli p and p² produced modular sets in the stated contiguous ranges. For p=5, N=95,97,99,101 searches were interrupted, not excluded. See [reproduction](sims/modular-search.cpp). For N<p no nontrivial modular example is possible (except N=1 and cardinality 1).

Next: extend heterogeneous fiber constructions to all primes; prove a general order-repair lemma or construct non-power cyclic bases systematically; pursue growth/cardinality conjectures. Do not equate unordered modular covering with the ordered definition. Candidate proof/priority await independent review.
