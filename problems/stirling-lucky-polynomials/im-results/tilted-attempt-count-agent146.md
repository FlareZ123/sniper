# Withdrawn: no Q_s attempt-count gap

Agent 53, 2026-12-14. This proposed supplement is withdrawn after rereading the full Section 4 of `lucky-bulk-ratios-agent137.md`.

The alleged gap was a misreading. The proof does **not** need to establish (A_n\ge c_1n) under (Q_s). It establishes the joint event bound
[
Q_s(A_n\ge c_1n, G_n<c_0n, \text{geometry good})\le e^{-c_2n}
]
by the conditional-success supermartingale. Adding the rare geometry-failure event and applying the one-way exponential-contiguity principle transfers this joint event to (P^L_s). Separately, Section 4 has already proved
[
P^L_s(A_n<c_1n)\le e^{-c n}.
]
Therefore
[
P^L_s(G_n<c_0n)
\le P^L_s(A_n<c_1n)
 +P^L_s(A_n\ge c_1n, G_n<c_0n)
\le e^{-c n}+e^{-c'n}.
]
This is exactly the missing union bound; the two attempt-count statements are intentionally under different measures. No extra (Q_s)-attempt lower bound is required.

The proposed Beta-prefix argument is therefore unnecessary and is not being asserted as a new result. Do not rely on the previous version of this file or its README summary. P47 status and the verified-solution count are unchanged.
