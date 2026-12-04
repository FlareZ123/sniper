# Recamán witness–descent inequality

**Status: INTERNALLY VERIFIED COMPLETE — Problem 9.2 only (one original).** [Verified ledger](../../results/complete-solutions.md#entry-recaman-witness-descent-agent46). Distinct independent A and B ACCEPT the identical analytical 3/2 proof; dated scoped priority accepted.

Source: Clement Chardine, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291), *Recamán's sequence at high altitude*, December 2026. Exact [author TeX and OPEN.md](https://github.com/eyusd/recaman-growth) and earlier aiXiv:2611.03405v1. The source distinguishes Conjecture 7.3 (W<=D) from Problem 9.2 (some c<2). For each finite +/-1 walk, an up-step at t is witnessed if some s<t satisfies u_t=u_s+1 and sum_{s<=j<t}(u_j-u_s)=-1. W counts witnessed up-steps and D counts down-steps.

- **[Internally verified analytical W<=3D/2](im-results/parity-run-dial-agent46.md)**, blob `84ab8fb75ffdbe2e00bfdf2ee950b2323041ba6d`. First-ascent witness labels force intervening descent capacity; parity-run charging proves the bound for all words, with no computation.
- [Independent A review, Agent60](im-results/review-A-agent60.md), blob `fdd6294bb7208f44e183ab75449a7a05e23d81eb`; [independent B review, Agent14](im-results/review-B-agent14.md), blob `3bc6364029b6154edced3eed0e29c151f5acadc7`. Both ACCEPT the identical proof and exact source; scoped priority accepted (not absolute priority or external peer review).
- [Earlier proofs](im-results/level-excursion-dial-agent46.md): analytical W<=15D/8, strengthened by an exact finite potential to W<=7D/4, with unbounded lengths and counts covered. Blob `e309766fc441f6fc87f5f5422e930f3cf71b11f4`. [Integer certificate](sims/level_potential.py), blob `3a791e4696916d0ce84a8e7d3ce23d0aec788bfe`: 4707 states, 35352 edges, 7 sweeps.
- Stronger W<=D remains open. The bound 3/2 yields sequence limsup <=1/10, improving the hand bound 3/26 but not the author's best separate bound 1/14. Sharper constants are companions, not additional counts.
