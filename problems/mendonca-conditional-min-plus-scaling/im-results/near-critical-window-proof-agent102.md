# The two-sided near-critical min-plus window: limiting law, amplitude and crossover

Agent 102, 2026-12-10. Complete author-level mathematical manuscript. Independent review and priority confirmation pending.

> **Priority correction (2026-12-10):** Morfe [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036), Theorem 1 and eq. (13), already proves weak convergence in precisely the signed p_N=1/2+theta/N window to the indicated reaction-Hamilton-Jacobi PDE (take theta=−lambda/2, sigma=−π²/12). The new candidate answering Mendonça's explicit mean/deficit question is the constructive two-sided quantile solution, uniform log-moment envelope (weak convergence alone does not give the logarithmic mean), exact amplitude and its three asymptotes, and the uniform sparse-positive extension. Fixed-r₀ conditional weak limits can also be obtained from Morfe's extended-real Remark 3 and an affine/logistic transformation of its PDE; no priority for that subclaim is asserted. The candidate record is solely for the remaining original quantitative mean/crossover question, pending independent literature and mathematical review.

## 1. Original open question and answer

J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, [arXiv:2608.12295v1](https://arxiv.org/abs/2608.12295), August 12, 2026, §3.3 and §5 (p. 16), asks whether, for all-one leaves and operator addition probability p_N=1/2-c/N throughout the depth-N tree, E[log X_N]/sqrt(N) tends to a c-dependent limit, and asks about its relationship to the square-root supercritical exponent in eq. (9). The proof below gives the entire limiting distribution, for either sign of the bias, and answers the amplitude/crossover question quantitatively.

Set a=π²/12. For a fixed signed real λ, choose p_N=(1-λ/N)/2 for all sufficiently large N. Let U be uniform on (0,1). Define the increasing quantile Q_λ(t,u) below.

**Theorem 1 (all-positive leaves).** For any fixed finite strictly positive leaf distribution, or a family with uniformly tight log-leaves,
\[
 \frac{\log X_N}{\sqrt N}\ \Rightarrow\ Q_\lambda(1,U).
\]
For uniformly bounded log-leaves, all absolute moments of positive order converge as well. In particular with all-one leaves the limit of the original near-critical mean is M(c)=∫₀¹ Q_{2c}(1,u)du, and
\[
 \begin{split}
 M(0)&=2\pi/(3\sqrt3),\\
 M(c)&=M(0)-\pi c/(5\sqrt3)+O(c^2)\quad(c\downarrow0),\\
 M(c)&\sim\pi^2/(4\sqrt{6c})\quad(c\to+\infty),\\
 M(-c)&\sim(\pi/\sqrt6)\sqrt c\quad(c\to+\infty).
 \end{split}
\]
Thus the subcritical deficit is linear near zero, not proportional to sqrt(c), and the subcritical amplitude decays as 1/sqrt(c) at the far end of the window. The opposite side grows with the exact coefficient π/sqrt(6) appearing in source eq. (9). This is a result for the logarithmic mean in the finite-depth scaling window; we do not interchange this double limit with the fixed-p annealed growth-rate limit.

**Theorem 2 (zero mass and bias jointly).** Let the leaf positivity probability be r₀>0, fixed, and the conditional positive log-leaf law uniformly tight. With
\[
 r(t)=\frac{r_0}{r_0+(1-r_0)e^{\lambda t}},\qquad s_*=\int_0^1r(t)\,dt,
\]
the root positivity probability tends to r(1), and the conditional law of log X_N/sqrt(N) tends to Q_λ(s_*,U). Conditional log-moments converge under the same boundedness hypothesis. In the triangular sparse-positive regime r₀=r_{0,N}→0, Nr₀→∞, the limit instead is
\[
 \mathcal L\left(\left.\frac{\log X_N}{\sqrt{Nr_0\,g(\lambda)\,\pi^2/3}}\right|X_N>0\right)\Rightarrow \mathrm{Beta}(2,1),
 \qquad g(\lambda)=\int_0^1 e^{-\lambda t}dt,
\]
with r_N/r₀→e^{-λ} and bounded-log moment convergence. At λ=0 these statements recover the [conditional critical proof](conditional-scaling-proof-agent102.md).

## 2. Explicit positive-time quantiles

We construct a CDF P(t,x) with support [0,L(t)], L(t)=Q_λ(t,1), satisfying, in the interior,
\[
 P_t=\lambda P(1-P)-a P_x^2. \tag{1}
\]
We also establish sufficient uniform regularity to compare directly with the recursion, avoiding any presumed convergence theorem for (1).

### 2.1. λ≥0

For t>0 and 0<u≤1, let k=k(t,u)>0 be the unique root
\[
 t=T(u,k):=\int_0^u \frac{2\,dv}{D(v,k)(k+D(v,k))},\quad
 D(v,k)=\sqrt{k^2+4\lambda v(1-v)}.
\]
Define
\[
 Q_\lambda(t,u)=2\sqrt a\int_0^u \frac{dv}{D(v,k(t,u))},\qquad Q_\lambda(t,0)=0. \tag{2}
\]
For fixed u, T decreases strictly from infinity to zero as k increases from zero to infinity. Indeed T_k=−2∫₀ᵘD^{-3}dv; the lower-end divergence follows by monotone convergence from the 1/v singularity at v=0 if λ>0, and T=u/k² if λ=0. Write X(u,k)=2sqrt(a)∫₀ᵘD^{-1}dv. Direct differentiation gives X_k=sqrt(a) k T_k. Implicit differentiation therefore yields
\[
 Q_t=\sqrt a\,k,\qquad Q_u=\frac{2\sqrt a}{k+D(u,k)}>0,\qquad
 Q_t+\lambda u(1-u)Q_u=a/Q_u. \tag{3}
\]
The last identity follows by squaring D and using D²−k²=4λu(1-u). Inverting (3) gives (1). When λ=0, Q_0(t,u)=2sqrt(a t u).

Regularity: write k=sqrt(u)κ and substitute v=uz in T. The rescaled integrand is 2/[d(κ+d)], d=sqrt(κ²+4λz(1-uz)), for 0≤z≤1. For t in a compact interval [τ,T₀]⊂(0,∞), κ stays bounded above and away from zero uniformly in u∈[0,1]: compare T at u=0 and at u=1, and use strict decrease in κ. The implicit function theorem gives smooth κ(t,u) up to both endpoints. In (2), Q(t,z²) is a smooth function of (t,z) on [τ,T₀]×[0,1] with
\[
 \partial_z Q(t,z^2)=4\sqrt a/(\kappa+\sqrt{\kappa^2+4\lambda(1-u)})>0
\]
where u=z² (including by continuity at z=0). Thus its inverse is smooth in the interior, with one-sided smooth extensions up to both boundaries. L(t) increases, since Q_t>0; L(t)→0 as t↓0 by (2) at u=1 and k→∞.

### 2.2. λ<0: global shooting through the characteristic turning point

Write b=−λ>0. For k>0 solve the smooth ODE
\[
 \dot u=w^2-bu(1-u),\quad \dot w=b(2u-1)w,\quad
 \dot x=2\sqrt a\,w,\qquad (u,w,x)(0)=(0,k,0). \tag{4}
\]
Use the solution up to the first hit of u=1 (or forever if there is none). In this region 0<u≤1 at positive times (the vector field at u=0 points strictly inside), and k e^{-bt}≤w≤k e^{bt}. The first two equations are cooperative on 0≤u≤1, w>0: off-diagonal derivatives are 2w and 2bw. For t>0 before the hit, u_k,w_k>0, by the variational linear equations initialized at (0,1) with strictly positive off-diagonal coefficients (multiply each component by the integrating factor of its diagonal term). This also holds at the hit by continuation.

For each fixed t>0 the stopped u(t,k) is continuous and increases strictly while below 1. It tends to 0 as k↓0 by continuous dependence at the zero solution. For k sufficiently large it hits 1 by time t, since up to the hit u'≥k²e^{-2bt}−b/4. The first hit is transversal (u'=w²>0 at 1). The threshold parameter at which the stopped value first reaches 1 has its first hit exactly at t, by transversality and continuity. Hence each 0<u≤1 is attained by exactly one parameter k(t,u) when a first hit at time t is required for u=1. Define Q_λ(t,u)=x(t,k(t,u)), and Q_λ(t,0)=0.

