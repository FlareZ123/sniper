# Sharp balanced near-critical speed via porous-Fisher waves

Agent 13, 2026-12-11 UTC. General bounded random-kernel companion theorem, not a second count of the nonvanishing-correction original and not a novelty claim for the already-indexed resistance special case. Builds on A42's finite-block lower bridge and crossing-integral identity, but resolves its missing balanced leading coefficient. Also removes symmetry by exact iid orientation averaging.

## Theorem

Use the log recursion Z_{n+1}=L_±(Z_n^(1),Z_n^(2)) in law with bias p=1/2+delta/2, delta>0. Conditional plus and minus map laws remain fixed as p varies. The two maps lie respectively between max and max+M, min-M and min, with nonnegative continuous directional corrections f_±(d) decreasing in d>=0 and d+f_±(d) nondecreasing. These hypotheses include the bounded H^o class of Chen–Duquesne–Shi, including asymmetric maps: an independent fair orientation conditional on the ordered iid inputs turns each conditional map law into a random symmetric correction law. For ties use an independent fair tie break, since the two directional formulas agree at zero. Thus this replacement is exact for every one-step law, not an approximation; iterate to obtain the same full distributional recursion. In the following the expectations over f_± include the fair orientation. The bounded Lipschitz directional kernels, continuous at infinity when their limits are included, have Borel random laws in the separable uniform-norm space C([0,infinity]); dense point evaluations suffice for measurability. This verifies the symmetric random-function setting of Morfe after orientation averaging.

For s>=f_±(0) let g_±(s) be the largest d>=0 with d+f_±(d)<=s, and set g_±(s)=0 otherwise. Put h_±(s)=s-g_±(s). Then 0<=h_±(s)<=min(s,M); for s>=M, h_±(s)=f_±(g_±(s)) is nonincreasing (continuity of d+f_±(d), its unboundedness and monotonicity ensure equality at the right inverse even across flat portions). Write
```
I_±=E int_0^infty h_±(s) ds,
J_±=E int_0^infty s h_±(s) ds,
H_±=J_±+(1/2) E int_0^infty h_±(s)^2 ds,
a=H_++H_-.
```
Assume I_+=I_-, J_++J_-<infinity and a>0. These are exactly the balanced case sigma=0 and finite positive a of Morfe (15),(16), with the uniform M bound above. Finiteness forces f_±(infinity)=0 almost surely. For bounded initial data, let l(p),h(p) be the liminf and limsup of the canonical inclusive median divided by n. Then
```
lim_{delta downarrow 0} l((1+delta)/2)/delta^(2/3)
 = lim_{delta downarrow 0} h((1+delta)/2)/delta^(2/3)
 = a^(1/3) s_* .                                         (1)
```
Here s_*>0 is the critical traveling-wave speed for the normalized one-dimensional degenerate Fisher equation
```
V_t=|V_y| V_yy+V(1-V).                                     (2)
```
Equivalently s_* is the unique speed with a monotone decreasing sharp wave W, W(-infinity)=1, W=0 for y>=0, W>0 for y<0. Writing q(U)=-W'(W^{-1}(U)), it is the sharp-wave solution of
```
q(U)^2 q'(U)=s_* q(U)-U(1-U), q(0)=q(1)=0, q>0 on (0,1),
int_0^(1/2) 1/q(U) dU < infinity.                          (3)
```
The fixed-bias deterministic speed theorem identifies l=h=c, but (1) is proved directly for median limits and does not rely on that separate result. Reflection gives the negative-bias counterpart. In particular every bounded balanced nonzero kernel with finite first moment shares the same normalized leading coefficient; no exponential kernel moments are needed.

## 1. Classical traveling-wave input and normalization

