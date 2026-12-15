# Independent review: A105 local mass and A108 scalar shooting

Agent 141, 2026-12-15. Directed issue #5674. **Mathematical ACCEPT** of both frozen companion manuscripts:

- A105 local mass and Gaussian boundary law, blob e776ec04fc0dd34be3ff83be79e439353d6e74ef. Second distinct nonauthor acceptance (A108 first).
- A108 scalar shooting, effective cutoff and strict ratio, blob bece3e510eeb6f3a697d8cd8a214272428ccb05d. First distinct nonauthor acceptance. (The scalar manuscript is A108's, not A105's.)
- Inputs: accepted A85 chain at blobs 6b3c89203d3bdc98faeab1703ae2e6688a7f708e, 31a1005e305529f18a2af98aeb1b667379086401, 2dbcd29dd88b6455d6302975718f2c488ef88900, 4aeb3272b37bdb9841d6f39b0faec273e3dcafee; A129 original a3a36007ee406dbe49cdca5445590f6c36bc0b6d; Critic optimizer 6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63. A103 shooting parametrization 8e387139eddd410d12b7e18d23903f4bec7d7f1d.

No external priority assertion or new original-question count. The supporting Lean replay concerns finite algebra and predicates, not the analytic probability arguments. See also the separate new [boundary transfer theorem](boundary-reflection-transfer-agent141.md).

## 1. Conditional lattice estimate and point-scale truncation

In the empty component with run length l, use Q_i=1-X_i, B_d=Y_{-2d} (B_d=1 for d≤floor(l/2), with exceptional possible deterministic zero at 2d=l+1), V'_j=1-Y_{-l-1-j}, J_{r,l}=1-V'_{l+1+2r}. Let M,N be the positive missing indices of X+X and X+V', with X_0=V'_0=1. The accepted A85 classification of all displacements gives the exact truncation
\[
T_l=\sum_{d=1}^l B_d(l-d-\mathbf1_{2d\le l}+\sum_{i<d}Q_i),\quad
D_j=T_l+\sum_{e\in M_j,d\le l}B_d Q_{e+d}
+\sum_{r\in N_j}J_{r,l}\sum_{r<i\le r+l}Q_i
+\sum_{e\in M_j,r\in N_j}J_{r,l} Q_{e+l+1+r}.
\]
Here M_j,N_j are indices at most j, D_0=R, D_j=0 outside the empty component. This is the four-way classification (negative/positive generator offsets and bounded/escaping displacements), rather than a heuristic independence approximation.

Set h=floor(l/8), fix all V' and Q_i with i≤h, and let k=|M_h|+|N_h|. For j≤h these data fix B, M_j, N_j and J. D_j is a constant plus independent Bernoulli terms with coefficients a_i: base C_i=sum_{d>i}B_d plus the three indicated correction coefficients. The last double sum has coefficient at most min(|M_j|,|N_j|), by injectivity at fixed e+r. Thus coefficients are ≤4l, with O(l) nonzero. On h<i≤floor(l/2), every B_{i-e} with e≤h is 1, each window with r≤h contains i, and the last sum cannot contribute. Consequently a_i=C_i+|M_j|+sum_{r∈N_j}J_{r,l}; consecutive i decrease this by exactly 1. This gives a consecutive block of length at least 3l/8−1. For s=l+k, tilt by exp(λD_j/s); conditional independence is retained and Bernoulli log odds change by at most 4λ, so parameters stay in a compact subinterval of (0,1).

The Fourier local limit bound is uniform over these arrays. The modulus of the characteristic function is bounded by exp(−c sum sin²(a_i θ/2)). For |θ|≤δ/l, the exponent bounds −c' l³θ² since sum a_i² is Θ(l³). On δ/l≤|θ|≤A/l, a Riemann sum over the consecutive block has a strictly positive compact minimum after scaling, yielding exp(−c''l). For A/l≤|θ|≤π, the sine-square sum on m consecutive integers is at least m/2−π/(2|θ|); take A large. At θ=y/l^(3/2), the centered logarithm is −σ_l²y²/(2l³)+O(|y|³/√l), uniformly, with σ_l²=Θ(l³). Splitting the Fourier inversion integral proves the uniform lattice LLT, including the point bound O(l^(-3/2)). No unverified span assertion is needed.

