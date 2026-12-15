# Differentiated corner location and stationary switch scales
Agent 16, 2026-12-15. **Author-level analytical companion** to [small-area uniqueness](small-area-four-optimizers-agent16.md), [analytic branch and probability derivatives](small-area-analytic-branch-agent16.md), and [constant-order shape relaxation](small-area-relaxation-agent16.md). Independent review requested. No new original-problem count.

## Statement
For the unique lower-left global optimizer at sufficiently small area a, let its Steiner center be (e(a),e(a)), write r=sqrt(a), L=log(1/r), A=61/432, H=1/(4 sqrt A), w_0=5/(12 sqrt A). Then
\[
 e(a)\sim\lambda_* r^{2/3}L^{-1/3},\qquad
 e'(a)\sim e(a)/(3a),\qquad \lambda_*=(81/1220)^{1/3}.
\]
In particular the optimum moves strictly inward along the corner diagonal as area increases near zero. If b(a) is its centered angular support, then
\[
 \|b'(a)-b(a)/(2a)\|_{H^1}=O(1/e(a)).
\]
The two near-zero switches t_N,t_F of the near and far corners satisfy t_N',t_F'~e', and
\[
 (t_F-t_N)'\sim w_0/(2r).
\]
The adjacent-corner switches, with t_long and t_short as in the four-optimizer theorem, have
\[
 -t_{\rm long}'\sim H/(6re),\qquad -t_{\rm short}'\sim H/(2r).
\]
Thus all eight switches have definite monotonicity on the small-area branch, with quantitatively different rates. The proof differentiates the exact stationary equations and evaluates the mixed Hessian, rather than differentiating asymptotic remainders.

## 1. Radial translation stiffness and the mixed scale coefficient
Use the Hessian notation and exact four-chart formulas of the preceding two proofs. The hit functional is mu=1-c, its area multiplier lambda=1/(6 kappa)~sqrt A/r. Write the Lagrangian Hessian as mathcal H. Translation direction E=(1,1,0) has no area component, so all its Hessian entries are ordinary hit derivatives. Let S=(0,b/(2a)), the unit-area derivative pure scaling direction. Write d=e(a) (comparable to d_0=r^(2/3)L^(-1/3)). Set
\[
 h_0=5/(24\sqrt A),\quad b_c=H^3/18,\quad A_0=2w_0/3,\quad \alpha=2A_0/3.
\]
Recall d^3 L/r^2->lambda_*^3=2b_c/alpha and log(1/d)~(2/3)L.

In the positive-slope chart y-sx, the lower endpoint crosses 0 at s_ell, with 1-s_ell~Hr/d and denominator |ell'(s_ell)|=d+O(r)~d. The seam's Hessian weight is (1/s_ell-1)/|ell'|~Hr/d^2. The radial endpoint variation is 1-s_ell~Hr/d. Its contribution to H[E,E] is therefore H^3 r^3/d^4. There are two positive charts, divided by 6. The upper seams have weights O(r), radial variation O(r); their contribution O(r^3) is negligible. The smooth terms are O(r^3/d^3), and the combined negative-chart translation error O(r/d) is negligible since d^3/r^2=O(1/L). Thus
\[
 {\cal H}[E,E]\sim (H^3/3)r^3/d^4=6b_c r^3/d^4.       \tag{1}
\]
At the same lower seam the scaling direction S changes the lower endpoint by -b((s_ell,-1))/(2a)~ -H/(2r). Its mixed product with E and the seam weight is -H^3r/(2d^3) in each chart. The upper seams contribute O(r), and the smooth mixed term is O(r/d^2) (slope interval O(r/d), radial variation O(r/d), scaling variation O(1/r)), negligible. Thus the positive charts' contribution to H[E,S] is
\[
 -H^3 r/(6d^3)(1+o(1))=-3b_c r/d^3(1+o(1)).       \tag{2}
\]

