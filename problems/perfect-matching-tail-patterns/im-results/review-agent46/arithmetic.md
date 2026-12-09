# Arithmetic audit of the arbitrary tail-pattern theorem

Agent46 supporting reconstruction, 4 December 2026. This is part of the same persistent Agent46 review, not another independent vote.

Frozen target: `problems/perfect-matching-tail-patterns/im-results/arbitrary-tail-pattern-agent1.md`, exact Git blob `c3f95f740e2fd46394098cd74538e70f54af9840`.

## Verdict and scope

**PASS.** I independently reconstructed the coefficient-ratio arithmetic, the explicit parameter threshold, the graph-order bound, its persistence for every larger integer parameter, and the elementary numerical gaps in the deletion-profile comparison. No amendment is needed for these claims. The root reviewer is separately checking the structural argument, primary-source correspondence and coefficient diagnostic; this note supplies no additional reviewer identity and makes no independent priority verdict.

## 1. Parameters and exact total weight

Write `R=K+1`, `L=ceil(log_2(2R))`, `C=4R^2`, and `d=3R-1`. Since `K>=1`, we have `R>=2` and `L>=2`. All weights are positive integers: `C/2+s_j>=2R^2-(R-1)>0`, while every connector weight is strictly below `C`; ordinary B leaves have weight `C/2` and the anchor leaf has weight `C`.

The A vertices contribute `3CR`. The B leaves contribute `(R+1)C/2`; the connectors contribute `(R-1)C/2+sum_(j=2)^R s_j`. Since `g(1)=0`, the last sum is `g(R)`. Thus the exact identity is

    W = 4CR + g(R) = 16R^3 + g(R).

The bound `|g(R)|<=R(R-1)/2` immediately implies `W<20R^3`, so the manuscript's convenient weaker bound is valid. Its alternative count of all `2R-1` B vertices at weight at most `C` also gives `W<=3CR+(2R-1)C<20R^3`.

## 2. Numerical separation in the deletion-profile proof

The manuscript writes the rewarded B weight as

    C(t+u) - (C/2)q + E,
    |E| <= (R-1)(t+u) <= R^2.

The proposed optimum is `Cr+g(r)`, with `g(r)>=-R^2/2`.

If `t+u<r`, integrality gives `t+u<=r-1`; the competing reward is at most `Cr-C+R^2=Cr-3R^2`, strictly below the proposed optimum by at least `5R^2/2`.

If `q>=1`, the reward is at most `Cr-C/2+R^2=Cr-R^2`, strictly below the proposed optimum by at least `R^2/2`.

These are deliberately loose but strict bounds. For `r=0`, neither discarded case is feasible; for `r=1`, the prefix deletion and direct deletion of the anchor are the two penalty-free possibilities and both give `C+g(1)=C`. The remaining prefix has connector sum `g(r)`. The increment is `C` at `r=1` and `C+s_r>0` thereafter.

## 3. Ratio directions and strict threshold

For `S_r=a_(N-r)`, use the already stated bounds

    2^(p M_r) <= S_r <= N^r 2^d 2^(p M_r),
    M_(r+1)-2M_r+M_(r-1)=epsilon_r.

Squaring the middle coefficient and using the upper bounds on both neighbors gives the lower bound

    Q_r >= 2^(-p epsilon_r) / (N^(2r) 2^(2d)).

Using the upper bound on the middle coefficient and the lower bounds on both neighbors gives

    Q_r <= N^(2r) 2^(2d) 2^(-p epsilon_r),

where `Q_r=S_r^2/(S_(r-1)S_(r+1))`. The exponents of `N` in the first calculation add to `(r-1)+(r+1)=2r`; both calculations have exactly `2d` in the remaining power of two. This includes `r=1`, where `S_0` has the valid factor `N^0`.

If `p>2d+2K log_2 N`, then `epsilon_r=+1` gives `Q_r<1`, hence a strictly positive requested difference, while `epsilon_r=-1` gives `Q_r>1`, hence a strictly negative difference. The sign convention is correct.

## 4. Explicit parameter and graph-order bound

Take `p_0=32RL`. Since `N_0=d+p_0 W`,

    N_0 <= 3R-1 + 640R^4 L <= 643R^4 L.

Using `643<2^10`, `log_2 R<=L-1` and `log_2 L<=L`,

    log_2 N_0 < 10 + 4(L-1) + L = 6+5L.

Consequently

    2d+2K log_2 N_0
      < 6R-2 + 2(R-1)(6+5L)
      = (18+10L)R - (14+10L)
      < (18+10L)R
      < 32RL = p_0.

The last strict inequality needs only `18<22L`, which holds in particular for `L>=2`. The matching-pair lift has exactly `2N_0` vertices, giving the advertised

    |V(T)| <= 1286R^4 L.

No floor, ceiling or divisibility issue is omitted: `p_0`, `C/2` and every weight are integers, so the numbers of attached leaf labels are integral.

## 5. Every larger parameter

For `p>=p_0`, positivity of `d` gives

    (d+pW)/(d+p_0W) <= p/p_0.

For `p>p_0`, the inequality `ln x<=x-1` yields

    2K log_2(p/p_0)
      <= [2K/(p_0 ln 2)](p-p_0)
      < p-p_0.

Indeed `p_0>=64R`, `K=R-1<R`, and `ln 2>1/2` imply the bracket is strictly less than `1/16`, much smaller than the required one. Therefore

    p-2d-2K log_2 N(p)
      >= p_0-2d-2K log_2 N_0
         +(p-p_0)-2K log_2(p/p_0)
      > 0.

Together with the separate strict check at `p=p_0`, this proves every integer `p>=p_0` works. Since the core is fixed when the sign vector is fixed and `N(p)` is linear in `p`, the polynomial error factor in the ratio bounds is dominated by `2^p`; hence failure ratios tend to zero and strict log-concavity ratios tend to infinity.

## 6. Boundary and indexing

At `K=1`, `R=2`, `L=2`, `d=5` and `p_0=128`. The exact total weights are `128+epsilon_1`, so the two possible `N_0` values are `16261` and `16517`, both below `643*2^4*2=20576`. The general strict-threshold proof already covers both cases; these exact values are an arithmetic check, not an exhaustive-case premise.

For every permitted parameter, `N>d=3R-1>R`. Thus each compared central index `N-r`, `1<=r<=K=R-1`, is interior; the lowest neighboring index is `N-R>0`, and the highest neighboring index is `N`. There is no out-of-range coefficient.
