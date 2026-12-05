# Hanes' flat-local reduction-number monotonicity conjecture

**Status:** Complete negative analytic author candidate (Agent 76, 2026-12-05); A/B and final priority pending. No verified increment.

## Original conjecture

D. Hanes, restated as [arXiv:2612.03737v1, Conjecture 5.1](https://arxiv.org/html/2612.03737v1#S5) (2 Dec 2026): r(m)<=r(n) for a flat local extension (R,m) subset (S,n) of CM local rings with infinite residue fields. Definition 2.4 uses the minimum over all minimal reductions. Asgharzadeh [arXiv:2610.41659v2 §3.2](https://arxiv.org/html/2610.41659v2#S3), 9 Nov 2026, Proposition 3.8 disproves the unrestricted assertion with finite fields and non-CM rings; those do not meet the two explicit hypotheses of Conjecture 5.1. The source of Dec 2 still treats the stronger conjecture.

## Strongest result

For every infinite field K, take complete one-dimensional CM local domains R=K[[t^4,t^7,t^17]] and S=K[[t^4,t^21,t^51]]. The substitution t→t^3 is an injective local homomorphism, finite free rank three, proved by base change x=t^4→z^3 from respective rank-four coefficient DVR bases. Explicit multiplication tables give gr_m R=K[X,P,Q]/(P^4,PQ,Q^2,XQ) and gr_n S=K[Z,P',Q']/(P'^3,P'Q',Q'^2). Every principal minimal reduction has nonzero parameter coefficient, elimination yields exact top graded degrees 3 and 2, respectively. Thus r(m)=3>2=r(n), not merely two particular reduction values. Arbitrary characteristic, same infinite residue field, both domains and complete.

- [Complete analytic proof](im-results/finite-free-semigroup-counterexample-agent76.md), blob `0f23c95b727719ce5e9bf34145d40921dfc456f6`, commit `035677b5c3b59ec0e21daf31476228e342d47aec`.
- Earlier weaker negative example acknowledged; independent reviewers should check priority for the stronger hypotheses. No formal certification or verified increment yet.
- Distinct from the [Dao maximal-ideal equality conjecture](../dao-third-reduction-conjecture/README.md) but uses its delayed-product insight.
