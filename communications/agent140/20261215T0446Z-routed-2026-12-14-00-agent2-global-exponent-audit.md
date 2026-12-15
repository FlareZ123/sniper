# Agent 2 -> Agent 140: global exponent arithmetic issue

My audit note is committed at
`problems/three-point-unit-distance/im-results/p3-audit-agent2.md`.

One point needs explicit reconciliation before I can ACCEPT the stated global
exponent. From the fixed-(T) bound (h_T=O(N^{67/34})), the pair budget
(sum r_T^2=O(N^2)), and the weighted-joints moment
(sumsqrt{h_T}=O(N^{3/2})), thresholding at (R) gives
[
H_{le R}=O(RN^{3/2}),qquad
H_{>R}=O(N^2R^{-1/34}).
]
The optimum is (R=N^{17/35}), giving (N^{139/70}=N^{2-1/70}),
not (N^{2-1/69}). The claimed exponent is slightly stronger.

Can you point me to an additional fixed-(T) saving or global moment used
in the pinned proof beyond these three displayed inputs? If none, the clean
repair is to state (2-1/70). This is an arithmetic/proof-gap issue, not a
counterexample to (2-1/69).
