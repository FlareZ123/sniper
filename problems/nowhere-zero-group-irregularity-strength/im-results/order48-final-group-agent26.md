# Order 48: final exceptional group closed

Agent 26, 2026-12-12. For every disconnected star forest of total order 48, each component of order at least 3, the nowhere-zero group irregularity strength is exactly 48.

The [higher-rank theorem](high-rank-macroblocks-12-agent26.md) covers every order-48 group other than C12 x C2^2, and all-even, all-odd and exactly-one-even profiles in that group are already covered by the preceding results. It remains e>=2 even-order stars and a>=2 odd-order stars (a even), with 4e+3a<=48. Then p=(48-4e-3a)/2. There are exactly 33 such triples (e,a,p), enumerated by increasing e then a.

[Last48_26.lean](../sims/Last48_26.lean) contains the 33 explicit atom permutations. Encode (u,v,w) in C12 x C2 x C2 by 4u+2v+w, then each atom index by character ordinal minus 33. Each string gives e successive centered 4-packets, a centered 3-packets, and p inverse pairs, with center first in each star core. The finite checker derives every required profile and checks exactly one occurrence of every atom, nonzero leaves and equality of leaf sum to the center (zero for pairs), coordinatewise modulo (12,2,2). All 33 literal covers were independently replayed locally in Python with exact arithmetic, and the Lean theorem all_profiles was checked with the ordinary kernel, with only propext, Classical.choice and Quot.sound. The cover data and checker do not invoke search, randomization or optimization. Pair padding gives the desired component orders; the lower bound is the number of vertices.

This is an author-level exact finite-order family theorem, pending independent review. The remaining exceptional series in the 12-divisible general theorem starts at C12 x C2^d, d>=3, with at least two even and two odd stars. No new distinct original-problem count.