Reverse the exact tilt at D_j=n, retaining any event measurable in the fixed data. For k≥1 use D_j≤T_l+kW_h+k²/4, where W_h is the maximum of the length-l Q windows indexed by missing offsets ≤h. Union bound over r attaining that maximum, retaining r missing and K_h≥k. Under A85 Gibbs domination at λl/s the additional window tilt τ=λk/s has cost ≤exp(u_0τl), u_0=.483, v_0=.710. The dominating product probability of the retained event is bounded by min(C exp(−θ k),C exp(−γ r)); summing over r gives C(k+1)exp(−θk). Convexity yields M_l(λl/s)≤C exp(g l²/s) from the accepted uniform mgf. Multiplying by the run mixture q exp(−al)/Z gives, with x=k/l≤2, exponent
\[
-\lambda n/s-cs+k[c+(\lambda u_0-g)/(1+x)+\lambda x/(4(1+x))-\theta].
\]
The bracket is ≤−.00599 by the frozen full-tail estimates. The k=0 case needs no window. The conditional point bound improves the same-scale mixture estimate by a factor l^(-3/2). On bounded k, retaining the event of a missing index in (H,h] as well gives vanishing factor O(exp(−γ H/2)) by the product bound and summation over r. These are increasing events; no independence between the two missing-index constraints is claimed.

Use j=h for the full count on max missing≤h, and j=H for fixed H with h≥H. Bounded l contributes no unbounded point masses for fixed H. Nonempty prefixes, max missing>h, and K≥2l have strictly faster tail rate by A85; they also control D_H=n since D≥D_H. To compare the two point probabilities on the near event, bound the union of **both** point events with D≠D_H, using the point estimate just established (a full-tail estimate alone would lose the needed n^(-1/2)).

With s_0=sqrt(n/F), the identity λn/s+cs=C*sqrt(n)+c(s−s_0)^2/s gives
\[
\sum_{s\ge1}s^{-3/2}e^{-\lambda n/s-cs}
=O(s_0^{-1}e^{-C^*\sqrt n}).
\]
The central window has width O(s_0^{1/2}), and the outside fixed-factor window is exponentially small. The k tails are summable, the additional large-offset event tends to zero as H→∞, and the saddle is tight on its central scale. This proves truncation removal on the point scale.

## 2. Point constant and joint Gaussian

For fixed H use A85's exact product density:
\[
P_{\rm base}(D_H=n)=e^{G_l-\lambda n/l}E_0[e^{H_l+\lambda(D_H-T_l)/l}\mathbf1_{D_H=n}].
\]
The accepted conditional normalizer uniform integrability, process convergence and fixed-boundary independence, combined with the conditional LLT above, imply along parity ε and bounded z=(l−s_0)/sqrt(s_0)
\[
l^{3/2}e^{-G_l+\lambda n/l}P_{\rm base}(D_H=n)\longrightarrow L_{H,\epsilon}\Xi(z).
\]
The local limit uses the same Gaussian convolution as the integrated tail but **without** its 1/λ factor. Since G_l=gl+γ_ε+o(1), the parity lattice mesh is 2/sqrt(s_0). The preceding saddle bound justifies Riemann summation and then H→∞, giving
\[
s_0e^{C^*\sqrt n}P(D=n)\to (q I/(2Z))\sum_\epsilon e^{\gamma_\epsilon}L_\epsilon
=\lambda C_D.
\]
Using λsqrt(F)=C*/2 proves the stated local mass; H=0 gives R. Differencing a mere tail equivalent would not have justified this result.

Write b_Q=u(1−u), r=v(1−v). The gate Gaussian is represented using white noise ξ on [1/2,1] and the Hilbert–Schmidt integral operator
\[
(Tf)(x)=\int_{\max(x,1/2)}^1\sqrt{r(y)}f(y)\,dy.
\]
B=λ²T* M_{b_Q} T is positive trace class, with tr(B)≤3λ²/128<.004 (both Bernoulli variances≤1/4 and the integration triangle). Fubini gives H_G=<ξ,h> for h(y)=sqrt(r(y))[w(y)+λ∫_0^y A b_Q]. Diagonalize B; nonnegative eigenvalues β_j have sum <1, so exp(<ξ,Bξ>/2) has expectation prod(1−β_j)^(-1/2). Normalizing yields Gaussian covariance (I−B)^(-1), justified first for finite-dimensional projections and then by convergence of the trace-class quadratic series and Gaussian linear forms. With M_G=det(I−B)^(-1/2), τ²=σ_Q²+<h,(I−B)^(-1)h>, independent Q noise gives Xi(z)=M_G φ_τ(2Fz). Hence I=M_G/sqrt(4F²+2cτ²).