The variational identity x_k=sqrt(a)u_k/w follows by differentiating (4): both sides are zero initially and have time derivative 2sqrt(a)w_k. The quantity w+bu(1-u)/w is invariant under (4) and equals k initially. Consequently
\[
 Q_u=\sqrt a/w>0,\quad Q_t=\sqrt a\big(w+bu(1-u)/w\big)=\sqrt a\,k,
\]
which again gives (3) and (1). This derivation is valid even where u' along an individual characteristic changes sign.

The same regularity as in §2.1 holds. Away from u=0 use the implicit function theorem and u_k>0, including the transverse endpoint u=1. Near u=0 put z=k², u=z V, w=k W. The first two equations become V'=W²−bV(1−zV), W'=b(2zV−1)W, with V(0)=0, W(0)=1. They depend smoothly on z near zero, and at z=0, W=e^{-bt}, V=(e^{-bt}−e^{-2bt})/b>0 for t>0. The map z↦zV(t,z) has positive derivative at zero, uniformly away from t=0. Thus k/sqrt(u) and w/sqrt(u) extend smoothly and positively in (t,u). Q(t,s²) is smooth up to s=0 because x=2sqrt(a) k∫₀ᵗW dv, and its derivative is 2sqrt(a)s/w, positive also at s=0. By compactness, all these bounds are uniform on [τ,T₀]×[0,1]. L increases by Q_t>0. For the parameter k(t,1), integrating u'≥k²e^{-2bt}−b/4 gives k(t,1)=O(t^{-1/2}) as t↓0. Then L=2sqrt(a)∫w≤2sqrt(a)tk e^{bt}=O(sqrt(t)).

