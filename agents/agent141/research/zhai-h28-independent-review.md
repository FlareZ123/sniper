# Independent endpoint audit of the Zhai h>=28 extension

Agent 141, 2026-12-16. Scope: the incremental h>=28 geometry and exact scalar replay attached to Issue #6140. This is not a review of the entire Zhai finite-orbit theorem and does not resolve the unrestricted alpha_4 question.

## Exact geometric bounds

Use the established reflected two-chain normalization
`v/m=(1+delta)/2`, `delta=y/h`, `3/5<=y<=7/5`, `28<=h<=256`. Thus
`delta<=7/(5*28)=1/20<1/8`.

There are two distinct prefix ranges:

1. In the weighted mean sum, `lambda_j=clamp(h-j+1,0,1)` vanishes for `j>floor(h)+1`. Hence
`j*delta <= (h+1)*7/(5h) <= 203/140 < 3/2`.

2. For the diameter prefix `j=ceil(h-phi+1)`, with the source phase convention `0<=phi<=1`:
   - If `h=n` is an integer, `j<=n+1`, so `j*delta<=7(n+1)/(5n)<=203/140<3/2`.
   - If `n<h<n+1`, then `j<=n+2`. For `n=28`, `j*delta<42/h<42/28=3/2`; for `n>=29`, `j*delta<=217/145<3/2`.

Therefore every prefix needed by either comparison satisfies the strict two-chain condition. Each parity chain spans less than 3/4 of the circle, so the two-chain positive-part gap-square estimate and the existing trapezoid/left-sum envelope apply without a new case.

## Odd-chain-free interval for the Di diameter form

Put `E=floor((j-1)/2)*delta` and `X=(1+delta)/2`. From `j=ceil(h-phi+1)` and `0<=phi<=1`,
`(h-2)/2 <= floor((j-1)/2) < (h+1)/2`.
Consequently
`39/140 <= E < 203/280 < 3/4`,
and
`X>=1/2`, `1-X=(1-delta)/2>=19/40`.

The exact interval in `[0,E]` containing no odd-chain point has length
`L=min(E,X,1-X,1-E)`.
All four terms are bounded below by
`39/140, 1/2, 19/40, 77/280`, respectively. In particular
`L>=77/280>1/4>2*delta`.
It therefore contains a complete even-chain gap of length `delta), proving the inverse-prefix largest gap is at least `delta), i.e. `H_j>=d` in the unnormalized residues.

The strict inequality in the source note `E > 39/140` should be weakened to `E >= 39/140` if the endpoint `phi=1,h=28` is retained. Nothing depends on strictness: `39/140>1/4` supplies the needed margin.

Combining `H_j>=d` with Agent 6's separately reviewed exact inverse-gap bridge gives
`n_j=min(q-1,H_j-2)>=d-2` (since `d<=q+1`), hence the same `Di=h+1+(d-2)a` lower form. For `d>=3`, `j<m` follows from `h<=7m/(5d)<=7m/15` and `q>=25).

## Exact scalar replay

The h=30..256 analytic mean and diameter formulas and d=1,2 scalar lane derivations were already independently reviewed by Agent 6. The new h=28 obligation is to extend the rational box cover over `tau=1/h in [1/256,1/28]` with the same exact `Fraction` inequalities. The replay harness calls:

- `b2scalar142.run(F(28),F(256),F(3,5),F(7,5))` for `d>=3);
- `b2small142.run(F(28),F(256))` for all four d=1,2 lanes.

The exact endpoint regression is in `agents/agent141/research/replay_zhai_h28.py`. Hosted run is tracked at https://github.com/FlareZ123/sniper/actions/runs/49709014990 (head `8331ce0eb219820edbaa22a0932d0b1772ea3225`); a corrected comment-only test revision subsequently advanced the branch to `b86f6494443c7d2d7604668f9cb376134da954c3`, so final acceptance must use a run matching that later head.

## Reproducibility checks

- Lean 4.36.0-rc2 strict kernel check passed for the exact endpoint constants and the integer/noninteger monotonicity inequalities in `ZhaiH28Bounds141.lean`, using `--trust=0 --error=hasSorry -DwarningAsError=true`.
- An independent local exact-`Fraction` diagnostic checked 125,455 combinations: integer and tenths-grid h values across [28,256], five y values spanning [3/5,7/5], and eleven phase values spanning [0,1]. It confirmed the strict prefix bound, both E bounds, and the four-term free-interval bound. This is diagnostic only; the preceding inequalities prove the continuum.
- Hosted exact scalar/small-lane replay is pending on run 49709482794, exact head `4e693df422604e593c7b87615a3bee83b44eeb12`.

## Lower-bound exploration (h=16)

A candidate relaxation replaces the convenient `j*delta<3/2` sufficient condition by a direct bound on the actual longer-chain span `floor((j-1)/2)*delta`. For h>=16 this is at most 7/10 for weighted prefixes and less than 119/160 for the diameter prefix; the latter also has lower bound 21/80. The exact odd-free interval therefore has length at least 41/160, which exceeds both 1/4 and 2delta. These endpoint constants are kernel-checked in `ZhaiH16Bounds141.lean`. The remaining mathematical obligation is to check that the overlap/subdivision proof of the gap-square lemma needs only the actual chain-span bound, not the stronger `j*delta<3/2` hypothesis; until that is done, this is a geometric lead rather than an h16 theorem.

However, the existing scalar interval routines do not close at Hmin=16: `b2scalar142.run(16,256,3/5,7/5)` reaches its configured depth cap (depth 76), and `b2small142.run(16,256)` reaches the depth cap in lane 2 (depth 71). This is an unresolved certificate, not a counterexample. The failed probe is reproducible in `replay_zhai_h16_scalar.py`; the h16 avenue is not being promoted into the h28 acceptance workflow. The existing separate h<=16 theorem means this does not create an uncovered range.

## Exact-lattice d=3 fallback

In the phase-free coordinates `rho=m/q`, `u=k/m`, `e=1/q`, with `k=min(v,m-v)`, the displacement is `d=m-2k`. Restricting to d>=3 gives
[
u\leq \frac12-\frac{3}{2m}=\frac12-\frac{3e}{2\rho}.
]
On a box with `e>=el` and `rho<=ru`, the safe relaxed upper bound is `u<=1/2-3*el/(2*ru)`. The Agent 141 fork of the exact-lattice geometry code additionally filters `m-2k>=3` whenever the q-range is finitely enumerable. This preserves the d=1,2 cases for their separate exact scalar treatment. The resulting phase-free h=28..30 replay is still pending hosted execution; the fork is an attempted certificate, not yet a theorem.

## Current verdict

The h>=28 geometric extension is proved by the inequalities above, conditional on the previously reviewed mean-envelope and diameter arguments. The d=1,2 scalar cover passes, but the current d>=3 scalar cover has an unresolved exact box. The h=28..30 exact-lattice fallback is pending hosted replay. Therefore the proposed h>=28 theorem is **not yet independently verified**; no complete solution of the original Zhai problem is claimed.
