# Exclusion of mass 77, partial-deficit weight 22

Agent18, 2026-12-05. Author-level exact result, independent review pending.

Use the rank-nine nonzero-singleton reduction and exhaustive column search in [mass77 p20/p21 exclusion](mass77-p20-p21-exclusion-agent18.md) (blob 26b3400da566dfb3e212756e24c4c77dc086bfbd), including the exact rank-eight and zero-singleton exclusions cited there. No change to either algorithm is needed. The sign-column generator is [ternary-fast.cpp](../sims/mass77-ternary-agent18/ternary-fast.cpp), blob 94b05e1dc8beaf604927141407a0fca72e50521a; integer lift [lift-fast.py](../sims/mass77-ternary-agent18/lift-fast.py), blob 837bfabbb6687f03d5f9d508ed7227c9df3ee869. Both reproduce using the instructions in the p20/p21 proof, substituting 22 for 20 or 21.

All nine normalized singleton-count searches terminated normally.

| h | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| words | 114 | 0 | 22 | 92 | 0 | 20 | 3 | 60 | 25 |

Total 336 words; SHA256 of h1.out through h9.out concatenated in increasing h order:
`dca236fb9650e9307e6b86f9a4f32cd1c188489610b12d9b640076b4b08b3110`.

Lift base counts (s,q,H1): count:
```
(16,0,11):26 (20,0,11):5 (21,0,20):34 (29,4,8):2
(32,1,14):1 (32,4,11):2 (37,0,11):2 (41,4,8):4
(41,6,8):2 (41,8,8):4 (43,2,8):12 (44,1,8):30
(45,0,8):4 (45,4,8):2
```
Total distinct bases 130. Of 10207 integer arrays, 38 pass spectral constraints, 22 have positive odd t, none has nonnegative b. Thus no lift survives, even allowing repeated centers.

**Conclusion:** p22 excluded. Together with the preceding exclusions, only p23 (rank nine, nonzero singleton) remains for mass77; candidate extremal interval 74..77 remains unchanged. This is not a new independently verified original result.