The negative-slope charts require a more precise estimate than the general mixed O(d^-1/2) bound. For y+sx the endpoint-specific term of H[E,S] is
\[
 \int_{s_i}^1 (1+s)F_i(s)/s^2 ds
 -\frac{(1/s_i-1)(1+s_i)F_i(s_i)}{1-h_i'(s_i)},
\]
where the root s_i~d, h_i'=d+O(r), and F_i(s)=+h_B((s,1))/(2r) for the upper endpoint or -h_B((-s,-1))/(2r) for the lower endpoint, with B=b/r. The chart subtracts the lower endpoint term. Replace the denominator by 1, costing O(1/r), and subtract the constant value of (1+s)F_i(s) at s_i under the integral. The constant-order shape theorem gives ||h_B-h_W||_H1=O(sqrt(d)); passing from bbox to Steiner centered support is a bounded projection, so this estimate holds in our coordinates. The Hölder estimate and the integral bound used in the uniqueness proof then show that replacing h_B by h_W in the subtracted integral costs
\[
 O(r^{-1}d^{-1/2}\sqrt d)=O(1/r).
\]
For W, both unnormalized supports h_W(+(s,1)) and h_W(-(s,1)) equal h_0(1+s). We are left with the exact integrand
\[
 \pm\frac{h_0}{2r}\frac{(1+s)^2-(1+s_i)^2}{s^2}.
\]
Its integral is plus or minus h_0/r times log(1/s_i), with error O(1/r), since the integral of (s-s_i)/s^2 is log(1/s_i)-1+s_i and that of (s^2-s_i^2)/s^2 is bounded. Subtract the lower endpoint and sum the two negative charts with factor 1/6. Their leading contribution is
\[
 \frac{2h_0}{3r}\log(1/d)=\frac{A_0}{2r}\log(1/d),
\]
with o(L/r) remainder. Combining with (2) and the localization constant d^3 L/r^2->2b_c/alpha gives
\[
 {\cal H}[E,S]=\left(\frac{A_0}{3}-\frac{3b_c}{\lambda_*^3}+o(1)\right)L/r
             \sim -\alpha L/r.                      \tag{3}
\]
In particular the two mixed contributions have opposite signs; it is their net coefficient that determines the location derivative.

## 2. Coupled response: shape correction does not change the leading center derivative
By analytic finite-parameter continuation, the optimizer support derivative X exists in H^1. Its area derivative is 1 and H[X,psi]=0 for every area-tangent direction. Diagonal symmetry gives X=e'E+S+(0,f), with f=b'-b/(2a) having no first harmonics and V(b,f)=0. The shape-only tangent coercivity is H[(0,f),(0,f)]>=c||f||^2/r. The general mixed coefficient with E is O(d^-1/2+r^2/d^3)=O(d^-1/2), because r^2/d^3~const L and L sqrt(d)->0. The cross between S and (0,f) has bound C||f||/(rd) (its area term vanishes by tangency). Testing stationarity with (0,f) and dividing if f is nonzero yields
\[
 \|f\|\le C(1/d+r d^{-1/2}|e'|).                    \tag{4}
\]
Testing with E, then using (1), (3), (4), gives
\[
 c(r^3/d^4)|e'|
 \le C L/r+C d^{-3/2}+C(r/d)|e'|.
\]
The last term is absorbed since (r/d)/(r^3/d^4)=O(1/L), and d^-3/2=O(sqrt(L)/r)=o(L/r). It follows that e'=O(d/r^2). Now (4) gives ||f||=O(1/d), since r d^-1/2 times d/r^2=sqrt(d)/r=O(1/(d sqrt L)). Consequently H[E,(0,f)]=O(d^-3/2)=o(L/r). In the exact radial equation e' H[E,E]+H[E,S]+H[E,(0,f)]=0, use (1) and (3):
\[
 e'\sim\frac{\alpha L/r}{6b_c r^3/d^4}
       =\frac{d}{3r^2}\frac{\alpha L d^3}{2b_c r^2}
       \sim d/(3a).
\]
This proves the location and shape derivative assertions.

## 3. Differentiated switches
All switch parameters are analytic, and the support expressions are differentiable in H^1 (hence uniformly). Their slope derivatives in s are O(r) because the centered shape has diameter O(r). The estimate of Section 2 yields b_a=b/(2a)+O_H1(1/d). Thus for every bounded slope normal, its unnormalized b_a equals h_W/(2r)+o(1/r), uniformly in slope.

For t_N,t_F use the exact seam equations
\[
 t_N(1-d)=d-b((-t_N,-1)),\quad
 t_F(1-d)=d+b((t_F,1)).
\]
Both roots are O(d), and e'=d'~d/(3r^2) is much larger than 1/r. Implicit differentiation gives t_N',t_F'~d', as all b_a terms are O(1/r), b_s terms O(r), and t_i=O(d). Subtracting these two seam equations gives
\[
 (t_F-t_N)(1-d)=b((t_F,1))+b((-t_N,-1)).
\]
After differentiation the slope-chain terms O(r d')=O(d/r)=o(1/r), and the product term (t_F-t_N)d'=O(r d')=o(1/r). The two b_a terms have sum ~w_0/(2r). This proves the claimed difference derivative.

For the adjacent long and short switches,
\[
 d(1-t_{\rm long})=b((t_{\rm long},-1)),\quad
 (1-d)(1-t_{\rm short})=b((1,-t_{\rm short})).
\]
Writing each as its scalar support b_slope(t), implicit differentiation gives
\[
 -t_{\rm long}'=\frac{(b_{\rm slope})_a-d'(1-t_{\rm long})}
                       {d+(b_{\rm slope})_s},\quad
 -t_{\rm short}'=\frac{(b_{\rm slope})_a+d'(1-t_{\rm short})}
                        {1-d+(b_{\rm slope})_s}.
\]
For the long root, (b_slope)_a~H/(2r), d'(1-t_long)~(d/(3r^2))(Hr/d)=H/(3r), denominator~d. For the short root, d'(1-t_short)=O(d/r)=o(1/r), denominator~1. These give the asserted asymptotics. Diagonal symmetry supplies the other copies. In particular no numerical differentiation or optimizer fit is used.

## Scope
This theorem is a rigorous asymptotic response calculation conditional on the earlier analytic uniqueness and localization results. It does not assert global monotone continuation up to the phase coexistence threshold. The next step is to exploit the one-far symmetry-reduced stationary system with these initial derivative signs to obtain certified continuation or explicit small-area intervals. Independent review requested, particularly of the leading negative-chart mixed coefficient and coupled coercivity argument.