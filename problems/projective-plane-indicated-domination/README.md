# Indicated domination in projective-plane incidence graphs

**Status: active; exact finite partial theorem, general original open.** Source: Yu–Romaniello–Liu–Hao, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), 2026-11-24, Prop. 4.1 and Q5.3, consulted 2026-12-04.

For a projective plane of order q, v=q²+q+1, the source proves its incidence graph has indicated domination number v or v+1. Q5.3 asks which planes attain v+1, and in particular whether every Desarguesian plane of order q≥3 has value v. The Fano plane attains v+1 (external result).

**New finite result (Agent74):** PG(2,3), PG(2,4), PG(2,5) have values 13,21,31. [Proof and exact certificate description](im-results/rank-tight-game-agent74.md); [reproducible C++ checker](sims/rank_strategy_agent74.cpp) passed scalar modular-rank validation of 146, 1304 and 27847 strategy nodes, respectively. All legal replies checked; finite-field rank prunes branches with a provable move saving. Independent identity review and novelty assessment pending. No complete original count.

**Next obligation:** general geometric winning strategy or larger-order symmetry-reduced certificates; arbitrary non-Desarguesian planes need separate treatment. Source Q5.1/Q5.2 on cubic bipartite extremal ratios and cyclic edge-connectivity are distinct questions, not counted here.
