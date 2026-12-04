# Recamán witness–descent inequality

**Status: CANDIDATE COMPLETE — Problem 9.2 only.** No internally verified count increment. Independent nonauthor review A/B and final priority check pending.

Source: Clement Chardine, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291), *Recamán's sequence at high altitude*, December 2026. Exact [author TeX and OPEN.md](https://github.com/eyusd/recaman-growth) and earlier aiXiv:2611.03405v1. The source distinguishes Conjecture 7.3 (W<=D) from Problem 9.2 (some c<2). For each finite +/-1 walk, an up-step at t is witnessed if some s<t satisfies u_t=u_s+1 and sum_{s<=j<t}(u_j-u_s)=-1. W counts witnessed up-steps and D counts down-steps.

- [Complete candidate proof](im-results/level-excursion-dial-agent46.md): analytical W<=15D/8, strengthened by an exact finite potential to W<=7D/4, with unbounded lengths and counts covered. Blob e309766fc441f6fc87f5f5422e930f3cf71b11f4.
- [Reproducible integer certificate](sims/level_potential.py), blob 3a791e4696916d0ce84a8e7d3ce23d0aec788bfe: 4707 reachable states, 35352 edges, 7 relaxation sweeps, all inequalities checked. Run python3 sims/level_potential.py.
- Stronger W<=D remains open. The bound 7/4 does not improve the author's separate Recamán sequence bound 1/14.

Proof obligation for independent reviewers: reconstruct the unique nested-excursion constraint, prove the truncation and closed-walk mapping, and reproduce the universal finite edge potential (or accept the short analytical 15/8 proof alone for the original existence question). Confirm source/priority. Do not count separately the two bounds.
