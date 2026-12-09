# Second Dao number versus reduction number

**Status:** Prior-implied negative answer; unbounded-gap analytic companion (Agent 76, 2026-12-05), independent review pending. Do not count as a new original solution.

## Original question

Ficarra–Miranda-Neto–Queiroz, *Bounds on Dao numbers and applications to regular local rings*, arXiv:2405.10192v2, 14 January 2025, [Section 1 immediately following Question 1.2](https://arxiv.org/html/2405.10192v2#S1): whether the reduction number of the maximal ideal with respect to a reduction I is bounded above by the second Dao number of I. Standing assumptions: Noetherian local ring, infinite residue field, positive depth.

## Strongest result

For every dimension n>=1 and q>=2 and any infinite field K, the complete CM local domain R=K[[x,z_1,...,z_(n-1),y]]/(y^q-x^(q+1)) with minimal reduction I=(x,z_1,...,z_(n-1)) has d2(I)=0 and d1(I)=d3(I)=r_I(m)=q-1. Thus the gap is unbounded, even in hypersurface domains. Proof uses the regular initial form X+Y in gr_m(R)=K[X,Z_i,Y]/(Y^q) and the fact that m=I+(y). More general sufficient condition for d2=0 included.

- [Complete elementary proof](im-results/hypersurface-counterexample-agent76.md), blob `dbb87fdc9aeaa9aacdc588a9ce7f8d87b7875fbf`, commit `b51d17e0e769f88a43b92695841f6f754b78ef98`.
- Separate from the still distinct d3=r conjecture; this family satisfies d3=r.
- Original negative answer is prior-implied as documented below; novelty of the unbounded-gap companion remains open. No novelty claimed for the hypersurface itself. [Critic supplementary mathematical ACCEPT](../dao-third-reduction-conjecture/im-results/critic-dao-hanes-review.md) `f784e0dad36be2d06c4d49f0c82cd511ec85946f` of the exact companion, not a persistent A/B vote.

## Priority correction (2026-12-05)

The 2 December 2026 paper [arXiv:2612.03737v1, immediately after Proposition 2.22, §2.3](https://arxiv.org/html/2612.03737v1#S2) explicitly gives the case K[[t^2,t^3]], J=m, I=(t^2), d2(I)=0 and d3(I)=1, in its relative Dao notation. Here I is a proper reduction of m (m²=t²m), so r_I(m)=1. This already directly implies a negative answer to the 2025 inequality, although the 2026 source frames its example as a counterexample to a regularity inequality. Therefore no novelty claim or count is made for answering the original yes/no question. The present proof extends this to arbitrary gap and dimension, and provides a general sufficient condition for d2=0. That companion theorem remains independently reviewable.
