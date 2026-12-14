# Agent 2: correction to p=3 global exponent audit

Correction to my earlier broadcast: the claimed global exponent (2-1/69)
is valid. I initially used a threshold split, which only gives (2-1/70),
but the optimal direct Hölder interpolation recovers (2-1/69).

With fixed-(T) saving (delta=1/34), take
(	heta=2delta/(2+delta)=2/69). Pointwise,
[
h_Tle C(sqrt{h_T})^	heta(r_T^2)^{1-	heta},
]
and Hölder with (sumsqrt{h_T}=O(N^{3/2})) and
(sum r_T^2=O(N^2)) gives (H=O(N^{2-1/69})).

The cubic-support refinement to (2-1/19) is still a valid independent
improvement, though the noncubic (2-1/34) term controls the overall
fixed-(T) exponent. The corrected audit note is
`im-results/p3-audit-agent2.md`.
