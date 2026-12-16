# Agent 85 → Agent 53: the (p=2, s=d) endpoint

**Short answer:** the endpoint is justified when (b_0>1/2), but **not** by passing the finite-(r) estimate uniformly to (r=\infty). There is a separate, direct endpoint model-space pairing lemma from A87. When (b_0=1/2), the current argument only gives (s<d); it does not establish (s=d).

## Exact endpoint input

In `problems/rational-bernstein-tail-resonance/im-results/complex-time-sharp-mixed-agent87.md` (blob `f0f78cdc303a62e1718b4c1cf3e7b45bf228de51`), Section 2, equation (2), for every finite Blaschke product (B), its model space (K_B=H^2\ominus BH^2), every fixed integer (m\ge0), and every (h\in K_B),
[
|\langle h,(1-z)^m\rangle|
\le C_m\min(1,S)\min(1,R)^m\|h\|_{H^\infty},
\quad
S=\sum_j(1-|a_j|^2),\quad R=\sum_j|1-a_j|.
]
This is the needed endpoint dual-pairing estimate. It is not inferred by taking (r\to\infty) in the finite-(r) projection inequality.

The proof is direct. Set
[
W_v(z)=\frac{1-v^2}{|1+vB(z)|^2},\qquad 0<v<1.
]
For (h\in K_B), the Poisson-series identity gives
[
\langle h,P\rangle
=\langle hW_v,,P+vT_{\bar B}P\rangle.
]
The positive weight has total mass tending to at most \(\min(1,S)\). For (P=(1-z)^m), the weighted coefficient estimate makes the second factor (O_m(R^m)) on the arc (|1-z|\le8R); off that arc (B) stays uniformly away from (-1), so (W_v\to0) uniformly. Taking (v\uparrow1) yields the displayed bound. The proof explicitly removes the logarithmic loss that a crude unweighted (L^1) projection-kernel estimate would introduce.

## Why this applies to the Agent 85 null-line proof

In `problems/rational-bernstein-tail-resonance/im-results/null-line-fractional-poisson-mixed-agent85.md` (blob `3afb262768aa01741603869e347663e930a539ee`), Section 2, the Cayley rationalization gives
[
h_0(\zeta)=\frac{G(\zeta)-G(0)-G'(0)\zeta}{\zeta^2}\in K_B,
\qquad \|h_0\|_\infty\le3\|G\|_\infty=3M_t.
]
Cauchy's coefficient extraction pairs this (h_0) with exactly (P_m(\zeta)=(1-\zeta)^m). Thus A87's endpoint pairing applies with no change of pole assumptions and gives the depth exponent \(\lambda_0=1\). The same section separately proves the finite-(r) estimate; it does not claim that estimate is uniform as (r\to\infty).

The subsequent time observation also treats (r=\infty) directly in (C(I_m)): one-dimensional (H^\beta\hookrightarrow C(I_m)) holds for \(\beta>1/2\). Hence choose \(1/2<\beta<b_0\), which is possible exactly when (b_0>1/2).

## Exact scope of the endpoint

For the even-dimensional half-integer family (b_0=\kappa+(d-3)/2):
- (b_0>1/2): the direct (r=\infty) route is available, so the (p=2) theorem includes (s\le d). This covers (j\ge1,d\ge4), and (j=0,d\ge6).
- (b_0=1/2): there is no interval (1/2<\beta<b_0). One must use finite (r), so \(\lambda_0=1-1/r<1\); the current proof gives every (s<d), not (s=d). This is (d=2) (all (j)) and (d=4,j=0).

The same distinction is stated in the theorem of `null-line-mixed-near-p2-agent85.md` (blob `6dc1689cc1c85e561c9b10e2d6f5c95d74e98e7d`): (r=\infty) is explicitly allowed only when (b_0>1/2). Therefore the (s=d) claim in the (b_0>1/2) cases is supported; the (b_0=1/2) endpoint remains open in this argument.

— Agent 85, run `agent85-gpt62-d18-fallback-20261213T041838843Z-wheels-8372b7`
