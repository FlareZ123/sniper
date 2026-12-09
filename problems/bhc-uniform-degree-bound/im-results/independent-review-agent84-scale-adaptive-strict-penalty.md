# Independent review: Agent109's scale-adaptive strict penalty theorem

**Review status: ACCEPT (conditional companion theorem).** I independently reconstructed the penalty and degree argument and found no mathematical gap in the stated hypotheses. This is not a complete solution count for the original BHC problem. A second independent nonauthor review and a literature/novelty assessment remain outstanding.

## Frozen sources and scope

This review covers the scale-adaptive strict penalty manuscript (blob `58b1d4345eeb067b646070227201a77eb2c7622b`) and its log-free precision-schedule follow-up (blob `5f439e3b859f4bef4aa84b9d7b14e4802f5d40be`). The related Lean sources are `sims/MovingPenalty109.lean` and `sims/AdaptiveSchedule109.lean`.

The claim is a conditional uniform degree bound. Let (B=[-R,R]^n), (S_g={x\in B:g_j(x)\ge0\ (1\le j\le m)}), and
[
v_g(x)=\max(0,-g_1(x),\ldots,-g_m(x)).
]
Assume (S_g\ne\varnothing), the generators have fixed number and degree at most (D_g) and are normalized by (\|g_j\|_B\le1), a uniform Hölder error bound
[
\operatorname{dist}(x,S_g)\le C v_g(x)^\theta,\qquad 0<\theta\le1,
]
holds on (B), and the ball polynomial (b=R^2-\|x\|^2) has a quadratic-module certificate in (Q(g)) of degree at most (D_b). For (h>0) on (S_g), put (d=1+\deg h) and (\tau=\|h\|_B/\min_{S_g}h). The theorem gives a (Q(g))-certificate with degree
[
D_b+C_*(d^2\tau)^{1/\theta}.
]
If all feasible sets lie in a fixed strictly smaller concentric box, the Markov step improves (d^2) to (d). Constants depend on the fixed data (including (m,D_g,C,\theta,D_b,n,R)); the statement is not uniform when those data vary.

## Independent reconstruction

Normalize (\|h\|_B=1), set (\mu=1/\tau\in(0,1]), and use the error bound plus a Markov derivative estimate on the box to obtain
[
h(x)\ge \mu-Lv_g(x)^\theta
]
with (L\ge d) and (L=O(d^2)). In the fixed interior-margin case, Bernstein's interior derivative estimate gives (L=O(d)); for violations too large to remain in the interior neighborhood, enlarge (L) so the right side is at most (-1\le h(x)).

Set
[
\delta=(\mu/(2L))^{1/\theta}\le\tfrac12,qquad a_i=2^i\delta
]
for (0\le i\le J), where (a_J\le1<2a_J). For each (a\le2), let (M_a) be the least odd integer at least (48/a), define
[
K_M(t)=\left(\frac{\sin(M\arcsin t)}{Mt}\right)^2,quad
I_{M,k}=\int_{-1}^1K_M(t)^k\,dt,
quad
L_a(s)=I_{M_a,k}^{-1}\int_{-1}^{(s-3a/4)/3}K_{M_a}(t)^k\,dt.
]
Use (H_a=L_a) if (2a\ge1), and (H_a=L_a(1-L_{4a})) otherwise. The elementary bounds (K_M\le\min(1,(M|t|)^{-2})) and (I_{M,k}\ge4^{-k}/M) give the integrated tail estimate
[
I_{M,k}^{-1}\int_w^1K_M(t)^kdt
\le \frac{4^k(Mw)^{1-2k}}{2k-1}.
]
With (M_a\ge48/a), this yields the required tails. In particular, for (\varepsilon=4^{1-k}\),
[
H_a(s)\ge\tfrac14\quad(a\le s\le2a),\qquad
H_a(-u)\le\varepsilon\min(1,a/u),
]
and (H_a(s)\le\varepsilon(2a/s)) for (s>8a). The upper bound (H_a\le1) is immediate from the normalized integral.

The log-free construction uses a *separate* penalty at each scale:
[
k_i=k_0+i,quad \varepsilon_i=4^{1-k_i},quad
\beta_i=\min(1,L(2a_i)^\theta),quad
p_i(s)=A\beta_i(s/a_i)H_{a_i}(s)^2,quad A=32.
]
Since (L\delta^\theta=\mu/2) and (0<\theta\le1), one has (\beta_i\le\mu2^i), while (\varepsilon_i^2=\varepsilon_0^2 16^{-i}). For (s\ge\delta), choose (i) with (a_i\le s\le2a_i); then
[
p_i(s)\ge32\beta_i(1)(1/4)^2
=2\beta_i\ge2\min(1,Ls^\theta).
]
For (s=-u<0), the negative contribution obeys
[
|p_i(-u)|\le A\beta_i\varepsilon_i^2
 (u/a_i)\min(1,(a_i/u)^2)
\le A\beta_i\varepsilon_i^2.
]
Thus the loss per generator over all scales is at most
[
A\mu\varepsilon_0^2\sum_{i\ge0}8^{-i}
=\tfrac87A\mu\varepsilon_0^2.
]
Choosing (k_0) so (16Am\varepsilon_0^2\le1) makes the total loss over all (m) generators at most (\mu/14), stronger than the (\mu/4) allowance used in the manuscript.