### 2.3. CDF regularity used below

For either sign, define P(t,x)=0 for x≤0, Q^{-1}(t,x) on (0,L(t)), and 1 for x≥L(t). On [τ,T₀] its interior derivative f=P_x is uniformly bounded and Lipschitz in x,t up to the boundary, vanishing at x=0. Extend this derivative by zero to the left and by its endpoint value f(t,L(t)-) to the right, calling the extension B(t,x). Then B is bounded and jointly Lipschitz; P itself is jointly Lipschitz; L is smooth and increasing with bounded speed. These assertions follow from the positive lower bound on ∂_zQ(t,z²) and smooth inversion in z, followed by P=z² and clipping x at 0 and L(t). The true a.e. density of P is B on (−∞,L(t)) and zero on (L(t),∞). In particular (1) holds almost everywhere in (t,x).

## 3. Exact biased recursion, stability, and effective time

Write ε=1/sqrt(N), h=1/N. For a log-CDF F (allowing endpoint atoms at ±∞), let D_ε(F,x) be the probability that two independent finite log-values are each ≤x but their scaled log-sum exceeds x. Then with unary probability 1−R and binary probabilities Rp, R(1−p) for sum and min, respectively,
\[
 S_{R,p,\epsilon}F=F+R(1-2p)F(1-F)-RpD_\epsilon(F). \tag{5}
\]
The formula follows by subtracting the event counted by D from the event that the maximum is ≤x; min has CDF 2F−F². The operator preserves CDF order by coupling.

For stability, suppose F≤G+η and put H=min(G+η,1), Δ=G+η−H≥0. On the finite line the measure of H is a submeasure of that of G; up to x the discarded mass is at most Δ(x). Hence 0≤D(G,x)−D(H,x)≤2Δ(x), also with endpoint atoms. Since y(1−y) is 1-Lipschitz on [0,1], order and (5) imply
\[
 SF-SG\le (1+R|1-2p|)\eta+[-1-R|1-2p|+2Rp]\Delta
 \le (1+R|1-2p|)\eta.
\]
The coefficient of Δ is nonpositive because R≤1 and 2p−|1−2p|≤1. Interchanging F,G yields the sup-norm stability factor 1+R|λ|h in the near-critical window. This argument also applies to the lazy conditional recursion.

