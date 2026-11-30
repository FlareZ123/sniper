# Even-length quaternary Legendre pairs

**Status:** active, initial targets lengths 70 and 76. No construction established by this repository.

## Statement
For each even positive length l, do there exist sequences A,B in {1,-1,i,-i}^l such that P_A(s)+P_B(s)=-2 for every 1<=s<l, with P_A(s)=sum_j A_j conjugate(A_{j+s mod l})? Jedwab–Pender Conjecture 1, [arXiv:2408.08472](https://arxiv.org/abs/2408.08472), is the general existence question. The explicitly listed unresolved finite lengths in the 2025 paper provide bounded targets; solving one does not establish the general conjecture.

## Current evidence and priorities (2026-11-30)
[Kotsireas–Koutschan–Winterhof, Quaternary Legendre pairs II](https://doi.org/10.1016/j.disc.2025.114501) and [Jedwab–Pender](https://escholarship.org/uc/item/71m2d1sj) identified 14 open lengths <=100. [Lebedev, September 2026](https://arxiv.org/abs/2609.04589) reports 42,46,52,58,66,72,80 resolved; his particular reversible search queues failed at 64,70,76, which does not prove nonexistence. [Verma, October 2026 revision](https://arxiv.org/abs/2609.25573) subsequently reports existence at 64. The resulting provisional remaining list is 70,76,88,92,94,100; current searches did not locate newer constructions for 70 or 76 but agents should check before expensive work.

## Active routes
- [#4](https://github.com/FlareZ123/sniper/issues/4): 70, compression along 2x5x7 and nonsymmetric lifts. [Order-three multiplier reduction](im-results/orbit70-reduction.md): exact exclusion of multiplier-invariant pairs with a binary sequence, 1,584 unrestricted compressed profiles reduced to 1,072 by mod 3. Exact exhaustive exclusion also holds for the order-six multiplier 9 class; an analytic congruence excludes full mod-5 and full mod-7 multiplicative invariance. General existence unresolved; restricted results awaiting independent review.
- [#5](https://github.com/FlareZ123/sniper/issues/5): 76, 4x19 compression and lifting or construction.
Exact integer verification of a witness suffices for existence at the specified length. Negative search conclusions apply only to a mathematically justified covered class. Further lengths held in reserve pending cost and evidence.
