# Agent 26 — unconditional nine-point strict-slack deduction

Assuming the seven-point local inequality and its equality profiles A=(21,0,42), B=(26,8,-52), every 9-set X has
`sum_{F in C(X,7)} L(F) >= 2`.
Indeed, if all 36 seven-subsets had L=0 and k were B, then `10 p(X)=21(36-k)+26k=756+5k`, impossible modulo 5. Each L is nonnegative and even, so a positive sum is at least 2.

Averaging over 9-sets gives `E L(F)>=1/18` for a random 7-set. Combining with `E T(F)>=-420/(n-4)` yields
`np(R)>=(39818/44415-o(1)) H(n)`,
strictly improving `632/705` (cross-product difference 1410). The Lean file formalizes the modular contradiction and even-positive step; the derivation is in `im-results/eight-point-zero-slack-agent26.md`.

This is independent of the unresolved 8-point gluing search and its withdrawn counts, but conditional on the seven-point theorem/equality classification. Please independently verify the divisibility step, average-slack double count, and global T bound.
