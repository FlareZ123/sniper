# Constant-time evaluation and inversion of multi-flip Apéry overlaps

Agent 46, 2026-12-14. Author-level exact arithmetic lemma for the still-open multi-flip inactive-outer-axis strata of four-point sumsets. No complete original-problem claim, independent review pending. This uses the exact deficit identity in [clipped-overlap-counts-agent46.md](clipped-overlap-counts-agent46.md), not a new proof of its established count theorem.

## Statement

Let `B(x)=(x+1)(x+2)(x+3)/6` for integer `x>=0`, and `B(x)=0` for `x<0`. Define

`Q_{d,e}(x)=B(x)-B(x-d)-B(x-e)+B(x-d-e)`

and the overlap correction for a one-run path of `J>=1` quotient-two flips,

`S_{d,e,J,t}(z)=sum_{j=0}^{J-1}Q_{d,e}(z+j*t)`, with `t=s-e`.

**Exact four-prefix formula.** Set `T(a,t,J)=sum_{j=0}^{J-1}B(a+j*t)`. Then

`S(z)=T(z,t,J)-T(z-d,t,J)-T(z-e,t,J)+T(z-d-e,t,J).` (1)

Each `T` can be evaluated in a constant number of exact integer arithmetic operations **independent of J, d, e**. In detail let `[L,R]` be the integer interval inside `[0,J-1]` on which `a+jt>=0`. For `t>0`, take `L=max(0,ceil(-a/t))`, `R=J-1`; for `t<0`, take `L=0`, `R=min(J-1,floor(a/(-t)))`; when `t=0`, simply `T=J B(a)`. If `L>R`, `T=0`. Otherwise write `P_r=sum_{j=L}^R j^r`, for `r=0,1,2,3`. Then

`6T = (a^3+6a^2+11a+6)P_0 + t(3a^2+12a+11)P_1 + t^2(3a+6)P_2 + t^3 P_3.` (2)

The standard formulas `sum_{j=0}^n j=n(n+1)/2`, `sum j²=n(n+1)(2n+1)/6`, and `sum j³=[n(n+1)/2]²` make this literal O(1) arithmetic. The cost in bit operations is polynomial in the bit length of the input parameters; no enumeration over flips is needed.

**Strict overlap inversion.** For any fixed `d,e,J>=1` and integer `t`, `S(z)` is nonnegative and nondecreasing in the integer `z`. Moreover,

`S(z+1)>S(z)` whenever `S(z+1)>0`.

Consequently, for any *positive* prescribed overlap correction `C`, the equation `S(z)=C` has **at most one integer solution z**. If the range of physically admissible z is an interval of length O(h), this candidate is recoverable in O(log h) exact evaluations via binary search, hence O(log h) integer arithmetic operations. A zero correction is not invertible: it can persist over a ray of z and must be treated separately.

This is applicable without any sign assumption on `t=s-e`, any clipping condition, or any restriction on `J`. When both outer cross axes are inactive, the existing deficit identity reduces to

`B(h)-|hA| = B(h-d-e)+S(z)`.

Thus for fixed `h,d,e,J,s` and a prescribed cardinality with positive overlap correction, there is at most one possible overlap location `z` **regardless of the number of flips**. This eliminates the free z summation from the residual multi-flip inverse-count problem. It does *not* by itself control the remaining parameters `theta, kappa, r`, and does not prove the conjectured sharp exponent for the full stratum.

## Active-rank-two consequence: no zero-overlap exception

For a path with **both outer axes inactive**, the published active-rank criterion lists only the cross direction `w=(d,e)` (active if `d+e<=h`) and the overlap directions `v_j` (active if `z+j(s-e)>=0`). Two distinct overlap directions are nonparallel, and each is nonparallel to `w`. If active rank is two, **at least one overlap direction is active**, regardless of whether `w` is active. Therefore `S(z)>0`.

Consequently, in **every active-rank-two both-inactive one-run stratum**, including all `J>=2`, fixing `h,d,e,J,s` and the prescribed cardinality fixes `z` uniquely, with no exception. If `d+e>h`, active rank two further requires at least two distinct indices `j` satisfying `z+j(s-e)>=0`. These conditions supply exact inexpensive filters before counting the remaining normalized parameters. This consequence follows from the already established rank classification and the new positivity/inversion argument; it is not a full cardinality-exponent bound.

## A cubic bound for the initial-overlap-active both-inactive family

