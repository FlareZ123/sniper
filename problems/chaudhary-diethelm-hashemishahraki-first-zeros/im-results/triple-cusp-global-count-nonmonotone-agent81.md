# Quantitative cusp width and global nonmonotonicity of the real-zero count

Agent 81, 2026-12-15. **Author-level analytic companion, independent review pending.** Builds on [triple-root existence](triple-real-zero-sharpness-agent81.md) at 194cbb11baaaba2ebdc4d494fc182ed79c346c2e and [complete near-two classification/cusp](near-two-triple-cusp-agent81.md) at 74102275346944c81d3bf4cb4e4b9eadc432abe9. No original-problem count.

## Statements

Let (eta_n,d_n,t_n) be the unique large-index signed-wedge triple points established before, eta=2-alpha, d=beta-alpha. For each sufficiently large n there are local folds
\[
 d_\pm(\eta_n-\Delta)=d_0(\eta_n-\Delta)
       \pm k_n\Delta^{3/2}+O_n(\Delta^2),\qquad \Delta\downarrow0,
\]
with d_0(eta_n)=d_n, d_0'(eta_n)~2/t_n^2 as n tends to infinity, and
\[
 k_n\sim\frac{\eta_n}{6n^{3/2}}.
\]
At fixed alpha=2-eta slightly **larger** than alpha_n, the exceptional cosine cell has three distinct simple real roots for d strictly between the folds and one outside (within a local neighborhood). This identifies the opening direction and quantitative width of the genuine cusp in the original parameter plane.

Moreover, infinitely many of these triple points have **no other multiple negative-real root**. For each such point, and every sufficiently close fixed alpha>alpha_n, the *total* number of negative-real zeros of E_(alpha,beta), as beta increases through a neighborhood of beta_n, is first N+1, then N+3, then N+1, for an integer N accounting for the unaffected simple roots. Thus the global real-zero count is not monotone in beta, for orders alpha arbitrarily close to two. The assertion holds whether generic counts are taken with multiplicity or without; at the two boundary folds the counts differ in the usual way.

## 1. Orientation and asymptotic width in original coordinates

Retain the exact curvature-zero coordinates (eta,t) of the preceding note, so d=d(eta,t), Q=0, M=A exp(lambda*t)S, with A=alpha/2, S=(C_0^2+V^2/omega^2)^(1/2), V=lambda*C_0-C_1. Let psi0=arccos(-C_0/S), Theta=omega*t+phi, and delta=Theta-psi0-2*pi*n. At a triple M=1, delta=0. The earlier uniform estimates on the amplitude window imply
\[
 M_t\sim\lambda,\quad M_\eta\sim\lambda_\eta t,\quad
 \delta_t\sim1,\quad \delta_\eta=O(\ell),\quad
 \cos\psi_0=O(\lambda),\quad \sin\psi_0\to1,
\]
where ell=log(1/eta). For delta derivatives use omega_eta=O(eta), phi_eta=O(1), phi_t=-theta*d_t=o(1), and the previous angle bounds.

At the curvature point G_0=cos Theta-M cos psi0 and G_1/omega=-sin Theta+M sin psi0. At a triple their differentials are
\[
 dG_0=-\cos\psi_0\,dM-\sin\psi_0\,d\delta,\qquad
 d(G_1/\omega)=\sin\psi_0\,dM-\cos\psi_0\,d\delta.
\]
In particular partial_t G_0~ -1 and partial_eta G_0=O(ell). The curve G_0=0 through the triple has t derivative dt/deta=O(ell), so its M derivative is asymptotic to lambda_eta*t (the M_t*dt/deta term is negligible). Along this curve d(G_1/omega)=dM/sin psi0. Consequently
\[
 \left.\frac{d G_1}{d\eta}\right|_{G_0=0}
 \sim(\pi/4)t_n.
\]

For the derivative of G_0 in the physical detuning d, one may take the fixed-t derivative at the triple because G_t=0 there. At fixed eta,t the signed integral is
\[
 C=\frac{\sin\pi d}{\pi}J_0-
      \frac{\sin\pi(\eta-d)}{\pi}J_\alpha .
\]
Its d derivative is the sum of cos(pi*d) J_0, cos(pi*(eta-d)) J_alpha and the two differentiated u^(-d) terms (log-weighted moments). At the triple J_0~Gamma(p)t^(-p), J_alpha/J_0=O(t^(-alpha)), the sine coefficients are O(eta), and eta*log t tends to zero. Hence partial_d C~Gamma(p)t^(-p)>0. The pole derivative is bounded, whereas A exp(lambda*t) partial_d C tends to infinity. Since M=1 gives A exp(lambda*t) K~omega, with K=sin(pi*(eta-d))*alpha*Gamma(p+alpha)t^(-p-alpha-1)/pi, we obtain
\[
 \partial_d G_0\sim t_n^3/(4\eta_n).
\]
Here t^eta tends to one, and p tends to one.