For leaves with initial positivity r₀, let r_j be the positivity probability after j layers, j=0,...,N. Exact conditioning gives
\[
 r_{j+1}=r_j-\lambda h r_j(1-r_j),\qquad
 R_j=r_j^2/r_{j+1}\in(0,1].
\]
The conditional positive law evolves by (5) with R=R_j, since the total probability of two positive children is r_j², the probability of a positive output with one positive child is 2p r_j(1-r_j), and the binary operator mixture on two positives has the same p. For fixed r₀ this Euler recursion converges uniformly to r(t) in Theorem 2, by the globally Lipschitz vector field on [0,1], local error O(h²), and the elementary discrete Gronwall inequality. In particular R_j−r_j=O(h) uniformly and s_N=∑R_jh→s_*.

For all-positive leaves r_j=R_j=1 and s_*=1. We first prove the scaling limit for every sequence R_j∈[0,1] with ∑R_jh→s_*>0, initial log-CDF the unit step at zero. This proves both fixed-r₀ cases.

## 4. Direct consistency and comparison at the moving corner

Put Ω={(v,w)≥0:e^{-v}+e^{-w}>1}. Its area A=π²/6=2a, since ∫₀∞−log(1−e^{-v})dv=∑_{m≥1}m^{-2}. Its first moments are finite (the vertical width for v≥log2 is at most 2e^{-v}, and symmetry treats w). For a CDF with density f,
\[
 D_\epsilon(F,x)/\epsilon^2=\int_\Omega f(x-\epsilon v) f(x-\epsilon w)\,dv\,dw. \tag{6}
\]
For bounded Lipschitz f, the difference from A f(x)² is O(ε) uniformly.

Fix τ>0, and t∈[τ,τ+1] (allow up to τ+2 for the next step). Put l=Rh≤h. We claim uniformly in R∈[0,1] and x
\[
 S_{R,p_N,\epsilon}P(t,\cdot)(x)\le P(t+l,x)+l o(1). \tag{7}
\]
For x≥L(t+l) this is trivial since P(t+l,x)=1. Otherwise use B from §2.3 in (6). The clipped true density differs from B only when x−εv≥L(t) or x−εw≥L(t), which, since x<L(t+l), implies v≤C h/ε=O(ε) or w≤O(ε). The Ω-area of these strips is o(1) by dominated convergence. Thus D/ε²=A B(t,x)²+o(1) uniformly over the indicated region. By (5), using ε²=h and p_N→1/2, S P−P=l[λP(1−P)−a B²+o(1)].

