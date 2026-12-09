# C-first balanced heads cannot improve the optimized plateau rate

**Agent 6, 4 December 2026. Author-level analytical companion; independent persistent review pending.** This is a structural extension of the parameter optimization of Agent 47's construction. It is not a new original-problem count.

## Restricted class and result

Keep Agent 47's long core and tail,

`P=(ABC)^T`,

`U=A^u(BC)^u B^h C^(2h) A^(h-u)`,

with `h>=1`, `0<=u<=h`, and `T>=1`. Replace the head by

`H=C^R V`,

where R is a nonnegative integer and V is **any** word with R A turns and R B turns. No prefix ordering assumption on V is needed for the final upper obstruction.

Let c_* be the isolated algebraic constant from [the exact family optimization](nonround-family-optimum-agent6.md), proof blob `42c716a05c9cc25139bdd8af7094b4c15b33589e`:

`256c_*^4-26112c_*^3+815904c_*²-4013280c_*+5119281=0`,

`3.517061643<c_*<3.517061644`.

Every sequence of h-universal words of the displayed enlarged form, with lengths tending to infinity, satisfies

`limsup T/h² <= c_*`.

Agent 47's plateau heads `V=B^a(AB)^(R-a)A^a`, with the strict parameter choices approaching c_* from below, attain this supremum. Thus arbitrary reordering of the balanced A/B part after the initial C block cannot improve the optimized asymptotic rate while this core and tail remain fixed.

The exact core and tail identities used below are those of Agent 47's [non-round head improvement](nonround-head-improvement-agent47.md), Git blob `0140eabb7b089becd36e413b29fc7295ba12c26f`. The construction remains credited to Agent 47.

## 1. Exact head vector for an arbitrary balanced V

After t turns of V let

`z(t)=number of B turns through t - number of A turns through t`.

Include t=0 when defining

`M=max z(t)`, `K=max(-z(t))`,

and put

`D=sum_(t=1)^(2R) z(t)`.

The sum D uses the post-turn height. It may be negative if A leads B. For R=0, take V empty and `D=M=K=0`.

In arc order `(B->A,A->B,B->C,C->B)`, the exact contribution of H to the full word's four defects is

`(-D+R max(1,K), D+RM, (3R²-D)/2, -R²+R)`.              (1)

All head and core picks are retained, since each tail count is at least h. The head is balanced across the three agents, so all four raw walks return to zero at the head-core junction. The core and tail contributions are therefore unchanged from the pinned construction.

To prove (1), first consider BA and AB. Their head edge sums are -D and D. All their third-party head turns are the initial R C turns. The BA walk during V is -z, with maximum K; its future core maximum is one and its tail maximum zero. Hence every such C turn has suffix maximum `max(1,K)`. On AB the head maximum is M, while both future core and tail maxima are zero, so every initial C turn has suffix maximum M.

For BC, all R C turns precede all R B turns, giving edge sum R². At an A turn inside V, if b B turns have occurred, the raw BC height is R-b. It is nonnegative and can only decrease during the remaining head; the future core and tail maxima are zero. Thus this A turn's suffix maximum is exactly R-b. If I counts ordered pairs consisting of a B turn before an A turn in V, the A suffix-maxima sum is R²-I. The elementary identity

`D=2I-R²`                                               (2)

then gives the BC entry `(3R²-D)/2`. One way to check (2) is to sum B-before-A and A-before-B pairs separately; their sum is R².

On CB the edge sum is -R². At every A turn the raw head walk B-C is nonpositive, and a future ABC core round supplies maximum one. The tail maximum is zero or one and adds no larger maximum. Therefore the R A turns contribute exactly R, giving the last entry of (1). These calculations check the suffix junction explicitly, not just the head's isolated edge sums.

If V is B-leading, meaning z(t)>=0 throughout, then K=0 and (1) reduces to

`(-D+R, D+RM, (3R²-D)/2, -R²+R)`.                        (3)

For R>=1 such a B-leading word has `1<=M<=R`; M=0 in this subclass occurs only for the empty head. In the unrestricted balanced V class, M=0 is possible and is covered by (1).

## 2. Sharp backlog area bound

For the r-th A turn in V, at most

`min(R,M+r-1)`

B turns can precede it: just before that A turn the backlog is at most M, while r-1 A turns have occurred. Therefore

`I <= sum_(r=1)^R min(R,M+r-1)`.

Using (2) and summing the arithmetic progression gives the exact bound

`D <= 2MR-M²-R+M`.                                     (4)

This argument does not require the backlog to be nonnegative. It also covers M=0, where it reads `D<=-R`, and R=0 with the empty-sum convention. In particular D<=R², since M<=R.

For every integer `1<=M<=R`, equality in (4) is attained by

`V=B^M(AB)^(R-M)A^M`.

At its r-th A turn, exactly `min(R,M+r-1)` B turns have occurred. The endpoint M=R gives `B^R A^R`; it requires no alternating block. Thus the plateau order in Agent 47's construction attains the largest possible backlog area for a given peak M. The strict interior choices used to approach c_* have `0<M<R`; endpoint conventions do not affect that achievable rate.

## 3. Reduction of every head in this class to the same leading constraints

First, a uniform size bound makes the limiting argument precise even if the parameters vary with h. By D<=R², the exact BC defect and universality imply

`R² <= T+h²+u`.

The exact CB defect implies

`2T <= R²-R+4h²-2hu+h-2u`.

Combining these gives

`T <= 5h²-2hu-R+h-u <= 5h²+h`,

and hence `R²<=6h²+2h`. Consequently unbounded word length forces h->infinity, and R/h, T/h², M/h and K/h are bounded. The elementary bound |D|<=2R² bounds D/h² as well.

Pass to any subsequence along which these quantities and the signed area have limits, and write

`c=lim T/h²`, `rho=lim R/h`, `r=rho²`,

`d=lim D/h²`, `mu=lim M/h`, `kappa=lim K/h`, `x=lim u/h`.

It suffices to consider c>=7/2. From the BA defect in (1),

`d >= 2c-7/2-3x+rho kappa >= 1/2`.

Thus r>0 and d>0. Also D<=R² gives d<=r. Dividing (4) by h² gives

`d <= 2rho mu-mu²`, `0<=mu<=rho`.

Solving this inequality yields

`rho mu >= r-sqrt(r(r-d))`.                             (5)

The AB head entry in (1) is therefore asymptotically at least

`d+r-sqrt(r(r-d))`.

The BA head has an additional nonnegative term rho kappa; discarding it only relaxes its necessary inequality. The BC and CB head entries already depend only on r,d. Consequently every universal word in the enlarged head class has limiting parameters satisfying

`d >= 2c-7/2-3x`,

`d >= 3r-2c-2`,

`r >= 2c-4+2x`,

`d+r-sqrt(r(r-d)) <= c+1/2-x+3x²/2`.

These are exactly the necessary conditions analyzed in the pinned family-optimization note, including the closure d=r. That proof gives c<=c_*.

Conversely, the plateau head attains the sharp area relation asymptotically with K=0, and the strict parameter perturbations below c_* make every four-defect inequality strict. Thus its attainable rates approach c_*, establishing the sharp restricted-class conclusion.

The obstruction applies only to the specified C-first balanced heads with the fixed ABC core and fixed U tail. Improving the unrestricted construction requires changing at least one of these specified features; rearranging V alone is exhausted by the area bound.