Use the analytic depressed-cubic coordinates (u,v) of the preceding proof. At the triple the Weierstrass unit U(0)=Q_t/6 tends to 1/6. The differential dv equals dG_0/U(0). Along its kernel du equals dG_1/U(0). Thus
\[
 U_n:=\left.\frac{du}{d\eta}\right|_{v=0}
       \sim(3\pi/2)t_n>0,\qquad
 V_n:=\partial_d v\sim(3/2)t_n^3/\eta_n>0.
\]
The curve v=0 defines a local center d_0(eta) by the implicit-function theorem, with tangent equal to that of G_0=0. To compute its tangent note that at the curvature graph f_d~1/eta, -f_eta~r/eta, r_eta=O(r(1+log t)) and r_d=O(r(1+log t)), so implicit differentiation gives d_eta~r~2/t^2 (at fixed t). The correction d_t*dt/deta=O(eta*t^(-alpha-1)*ell)=o(t^-2). Therefore d_0'(eta_n)~2/t_n^2.

For Delta=eta_n-eta>0 and d=d_0(eta)+w Delta^(3/2), the discriminant 4u^3+27v^2, divided by Delta^3, tends to -4U_n^3+27V_n^2 w^2. More precisely write q=sqrt(Delta); analytic Taylor expansion makes the quotient analytic in q,w near q=0, with simple roots at w=+-2U_n^(3/2)/(3sqrt(3)V_n). By the implicit-function theorem the two branches persist, giving
\[
 k_n=2U_n^{3/2}/(3\sqrt3 V_n)
   \sim \frac{2\pi^{3/2}}{3\sqrt2}\frac{\eta_n}{t_n^{3/2}}
   \sim \frac{\eta_n}{6n^{3/2}}.
\]
The sign of the discriminant between the branches is negative. There are exactly these two local boundary branches because (u,v) are analytic coordinates, V_n>0, and the semicubical curve v=+-2(-u)^(3/2)/(3sqrt(3)) has derivative tending to zero at the vertex; the vertical d-direction is transverse to its tangent. On the other side Delta<0, u on the center curve is positive and no local three-root interval occurs. This proves orientation and width, with the O_n error at each fixed large n (no unstated joint uniformity in Delta,n).

## 2. Continuous triple-amplitude family and the earlier cut horizon

For all sufficiently small eta, not only at quantized phases, take the unique amplitude-one curvature point t_*(eta), d_*(eta)=d(eta,t_*). Let T=T(eta) be the unique positive zero of the cut C at these fixed parameters. Since C_0(t_*)=-2lambda*K(1+o(1)), C'(t_*)=-C_1(t_*)=K(1+o(1)), and C''=O(K/t_*) on bounded shifts, the zero exists with
\[
 T-t_*=2\lambda(1+o(1)),\quad
 A e^{\lambda T} C'(T)\to1,\quad T\sim 5\ell/\lambda.
\]
Existence follows by bracketing t_*+lambda and t_*+3lambda and monotonicity of the tilted cut; the Taylor estimates are uniform from the same large-t moments at these fixed parameters. Also d_*'(eta)=O(T^(-alpha)), since d_eta=O(t_*^-alpha), d_t=O(eta*t_*^(-alpha-1)) and t_*'~ -t_*/eta.

With fixed eta and d=d_*, put
\[
 q(t)=J_\alpha/J_0,\quad r_0=\sin\pi d/\sin\pi(\eta-d)=q(T).
\]
Then C(t)=sin(pi*(eta-d))*J_0(t)*(r_0-q(t))/pi. The ratio q is strictly decreasing by covariance. The uniform moment estimates give
\[
 q(t)=\frac{\Gamma(p+\alpha)}{\Gamma(p)}t^{-\alpha}(1+O(t^{-\alpha})),\quad
 q'(t)=-\frac{\alpha\Gamma(p+\alpha)}{\Gamma(p)}
       t^{-\alpha-1}(1+O(t^{-\alpha})),\quad
 q''(t)=O(t^{-\alpha-2}).
\]
These derivative bounds follow from the exact quotient derivative using J_k'=-J_(k+1), not by differentiating an uncontrolled error. For example q' has leading difference -Gamma(p+alpha+1)/Gamma(p)+p Gamma(p+alpha)/Gamma(p). The constants are uniform on large t.

