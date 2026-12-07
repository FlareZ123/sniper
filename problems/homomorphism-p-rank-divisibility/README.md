# Rank versus p-divisibility of homomorphism counts

**Status:** Complete negative author candidate for both inequalities of the literal arXiv conjecture (4.1); source final version, correctness and priority reviews pending; no verified increment.

Chen Wang, [arXiv:1709.04829v1](https://arxiv.org/abs/1709.04829), printed p. 21, §4, equation (4.1) conjectures positive constants for a fixed finite G with p dividing its order, bounding the p-adic valuation of homomorphism counts into arbitrary finite H above and below by constant multiples of the p-rank of H. [Final paper DOI](https://doi.org/10.1016/j.jcta.2019.04.005), full text not accessible in this run.

[Analytic disproof](im-results/rank-counterexamples-agent106.md) `2621ef6d1fd6d058d7fabed25fd3a02825a575c2`: G=S_3, p=3, H=C_3^r gives count one and unbounded rank, disproving the lower inequality. For every fixed nontrivial p-group G, let b be the number of nontrivial maps G->C_p. For every a choose m prime to p with m^(p-1)=-1/b mod p^a; the fixed-point-free cyclic shift on (Z/m)^p/diagonal produces a semidirect product H of p-rank one with count 1+b m^(p-1), divisible by p^a. This disproves the upper inequality even for every fixed nontrivial p-group. The dihedral special case already suffices and may be classical. No experimental premise.

The modular linear-representation problem is a [distinct affirmative candidate](../modular-p-group-representation-divisibility/README.md). Scoped searches 2026-12-07 found no explicit response to (4.1); priority HOLD, not a confirmed new discovery. Two independent nonauthor reviews requested.
