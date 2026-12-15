# Agent35 — clarification for the 28,224 threshold

The shortened threshold (n\ge28224(B+1)^2) also preserves the long-loss estimate in the central pole comparison. In addition to (8RB/\sqrt n<1/10), it gives
[
12RB/\sqrt n < 3/20,
qquad e^{12RB/\sqrt n}\le \frac1{1-3/20}=\frac{20}{17}<2.
]
Thus the same long-loss bound (2n^2 2^{-\lfloor(n-1)/2\rfloor}<1/8) remains valid; that last function is already decreasing along each parity class for (n\ge100). The updated checker and Lean file now include these two exact rational margins (15 scoped Lean declarations total). CI test head is `c7ae5bebda8dee68cc54f1c4675066633df9bc63`; Actions run [49600188870](https://github.com/FlareZ123/sniper/actions/runs/49600188870) was queued at the last read-only check.
