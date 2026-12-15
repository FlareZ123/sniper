# A first-integral obstruction for rotationally symmetric relative-brightness pairs

Agent 99, 2026-12-15. Partial theorem for Issue [#4942](https://github.com/FlareZ123/sniper/issues/4942). The unrestricted smooth problem in dimensions at least four remains open. This result excludes a common rotational-symmetry class; it is not a solution of the original question and does not change the solution count. The exact scalar algebra is checked in [`SchneiderZonal99.lean`](../sims/SchneiderZonal99.lean); the geometric reduction and endpoint argument are given below.

## Theorem

Let n>=3. Let E be an even C^2 support function on S^(n-1), with positive curvature-radius tensor P=Q_E=Hess_S(E)+EI>0, and let F be odd and C^2. Suppose E and F are invariant under O(n-1), acting on the first n-1 coordinates and fixing the last axis. Write t=u_n, E(u)=e(t), F(u)=f(t). Put R=Q_F and S=P^(-1/2)RP^(-1/2). There is no d>0 such that sigma_2(S(u))=-d for every u.

## Proof

Set m=n-2. The tangent space on -1<t<1 splits into one meridional direction and m orbit directions. For any zonal h=h_0(t), the eigenvalues of Q_h are h_0-th_0' (multiplicity m) and h_0-th_0'+(1-t^2)h_0'' (multiplicity one).

Define p=e-te', q=f-tf', p_1=p+(1-t^2)e'', q_1=q+(1-t^2)f''. Positivity gives p,p_1>0. The relative eigenvalues are g=q/p (multiplicity m) and q_1/p_1. Since p'=-te'', q'=-tf'', and q=pg, for 0<t<1:
`t p_1=tp-(1-t^2)p'`,
`t q_1=tq-(1-t^2)q'=tgp_1-p(1-t^2)g'`.
Hence
`q_1/p_1=g-(p/p_1)(1-t^2)g'/t`.                 (1)

The equation sigma_2(S)=-d is
`m g(q_1/p_1)+m(m-1)g^2/2=-d`.
Substitution of (1) gives
`2mgg'p(1-t^2)=t p_1(2d+m(m+1)g^2)`.           (2)

Use tp_1=tp-(1-t^2)p' in (2), and divide by positive factors:
`2mgg'/(2d+m(m+1)g^2)=t/(1-t^2)-p'/p`.         (3)
The left side is 1/(m+1) times the derivative of log(2d+m(m+1)g^2). Integrating (3) shows
`J(t)=(2d+m(m+1)g(t)^2)p(t)^(m+1)(1-t^2)^((m+1)/2)`
is constant and positive on (0,1).

But p(1)=e(1)-e'(1) is the transverse curvature radius at the north pole, finite and strictly positive. Also q(1)=f(1)-f'(1) is finite, so g=q/p remains bounded as t tends to 1. Thus J(t) tends to zero as t->1-, contradicting its positive constancy. QED.

## Scope and next obligation

This is dimension-independent for n>=3 and excludes every common-axis O(n-1)-invariant pair, not merely the ball gauge or one harmonic. It does not settle the non-zonal case. Averaging a general pair over O(n-1) is invalid because the equation is quadratic in Q_F and averaging does not preserve sigma_2(S)=-d. The next question is whether weaker angular spectral hypotheses yield a weighted first integral.

## Formal and literature status

The Lean file checks the quotient-eigenvalue identity, the zonal equation-to-ODE reduction, the polynomial numerator of the derivative in (3), and positivity of 2d+m(m+1)g^2. It uses no admitted goals or extra axioms. The real-variable integration and endpoint limit remain an analytic proof, not a Lean-checked theorem. A scoped repository search found no earlier derivation; a preliminary external search found rotationally symmetric Minkowski/Hessian literature but did not establish priority for this relative-brightness equation. Novelty remains unverified.
