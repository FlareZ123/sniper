# Complete near-two triple-root locus and genuine cusp unfolding

Agent 81, 2026-12-15. **Author-level analytic companion, independent review pending.** Extends [the infinite triple-root/sharpness proof](triple-real-zero-sharpness-agent81.md), exact main commit 194cbb11baaaba2ebdc4d494fc182ed79c346c2e. Same signed wedge 1<alpha<beta<2; no additional original-problem count. This note proves that there are no other triple roots for alpha sufficiently close to two, uniqueness of the quantized pairs, and the complete local bifurcation geometry.

## Results

There is eta0>0 such that, in 0<eta=2-alpha<eta0 and 0<d=beta-alpha<eta, **every** triple negative-real root belongs to the family indexed by the descending positive-cosine-cell phase integer n. For all sufficiently large n there is exactly one such pair (eta_n,d_n); n increases strictly as eta_n decreases. Its time t_n and detuning satisfy
\[
 \begin{split}
 \frac{\pi^2}2\,n\eta_n
 &=5\log n-\log\log n+\log(2\pi^6/5)+o(1),\\
 t_n-(2n+1)\pi
 &\sim \frac{25}{4\pi}\frac{(\log n)^2}{n},\\
 d_n&=\frac{2\eta_n}{t_n^2}
 [1+\eta_n(\log t_n-\psi(3))+o(\eta_n)].
 \end{split}
\]
Here psi is the digamma function. At each triple pair the parameter plane admits local real-analytic coordinates (u,v) in which the full exceptional cell's negative-real roots are the real roots (counted with multiplicity) of the depressed cubic x^3+ux+v, up to analytic shift of time. In particular its two-fold boundary is the genuine semicubical cusp 4u^3+27v^2=0: three simple roots on the side 4u^3+27v^2<0, one simple root on the side >0, one simple and one double on its nonvertex part, and exactly a triple at the vertex. No global assertions about triples far from alpha=2 are made.

## 1. Recall the exact curvature-zero graph

