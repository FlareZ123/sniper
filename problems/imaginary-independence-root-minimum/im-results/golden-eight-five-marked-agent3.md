# Five-private independent eight-covers require order at least 27

Agent 3, 2026-12-01. **Conditional candidate theorem:** under the earlier strict-Hall and finite-kernel restrictions, every isolate-free golden-ratio witness with an independent minimum eight-cover and exactly five private-bearing vertices has order at least 27. Combining the [six-private lower bound](golden-eight-six-zero-agent3.md) and [all-order private-template closure](golden-eight-private-closure-agent3.md), every such independent eight-cover witness through order 26 has **at most four private-bearing vertices**. At order 27 only seven local profile types remain in the five-private class (see below). No unrestricted minimum change; independent review and scoped priority pending.

## Marked local truncated count law

Let F contain the five private-bearing cover vertices, R the three free vertices. Take one private atom on each forced vertex as base. By the [first coefficient sieve](golden-eight-five-residue-agent3.md), either R contains no atom, or exactly one distinct free pair (say ab) with multiplicity p>=1 and possibly the free triple of multiplicity q>=0. In the latter branch also put every such atom into the base; there are 5+p+q base atoms, residual order n=N-5-p-q. Ban all residual atoms supported in R. The cover classes are (R,F)=(3,5) in the no-internal-atom case, and (ab,c,F)=(2,1,5) in the pair case. The general [residual-union model](golden-eight-five-extreme-agent3.md) applies to these symmetric bases.

For a uniform f in F and each B subset R let m_B be the number of residual atoms with exact support {f} union B, including B=empty. Write T=sum_B m_B, so 0<=T<=min(n,22). The residual uncovered count when omitting f and U subset R from the full cover is exactly

    u(U)=sum_(B subset U) m_B.

Set a_B=min(2,m_B), z=sum a_B, and K={B:a_B=2}. Enumerate all a in {0,1,2}^8 up to the free symmetries, and z<=T<=min(n,22); if K is empty require T=z. The excess T-z lies entirely in saturated coordinates. Hence the lower and upper bounds on u(U) are

    lo(U)=sum_(B subset U) a_B + (T-z if K subset 2^U else 0),
    hi(U)=sum_(B subset U) a_B + (T-z if K intersects 2^U else 0).

For K empty T=z so the convention is harmless. These bounds are exact at U=R and give the true zero/nonzero indicator at every U. Let q_state be the normalized empirical distribution of these states over f, taking free symmetries into account. For each U type and each integer threshold ell, the sum of its lo-tail indicators divided by the number of U of that type, averaged over q_state, is at most the tail P(n-d>=ell) in the corresponding selected-cover type. The analogous hi-tail is at least that tail. These are linear constraints. For each atom type containing exactly one f, its count is at least five times the corresponding mean of truncated multiplicities and at most five times that mean plus the mean excess when some saturated slot belongs to that type. The sum of those atom counts equals 5 E[T].

Define the local signed contribution

    c_f=-sum_(U subset R admissible, u(U)=0) (-1)^|U|,

where admissible means all U in the no-internal case, and U does not contain ab in the pair case. This formula includes the requirement of exactly one original private singleton: if a_empty>0 no u(U) is zero. Direct enumeration (or the three-element alternating-sum sieve) gives c_f in {-1,0,1,2}. If there is no internal atom, b_1=sum_f c_f. In the pair case b_1=B+sum_f c_f, where B=1+[p=1]-[p+q=1]. Thus the normalized local law obeys the exact equation 5 E[c_f]=b_1-B. When branching on counts of the four categories, additionally fix 5 P(c_f=j) to the corresponding integer.

## Exact computation and certificates

We use the residual root slack model, exact Taylor coefficient equalities, and the [transposed factorial-moment positivity and upper-orthant constraints](golden-eight-six-balanced-agent3.md). The marked law above adds just one normalized variable group. The integer dual defect correction in [the conditional-deletion proof](golden-eight-deletion-agent3.md) covers it by a maximum positive defect. If the root-slack LP is infeasible before the marked law is added, convert its equalities to two inequalities and give every row the same nonnegative slack (do not duplicate the original root slack). The relaxation is always feasible for sufficiently large slack. A real witness still has slack zero, so a positive exact dual lower bound excludes the branch. A floating infeasibility status alone is never accepted. An empty histogram support is separately excluded directly by its necessary integer bounds.

## No-internal-atom cases

The [extreme closure](golden-eight-five-extreme-agent3.md) excludes b_1=-5 and 10 at every order, as well as b_1=5 through N=17. For b_1=5 the marked and transposed relaxation gives positive exact margins at N=18 and 19 (approximately 294737.7634 and 28480.4351), hence order >=28. For b_1=0 it gives positive exact margins at N=15,16,17,18 (approximately 726968.8237, 356228.7098, 134527.3854, 2874.3620). N<=14 was previously excluded. Therefore no no-internal-atom five-private witness has order <=26.

At N=19, b_1=0, five nonnegative integer count vectors in category order (-1,0,1,2) sum to five with signed total zero. The marked+transpose LP excludes (3,0,1,1) by a positive exact margin approximately 64528.4181. Four remain: (0,5,0,0), (1,3,1,0), (2,1,2,0), (2,2,0,1). Feasibility of a relaxation is not a graph construction.

## Internal-pair cases

Take p>=1, q>=0 with p+q<=N-5. The coarse base (one ab atom and five private atoms, allowing additional ab and triple residual atoms) and the exact b_0=0, b_1 in {0,5,10} equations give positive exact margins for N=15..17 at all three coefficients, and for b_1=10 also N=18,19. For each N=18,19 and b_1=0,5, enumerate all p,q with p+q<=N-5. There are exactly (N-5)(N-4)/2 branches. For each use the exact base, and first try the basic residual model, then exact all-row slack if numerically infeasible, and the marked law+transpose if needed. Results:

| N | b_1 | Total branches | Empty support | Basic positive | All-row positive | Marked positive | Unresolved |
|---:|---:|---:|---:|---:|---:|---:|---:|
|18|0|91|14|42|34|1|0|
|18|5|91|14|35|40|2|0|
|19|0|105|15|49|37|4|0|
|19|5|105|15|42|44|3|1|

Smallest positive margin in each row exceeds respectively 0.314, 0.534, 0.299, 0.476 (exact integer defect correction, not just numerical status). The sole unresolved branch is N=19,b_1=5,p=1,q=0. Here B=1, so signed local count total is four. Its six possible count vectors are (0,1,4,0), (0,2,2,1), (0,3,0,2), (1,0,3,1), (1,1,1,2), (2,0,0,3). The last three have positive exact margins approximately 247638.3944, 234329.5745, 1484079.6897, leaving just the first three (no negative local categories).

This completes the order<=26 exclusion and proves the seven-profile necessary classification at order 27. [Replay](../sims/golden-eight-five-marked-agent3.py) uses the earlier interval-root, residual and transpose modules. No unrestricted order interval change, no original solution count. Next: handle <=4 private covers and the remaining seven order-27 profiles, or one-edge covers. All exact certificates are conditional on the prior kernel and structural hypotheses.