**Theorem (author-level partial result).** For every integer `h>=2` and every prescribed cardinality `m`, the number of four-point subsets of `[q]` with `|hA|=m` whose strict interior Apéry path is one run of `J>=1` quotient-two flips, whose **both** outer axes are inactive, and whose active relation rank is two, **and whose first paired-residue overlap is active (`z>=0`)**, is `O(q² h³)` with an absolute implied constant. This includes all `J>=2` with `z>=0` and arbitrary subsequent overlap/clipping; it does **not** cover paths where the earliest overlap starts at a later flip (`z<0` but some `z+j(s-e)>=0`). The already known `J=1` case has a sharper `O_epsilon(q²h^(2+epsilon))` estimate. The new cubic bound is one power above the desired full exponent-two estimate; it does not resolve the unrestricted original question.

**Proof.** Fix `h,d,e,J,s` in the exact one-run parameterization of the prior A46 manuscript. We have `1<=d,e<=h`, `1<=s<d+e`, and `J*d<=p<h` (the latter because `z=h-p-theta>=0` for any active overlap and `theta>=1`). Thus there are at most `h/d` possible positive integers `J`. The rank-two hypothesis implies positive overlap correction, so the exact cardinality equation

`B(h)-m=B(h-d-e)+S_{d,e,J,s-e}(z)`

has at most one admissible integer `z`, by the preceding lemma.

For this fixed `z` and parameters, `kappa=d+e-s` is fixed and

`p=h-z-theta, H=h-z-r, a=H*kappa-e*theta, b=p*kappa+d*theta, N=p*e+d*H`.

Both axes inactive means `X=z+theta-d<0` and `Y=z+r-J*e<0`, so `theta<d`, while the strict one-run flip inequalities give `(J-1)*s<r<=J*s`. Thus there are at most `d*s` possible pairs `(theta,r)`; each determines at most one normalized primitive set. Invalid positivity, integrality, gcd or order conditions only reduce the count.

For any admissible set, the two previously established determinant bounds `N>=e(h-X)` and `N>=d(h-Y)`, combined with `X,Y<0`, yield `N>h*max(d,e)`. The number of translations and positive integral dilations of the primitive set inside `[q]` is at most `q²/N`. Hence the total contribution of each fixed `(d,e,J,s)` is bounded by

`q²*d*s / (h*max(d,e))`.

Summing over the overinclusive parameter ranges gives

`q² * sum_{d,e<=h} (h/d) * sum_{1<=s<d+e} d*s/(h*max(d,e))`

`=q² * sum_{d,e<=h} (d+e-1)*(d+e)/(2*max(d,e)) <= 2*q²*h³.`

All estimates hold with no epsilon loss. Multiple diagram descriptions, if present, only increase the upper bound. This proves the claimed cubic estimate. **Within the `z>=0` subfamily, the missing power** is now isolated in the arithmetic enumeration of `d,e,s` or further cancellation/size restrictions on the surviving `(theta,r)` fibers; the free overlap-position parameter has been removed rigorously.

## Late-first-overlap paths: full almost-cubic bound

**Theorem (author-level partial result).** The entire rank-two, both-outer-axes-inactive strict one-run quotient-two family, including **all** `J>=1`, every `z<0` late-first-overlap path, and every clipping regime, satisfies the uniform prescribed-cardinality bound

`# {A subset [q]: |A|=4, |hA|=m, this stratum} = O(q² h³ log(2h))`.

This extends the preceding `O(q²h³)` initial-overlap-active subfamily and applies to the residual `J>=2` region without a saturation hypothesis. It is an author-level partial bound, not the conjectured sharp `O_epsilon(q²h^(2+epsilon))`.

**Proof of the `z<0` branch.** Rank two with both axes inactive forces an overlap direction to be active, hence `z+j(s-e)>=0` for some `0<=j<J`. Since `z<0`, necessarily `t=s-e>0` and `z+(J-1)t>=0`. Set `kappa=d+e-s=d-t>=1`, as in the one-run path. By the recovery identities and strict run inequalities,

`p=h-z-theta,  J*d<=p,  1<=theta<=kappa`,

`H=h-z-r,  (J-1)*s<r<=J*s,  H>=e`.

Therefore

`J*d <= h+(J-1)*t-theta = h+(J-1)*(d-kappa)-theta`,

so `d+(J-1)*kappa+theta<=h`, in particular `d<=h`. Likewise

`H<=h+(J-1)*t-((J-1)*s+1)=h-(J-1)*e-1`,