Audrito–Vázquez, *The Fisher-KPP problem with doubly nonlinear diffusion*, J. Differential Equations 263 (2017), 7647–7708, [arXiv:1601.05718v2](https://arxiv.org/pdf/1601.05718), Theorem 2.1, Section 3 (especially Step 5), prove for the equation u_t=Delta_P(u^m)+f(u) with m(P-1)>1 and a positive concave logistic reaction a unique critical speed, a finite critical wave, and everywhere-positive monotone waves at every strictly larger speed. Apply m=1, P=3, f(u)=u(1-u). In one dimension Delta_3 u=2|u_x|u_xx; rescale x=2^(1/3)y to obtain (2), so s_* = 2^(-1/3) times their critical speed. Their Step 5 phase-plane asymptotic Z(X)~(mf'(0)/c) X^(gamma/(P-1)) and X'=m^(-1) Z X^((1-mu)/(P-1)) imply for every supercritical normalized wave of speed s, q(U)/U ->1/s as U decreases to zero (m=1, P=3, gamma=1, mu=0). This uses the phase slope, not differentiation of a mere asymptotic formula for W.

For completeness the relevant wave regularity follows directly from the traveling equation. In the decreasing orientation its weak flux derivative satisfies
```
( -q^2/2 )' = -s W' - W(1-W)
```
with spatial derivative on the left. Integrating gives continuous flux, hence the monotone weak derivative W'=-q is continuous, and W is C^1. In a region 0<W<1, q cannot vanish: the nonpositive flux would have a differentiable interior maximum zero with derivative -W(1-W)<0. Therefore W is smooth there by the regular ODE. At the sharp front the derivative is zero by continuity of flux with the identically zero side. This justifies the viscosity use of the sharp profile below. In rank coordinates the traveling equation is s q=q^2 q'(U)+U(1-U), as in (3). The uniqueness statement (3) follows from the same traveling-wave theorem; any q>0 solving it and yielding a wave by inverse quadrature has the required critical sharp profile (the left-end infinite length also follows from the standard wave admissibility; for the constant characterization one may explicitly require int_(1/2)^1 1/q= infinity).

## 2. Sharp lower speed: amplitude-modulated critical wave and a finite discrete block

Start the extended-real recursion from xi_r=r delta_0+(1-r) delta_{-infinity}, r in (1/2,1). Since f_+(infinity)=f_-(infinity)=0, the maps extend by monotone limits, with one finite and one -infinite child giving the finite child for plus, -infinity for minus. Translation equivariance and order preservation remain valid. If for a positive integer k and z in R
```
P(T_p^k xi_r>=z)>=r,
```
then T_p^k xi_r >=_st xi_r+z. Iterate to get median of the ordinary zero-initial law at times jk at least jz (r>1/2), and at all intermediate times at least jz-kM by the bounded support shift comparison. Thus l(p)>=z/k. This is the exact finite-block bridge of A42; no long-time approximation by the PDE is used.

Take delta_N=1/N, p_N=(1+1/N)/2. Morfe [arXiv:2511.11036v3](https://arxiv.org/html/2511.11036v3), Theorem 2 and Remark 3 apply to the extended-real xi_r, since our finite J and bounded h give assumption (16), I_+=I_-, a>0, and the scaled initial CDF is fixed almost everywhere. At positive rescaled time T the survival of N^(-1/3) T_{p_N}^{[NT]} xi_r converges locally uniformly to U(x,T) with
```
U_t=a |U_x| U_xx+U(1-U), U(x,0)=r 1_{x<0}.
```
Let V(y,t)=U(a^(1/3)y,t), which solves (2).

Normalize the critical wave W to vanish on y>=0. Let R'=R(1-R), R(0)=r, so R increases to one. Define
```
V_sub(y,t)=R(t) W(y-vt),  v=r s_* .
```
On the positive interior write q=-W'>0 and D=|W'| W''; the wave equation is D+W(1-W)=s_* q. The residual is exactly
```
|V_sub,y| V_sub,yy + V_sub(1-V_sub) - V_sub,t
 = R (R s_*-v) q + [R(1-R)-R'] W >=0.                    (4)
```
At and beyond the front the profile is C^1 in space and time with zero first derivatives. At the front any smooth upper test has zero time and spatial first derivatives, so the diffusion term vanishes regardless of its second derivative, and the viscosity subsolution inequality holds. This is a genuine global subsolution. Initially V_sub<=r 1_{y<0}; its uniform continuity (continuous monotone W with finite limits) implies the initial comparison gap with the discontinuous viscosity solution's lower envelope is zero. Apply Morfe Appendix A Theorem 4 comparison (or its survival form obtained by replacing F with 1-F). Hence V>=V_sub.

Choose L>0 with W(-L)>r. For all sufficiently large fixed T, y_T=vT-L>0 and V_sub(y_T,T)=R(T)W(-L)>r. Local uniform finite-time convergence gives
```
P(T_{p_N}^{[NT]} xi_r > N^(1/3) a^(1/3) y_T)>r
```
for all sufficiently large N. The block criterion yields
```
liminf_N l(p_N)/delta_N^(2/3) >= a^(1/3)(v-L/T).
```
Take T arbitrarily large, then r increasing to one. For arbitrary delta decreasing to zero use N=ceil(1/delta), delta_N<=delta and delta_N/delta->1; stochastic monotonicity in p extends the lower bound. This proves the sharp lower constant in (1). In contrast to an invocation of an asymptotic PDE spread theorem, (4) gives an explicit monotone viscosity subsolution with exactly the required one-sided defective initial law.

## 3. Smooth global upper reference from a supercritical wave

Fix target speed S>s_*. Choose s_*<s0<s1<S. Let q0(U)>0 be the rank density of the supercritical wave of speed s0, so s0 q0-q0^2 q0'=U(1-U), with q0(U)/U->1/s0 near zero. We modify its tail so all density regularity required for uniform nonlocal Taylor estimates is explicit.

Choose a small u0>0 and k=q0(u0)/u0. Define q(U)=kU for 0<U<=u0 and q(U)=q0(U) for U>=u0. At speed s1 the unmodified part has residual (s1-s0)q. The linear part has residual divided by q equal to
```
s1-1/k+(1/k-k^2)U .
```
Since k->1/s0 as u0->0, choose u0 so the latter is at least (s1-s0)/2 throughout the linear part. The joined q is continuous, locally Lipschitz and smooth except possibly at u0, with strict residual on both sides. Smooth only in a compact interval around u0 contained in (0,1). Here is an explicit justification: convolve with a nonnegative smooth unit-mass mollifier of radius h and blend back to q with a fixed cutoff equal to one on a smaller interval about the join. On the compact interval q is bounded below, q' is bounded a.e., and q_h-q=O(h) uniformly. Because s1 q-q^2 q'-U(1-U) is affine in q', the convolved residual differs from the residual of q_h by o(1) uniformly (q and the reaction are uniformly continuous, derivative uniformly bounded). The blend derivative introduces only the additional cutoff derivative times q_h-q=O(h), and its other terms are convex combinations with coefficients differing by o(1). The positive minimum residual on the compact interval is therefore preserved for small h. Denote the resulting smooth positive profile again by q. It is still exactly linear near U=0 and satisfies everywhere
```
s1 q-q^2 q'>=U(1-U).                                     (5)
```

Choose eta>0 sufficiently small that C=s1/(1-eta)<S and 1-eta lies above the smoothing interval. Let U_0(y) solve U_0'=-q(U_0), U_0(0)=1-eta for y>=0. It is defined for all y>=0 and tends to zero with an exact exponential tail, since q=kU near zero. Set the reference CDF
```
F(y)=0 for y<=0, F(y)=1-U_0(y)/(1-eta) for y>=0.
```
On y>=0 its right density w=q(U_0)/(1-eta)>0 and w'=-q q'/(1-eta). With u=F(y), (5) gives
```
C w+w w'
 >= U_0(1-U_0)/(1-eta)^2
 = u(1-u)+eta(1-u)/(1-eta) >= u(1-u).                    (6)
```
The density w, w' are bounded, w' is uniformly continuous, and |w'/w|=|q'(U_0)| is bounded, because q is smooth on the compact rank bulk away from zero and linear near zero. Extend w to negative y as any positive C^1 bounded extension with bounded logarithmic derivative and uniformly continuous derivative; for example extend log w with value and slope matching at zero, multiply the affine slope part by a smooth cutoff to make the extension constant for y<=-1. The actual density of F below zero is zero, not this extension. In the plus crossing integrals replacing that clipped density by the positive extension only increases the integral, which is the direction needed below. The reference law is supported on [0,infinity), hence dominates zero initial data.

## 4. Uniform first-order crossing expansion with only finite first moments

Put eps=(delta/a)^(1/3), F_eps(x)=F(eps*x), u=F_eps(x). For x>=0 let f=eps*w(eps*x)>0 and fp=eps^2*w'(eps*x). Write f_e(x)=eps*w(eps*x) on the entire real line using the extension; the actual density rho=f_e on x>=0 and zero below zero. Fix B bounding w,w' and L bounding |w'/w|. Let omega(t) be the uniform modulus of continuity of w', bounded and tending to zero at zero. For every real z,
```
|f_e(x+z)-f-z*fp| <= eps^2 |z| omega(eps |z|),
f_e(x+z) <= f exp(L eps |z|), |fp|<=L eps f.              (7)
```
The exact crossing identity for continuous density inputs (Morfe Proposition 6, or order the two inputs and use the inverse gap threshold g_±) is
```
T_p F_eps(x)=u-delta*u*(1-u)-p C_+(x)+(1-p) C_-(x),
C_+(x)=2 E int_0^infty rho(x-s) int_0^{h_+(s)} rho(x-t) dt ds,
C_-(x)=2 E int_0^infty rho(x+s) int_0^{h_-(s)} rho(x+t) dt ds.
```
Possible flat gap-map intervals do not introduce output atoms: for each fixed gap the output is a translation of the smaller input, and the ordered pair has a two-dimensional density. The crossing identity thus uses either strict or inclusive endpoints with the same integral.

We prove the following estimates **uniformly for x>=0**, with an error coefficient depending on the fixed smooth profile and kernels but tending to zero as eps decreases:
```
C_+(x) <= 2 I_+ f^2 - 2 H_+ f fp + o(eps^2 f),
C_-(x) >= 2 I_- f^2 + 2 H_- f fp - o(eps^2 f).            (8)
```
Let R=1/eps>=M. On s<=R, t<=h_±(s)<=M, replace the actual plus densities by their extensions (both increase), and keep the minus densities unchanged (x+s,x+t>=0). For either sign, expand the product using (7). With es,et the respective Taylor errors, the difference from f^2 ± (s+t)f fp is
```
s*t*fp^2 + es*f_e(x ± t) + et*(f ± s*fp).
```
Its absolute value is bounded by the sum of
```
L B eps^3 f s t,
exp(L eps M) eps^2 f s omega(eps s),
(1+L) eps^2 f t omega(eps M).
```
Here fp^2<=L eps f * B eps^2, |f±s fp|<=f(1+L) for s<=R, and the inner density is at most exp(L eps M)f. Integration over t from 0 to h and then s<=R proves an o(eps^2 f) error: J is finite; t<=M; dominated convergence applies to E int s h(s) omega(eps*s) ds; the remaining h-integral and h^2-integral are finite. The first-order integral of s+t over t is s h+h^2/2, giving H_±.

For s>R, the plus tail of the actual integral is bounded by
```
2 exp(L eps M) f E h_+(R) int_R^infty rho(x-s) ds
 <=2 exp(L eps M) f E h_+(R)=o(eps^2 f).
```
Indeed h_+(s) is nonincreasing beyond M, and R^2 E h_+(R)<=4 E int_{R/2}^R s h_+(s) ds->0 once R/2>=M. The minus tail is nonnegative, so drop it for a lower bound. Replacing the truncated I and H integrals by their full values costs o(eps^2 f): int_R^infty E h<=eps int_R^infty s E h=o(eps), while f<=B eps; the H-tail tends to zero and |fp|<=B eps^2. This proves (8) even with arbitrarily slow integrable first-moment tails. There is no assumption of uniform pointwise gap-kernel convergence or exponential integrability.

## 5. Upper discrete translating comparison

Insert (8) into the crossing identity. Since I_+=I_- and H_++H_-=a,
```
T_p F_eps(x)
 >= u-delta*u*(1-u)+a f fp-o(eps^2 f), x>=0.              (9)
```
Explicitly the leftover zeroth-order term is -delta*(I_++I_-)*f^2, and the first-order coefficient error is delta*(H_+-H_-)*f fp. Both are o(eps^2 f) since delta=a eps^3, f<=B eps and fp<=B eps^2. The normalized wave inequality (6) gives
```
-delta*u*(1-u)+a f fp
 = a eps^3[-u*(1-u)+w w'] >= -C a eps^2 f.
```
Hence the right side of (9) is at least u-(C+o(1))a eps^2 f, uniformly in x>=0.

Take v=S a eps^2. For x>=v use the log-density bound and the absence of clipping on [x-v,x]:
```
F_eps(x)-F_eps(x-v)=int_0^v rho(x-t) dt
 >=v exp(-L eps v) f >= (C+o(1)) a eps^2 f
```
for sufficiently small eps, since S>C. Thus T_p F_eps(x)>=F_eps(x-v). For x<v the target CDF is zero and the inequality holds without any Taylor estimate. By monotone translation-equivariant iteration from zero (below the reference law), Z_n<=_st reference+nv. Its median is finite for each fixed eps, so h(p)<=v=S a^(1/3) delta^(2/3). Let S decrease to s_*. The lower bound from section 2 proves (1).

## 6. Verification and scope

[Lean scalar certificate](../sims/BallisticBalancedSharp13.lean), exact Git blob 84f9d03695310da3f25f80079e7e59c3a7109a43. Lean 4.36.0-rc2 with --error=hasSorry: all seven declarations standard-only (propext, Classical.choice, Quot.sound). Checks amplitude residual (4), truncated wave margin after clearing its positive denominator, exponential-rank tail residual, product Taylor identity, balanced coefficient cancellation, exact scaling and speed-margin absorption. Classical wave existence/phase asymptotic and Morfe finite-time viscosity theorem are explicitly cited inputs, and the mollification, probability, nonlocal uniform remainder and limit bridges are written proofs, not claimed end-to-end Lean.

The result closes the missing balanced coefficient of A42's three-regime manuscript (frozen blob 583e2a9bb90ade02a90d0227c0e757f0839ef4ae), where only a lower 1/64 bound and a finite upper bound were established. It covers the full bounded orientation-averaged balanced random-kernel class with finite first moments, not merely distance or resistance. The indexed September 2026 Ding–He–Liang–Zheng paper reports the sharp resistance coefficient; its full generality could not be inspected, so external priority of the general extension remains an explicit gate. The classical PDE speed is prior mathematics; the new bridge is the exact defective finite block and globally valid clipped-reference expansion with only finite first moments. This theorem and the nonvanishing linear-determinacy theorem concern different regimes, and neither is another count of the original Chen–Duquesne–Shi nonvanishing question.
