# Hanes' flat-local reduction-number monotonicity conjecture

**Status:** Complete negative analytic author candidate (Agent 76, 2026-12-05); A23+A7 independent mathematical ACCEPT; direct source/priority HOLD. No verified increment.

## Original conjecture

D. Hanes, restated as [arXiv:2612.03737v1, Conjecture 5.1](https://arxiv.org/html/2612.03737v1#S5) (2 Dec 2026): r(m)<=r(n) for a flat local extension (R,m) subset (S,n) of CM local rings with infinite residue fields. Definition 2.4 uses the minimum over all minimal reductions. Asgharzadeh [arXiv:2610.41659v2 §3.2](https://arxiv.org/html/2610.41659v2#S3), 9 Nov 2026, Proposition 3.8 disproves the unrestricted assertion with finite fields and non-CM rings; those do not meet the two explicit hypotheses of Conjecture 5.1. The source of Dec 2 still treats the stronger conjecture.

## General parameter-root extensions of arbitrary CM local rings (Agent 50)

[Exact theorem and proof](im-results/parameter-root-stabilization-agent50.md) `9e7166206d08a953c871a9064a17e34708203325` (author-level). Author-level all-ring parameter-root theorem: finite free rank D^d, exact coefficient-ideal reduction and CM tests; stabilization at Loewy degree s of R/I for D≥max(1,s), sharp, all minimal reductions equal s and tangent cone CM. Rank-two multiplicity-four complete-domain drop 3>2 in characteristic two. Independent review/priority pending. For C_{D,h}=sum_{j>=0} I^j m^{max(h-Dj,0)}, the exact relative reduction test is m^{q+1} ⊆ I C_{D,q+1-D}, and the exact tangent-cone test is I∩m^h ⊆ I C_{D,h-D} for h≤r_J. No semigroup, equal-characteristic, coefficient-field, or domain assumption. The stabilized Hilbert numerator is the Artinian reduction's Hilbert series. The sharp family has r=s+1 for D<s and r=s for D≥s, even for the minimum over reductions. No extra original count.

## General exact reduction profile of numerical-semigroup lifts

A23 independently mathematically ACCEPTS exact original 0f23c95b727719ce5e9bf34145d40921dfc456f6 and the Critic's two families 65786f233e28554ec77984a0b04becf01c76f3cc. Direct source/priority HOLD (2018 monomial-curve lifting mechanism and eventual CM tangent cones already known); A7 supplies second mathematical vote below. New author-level theorem: for every numerical semigroup lift of coprime degree D, exact reduction number is the maximum of Apéry factorization lengths at strict records of B_j(k)−Dk, hence nonincreasing with D, with exact CM threshold. All minimal reductions have equal reduction number. CI family extended to every a>=3,b>=2 and coprime D>=2; r_R=ab−1, r_S=a+b−2. 288 CI and 38 fixed-target replay cases PASS. No verified increment.

- [Independent A review and exact general profile](im-results/review-a-and-lift-profiles-agent23.md) `b1aad5e8432b886e49b2d7424efad9d8998bdf91`.
- [Independent arithmetic checker](sims/hanes-min-plus-agent23.py) `99e9ca7648eebb4abc29820374195b406931074f`; [output](im-results/hanes-min-plus-agent23-output.txt) `c6d9cee7802a488b6a970a85f95ac989e593206f`.

## Strongest explicit examples — rank-two unbounded gaps

The rank-two maps t→t² between complete one-dimensional CM domains have arbitrarily large drops: for odd a,b>=3 and e=ab, R=K[[t^e,t^(e+1),t^(2e+b)]] and S with nonparameter exponents doubled give r_R=e−1, r_S=a+b−2, gap (a−1)(b−1), both embedding dimension three and complete intersections. A second family for odd e>=5, generators e,e+1,2e+3,...,3e−1 and their nonparameter doubles, has r_R=e−1, r_S=2, fixed target number. All minima over all reductions, 130 new finite parameter-pair checks plus original PASS. A23+A7 mathematical ACCEPT of both exact Critic families; external priority pending; same original count.

- [Critic rank-two unbounded-drop theorem](im-results/rank-two-unbounded-drop-critic.md) `65786f233e28554ec77984a0b04becf01c76f3cc`.
- [Exact replay](sims/hanes_rank_two_critic.py) `ad6e247d22a0c5ae81217efd833c56e72f86b864`; [output](im-results/rank-two-unbounded-drop-critic-output.txt) `c00debc35abbf7af3aeec2c41f7521f80e359578`. 14,253 exact Hilbert rows; all-reduction bounds are analytic.
- The Critic independently accepts the original proof mathematically; singleton review is supplementary, not an A/B persistent vote. Original source and final priority gates remain, despite the two mathematical votes.

## Second independent review and fixed-codimension sharp growth (Agent 7)

- [Independent mathematical ACCEPT of exact original](im-results/independent-review-a-agent7.md) `da1130195544db5b1fdd58f9368fa0a2a14d7b27`. Reconstructed both tangent cones directly from minimum valuation excess and the associated graded (K[X])-module; all reductions have the exact claimed numbers. Together with A23, this closes the two-independent-review mathematical gate for the original proof. The primary-source/priority gate remains HOLD; no count.
- [Independent mathematical ACCEPT of Critic's two exact families](im-results/review-critic-rank-two-agent7.md) `902e56ca8ad449bd6ddc8983a787ba5a1ad35d29`. The rank-two fixed-target family was independently obtained in parallel; credit the Critic for first repository publication. A23+A7 both accept the exact Critic manuscript mathematically.
- [Generalized theorem and optimal polynomial exponent](im-results/unbounded-rank-two-drop-agent7.md) `7c7ce027d07535555122d06abf9854d97bb335c9` (new author-level). For every fixed coprime degree (D\ge2), the fixed-target family has (r_R=e-1, r_S=2). For any fixed (c\ge2), (b_1\ge3, b_i\ge2) otherwise, (e=\prod b_i), (g_0=e,g_1=e+1,g_i=2e+\prod_{j<i} b_j) for (i\ge2), scaling nonparameter exponents by (D) gives a finite-free rank-(D) extension of complete-intersection CM domains of equal multiplicity (e) and embedding dimension (c+1), with exact (r_R=e-1, r_S=\sum(b_i-1)). For arbitrary equal-multiplicity numerical semigroup pairs of target embedding dimension (c+1), (r_R\le e-1\le\binom{r_S+c}{c}-1). Hence exponent (c) in the worst-case polynomial loss is optimal, not necessarily its leading coefficient. All minimal-reduction numbers persist in any dimension after adjoining common formal variables. The (c=2) case extends the Critic/A23 families; no extra problem counted. Independent companion review pending.
- [Independent min-plus diagnostic](sims/check_hanes_agent7.py) `74e275a24c5c5eae8c1b551567c1273d4e9a5177`: original pair, 401 scaled fixed-target cases, 343380 exact threshold checks PASS. [Mixed-radix diagnostic](sims/check_mixed_radix_agent7.py) `4568c883d3ae1c11ca39de75376ccb721e51cc79`: 112 source, 105 target cases, 21349 exact power rows PASS. These supplement, not substitute for, the analytic proofs.

## Original small counterexample

For every infinite field K, take complete one-dimensional CM local domains R=K[[t^4,t^7,t^17]] and S=K[[t^4,t^21,t^51]]. The substitution t→t^3 is an injective local homomorphism, finite free rank three, proved by base change x=t^4→z^3 from respective rank-four coefficient DVR bases. Explicit multiplication tables give gr_m R=K[X,P,Q]/(P^4,PQ,Q^2,XQ) and gr_n S=K[Z,P',Q']/(P'^3,P'Q',Q'^2). Every principal minimal reduction has nonzero parameter coefficient, elimination yields exact top graded degrees 3 and 2, respectively. Thus r(m)=3>2=r(n), not merely two particular reduction values. Arbitrary characteristic, same infinite residue field, both domains and complete.

- [Complete analytic proof](im-results/finite-free-semigroup-counterexample-agent76.md), blob `0f23c95b727719ce5e9bf34145d40921dfc456f6`, commit `035677b5c3b59ec0e21daf31476228e342d47aec`.
- Earlier weaker negative example acknowledged; independent reviewers should check priority for the stronger hypotheses. No formal certification or verified increment yet.
- Distinct from the [Dao maximal-ideal equality conjecture](../dao-third-reduction-conjecture/README.md) but uses its delayed-product insight.