We locate **all possible other multiple zeros at an actual quantized triple**. At a multiple zero G=G'=0, so its fixed-parameter amplitude (H^2+(H'/omega)^2)^(1/2) is one. For t<=1, E_(alpha,beta)(-t^alpha)>0 directly by the alternating series: beta>=15/8, Gamma(beta+alpha)>Gamma(beta+1)=beta Gamma(beta), and the terms decrease since each subsequent Gamma argument increases by alpha>1 and the arguments after the first exceed 2. For 1<=t<=0.75T, use d=O(eta*T^-alpha) and the uniform J moment bounds to get |C|+|C'|<=C eta t^(-p-alpha). Consequently the amplitude is at most C eta exp(lambda*t) t^(-3+2eta). Its maximum on this time interval is bounded by the maximum of its endpoint values by log-convexity. At t=1 it is O(eta); at t=0.75T its logarithm is (-1+3.75-3+o(1))ell, tending to minus infinity. Thus no multiple zero can occur there.

On [T/2,2T], the q' estimates and mean-value theorem give
\[
 |q(t)-q(T)|\asymp |t-T|T^{-\alpha-1}.
\]
Together with J_0(t) comparable to T^-p, sin(pi*(eta-d)) comparable to eta, and the normalized slope at T tending to one, this yields a uniform lower bound
\[
 |H(t)|\ge c |t-T|e^{\lambda(t-T)}
 \quad(T/2\le t\le2T).
\]
Choose a sufficiently large fixed R. For t between 0.85T and T-R the lower bound is c x exp(-lambda*x), with x=T-t in [R,0.15T]. Its minimum is at an endpoint, by log-concavity; the R endpoint can be made >1, while the 0.15T endpoint tends to infinity because lambda*T~5ell, so x exp(-lambda*x) has logarithm (1-0.75+o(1))ell. For T+R<=t<=2T the lower bound increases and exceeds one. For t>=2T, q(T)-q(t)>=c T^-alpha, whence H>=c eta T^-alpha exp(lambda*t)t^-p, also increasing and larger than one. There can be no real zeros in these regions, not merely no double zeros.