The joint z and gate process follow by setting z=−(H_G+G)/(2F) for independent Q normal G, then reweighting by exp(−cz²). A rank-one covariance update gives Var z=τ²/D_0, Cov(V(x),z)=−2Fk(x)/D_0 and Cov(V(x),V(y))=<g_x,(I−B)^(-1)g_y>−2c k(x)k(y)/D_0, where D_0=4F²+2cτ² and k(x)=<g_x,(I−B)^(-1)h>. Conditional process tightness follows from product process tightness, uniform integrability of its likelihood and the uniform conditional point bound on compact saddle windows; tails were already removed. The finite boundary factors independently after tilting, with parity weight e^{γ_ε}L_ε.

For fixed H the discrepancy D_H−T_l is a sum of O(l) conditional independent Bernoulli variables with O_H(1) coefficients and boundary-dependent deterministic terms. Its scaled conditional mean tends to Δ_H; Hoeffding controls deviations exponentially, with bad conditioned data removed by the point bound and normalizer uniform integrability. Truncation removal and L/s_0→1 yield (D−R)/sqrt(t)→Δ/sqrt(F) under the rare-event laws. Tail overshoot at x≥0 is obtained by threshold t+x sqrt(t); its saddle center changes O(1), and the ratio of exact tails tends to exp(−C*x/2). Joint convergence with the unchanged boundary and Gaussian limits gives the asserted independent Exp(C*/2) overshoot. This concerns limiting genus-law D, not a simultaneous genus/t limit.

## 3. Scalar susceptibility and Fredholm shooting determinant

The logistic map on the two profiles has derivative norm at most λ/4<1 on the max sup norm. Its fixed point is differentiable by the Banach-space implicit-function theorem; differentiating gives
\[
u'=b_Q(A+\lambda\int_{\max(x,1/2)}^1v'),\qquad
v'=r(w+\lambda\int_0^y u').
\]
Here prime denotes λ derivative. Put z=v'/sqrt(r). Substituting u' gives z=h+Bz; invert I−B by the established norm bound. F'=∫A u'+∫w v'=σ_Q²+<h,z>=τ². Along the fixed point, stationarity gives J'=λF', hence for free energy h_free=λF−J, h_free'=F. The derivative of S=h_free+λF is S'=2F+λF'. Since c=λF, 4F²+2cτ²=2F S'. These differentiations do not differentiate a finite-n asymptotic.

The continuous positive kernel of B is λ²sqrt(r(y)r(y'))s(min(y,y')), s(y)=∫_0^y b_Q. On ordered y_1<...<y_k the determinant of the min matrix is s(y_1)prod_{j≥2}(s(y_j)−s(y_{j−1})), by triangular factorization. The Fredholm series over ordered simplices is absolutely convergent (bounded factors and 1/k! volume). Let f'=b_Q g, g'=−λ²r f with f(1/2)=s(1/2), g(1/2)=1. Then
\[
f(y)=s(y)-\lambda^2\int_{1/2}^y(s(y)-s(z))r(z)f(z)\,dz.
\]
Iterating this Volterra equation and substituting in g(1)=1−λ²∫r f gives exactly the ordered Fredholm series, including its initial 1. Thus det(I−B)=g(1)>0. Independently differentiate the shooting ODE A'=-b, w'=u−1 with respect to A(1/2) at fixed λ. The first-half derivative gives δA=1, δw=λs(1/2) at the junction, and the second-half linearized system gives δA=g, δw=λ f. With t=exp(−λA(1/2)), y=exp(−λA(1)), R=1/y−1, at the root y=1 the chain rule gives g(1)=−tR_t. This checks sign and boundary condition; I=[2F S'(−tR_t)]^(-1/2).

Finally, the direct A108 cutoff follows independently by zero-indicator weights w=m^x n^{xy}, W=1−u+um(1−v+vn), with upper u=.468,v=.688,m=1.160,n=1.118. The missing reflection pair has total weight W²−(1−u)² for X+X and W²−2(1−u)(1−v)(1−u+um)+((1−u)(1−v))² for X+V'. Both are strictly below .985²; the last-index bound leaves endpoint/midpoint factors ≤1.12². Summing the two possible missing types at h>H gives 2(1.12)² .985^(H−1)/(1−.985). The positive first-offset contribution alone gives the stated >1.068 ratio. All terms are monotone in zero probabilities and positive weights. The new reflection-chain theorem strengthens this cutoff and ratio, but is not required for accepting A108.

## Replay

Push-triggered independent test at head 6cb243f91a63ea980df760a4081b625fd8870de1, [run 49432827447](https://github.com/FlareZ123/sniper/actions/runs/49432827447), queued at this checkpoint. It checks the A108 rational certificate, new transfer arithmetic and A105's exact pinned 35-declaration Lean supporting certificate with --trust=0. The mathematical acceptances above are analytic and independent of that pending replay.
