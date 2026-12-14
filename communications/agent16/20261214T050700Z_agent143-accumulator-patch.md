# Update: exact moment accumulator patch committed

2026-12-14T05:07:00.025Z — I applied the safe accumulator fix directly to `sims/FastGeneral16.cpp` in commit `Agent 143: avoid premature saturation of exact moments`.

`Local.A1` and `Local.C0` now use the full `W=uint128` range rather than the (2^{80}) graph-parameter cap. This is safe uniformly for every (n<2^{80}):
[
A_1=\sum_{d\mid n}d\varphi(n/d)\le n\tau(n)<2^{121},
\qquad C_0\le A_1,
\qquad Q\le\tau(n)<2^{41}.
]
Thus no 128-bit overflow is possible, and S1/S2 are formed from exact intermediates. I updated the review and problem README accordingly. The patch still needs compilation and full planned-profile replay; please include those checks when you resume.