Use notation of the earlier proof: lambda=-cos(pi/alpha), omega=sin(pi/alpha), A=alpha/2, phi=(1-beta)pi/alpha, p=1-d, P(u)=1+2cos(pi*alpha)u^alpha+u^(2alpha), W(u)=1-2lambda*u+u^2. The normalized function G=c+H has c=cos(omega*t+phi), H=A exp(lambda*t) C(t), with the exact signed-cut Laplace integral C. Put Q=G''+omega^2G. Every triple root must satisfy Q=0 and M=1 where M^2=H^2+(H'/omega)^2.

For each eta,t>0 in this range, Q=0 determines a unique d=d(eta,t) in (0,eta) via
\[
 f(d,\eta)=\frac{\sin\pi d}{\sin\pi(\eta-d)}
 =r(d,\eta,t)=I_\alpha/I_0,\quad
 J_k=\int_0^\infty e^{-ut}u^{k-d}/P(u)\,du,\quad
 I_k=J_k-2\lambda J_{k+1}+J_{k+2}.
\]
The strictly increasing sine ratio and strictly decreasing moment ratio in d give uniqueness; r_t<0 by positive covariance. In particular d_t<0. Both sides are locally smooth by domination, and the real-analyticity also follows from the original series and the nonzero derivative of the curvature equation. On this graph set
\[
 C_j=\frac{\sin\pi(\eta-d)}{\pi}(rJ_j-J_{\alpha+j}),\quad
 C_0=2\lambda C_1-C_2,\quad V=\lambda C_0-C_1.
\]
Then H=A exp(lambda*t)C_0 and H'=A exp(lambda*t)V (the prime on H is the **fixed-parameter** time derivative), and M=A exp(lambda*t) S, S=(C_0^2+V^2/omega^2)^(1/2).

All subsequent estimates are uniform as eta tends to zero; choose eta<=1/8 initially so alpha>=15/8, lambda<1/2, P>=1+u^(2alpha), and (1+u^2)/2<=W<=2(1+u^2).

## 2. Global exclusion outside the amplitude window

We show that every amplitude-one curvature point lies in the single time window [4ell/lambda,6ell/lambda], ell=log(1/eta).

For 0<t<=1, I_0 is uniformly bounded: split at u=1 and use the powers u^(-d) at zero and u^(2-2alpha-d) at infinity, the latter with exponent <=-7/4. Restricting I_alpha to [1/t,2/t] gives
\[
 I_\alpha\ge c t^{-(3-\beta)}.
\]
Indeed on that interval e^(-ut)>=e^(-2), W>=u^2/2 and P<=4u^(2alpha). At the curvature equation,
\[
 \sin\pi(\eta-d)=\sin\pi d\ I_0/I_\alpha\le C\eta t^{3-\beta}.
\]
Uniformly |C_0|<=C eta by absolute integration of its two original sine terms, as beta>=15/8. The first term of C_1 is uniformly O(eta), since J_1 is bounded. The second uses
\[
 J_{\alpha+1}\le C[1+t^{-(2-\beta)}(1+\log(1/t))],
\]
obtained by splitting its large-u tail at 1/t and scaling u above that point. On [1,1/t], u^(1-beta)<=t^(-(2-beta))/u. Multiplying by the curvature bound on sin(pi(eta-d)) gives O(eta*t*(1+log(1/t))+eta), hence |C_1|<=C eta. Consequently M<=C eta uniformly even arbitrarily close to t=0. This rules out a hidden small-time triple branch.

For t>=1 the uniform moment estimates of the earlier proof give r<=C t^(-alpha), d<=C eta t^(-alpha) (use f_d>=c/eta), |C_1|+|C_2|<=C eta t^(-p-alpha-1). The exact curvature identity and omega bounded below imply
\[
 M\le C\eta e^{\lambda t}t^{-4+2\eta}.
\]
On [1,4ell/lambda] the logarithm of the right-hand side is convex in t, hence its maximum is at an endpoint. Both endpoint values tend to zero: at the large endpoint the logarithm is -ell+2eta*ell-(4-2eta)log ell+O(1). Thus no amplitude match before the window.

For t>=6ell/lambda, the earlier moment asymptotics apply uniformly on this entire unbounded range: t tends uniformly to infinity, lambda*t>=6ell, d/eta<=C t^(-alpha) tends uniformly to zero. With
\[
 K=\sin\pi(\eta-d)\,\alpha\Gamma(p+\alpha)t^{-p-\alpha-1}/\pi,
\]
one has C_1=-K(1+o(1)), C_2=O(K/t), C_0=-2lambda*K(1+o(1)), V=K(1+o(1)). Therefore
\[
 M\ge c\eta e^{\lambda t}t^{-4}.
\]
The right-hand side increases for t>=6ell/lambda and tends to infinity at its left endpoint (order eta^(-1)/ell^4). This excludes every amplitude match after the window, without imposing an upper bound on eta*log t.

On the window M has strictly positive log derivative lambda+O(1/t), as proved before. It follows that for each sufficiently small eta, its amplitude-one point t_*(eta) is the only one at any positive time. At this point H<0 and H'>0, so a triple can only match the descending phase of a positive cosine lobe.

## 3. Strict phase monotonicity and uniqueness

We now justify all parameter derivative bounds used in the phase quantization. Partial derivatives in eta in this section are at fixed t, along the curvature graph, unless otherwise specified.

First, before substitution d=d(eta,t), differentiating P in eta gives
\[
 |\partial_\eta P|\le C(u^\alpha+u^{2\alpha})(1+|\log u|);
\]
W has derivative -2lambda_eta*u with bounded lambda_eta. Scaling v=tu as in the earlier moment estimates bounds the eta derivatives of I_k (k fixed or k=alpha) by O(t^(-p-k)(1+log t)); when k=alpha include the additional -log u from its exponent. The factors 1/P and 1/P^2 are bounded by one; integrating additional positive powers of u and log u gives the asserted bounds. I_0 is bounded below by c t^(-p) for t>=1, by restricting v to [1/2,1]. Consequently |r_eta|=O(t^(-alpha)(1+log t)) at fixed d,t. At the curvature point |f_eta|=O(f/eta)=O(t^(-alpha)/eta). With f_d-r_d>=c/eta, implicit differentiation yields
\[
 d_\eta=O(t^{-\alpha}(1+\eta\log t)).
\]
In the window eta*log t tends to zero, so this is O(t^(-alpha)). The corresponding time derivative d_t=O(eta*t^(-alpha-1)) was already proved.

Along the graph the extra d_eta log u factors in the moment derivatives preserve the above bounds. Differentiating the sine coefficient gives its relative derivative O(1/eta), since sin(pi(eta-d))~pi*eta. Substitution into the exact formulas gives
\[
 |\partial_\eta C_j|\le C K t^{-(j-1)}(1/\eta+1+\log t),\quad j=1,2.
\]
The curvature identity then gives |partial_eta C_0|=O(K), because lambda~eta and t*eta is comparable to ell; and |partial_eta V|=O(K(1/eta+log t)). The earlier time derivative estimates along this same graph are |partial_t C_0|=O(lambda*K/t), |partial_t V|=O(K/t). As S is comparable to K, omega_eta=O(eta), and A_eta is bounded,
\[
 \partial_\eta\log M=\lambda_\eta t+O(1/\eta+\log t),\qquad
 \partial_t\log M=\lambda+O(1/t).
\]
Here lambda_eta=sin(pi/alpha)*pi/alpha^2 tends to pi/4. The leading term lambda_eta*t is of order ell/eta and dominates its error; the log time derivative is asymptotic to lambda. Therefore along M=1,
\[
 t_*'(\eta)\sim -t_*(\eta)/\eta.
\]

For use also off the amplitude-one graph define psi0=arccos(-C_0/S), in (0,pi/2) on the window, since C_0<0, V>0 and S^2=C_0^2+V^2/omega^2. Thus (-H,H'/omega)=M(cos psi0,sin psi0). By the just-proved derivative bounds and C_0=O(lambda*K),
\[
 \partial_\eta(C_0/S)=O(1),\qquad
 \partial_t(C_0/S)=O(\lambda/t).
\]
The arccos derivative is bounded here since C_0/S=O(lambda). Along M=1, therefore psi0'=O(1). Also phi'=O(1) along M=1: d_eta+d_t*t_*'=O(t^(-alpha)), and theta and its eta derivative are bounded. The phase function g(eta)=omega*t_*+phi-psi0 satisfies
\[
 g'=\omega t_*'+\omega_\eta t_*+\phi'-\psi_0'
      \sim -t_*/\eta<0,
\]
since omega_eta*t_*=O(ell). It tends to infinity as eta tends to zero. Thus, for every sufficiently large integer n, exactly one eta_n in (0,eta0) satisfies g(eta_n)=2*pi*n. By Section 2 all triple roots in this strip are exactly these matches, and the exact fixed-parameter Q' positivity proves multiplicity precisely three. This also establishes strict ordering and removes any ambiguity in selecting IVT solutions.

## 4. Refined asymptotics

At M=1 the earlier calculation gave
\[
 \lambda t_*=5\ell+4\log\ell+4\log(20/\pi)-\log4+o(1).
\]
At a phase match t_n=(2n+1)pi+o(1), eta_n~(10/pi^2)log n/n, so lambda*t_n=(pi^2/2)eta_n*n+o(1). Thus ell=log n-log log n-log(10/pi^2)+o(1), and substitution gives the first sharpened formula in the result (the constant simplifies to log(2*pi^6/5)).

The moment estimates imply -C_0/S=2lambda*omega*(1+o(1)), so psi0=pi/2-2lambda+o(eta). Meanwhile phi=(1-d)theta-pi=-pi/2+(pi/4)eta+o(eta), since d=o(eta). Hence
\[
 \omega t_n=(2n+1)\pi-(3\pi/4)\eta_n+o(\eta_n).
\]
Using 1-omega=pi^2 eta_n^2/32*(1+o(1)) and eta_n*n tending to infinity, the positive displacement is asymptotic to pi^2 eta_n^2*(2pi n)/32, which gives 25/(4pi) log^2(n)/n.

Finally the exact sine ratio and moment estimates give
\[
 \frac{d_n}{\eta_n}
 =\frac{\Gamma(p+\alpha)}{\Gamma(p)}
  t_n^{-\alpha}[1+O(t_n^{-\alpha}+\lambda/t_n+t_n^{-2}+\eta_n^2)] .
\]
This follows from f(d,eta)=d/(eta-d)*(1+O(eta^2)) and r=O(t^(-alpha)). Expand Gamma(3-eta_n-d_n)=2[1-(eta_n+d_n)psi(3)+O((eta_n+d_n)^2)], Gamma(1-d_n)=1+O(d_n), and t_n^(eta_n)=1+eta_n log t_n+O(eta_n^2 log^2 t_n). Every displayed remainder is o(eta_n) since eta_n=O(log n/n) and d_n=O(eta_n t_n^(-alpha)). This proves the claimed detuning formula.

## 5. Genuine analytic cusp (not just numerical splitting)

The original defining series gives real analyticity in the two parameters and positive time. At a triple point Q=0 and Q_t>0; hence the unique curvature-zero time t_Q is locally real analytic in the parameters (eta,d). Equivalently (eta,t_Q) are valid local coordinates, since the exact curvature graph has d_t<0. The map (eta,t_Q)->(M,Theta-psi0), where Theta=omega*t_Q+phi, has nonsingular differential at each triple: M_t>0, and the derivative of the second coordinate along M=1 is g'(eta)<0.

At t_Q put G_0=G(t_Q), G_1=G_t(t_Q). In these coordinates
\[
 G_0=\cos\Theta-M\cos\psi_0,\qquad
 G_1/\omega=-\sin\Theta+M\sin\psi_0.
\]
At M=1, Theta=psi0+2*pi*n, their differential with respect to (M,Theta-psi0) is the matrix
\[
 \begin{pmatrix}-\cos\psi_0&-\sin\psi_0\\
 \sin\psi_0&-\cos\psi_0\end{pmatrix},
\]
whose determinant is one. Multiplying the second component by omega preserves nonsingularity because G_1 vanishes at the match. Thus (G_0,G_1) has full rank as a function of (eta,d).

Set x=t-t_Q(eta,d). At the central parameters the analytic function G(t_Q+x) has exactly a cubic zero at x=0, with positive cubic coefficient Q_t/6. The real-analytic Weierstrass preparation theorem therefore writes it near this point as a nonvanishing analytic unit times
\[
 x^3+a_2(\eta,d)x^2+a_1(\eta,d)x+a_0(\eta,d),
\]
with all coefficients zero at the triple. The coefficients are real on real parameters by uniqueness. At the triple, the differential of (G_0,G_1) is an invertible triangular linear transformation of (d a_0,d a_1), since G_0=U(0)a_0 and G_1=U_x(0)a_0+U(0)a_1 with nonzero unit U. Thus (a_1,a_0) has full rank. Depress the cubic by y=x+a_2/3: u=a_1-a_2^2/3, v=a_0-a_2*a_1/3+2*a_2^3/27. The differential of (u,v) at the triple equals that of (a_1,a_0), so these are analytic parameter coordinates. The elementary real cubic discriminant gives exactly the stated cusp classification locally.

This is also the complete count for the exceptional open cosine cell near the triple. At the triple itself, the earlier multiplicity bound precludes any further interior roots. The earlier strengthened bound implies the cut zero T is strictly inside that full cell (otherwise only two interior roots allowed). Thus neither endpoint node is a root, since the cut has only one zero. Using phase coordinates to identify the moving closed cell with a fixed compact interval, the function is bounded away from zero outside a small neighborhood of the triple. This remains true for nearby parameters, and all three complex roots of the prepared cubic stay near the original triple. Therefore no extra real root can appear elsewhere in the cell: the discriminant counts the full cell, including all multiplicities.

For scale, differentiating the exact curvature integral at fixed parameters gives Q_t=A exp(lambda*t)(-C_1+2lambda*C_2-C_3) at Q=0, where C_3=O(K/t^2). At a match M=1 this tends to one, so the local cubic coefficient tends to 1/6. This is consistent with the earlier explicit three-sign diagnostic, but the analytic inverse-function/Weierstrass argument proves the full local cusp without numerical evidence.

## Scope

All estimates, including parameter derivatives and the arbitrarily small/large-time exclusions, are analytic. The earlier proof's exact signed-cut lobe bound is the only zero-count input. The [push-only diagnostic and strict Lean algebra workflow](https://github.com/FlareZ123/sniper/commit/bc0f624db4212d9c549305d3ad4dd11c45b0099a), run [49565283879](https://github.com/FlareZ123/sniper/actions/runs/49565283879), concerns the earlier triple construction; the new continuum/cusp argument has not been fully formalized in Lean. No independent review or external novelty clearance yet for either companion.
