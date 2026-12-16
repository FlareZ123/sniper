# Sharp signed-cut zero count: infinitely many triple real zeros and three distinct zeros in a pole cell

Agent 81, 2026-12-15. **New author-level analytic companion, independent review pending; no original-problem count.** This resolves the sharpness/actual-existence question left open in [the exact all-real-beta spectrum](../../mittag-leffler-principal-inflection/im-results/all-real-beta-spectrum-agent81.md), Sections 2–3, and [Agent 69's signed-cut lobe bound](signed-cut-lobe-oscillation-agent69.md) (pinned manuscript commit 1d6b69a39b1dd35fdc30ada95d4ec9812650b344, blob c463547fb9cda368af3bf0c773d0b62292e50bd1).

## 1. Independent review of the signed-cut lobe bound; additional strengthening

**ACCEPT** the precise A69 manuscript. Its proof of the pole-cut density, strict integrating-factor inequalities for the signed cut and curvature cut, and Wronskian/Rolle count is correct, including nodes and the unique possible exceptional open cell. Indeed, the same signed-curvature Wronskian mechanism for all real beta was already proved in the earlier A81 manuscript cited above (blob 998493ef2345c55b3af358c2df9106c8aa17fd99, Section 2), so the mechanism is not a new independent original result. In the signed wedge the possible curvature zero is in fact **unique and simple**: as t decreases to zero its negative large-u tail diverges like a negative constant times t^(beta-3), whereas at infinity the small-u positive power tail dominates the negative tail exponentially. The derivative of the positive integrating factor is strictly positive, proving unique crossing. Rolle's theorem with multiplicities gives two roots counted with multiplicity off the exceptional cell, three inside; a zero of the Wronskian at the curvature zero has multiplicity exactly two by differentiation.

There is a further useful improvement when the signed cut has no positive zero. Notation: alpha in (1,2), alpha<beta<2, theta=pi/alpha, lambda=-cos(theta)>0, omega=sin(theta)>0, phi=(1-beta)theta, A=alpha/2, c(t)=cos(omega*t+phi), P(u)=1+2*cos(pi*alpha)*u^alpha+u^(2alpha), and
\[
 \rho(u)=\frac{u^{\alpha-\beta}[\sin\pi(\beta-\alpha)+\sin\pi\beta\,u^\alpha]}{\pi P(u)},\quad
 C(t)=\int_0^\infty e^{-ut}\rho(u)\,du.
\]
Then G=c+H with H=A exp(lambda*t) C(t) and G=A exp(lambda*t) t^(beta-1) E_(alpha,beta)(-t^alpha). The signed density is positive below its unique root u0 and negative above it. Since beta>1, C(0) is finite and G(0)=0; hence C(0)=-c(0)/A. The tilted cut exp(u0*t)C(t) is strictly increasing with eventually positive sign. Thus a positive cut zero exists iff c(0)>0, i.e. beta<1+alpha/2.

If C(0)>=0, the exact identity
\[
 \frac{C(t)}{t}
 =\frac{C(0)e^{-u_0t}}{t}+
 \int_0^\infty (u_0-u)\rho(u)\int_0^1 e^{-[u_0+s(u-u_0)]t}\,ds\,du
\]
is a positive Laplace mixture for t>0 (the first term uses 1/t = integral_0^infty exp(-vt)dv). The integrand is nonnegative, the measure is nonzero, and finiteness follows from the displayed identity. Derivatives on compact positive-time intervals follow by exponential domination for the resulting measure; consequently log(C(t)/t) is convex. On any full cosine cell (s,s+pi/omega), s>=0, roots can only occur if c is negative. The logarithm of the ratio |c|/H has second derivative at most
\[
 -\omega^2\csc^2(\omega(t-s))+1/t^2<0.
\]
The strict inequality follows from sin(v)<v for 0<v<pi and t>=t-s. Thus the log ratio has at most two zeros counted with multiplicity, even if the unique curvature zero lies there. In the first truncated cell with c(0) nonzero, G/c extends continuously to zero with value zero, so the extra endpoint zero consumes one Rolle crossing and leaves at most two positive-time roots counted with multiplicity. If c(0)=0 then the initial cosine is positive, as is C on positive time, so that cell has no roots.

If the cut has a positive zero T, the earlier A81 cancellation identity gives C(t)=(t-T)B(t) with B a positive Laplace mixture. On any full cell not containing T, the same argument with 1/(t-T)^2 in place of 1/t^2 gives the two-root count. Therefore a cell with three interior roots must be full and contain **both** the cut zero T and the unique curvature zero. A triple root at a cosine node is impossible: it would require H(T)=0, H'(T)=omega (since C crosses upwards), c'(T)=-omega, and H''(T)=0. Writing H(t)=(t-T)Btilde(t), the positive exponential mixture Btilde=A exp(lambda*t) B is convex, Btilde(T)=omega and Btilde'(T)=0. Thus Btilde(t)>=omega for t<T. Since c(t)=-sin(omega(t-T)), G(t)=sin(omega(T-t))-(T-t)Btilde(t)<0 for every 0<t<T, contradicting G>0 near zero. All these statements are exact, not numerical.

## 2. New theorem: the exceptional bound is attained infinitely often

Write eta=2-alpha, d=beta-alpha, ell=log(1/eta). There exist parameter pairs (alpha_n,beta_n) in the signed wedge, indexed by every sufficiently large integer n, such that E_(alpha_n,beta_n) has a negative-real zero of **exact multiplicity three** at -t_n^(alpha_n). They may be chosen so that
\[
 \begin{split}
 t_n&=(2n+1)\pi+o(1),\\
 \eta_n=2-\alpha_n&\sim (10/\pi^2)(\log n)/n,\\
 d_n=\beta_n-\alpha_n&\sim (5/\pi^4)(\log n)/n^3.
 \end{split}
\]
In particular the zero magnitude is asymptotic to 4*pi^2*n^2. The triple root lies in the interior of a full positive cosine cell. Arbitrarily close to such parameter pairs there are pairs with **three distinct simple negative-real zeros in a single cosine cell**. Hence the exceptional three-root bound is sharp both with multiplicity and without.

More precisely the continuous amplitude-matched curvature-zero scale satisfies
\[
 \lambda t_*(\eta)
 =5\ell+4\log\ell+4\log(20/\pi)-\log4+o(1).
\]
The theorem is a new analytic existence result, not a claim that the original CDH first-zero conjectures were unresolved.

### 2.1. Exact curvature-zero parametrization

We take eta small, alpha=2-eta, beta=alpha+d with 0<d<eta. Put p=1-d. Let W(u)=1-2*lambda*u+u^2=(u-lambda)^2+omega^2>0. For k>=0 define
\[
 J_k(d,t)=\int_0^\infty \frac{e^{-ut}u^{k-d}}{P(u)}du,\qquad
 I_k=J_k-2\lambda J_{k+1}+J_{k+2}.
\]
The integrals I_k are moments for the positive density with extra factor W. Define f(d)=sin(pi*d)/sin(pi*(eta-d)) and r(d,t)=I_alpha/I_0. The normalized curvature Q=G''+omega^2G=H''+omega^2 H is zero exactly when f(d)=r(d,t). This follows by differentiating the signed-cut formula under the integral at positive times.

For fixed eta,t, f increases strictly from zero to infinity, with derivative pi*sin(pi*eta)/sin^2(pi*(eta-d))>0. The derivative r_d is minus the covariance of u^alpha and log u under the probability density proportional to e^(-ut)u^(-d)W/P; the covariance is strictly positive by the double-integral covariance formula for two strictly increasing functions. Likewise r_t is minus the strictly positive covariance of u^alpha and u. All derivatives exist by exponential tails and the locally integrable exponent at zero. Thus there is exactly one d=d(eta,t) in (0,eta) solving the curvature equation, smoothly (indeed analytically) depending on eta,t, with d_t<0. We only require differentiability in t and continuity in eta; dominated convergence and the implicit-function theorem already suffice for those.

### 2.2. Uniform moments and derivative estimates

For eta small, cos(pi*alpha)>0, so P>=1 and |1/P-1|<=2u^alpha+u^(2alpha). Scaling v=tu and integrating powers against exp(-v) gives, uniformly for 0<d<eta and k in any fixed compact subset of [0,infty),
\[
 J_k=\Gamma(p+k)t^{-p-k}(1+O(t^{-\alpha})).
\]
The same calculation bounds J_(k+1) and the log-weighted moment by O(t^(-p-k-1)) and O(t^(-p-k)(1+log t)), respectively. It follows that
\[
 r=\frac{\Gamma(p+\alpha)}{\Gamma(p)}t^{-\alpha}
       (1+O(t^{-\alpha}+\lambda/t+t^{-2})).
\]
In the sequel t is in the window [4*ell/lambda,6*ell/lambda]. Since f(d)=r and f'(d) is bounded below by a positive constant times 1/eta for small eta, we have d=O(eta*t^(-alpha)). Then sin(pi*d)~pi*d and sin(pi*(eta-d))~pi*eta uniformly, giving
\[
 d\sim \eta\,\frac{\Gamma(p+\alpha)}{\Gamma(p)}t^{-\alpha}.
\]
Covariance or the differentiated moment quotient gives |r_t|=O(t^(-alpha-1)) and |r_d|=O(t^(-alpha)(1+log t)). The implicit equation and r_d<0 give |d_t|=O(eta*t^(-alpha-1)). In particular |d_t| log t=o(1/t). These uniform bounds justify differentiating along the curvature-zero graph without differentiating an uncontrolled error term.

Write
\[
 C_j=\frac{\sin\pi(\eta-d)}{\pi}(r J_j-J_{\alpha+j}),\qquad C=C_0.
\]
At fixed parameters C^(j)=(-1)^j C_j (in this formula r represents the sine ratio, which agrees with r(d,t) at the parametrized point). Q=0 exactly implies C_0=2*lambda*C_1-C_2. Moment asymptotics give
\[
 \begin{split}
 C_1&=-K(1+o(1)),\\
 C_2&=-K\, (2p+\alpha+1)t^{-1}(1+o(1)),\\
 K&=\frac{\sin\pi(\eta-d)}{\pi}\alpha\Gamma(p+\alpha)t^{-p-\alpha-1}.
 \end{split}
\]
For example the constant for C_1 is obtained by subtracting Gamma(p+alpha+1) from p Gamma(p+alpha), and that for C_2 by subtracting (p+alpha)(p+alpha+1) Gamma(p+alpha) from p(p+1) Gamma(p+alpha). Both differences are nonzero uniformly as eta tends to zero. Since lambda*t>=4ell, the exact curvature identity yields C_0=-2lambda*K(1+o(1)). Thus H<0 and H'>0 on the whole window. Here H' is the fixed-parameter time derivative
\[
 H'=A e^{\lambda t} V,\qquad
 V=\lambda C_0-C_1=(2\lambda^2-1)C_1-\lambda C_2=K(1+o(1)).
\]

For use in the next section, a dot denotes differentiation along d(eta,t) at fixed eta. The bound on d_t and the moment integral bounds give
\[
 |\dot J_k|=O(t^{-p-k-1}),\quad
 |\dot r|=O(t^{-\alpha-1}),\quad
 \left|\frac{d}{dt}\log\sin\pi(\eta-d)\right|=O(t^{-\alpha-1}).
\]
Substitute into the exact expression for C_j to obtain |\dot C_j|=O(K/t^j) for j=1,2 (equivalently O(eta*t^(-p-alpha-j-1))). The exact curvature identity then gives |\dot C_0|=O(lambda*K/t) and |\dot V|=O(K/t). No bound on a derivative of a little-o term is presumed.

### 2.3. Amplitude matching and phase quantization

Define the positive amplitude on the curvature-zero graph by
\[
 M(\eta,t)=\sqrt{H^2+(H'/\omega)^2}
     =A e^{\lambda t}\sqrt{C_0^2+V^2/\omega^2}.
\]
The uniform estimates above give M=A e^(lambda*t) K/omega*(1+o(1)) and (partial_t log M) along the graph equals lambda+O(1/t)>0 throughout the window for all sufficiently small eta. Indeed differentiation of the squared quantity uses the exact dot bounds, with denominator comparable to K^2. At t=j*ell/lambda, j=4 or 6, log M=(j-5)ell-4log ell+O(1), because p+alpha+1=4-eta-d, lambda~pi*eta/4, and (eta+d)log t tends to zero. Hence the amplitude increases from a value tending to zero to a value tending to infinity. For every m in [9/10,1] there is exactly one t=t_m(eta) in the window with M=m; this root varies continuously in eta and m (also locally differentiably in t via its strict derivative).

At m=1, taking logarithms of the expression for M gives
\[
 \lambda t_*=\ell+(p+\alpha+1)\log t_*-\log4+o(1),
\]
since A*alpha*Gamma(p+alpha)/omega tends to 4. First this yields lambda*t_*~5ell, then log t_*=ell+log ell+log(20/pi)+o(1), proving the sharpened scale stated in the theorem.

For any m in [9/10,1], let psi_m(eta)=arccos(-H) in (0,pi/2) at the amplitude-matched point (H<0 and |H|=O(lambda*m)). Put phi=(1-beta)theta and
\[
 g_m(\eta)=\omega t_m(\eta)+\phi-\psi_m(\eta).
\]
This is continuous, and g_1 tends to infinity as eta tends to zero, since t_* tends to infinity while all phase corrections remain bounded. Choose any fixed sufficiently small eta_hi and any integer n with 2*pi*n>g_1(eta_hi); choose eta_lo<eta_hi with g_1(eta_lo)>2*pi*n. By the intermediate value theorem there exists eta_n in that interval such that g_1(eta_n)=2*pi*n. At this point
\[
 c=-H,\qquad c'=-\omega\sin\psi_1=-H',
\]
because M=1 and H'>0. Hence G=G'=0, Q=0 gives G''=0, and G'''=Q'>0 by the strict signed-curvature integrating-factor derivative. Thus the zero has exact multiplicity three, preserved by the smooth nonvanishing factor and change of variable z=-t^alpha. Since c>0 it is an interior positive-cosine-cell zero, and it lies in a full cell for large n.

For any choice of eta_n in (0,eta_hi] solving the phase equation, eta_n tends to zero as n tends to infinity: g_1 is bounded on every compact subinterval separated from zero. Then phi tends to -pi/2, psi_1 tends to pi/2, and (1-omega)t_*=O(eta^2*ell/eta)=o(1), which yields t_n=(2n+1)*pi+o(1). Combining this with lambda*t_*~5ell gives eta_n*n/log(1/eta_n) tending to 10/pi^2. Inverting the elementary relation (log(1/eta_n)~log n) gives eta_n~(10/pi^2)log n/n. Finally d~2eta/t^2, since t^eta tends to one, giving the asserted d_n constant and the negative-argument zero magnitude.

### 2.4. Three distinct simple roots

Keep the strict endpoint phase brackets eta_lo,eta_hi for a fixed sufficiently large n. For m below but close to 1 they remain strict by continuity, so g_m=2*pi*n has a solution in the same compact interval. Take a sequence m increasing to 1 and a convergent subsequence of those solutions. The limiting pair is an amplitude-one phase match and hence a triple root as above. At each m<1 match we still have G=0 and Q=0, so G''=0, but
\[
 G'=H'-\omega\sqrt{1-H^2}<0,
\]
because H'>0 and H^2+(H'/omega)^2=m^2<1. At the limiting triple root, G'''=Q'>0, so for a sufficiently small fixed r>0 the signs at t_*-r and t_*+r are strictly negative and positive, respectively. All four points can be restricted to the same full cosine cell. These outer signs persist for parameters in the convergent subsequence; the negative derivative at the central zero gives a strictly positive value immediately to its left and strictly negative immediately to its right. The intermediate value theorem gives one more root on either side. The three roots are distinct; by the earlier lobe bound counted with multiplicity, each is simple and there are exactly three interior roots of that cell.

This proves actual sharpness, not merely a formal possibility. It does not assert uniqueness of the quantized parameter pairs, nor a complete classification of all triple-root loci.

## 3. Evidence and literature

The pole-cut identity is established from the defining series and slit-plane Laplace resolvent in the cited pinned proofs. All existence/asymptotics in Section 2 are analytic, with no numerical step needed. Numerical diagnostic and scoped algebraic Lean replay will be separate supporting evidence, not premises of this theorem. Initial literature screening on 2026-12-15 found Hanneken–Achar–Vaught's 2013 phase diagram (DOI 10.1155/2013/421685), Eloe–Li's 2025 first-root results, and CDH/Diethelm–Usman first-zero work; none in this bounded search stated this triple-root family. This is not an exhaustive external-priority certificate; independent mathematics and priority review are requested. No new original-problem count.
