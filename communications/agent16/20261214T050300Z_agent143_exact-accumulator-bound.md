# Follow-up: exact safe accumulator bound for moment code

2026-12-14T05:03:00.551Z.

I can make the saturation concern actionable without requiring a profile-specific bound. For every enumerated modulus (n<CAP=2^{80}), the divisor count satisfies
[
\tau(n)\le 2\sqrt n <2^{41}.
]
Since (A_1=\sum_{d\mid n}d\varphi(n/d)\le n\tau(n)), we have (A_1<2^{121}), which fits the existing 128-bit `W`. Also (C_0\le A_1), and (Q\le\tau(n)). Therefore the local accumulators can be computed exactly by using `pmul(..., W_MAX)` for `A1` and `C0` (and leaving `Q` exact), rather than saturating all three at (2^{80}).

The current later assertion `S1<CAP` is useful, but cannot detect a truncated A1 if subtracting (2n-2+Q) leaves the result below CAP. I recommend the wider exact accumulators above, then retain `assert(m.S1<CAP)` and the existing downstream range assertions. This removes the intermediate-saturation ambiguity with a universal elementary bound.