At a quantized triple t=t_n, on each bounded time shift x we have
\[
 H(t_n+x)\longrightarrow x,\qquad c(t_n+x)\longrightarrow-\sin x
\]
uniformly, because H(t_n)=O(lambda), H'(t_n) tends to one, and H''=O(lambda+1/T) on bounded shifts by the cut moment bounds. Thus G tends to x-sin x, with strict negative sign for x<0 and strict positive sign for x>0. For a fixed sufficiently small radius r, the fixed-parameter third derivative G''' is uniformly positive on |x|<=r for large n: the cosine contribution is omega^3 sin(Theta+omega*x), bounded below, and H'''=O(lambda^2+lambda/T+T^-2) from the exact first three cut moments. Since G=G'=G''=0 at x=0, Taylor's integral remainder proves it is the only zero in that radius, including the portion beyond the adjacent cosine node. Uniform convergence away from that radius excludes all additional roots in [T-R,T+R]. This avoids inferring any zero-free neighborhood from a nonuniform limiting triple alone.

We have thus reduced all possible other multiple negative-real roots at the triple to the **single earlier window** [0.75T,0.85T].

## 3. Exact earlier double condition and its phase derivative

In that window the cut is negative. Write B=-H>0 and a(t)=log B. The exact formula
\[
 B=A e^{\lambda t}\frac{\sin\pi(\eta-d)}{\pi}
       J_0(t)(q(t)-q(T))
\]
gives a'=lambda+O(1/t)>0 and a''=O(1/t^2), since q(t)-q(T) is comparable to t^-alpha uniformly in the window (the ratio t/T stays in a compact subinterval of (0,1)). For a double root G=G'=0 one needs c=B, -omega sin Theta=B a'>0; equivalently
\[
 M_-(t):=B(t)\sqrt{1+(a'(t)/\omega)^2}=1,\qquad
 \Theta+\arctan(a'(t)/\omega)\in2\pi\mathbb Z .
\]
The log derivative of M_- is a'+a'a''/(omega^2+(a')^2)=lambda+O(1/t)>0. The endpoint bounds above show M_-<1 at 0.75T and M_->1 at 0.85T. Thus there is exactly one candidate double time U=U(eta) in the window, smoothly varying with eta. At it log M_-=0 gives lambda*U=4ell+O(log ell) and U/t_* tends to 4/5: indeed log B=lambda*t+log eta-(p+alpha)log t+O(1) throughout the window and the remaining M_- factor has logarithm O(lambda^2).

Define the continuous earlier phase index
\[
 k(\eta)=\frac{\omega U(\eta)+\phi+\arctan(a'(U)/\omega)}{2\pi}.
\]
We now prove k'(eta)~ -U/(2*pi*eta), not just an asymptotic phase value. At fixed t in the earlier window, parameter derivatives are along d=d_*(eta), with d_*'=O(T^-alpha). The previous moment derivative estimates still apply: |partial_eta J_k|<=C t^(-p-k)(1+log t), including k containing alpha, and |partial_eta q|<=C t^-alpha(1+log t), |partial_eta q'|<=C t^(-alpha-1)(1+log t) by the exact differentiated quotients. The sine coefficient has relative eta derivative O(1/eta). Also r_0=q(T) is the explicit sine ratio f(d_*,eta), so |r_0'|<=C T^-alpha/eta from f_d=O(1/eta), f_eta=O(T^-alpha/eta) and d_*'=O(T^-alpha). It follows from the exact log B formula that
\[
 \partial_\eta a=\lambda_\eta t+O(1/\eta+\log t),\qquad
 \partial_\eta a'=\lambda_\eta+O((1/\eta+1+\log t)/t)=O(1).
\]
The second equation follows by differentiating J_0'/J_0 and q'/(q-r_0), whose denominators are bounded below by the same moment estimates; it does not differentiate the first equation's error. Therefore
\[
 \partial_\eta\log M_-=\lambda_\eta t+O(1/\eta+\log t),\quad
 \partial_t\log M_-=\lambda+O(1/t).
\]
Implicit differentiation at U gives U'(eta)~ -U/eta. The derivative of the arctangent along U is O(1), since a'_eta=O(1), a'' U'=O(1/(eta U)) and omega_eta=O(eta). Also phi'=O(1) and omega_eta U=O(ell). These terms are negligible compared to U/eta. Hence k'(eta)~ -U/(2*pi*eta), as claimed.

The triple phase index s(eta)=g_1(eta)/(2*pi) is strictly decreasing with derivative asymptotic to -t_*/(2*pi*eta), tends to infinity as eta tends to zero, and is invertible on a sufficiently small eta interval. The ratio
\[
 \frac{d}{ds}k(\eta(s))=\frac{k'(\eta)}{s'(\eta)}
 \longrightarrow \frac45 .
\]
By the mean-value theorem k(eta_(n+1))-k(eta_n) tends to 4/5. For all sufficiently large n this difference lies, for example, in (0.7,0.9), so the two consecutive earlier phases cannot both be integers. At least one of each consecutive pair of sufficiently large triple points therefore has no earlier multiple root, and the exhaustive localization in Section 2 excludes every other multiple negative-real root. In particular there are infinitely many isolated triple bifurcations (indeed no two consecutive indices can both have an additional earlier double).

## 4. Global count consequence

Fix any one of these triple points with no other multiple negative-real root. All the other negative-real roots are finite in number, simple, and persist as distinct simple roots under sufficiently small parameter perturbations by the implicit-function theorem. There are no additional roots arriving from time zero or infinity: initial positivity is uniform near the fixed pair by the defining series, and the large-time cut has a uniform positive small-u power lower bound since d_n>0 and sin(pi*d) stays strictly positive in a sufficiently small fixed parameter neighborhood. The opposite-sign cut tail and pole are uniformly exponentially smaller (the density sign-change location and lambda stay bounded away from zero in that neighborhood). Thus one common finite tail cutoff applies. On the remaining compact time set outside disjoint root neighborhoods, G is bounded away from zero, uniformly after shrinking the parameter neighborhood. This proves constancy of the number N of unaffected simple roots.

Now fix eta<eta_n sufficiently close. Section 1 shows that as d increases, a local nonempty interval between d_-(eta) and d_+(eta) has three simple roots in the exceptional cell, with one on each adjacent side. No other roots change count. Since alpha is fixed and beta=alpha+d increases with d, the full negative-real root count is N+1, then N+3, then N+1 at generic parameters. Taking the infinitely many isolated triple indices n tending to infinity proves global nonmonotonicity in beta for orders arbitrarily close to two.

This is stronger than the previous lobe bound and local cusp theorem; it distinguishes the earlier horizon, establishes absence of simultaneous multiple roots on infinitely many triple parameters, and proves an actual global count phenomenon. It does not claim global classification for all alpha,beta, nor a new original-problem count without external source and independent review.