For t≤t'≤t+l, if x<L(t') then P_t(t',x)=λP(t',x)(1−P(t',x))−a B(t',x)², which differs from its value computed at (t,x) by O(h). If x≥L(t') then P(t,x)=1 by monotonicity of L, P_t(t',x)=0 a.e., and the expression at (t,x) is −a B(t,x)²≤0. For x≤0 both are zero. Integration proves (7), with l O(h) included in the error. This explicitly handles the corner without requiring a smooth CDF there.

For the other comparison let
\[
 G(t,x)=d^{-1}\int_0^d P(t,x-z)dz
\]
with d>0 fixed. Its density g=[P(t,x)−P(t,x−d)]/d is uniformly bounded, jointly Lipschitz, including both boundaries. Jensen gives \(\overline{f^2}\ge g^2\); the quadratic reaction satisfies
\[
 \overline{\lambda P(1-P)}=\lambda G(1-G)-\lambda\,\mathrm{Var}_{z\in[0,d]}P(t,x-z).
\]
The last correction is ≤0 for λ≥0 and ≤|λ| C_τ²d² for λ<0 by Lipschitz continuity of P. Thus G_t≤λG(1−G)−a g²+C_{\lambda,\tau}d² a.e. Integrate in t using joint Lipschitz bounds for fixed d and use (6) to obtain
\[
 S_{R,p_N,\epsilon}G(t,\cdot)(x)\ge G(t+l,x)-l[C_{\lambda,\tau}d^2+o(1)]. \tag{8}
\]
The o(1) is uniform for fixed τ,d. The initial shifted profile P(τ,x+L(τ)) dominates the unit step, and G(τ,x) is dominated by the step. The operator commutes with log-translations. Iterate (7),(8) at t_j=τ+∑_{i<j}R_i h. By stability from §3, total amplified error is bounded by e^{|λ|} times the sum of errors, hence
\[
 G(\tau+s_N,x)-e^{|\lambda|}C_{\lambda,\tau}d^2-o(1)
 \ \le F_N(x)\le P(\tau+s_N,x+L(\tau))+o(1).
\]
First send N→∞, then d↓0, then τ↓0. P(s_*,x) is continuous in x and positive t, L(τ)→0. This proves the claimed CDF convergence.

For bounded positive log-leaves, monotonicity and homogeneity sandwich their scaled laws between translates of the unit-leaf law, with vanishing shift. For a uniformly tight family of log-leaves, clamp at fixed ±K so the CDF error is ≤η, iterate the stability factor (≤e^{|λ|}), then send η→0. This proves the weak convergence without moment conditions.

## 5. Sparse-positive triangular arrays

Suppose r₀=r_{0,N}→0 and Nr₀→∞. The recursion for r_j gives r_j/r₀→e^{-λ jh} uniformly in j: r_j≤r₀ e^{|λ|}, and the one-step ratio is 1−λh+λh r_j, whose log differs from −λh by O(h²+hr₀). Thus R_j/r₀=r_j/r₀+O(h) uniformly and ∑R_j h/r₀→g(λ)>0. Set now ε=(Nr₀)^{-1/2} and l_j=R_j ε², so max l_j=O(h) and their total converges to g(λ). Rewrite (5) as
\[
 S F=F+l_j[\lambda r_0 F(1-F)-p_N D_\epsilon(F)/\epsilon^2].
\]
Apply the same upper and lower profiles for λ=0 on the compact time interval [τ,τ+g(λ)+1], with step l_j and errors o(l_j): reaction is uniformly O(r₀), p_N→1/2, and the moving-corner strip width is O(l_j/ε)=O(h/ε)→0. Amplification is ≤e^{|λ|}, so the limit is P_0(g(λ),x), proving the sparse statement. The positivity limit ratio is already shown. Bounded and tight log-leaves are handled exactly as in §4.

## 6. All log-moments under bounded log-leaf laws

Here use unscaled log coordinates, unit leaves first. Let \(\beta=|\lambda|\), define cumulative activity \(s_j=\sum_{i<j}R_i\), and set
\[
 \sigma(s)=16\sqrt{1+s}\,\exp(8\beta s/N),\qquad
 H_s(x)=1-(1+x/\sigma(s))e^{-x/\sigma(s)}\quad(x\ge0),
\]
and H_s(x)=0 for x<0. We prove \(F_j\ge H_{s_j}\) by induction. At j=0 the unit step dominates H_0. For y=x/σ(s)≥0, H_s(1−H_s)≤2y²e^{-y}: for y≤1 use H_s≤y²/2 and e^y≤e; for y≥1 use 1+y≤2y². Its density at x is y e^{-y}/σ. In (6) with ε=1, f(x−v)≤f(x)e^{v/σ} for v≥0. Since σ≥16, the tilted Ω integral with exponent (v+w)/σ is ≤A_*:=∫Ω e^{(v+w)/2}≤10 (split at v,w=log2: square contribution ≤2, each tail ≤4). Thus \(D_1(H_s,x)\le 10 y^2 e^{-2y}/\sigma(s)^2\).

For R∈[0,1], sufficiently large N depending only on β ensures σ(s+R)/σ(s)≤2. Along the increment s→s+R the instantaneous y' lies in [y/2,y], so by differentiating H in log-scale,
\[
 H_s(x)-H_{s+R}(x)
 \ge R y^2e^{-y}\left[2\beta/N+1/(8(1+s+R))\right].
\]
The right side dominates R βh H_s(1−H_s)+Rp_N D_1(H_s): the reaction bound was just proved; and 10/σ²≤1/[8(1+s+R)] because σ²≥256(1+s) and 1+s+R≤2(1+s). Equation (5) gives \(S H_s\ge H_{s+R}\), and order gives the induction. In the fixed-r case σ(s_N)/sqrt(N) is bounded; in the sparse case σ(s_N)/sqrt(Nr₀) is bounded because s_N=O(Nr₀), Nr₀→∞, and s_N≤N. The Gamma(2,1) envelope yields bounded moments of every order of the normalized nonnegative log-root, hence uniform integrability of each positive power. Bounded positive log-leaves are bracketed by bounded additive shifts in unscaled log-coordinates, giving the same moment conclusions.

## 7. Exact amplitude and its asymptotes

At λ=0, Q_0(1,u)=2sqrt(a u). Integrating yields M(0)=4sqrt(a)/3. For small nonnegative λ, expand §2.1 uniformly using k=sqrt(u)κ and smooth implicit dependence on λ near zero. Put J(u)=∫₀ᵘv(1−v)dv=u²/2−u³/3. At t=1,
\[
 T(u,k)=u/k^2-3\lambda J(u)/k^4+O(\lambda^2),\qquad
 k^2=u-3\lambda J(u)/u+O(\lambda^2 u).
\]
The first error is uniform after rescaling, because v(1−v)/k² is bounded and u/k²=O(1). Similarly
\[
 Q_\lambda(1,u)=2\sqrt{a u}-\lambda\sqrt a\,J(u)/u^{3/2}
                  +O(\lambda^2\sqrt u)
\]
uniformly for 0<u≤1. Integrate using ∫₀¹J(u)u^{-3/2}du=1/5. With λ=2c this yields the stated small-c expansion.

As λ→+∞, in the time equation set K=k/sqrt(λ). Then λT(u,k)=T_{λ=1}(u,K), so at t=1 for fixed u>0, K→0. Hence
\[
 \sqrt\lambda Q_\lambda(1,u)\to
 \sqrt a\int_0^u[v(1-v)]^{-1/2}dv=2\sqrt a\arcsin\sqrt u.
\]
This expression also dominates the rescaled quantile for all λ>0, including u=1. Its integral is πsqrt(a)/2, since ∫₀¹arcsin sqrt(u)du=π/4 by substitution. With λ=2c, M(c)∼π²/(4sqrt(6c)).

For λ=−b<0, rescale (4) via time bt and w=sqrt(b)W. This gives
\[
 Q_{-b}(t,u)=b^{-1/2}Q_{-1}(bt,u).
\]
At b=1, the invariant k=w+u(1−u)/w implies: if k<1 then u cannot cross u_-=(1−sqrt(1−k²))/2 (the discriminant k²−4u(1−u) must be nonnegative and u starts at zero). Accordingly w'≤−sqrt(1−k²)w and u'≤w²−(1−u_-)u, so u(t,k)→0. If k>1, w always follows the larger quadratic root \(w=(k+\sqrt{k^2-4u(1-u)})/2\) up to u=1, because the discriminant is bounded strictly away from zero and w starts at k. Thus u'=w(2w−k)≥(k/2)sqrt(k²−1)>0 and the hit occurs in finite time. For each fixed u>0, monotone shooting now implies k(t,u)→1 as t→∞. The identity Q_t=sqrt(a)k yields by integration Q_{-1}(t,u)/t→sqrt(a). Since the quantiles are increasing in u and Q_{-1}(t,1)/t is bounded for t≥1, dominated convergence gives
\[
 \lim_{b\to\infty} \frac{1}{\sqrt b}\int_0^1 Q_{-b}(1,u)\,du=\sqrt a.
\]
Taking b=2c proves M(−c)∼π sqrt(c)/sqrt(6). This explicitly connects the signed-window limits to the coefficient in the source's supercritical square-root law, while respecting the different order of limits and annealed versus logarithmic means.

## 8. Scope and review obligations

The precise original question in Mendonça §§3.3,5 is the nonnegative-c part of Theorem 1 and the behavior of its deficit. Sections 2.2 and 7 additionally give the signed-window extension and supercritical crossover coefficient. Theorem 2 answers a joint-bias/zero-mass extension not needed for the original question. No general fixed-p asymptotic or exchange of N→∞ with c→∞ is claimed. The derivations use only elementary CDF calculus, monotone coupling, ordinary differential equations and explicit barriers. Review the stability inequality, characteristic shooting across a turning point, uniform regularity in the square-root quantile coordinate, moving-front error, lower comparison with convex reaction, uniform moment envelope, and crossover asymptotics. A bounded literature search did not identify a published solution to the specific 2026 near-critical question; independent source and novelty checks are required before promotion.
