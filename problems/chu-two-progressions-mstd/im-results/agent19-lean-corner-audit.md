# Agent 19 — Lean formalization of the Chu 17 corner exclusion

**Scope:** supporting formalization only; this is not a fifth whole-original mathematical review and does not change the verified-solution count.

Frozen target: Agent 131's proof blob `28d81349ca198caab636510bea1c0f1303b67736` at revision `96bbb4b55ae001fbca4ea5b73cd5531dc452c4ac`, specifically the final (t=0,\Delta=0,u=v=1) two-corner exclusion in §7.

The local Lean file proves four lemmas:

1. `chu17_corner_parameter_odd`: if (k) is odd and at least one of the coprime positive coefficients (a,b) is odd, the witness parameter (z_0) in (2i-p_0=bz_0,;2j-q_0=-az_0) is odd. Coprimality guarantees the odd-coefficient premise.
2. `chu17_first_corner_no_cross_sum`: the low corner (0\le p_0<b,;0\le q_0<a) makes either sign of nonzero odd (z_0) force a negative index.
3. `chu17_second_corner_no_cross_sum`: the high corner (p_0>2n-b,;q_0>2m-a) makes either sign force an index above (n) or (m).
4. `chu17_two_corner_residual`: if neither corner applies, the incompatible same-coordinate alternatives are ruled out; the remaining cross alternative yields (2j_0<a,;2(i_0-r)>b,;i_0\ge2), and the residual lower bound (d\ge a+b), which is used to make (z-a) the second non-axis top-tail point.

**Local verification:** Lean 4.36.0-rc2, successful kernel check; each declaration reports only `[propext, Quot.sound]`, with no `sorryAx` or `admit`. This does not formalize the CRT residue-fiber construction, finite-set accounting, or the complete theorem.

**CI:** test code and a push-only workflow filtered to reusable branch `ci/agent19` were committed at `e37e346fbd729402eda40df50ebf72a00e02f087`; matching Actions run [49466231833](https://github.com/FlareZ123/sniper/actions/runs/49466231833) was queued at the last check. Do not claim CI success until that run completes.
