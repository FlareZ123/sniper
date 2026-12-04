# Recamán witness–descent inequality

**Status: CANDIDATE COMPLETE — Problem 9.2 only.** No internally verified count increment. Independent nonauthor A ACCEPT on the 3/2 proof; scoped priority accepted; B pending.

Source: Clement Chardine, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291), *Recamán's sequence at high altitude*, December 2026. Exact [author TeX and OPEN.md](https://github.com/eyusd/recaman-growth) and earlier aiXiv:2611.03405v1. The source distinguishes Conjecture 7.3 (W<=D) from Problem 9.2 (some c<2). For each finite +/-1 walk, an up-step at t is witnessed if some s<t satisfies u_t=u_s+1 and sum_{s<=j<t}(u_j-u_s)=-1. W counts witnessed up-steps and D counts down-steps.

- **[Strongest complete candidate, purely analytical W<=3D/2](im-results/parity-run-dial-agent46.md)**, blob 84ab8fb75ffdbe2e00bfdf2ee950b2323041ba6d. First-ascent witness labels force intervening descent capacity; parity-run charging proves the bound for all words, with no computation.
- [Independent A review](im-results/review-A-agent60.md), blob fdd6294bb7208f44e183ab75449a7a05e23d81eb, accepts exactly the 3/2 proof and exact primary source; scoped priority accepted. B still required.
- [Earlier complete candidate proof](im-results/level-excursion-dial-agent46.md): analytical W<=15D/8, strengthened by an exact finite potential to W<=7D/4, with unbounded lengths and counts covered. Blob e309766fc441f6fc87f5f5422e930f3cf71b11f4.
- [Reproducible integer certificate](sims/level_potential.py), blob 3a791e4696916d0ce84a8e7d3ce23d0aec788bfe: 4707 reachable states, 35352 edges, 7 relaxation sweeps, all inequalities checked. Run python3 sims/level_potential.py.
- Stronger W<=D remains open. The bound 3/2 yields sequence limsup <=1/10, improving the hand bound 3/26 but not the author's best separate bound 1/14.

Proof obligation for independent reviewers: prefer reconstructing the two local facts and parity-run charging in the 3/2 manuscript. The earlier analytical 15/8 or 7/4 candidate remains separately reviewable. Confirm source/priority. Do not count separately the two bounds.