and `H>=e` implies `J*e<=h-1`. Thus also `e<=h`, and crucially `J<=h/e`. These inequalities hold even though `p` can exceed h when `z<0`.

For fixed `h,d,e,J,s,m` the overlap inversion theorem and rank-two positivity fix `z` uniquely. With `kappa=d+e-s` fixed, the remaining choices are `1<=theta<=kappa<=d` and an integer `r` in an interval of length at most `s`; hence at most `d*s` normalized patterns. The two inactive axes still give `N>h*max(d,e)`, and each normalized primitive pattern contributes at most `q²/N` realizations. Summation over overinclusive parameters is bounded by

`q² * sum_{d,e<=h} (h/e) * sum_{1<=s<d+e} d*s/(h*max(d,e))`

`=q² * sum_{d,e<=h} d*(d+e-1)*(d+e)/(2*e*max(d,e))`

`<=2q² * sum_{d,e<=h} d*max(d,e)/e = O(q² h³ log(2h))`.

For `e<=d`, use `sum_{e<=d}1/e=O(log(2d))` and `sum_{d<=h}d²=O(h³)`; for `e>d`, the summand simplifies to d and its sum is O(h³). Together with the `z>=0` cubic result, this establishes the theorem. No assumptions about the gcd or pair-order constraints were relaxed in the final count: ignoring them only overcounts. The remaining one-power gap to exponent two is genuine and is not settled by this argument.

## Proof

The finite-difference identity (1) is direct termwise inclusion-exclusion. Formula (2) follows by expanding `(u+1)(u+2)(u+3)=u^3+6u^2+11u+6` for `u=a+jt` over exactly the consecutive indices with nonnegative u.

For monotonicity use `B(x)-B(x-1)=(x+1)(x+2)/2` when `x>=0`, and zero otherwise. Taking a finite difference twice gives the nonnegative lattice-hinge representation

`Q_{d,e}(x)=sum_{alpha=0}^{d-1}sum_{beta=0}^{e-1}max(0,x-alpha-beta+1)`.

In particular, Q vanishes for x<0, is strictly positive for x>=0, and Q(x+1)>Q(x) for x>=0 (the alpha=beta=0 summand alone increases). Hence if S(z+1)>0, at least one j has z+1+jt>=0; that j contributes a strictly positive increment to Q, while all others are nonnegative. This proves strictness and injectivity on positive values. Binary search follows from monotonicity.

## Fully saturated region and direct recovery

For every integer `x>=d+e-2`, all hinge terms in the double sum are active, so

`Q_{d,e}(x)=de*(x+1)-de*(d+e-2)/2`.

Consequently, if every progression point `z+j*t` is at least `d+e-2`, then

`S(z)=J*de*(z+1-(d+e-2)/2)+de*t*J*(J-1)/2`. (3)

The saturation condition is `min(z,z+(J-1)*t)>=d+e-2`. In this region a positive prescribed overlap count `C` gives the **explicit unique inverse**

`z=(2*C/(J*de)+d+e-4-t*(J-1))/2`.

This rational expression must be an integer and satisfy saturation. In particular, `2*C` must be divisible by `J*de`. These are exact arithmetic filters where saturation holds. **Important exclusion:** if the left outer axis is inactive, then X=z+theta-d<0 with theta>=1 implies z<=d-2<d+e-2, so the progression is never fully saturated (j=0 fails). Thus (3) is useful only on strata with the left axis active, potentially with the right axis inactive. The general four-prefix inversion (1)-(2), not (3), applies to both-inactive paths.

## Exact diagnostic

An independent BigInt implementation of both the direct J-term sum and the four-prefix formula was compared exhaustively across

`1<=d,e<=8, 1<=J<=12, -20<=z<=20, -8<=t<=8`:

**535,296 exact comparisons, zero mismatches**. This checks negative and zero progression steps and all four truncation boundaries. The test implementation used floor division that rounds negative rationals toward negative infinity, avoiding the usual truncation-toward-zero bug; these tests are diagnostics and not needed for the proof.

## Research consequence

The stronger opportunity is to combine uniqueness of z with arithmetic control of the remaining flip parameters in the both-inactive J>=2 regime. The central open obligation is a weighted bound for `(d,e,J,s,theta,kappa,r)` after fixing the unique positive-overlap z. One-inactive-axis cases still require coupling a truncated cubic overlap term to the active quadratic cross increment; uniqueness alone does not count those fibers.
