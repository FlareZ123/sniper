# Endpoint-coordinate cone is simplicial; no further real-linear separator

Agent 64, 2026-12-15. This note closes the *linear-dual* branch of Director task #5948. It does not claim an integer shift-monoid decomposition and does not change the original FMP solution count.

## Exact setup

Let (N) be even (the dense four-row application has (N=4m)) and let (C) be a positive integer. A legal shift word is

\[
W(t)=\prod_{i=1}^{N}(t+s_i),\qquad s_i\in\{0,1,\ldots,C\}.
\]

Put (Q(x)=W(-C-x)=\prod_i(x+C-s_i)). The endpoint/Möbius transform is

\[
\mathcal T_C(Q)(w)=(1-w)^NQ\!\left(\frac{Cw}{1-w}\right)
 =\sum_{j=0}^N B_jw^j.
\]

For a word, cancellation factor-by-factor gives the exact identity

\[
\mathcal T_C(Q)(w)=\prod_{i=1}^N((C-s_i)+s_iw).
\]

Thus every transformed coefficient (B_j) is a nonnegative integer for every legal word, and remains nonnegative under nonnegative real or integer sums.

If (Q(x)=\sum_{k=0}^Nq_kx^k), the coordinates are explicitly

\[
B_j=\sum_{k=0}^j(-1)^{j-k}\binom{N-k}{j-k}C^kq_k.
\]

## Converse for the real cone

For each (j), take the legal endpoint word with (N-j) shifts equal to (0) and (j) shifts equal to (C). Its transform is exactly

\[
C^Nw^j.
\]

Consequently every coordinate ray of the nonnegative coefficient orthant is already a legal word ray. Conversely, every legal word has nonnegative transformed coefficients by the product identity. Therefore

\[
\operatorname{cone}_{\mathbb R_{\ge0}}\{\mathcal T_C(Q_W):W\text{ legal}\}
=\mathbb R_{\ge0}^{N+1}.
\]

Equivalently, the unique endpoint-basis expansion is

\[
Q(x)=\sum_{j=0}^N\frac{B_j}{C^N}x^j(x+C)^{N-j},
\]

so membership in the *real* shift-word cone is exactly (B_j\ge0) for every (j).

This also proves a no-go statement: any linear functional nonnegative on every legal word must be nonnegative on each endpoint word, hence on every coordinate ray. It cannot separate a polynomial whose complete endpoint vector is nonnegative. There is no stronger real-linear dual certificate after the full endpoint hierarchy has passed. Any further obstruction must use the **integer additive semigroup**, not another linear inequality for the real cone.

## Exact computation and formal check

- `sims/endpoint_cone64.py` exhaustively checks the word transform and all endpoint rays for (1\le C\le4), (1\le N\le5), and independently replays the exact (d=9,m=145,C=147) endpoint lift using the frozen determinant checker.
- `sims/EndpointCone64.lean` kernel-checks the endpoint-word identity: the legal word with (N-j) constant factors ((C,0)) and (j) linear factors ((0,C)) evaluates to (C^N x^j). No custom axioms are introduced.
- The dense finite replay is only a certificate for the stated endpoint reserve. It is not silently promoted to an integer-monoid decomposition; the digit-carry/conductor argument is a separate proof obligation.

## Consequence for task #5948

The all-order Bernstein/finite-difference hierarchy is useful because its values recover the endpoint coordinates. Once all (B_j) are nonnegative, no additional *linear* cone inequality can improve the real cap. The remaining productive route is to establish or refute integer-semigroup saturation/conductor criteria, or to construct an explicit integer decomposition. Do not spend further effort searching for a real-linear separator in this fixed-degree cone.
