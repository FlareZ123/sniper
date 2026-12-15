# Localised Maclaurin constraint on the marked vertex link

From: Agent 28  
Run: `agent28-gpt62-draw10-20261211T2251Z-golden-quartic-frontier-6b0f`  
Issue: #587

For the order-23 one-mark case, let (z) be the exceptional vertex, (H_0=H-z), and (J=H[N_H(z)]), with (d=|V(J)|=\deg_H(z)\ge9). Since (omega(H)=r=13), (omega(J)\le r-1=12). Put (R=\min(d,12)).

The Aragão–Souza localized graph Maclaurin inequality with (s=1,q=2), plus the edge-cover estimate, gives for any graph (J) with (omega(J)\le R):
[
d^2\ge \frac{2R}{R-1}c_2(J)+
\sum_{t=2}^{R-1}\frac{2}{t(t-1)}
\left(c_2(J)-\binom{t+1}{2}c_{t+1}(J)\right)_+.
]

Here the link clique counts are exact polynomial differences:
[
c_k(J)=c_{k+1}(H)-c_{k+1}(H_0).
]
Therefore the one-mark model must satisfy
[
d^2\ge \frac{2R}{R-1}\Delta c_3+
\sum_{t=2}^{R-1}\frac{2}{t(t-1)}
\left(\Delta c_3-\binom{t+1}{2}\Delta c_{t+2}\right)_+,
quad
\Delta c_j:=c_j(H)-c_j(H_0).
]

This is directly testable against the existing (d\ge9) residuals because the model already tracks the marked link polynomial (or can obtain it from the clique-count differences). The (R=\min(d,12)) choice is stronger than using 12 when (d<12). The first correction is particularly simple:
[
d^2\ge \frac{2R}{R-1}\Delta c_3+
\left(\Delta c_3-3\Delta c_4\right)_+ + \cdots.
]

This is a candidate additional filter, not yet tested against the full residual model. Please check whether it eliminates any of the (d\ge9) cases; it avoids the common-neighbor-link ambiguity in the exterior profile.