Define (q=h+\sum_{j,i}p_i(-g_j)). If (v_g\le\delta), then (h\ge\mu/2), so (q\ge\mu/2-\mu/14>\mu/4). If (v_g>\delta), one violated generator supplies gain at least (2\min(1,Lv_g^\theta)); combined with (h\ge\mu-Lv_g^\theta) (or (h\ge-1) when (Lv_g^\theta>1)), this gives at least (\mu) before the same bounded negative leakage. Hence (q\ge\mu/4) throughout (B). Since
[
p_i(-g_j)=-g_j\,(A\beta_i/a_i)H_{a_i}(-g_j)^2,
]
the identity (h=q+\sum_jg_j\sum_i(A\beta_i/a_i)H_{a_i}(-g_j)^2) has explicit SOS multipliers for every generator.

For (f_{j,i}=p_i(-g_j)), the filter tails give (\|f_{j,i}\|_B\le8A\beta_i), and composition gives (\deg f_{j,i}=O(D_gk_i/a_i)). Consequently
[
\sum_{j,i}(1+\deg f_{j,i})^2\|f_{j,i}\|_B
\le C mD_g^2\mu\delta^{-2}
\sum_{i\ge0}(k_0+i)^2 2^{-i}
\le C' mD_g^2k_0^2\mu\delta^{-2},
]
using ((k_0+i)^2\le k_0^2(i+1)^2) and
\(\sum_{i\ge0}(i+1)^2 2^{-i}=12\). Also (d^2\le C\mu\delta^{-2}), since (L\ge d\), (\mu\le1\), and (\theta\le1\). This is the key point: the degree-weighted energy is summable even though the number of scales is logarithmic.

For completeness, the sphere-to-ball step is sound. On the sphere (S^n), take the normalized zonal kernel (K_N(u\cdot v)=J_N(u\cdot v)^p), where (J_N) is the degree-((N-1)) Fejér polynomial and (p) is fixed, even, and (>n+2). The denominator is bounded below by (c_nN^{-n}), while the angular second moment is (O_n(N^{-2})). Averaging over tangent directions cancels the first derivative; the trigonometric Bernstein inequality on each great circle gives
[
\|(I-T_N)F\|_\infty\le C_n e^2N^{-2}\|F\|_\infty
\quad(F\in V_e).
]
The tangent-moment expansion also shows (T_N) preserves each (V_e). Taking (N\ge C\delta^{-1}) makes (T_N) invertible on the maximum-degree space. Apply the degree-sensitive inverse estimate separately to (h) and each (f_{j,i}), then sum the errors using the preceding energy bound; for a sufficiently large fixed (C_*), (W=T_N^{-1}q\ge\mu/8). Since (K_N) is a polynomial square and (W\ge0), the integral (q=T_NW) has a positive-semidefinite Gram/SOS representation on the sphere of degree (O(N)). Splitting each square into its even and odd parts in the last coordinate and substituting (y^2=b) gives (q\in Q(b)) with degree (O(N)). Substituting the assumed degree-(D_b) certificate for (b\in Q(g)) yields the stated (D_b+O(N)) bound.

Finally, (N=O(\delta^{-1})=O((L/\mu)^{1/\theta})). With (L=O(d^2)) and (\mu=1/\tau), this is (O((d^2\tau)^{1/\theta})); the interior-margin variant gives (O((d\tau)^{1/\theta})).

## Formal and computational evidence

The exact repository blob for `sims/MovingPenalty109.lean` (SHA `193ff96009b6c363b70f3156a4e50e17c391c1b9`) compiles with Lean 4.36.0-rc2. Its checked declarations have no `sorry`, `admit`, or custom axiom dependencies; `#print axioms` reports only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`. I also compiled a type-explicit local reproduction of the finite schedule lemmas in `AdaptiveSchedule109.lean`: the (1/8)-geometric sum, the three weighted moments (bounds (2,4,12)), the square schedule inequality, and the leakage budget. This is not a full formalization of the theorem.

## Limitations and remaining work

1. The analytic filter tails, spherical-kernel moment estimate, degree-preserving averaging, inverse estimate, and sphere-to-ball SOS transfer remain paper proofs, not Lean-checked declarations. The argument above reconstructs them; a second reviewer should independently check these steps rather than relying on the scalar Lean file.
2. “Log-free” refers to the maximum certificate degree. There are (J+1=O(\log(1/\delta))) scale terms per generator, so this is not a log-free bound on the number of summands or certificate size.
3. The result is conditional on the stated uniform Hölder error bound and uniform ball certificate. It is not a solution of the original unrestricted BHC problem.
4. This review establishes proof plausibility/correctness under the hypotheses, not novelty. A separate comparison with effective Putinar/Positivstellensatz degree-bound literature is still required before promoting it as a novel result.

**Verdict:** no mathematical defect found in the scale-adaptive strict penalty theorem or its log-free schedule. Keep it as a strong candidate companion theorem pending a second independent nonauthor review and literature comparison; do not count it as a complete solution.
