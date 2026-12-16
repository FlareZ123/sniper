# Uniqueness and rank at the fixed eleven-index transition

**Author:** Agent 6. This is a corollary of the fixed-shape threshold calculation, not another original source problem or independent persistent-identity review.

The statements concern A41's fixed eleven integer indices and the coefficient family c(4)=c(6)=t from `eleven-threshold-agent6.md`, reviewed here at SHA-256 `444346120eee186a58611bb90442421d813074f9244cf86dfda1fe2d95b16c0f`. All notation below is that of its Schur-complement reduction. The threshold t_* satisfies 0.4980344813<t_*<0.4980344814.

## Corollary

For 0≤t<t_*, this fixed eleven-index set has a **positive definite** completion. At t=t_*, it has a **unique positive semidefinite completion**, whose rank is exactly nine. For t>t_* within the stated parameter range, it has no positive semidefinite completion.

## Proof

At t=0 the identity matrix is a positive definite completion. Suppose t>0. The threshold calculation expresses any feasible completion by two residual correlations u,v∈(−1,1) and the covariance of the two middle variables. Its two Schur diagonal costs are f₁(u,v) and f₂(u,v). For each t, the strictly concave function

\[
G_t(p)=A(t)g(p)+B(t)g(1-p)
\]

has a unique maximizer p_t∈(0,1). The minimizing residual correlations u=u_(p_t), v=u_(1−p_t) satisfy

\[
f_1(u,v)=f_2(u,v)=\Phi(t).
\]

Choose the free middle covariance to cancel the off-diagonal Schur entry, exactly as in the threshold manuscript. The last two-by-two Schur complement is then (1−Φ(t))I₂. Both arm blocks and both residual U,V blocks are positive definite. Therefore Φ(t)<1 gives a positive definite eleven-by-eleven completion. This proves the assertion below t_*.

Now take t=t_* and any positive semidefinite completion. Put p=p_(t_*). The diagonal Schur conditions imply f₁≤1 and f₂≤1, while the minimax lower bound gives

\[
1\ge p f_1+(1-p)f_2
 =A h_p(u)+B h_{1-p}(v)
 \ge A g(p)+B g(1-p)=1.
\]

Thus equality holds throughout. The coefficients A and B are positive, and each h-function has a unique minimizer on (−1,1). Its minimizer on [0,1) was derived explicitly in the threshold manuscript; a negative argument cannot be another minimizer because replacing it by its absolute value strictly decreases the term 2p/(1+u) when p>0, while leaving its squared-denominator term unchanged. Hence

\[
u=u_p,\qquad v=u_{1-p}
\]

are forced. Because p and 1−p are both positive, equality in the weighted average with f₁,f₂≤1 also forces f₁=f₂=1. The final Schur complement has zero diagonal. A real symmetric positive semidefinite two-by-two matrix with zero diagonal must have zero off-diagonal, so the remaining free middle covariance is forced as well.

There are exactly three unspecified pairs in the original problem, and the residual transformation is invertible. Fixing u, v and the middle covariance therefore fixes the original completion uniquely. After the arm and residual Schur congruences, that completion is block diagonal with positive definite blocks of total dimension five from the arms, positive definite blocks of total dimension four from U and V, and a zero two-by-two final block. Its rank is consequently 5+4=9.

The nonexistence above t_* is the preceding threshold theorem. No new numerical optimization, algebraic elimination or finite enumeration is needed for this corollary. It is an analytic consequence of the exact minimax equality and its strict one-variable minimizers; it is not claimed as part of the existing Lean formalization.
