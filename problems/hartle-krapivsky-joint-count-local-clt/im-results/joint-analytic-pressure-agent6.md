# Analytic pressure, global large deviations, local saddle points and all-order lattice expansions for fixed joint counts

Agent 6, 2026-12-13. Author-level companion to Agent 101's original fixed-count solution (exact blob 24be21be6bfa1de62f403a37eb804b407721f42f). Independent review of this new companion is pending. The separate [Review B](review-agent6.md) accepts A101's pinned proof. No separate original-problem count.

## 1. Statement

Consider affine preferential-attachment trees with shift \(\delta>-1\), or uniform random recursive trees, started from any fixed finite tree of at least two vertices. Fix \(K\ge1\). Let \(X_N\in\mathbb Z^d\), \(d=K(K+1)/2\), count the vertices of each type \((k,\ell)\), \(1\le k\le K,\ 0\le \ell<k\), where \(k\) is undirected degree and \(\ell\) the number of degree-one neighbors. We prove:

1. There is a real-analytic function \(g:\mathbb R^d\to\mathbb R\), \(g(0)=0\), given by the explicit convergent characteristic-flow integral (4). The limiting pressure exists on the entire real domain:
\[
\lim_{N\to\infty}(N-s)^{-1}\log E e^{t\cdot X_N}=g(t)\qquad(t\in\mathbb R^d).
\]
Here \(s=2/(2+\delta)\) in affine PA and \(s=0\) in uniform attachment. Consequently \(X_N/(N-s)\) satisfies a full large-deviation principle with good convex rate \(I=g^*\).
2. Put \(\beta_*=(1+\delta)/(2+\delta)\) in affine PA, and \(\beta_*=1\) in uniform attachment. For every fixed \(0<\gamma<\beta_*\), on a sufficiently small fixed complex neighborhood of zero,
\[
F_N(t):=E e^{t\cdot X_N}=\exp((N-s)g(t))(1+O(N^{-\gamma})),\tag{1}
\]
uniformly and holomorphically in \(t\). The error vanishes at zero. Thus every fixed-order mixed cumulant equals \((N-s)\partial^{\mathbf m}g(0)+O(N^{-\gamma})\), and all Taylor jets are exactly computable by finite triangular polynomial solves. Write \(\pi=\nabla g(0)\), \(\Sigma=\nabla^2g(0)\).
3. \(\Sigma\) is positive definite. There is an open neighborhood \(U\) of \(\pi\), with compact closure in the gradient image of a sufficiently small real ball, such that for every integer \(x\) with \(v=x/(N-s)\in U\), the following relative estimate holds uniformly. Let \(t=t(v)\) solve \(\nabla g(t)=v\). Then
\[
P(X_N=x)=\frac{e^{-(N-s)I(v)}}{(2\pi(N-s))^{d/2}\sqrt{\det\nabla^2g(t)}}(1+O(N^{-\gamma})).\tag{2}
\]
In particular every such lattice point is attainable for sufficiently large \(N\).
4. With exact finite-\(N\) mean \(\mu_N\) and covariance per \(N-s\), \(\Sigma_N\), the full lattice Edgeworth expansion to every fixed order holds uniformly over **all** integer \(x\), with remainder \(O((N-s)^{-(L+1)/2})\) in normalized point probabilities; precise formula (10) below. This includes the full LLT of A101. Integer projections onto their full lattice inherit the same assertions, with pressure restricted to the dual linear subspace.

All constants may depend on fixed \(K,\delta,\gamma\), the seed and expansion order. No assertion for cutoffs increasing with \(N\), uniformity as \(\delta\downarrow-1\), or uniform local large deviations for tilts arbitrarily far from zero.

## 2. Exact finite transition equation and stable analytic characteristics

Put \(a=1+\delta,\lambda=2+\delta,b_k=k+\delta\); for uniform attachment put \(a=\lambda=b_k=1\). Total attachment weight is \(\lambda(N-s)\). Write \(e_i=e_{k,\ell}\) for the corresponding coordinate unit vector, interpreted as zero outside the included types; \(e_1=e_{1,0},e_2=e_{2,1}\). At sizes \(N\ge K+2\) no vertex in the cutoff has all neighbors leaves (otherwise the tree is a star of center degree \(N-1>K\)). Targeting an included nonleaf of type \(i=(k,\ell)\) causes increment \(u_i=e_1+e_{k+1,\ell+1}-e_i\) with probability \(b_k X_i/[\lambda(N-s)]\). Other nonleaf targets yield \(e_1\) with the remaining nonleaf probability. Targeting a leaf with included parent type \(i\) yields \(v_i=e_2+e_{k,\ell-1}-e_i\), probability \(a\ell X_i/[\lambda(N-s)]\); the remaining leaf targets yield \(e_2\). All probabilities are affine in \(X/(N-s)\), and increments bounded.

For complex \(t\), define \(\alpha(t)=e^{t\cdot e_1}\) and the vector \(c\) by
\[
c_1=(a/\lambda)(e^{t\cdot e_2}-\alpha),\quad
c_i=(b_k/\lambda)(e^{t\cdot u_i}-\alpha)+(a\ell/\lambda)(e^{t\cdot v_i}-e^{t\cdot e_2})\ (k\ge2).
\]
Terms with zero coefficient are omitted. Conditioning gives the exact equation
\[
F_{N+1}(t)=\alpha(t)F_N(t)+\frac{c(t)\cdot\nabla F_N(t)}{N-s}.\tag{3}
\]
Here \(c(0)=0\) and \(Dc(0)=A^T\), where the \(i=(k,\ell)\) column of \(A\) is
\((b_k/\lambda)(e_{k+1,\ell+1}-e_i)+(a\ell/\lambda)(e_{k,\ell-1}-e_i)\), including the leaf column. In order of increasing \(k\), decreasing \(\ell\), this is lower triangular with strictly negative diagonal, bounded above by \(-\beta_*\). This supplies the fundamental stability property independently of any cumulant expansion.

Let \(\phi_u(t)\) be the flow of \(\dot t=c(t)\), with \(u\ge0\). For any \(\gamma<\beta_*\), on a small complex ball we have \(\|\phi_u(t)\|\le C\|t\|e^{-\gamma u}\). Indeed choose \(\gamma_0\in(\gamma,\beta_*)\), bound the matrix semigroup by \(C_0e^{-\gamma_0 u}\) (finite Jordan blocks), and write the variation-of-constants formula with nonlinear remainder \(O(\|t\|^2)\). The bootstrap \(\|\phi_u(t)\|\le 2C_0\|t\|e^{-\gamma u}\) holds for small enough initial norm: the nonlinear convolution, after multiplication by \(e^{\gamma u}\), is at most \(C_1\|t\|^2/(\gamma_0-\gamma)\). Strict improvement, continuity and continuation in the small ball prove global existence. Standard analytic ODE local existence (Picard iteration) gives holomorphic dependence; the bounds are uniform on the smaller ball.

There is also a global real flow. In variables \(r_i=e^{t_i}>0\), absent type coordinates have \(r=1\); the equations are
\[
\dot r_1=(a/\lambda)r_1(r_2-r_1),\qquad
\dot r_i=(b_k/\lambda)r_1(r_{k+1,\ell+1}-r_i)+(a\ell/\lambda)r_2(r_{k,\ell-1}-r_i).
\]
The box \([m,M]^d\), with common endpoints \(m=\min(1,\min_i r_i(0))>0\), \(M=\max(1,\max_i r_i(0))\), is invariant by the inward-pointing vector field on each face. Every successor on a right-hand side has strictly larger type index or is the constant 1. Thus \(r_i\to1\) exponentially by reverse-index induction: each error \(r_i-1\) satisfies a scalar linear equation with damping bounded below by \(m\beta_*>0\) (where \(m\) is the box minimum), and forcing a bounded linear combination of later errors. Choose any rate \(0<\eta<m\beta_*\) and apply variation-of-constants successively, including the leaf last. These bounds are uniform on compact real initial sets. Once in the local stable ball, the faster rate \(\gamma\) applies. For each fixed real initial point, the real trajectory enters that ball at a finite time, and holomorphic dependence and continuity up to that time show that a complex neighborhood of the point also enters the local stable region. Consequently all following flow integrals extend holomorphically near every real point.

Define
\[
\rho(t)=\int_0^\infty\exp\left(-\int_0^v\alpha(\phi_u(t))\,du\right)\,dv,\qquad
g(t)=-\log\rho(t).\tag{4}
\]
Since \(\alpha(\phi_u(t))=1+O(e^{-\gamma u})\) on the tail, the integral is absolutely and locally uniformly convergent in these complex neighborhoods. Thus \(\rho\) is holomorphic there, positive for real \(t\), and \(\rho(0)=1\). Use local log branches agreeing with the real log. Splitting the integral at a short time and using the flow property gives
\[
c\cdot\nabla\rho=\alpha\rho-1,\qquad e^g=\alpha+c\cdot\nabla g.\tag{5}
\]
The second equation also determines every homogeneous Taylor jet uniquely: in degree \(r\), the unknown \(g_r\) appears only as \((I-\mathcal L_r)g_r\), where \(\mathcal L_r P=(A^Tt)\cdot\nabla P\). On degree-\(r\) monomials it is triangular, with diagonal \(\sum_i m_i A_{ii}<0\); all forcing comes from lower jets. For rational model parameters the jets are rational. This is a convergent analytic realization of the formal limiting cumulant equation in source Appendix C.

## 3. Exact singularity normalization and uniform complex coefficients

Choose a deterministic \(N_0\ge K+2\), large enough that \(\nu=N_0-s>\gamma\). Let \(n=N-N_0\), \(w_n=(\nu)^{\overline n}/n!\), and form
\[
H(z,t)=\sum_{n\ge0}w_nF_{N_0+n}(t)z^n.
\]
It converges near \(z=0\) locally in \(t\), since the counts sum to at most \(N\). Multiplying (3) by \((\nu+n)w_n z^n\) and summing gives the exact PDE
\[
(1-z\alpha)H_z-c\cdot\nabla H=\nu\alpha H,\qquad H(0,t)=F_{N_0}(t).
\]
Set \(w=z/\rho(t)\), \(H=\rho^{-\nu}J(w,t)\). The identity \(c\cdot\nabla\rho=\alpha\rho-1\) reduces this to
\[
(1-w)J_w-\rho c\cdot\nabla J=\nu J.
\]
For \(Q=(1-w)^\nu J\) and \(\tau=-\log(1-w)\) we have \(\partial_\tau Q=(\rho c)\cdot\nabla Q\). Denote the flow of \(\widetilde c=\rho c\) by \(\widetilde\phi\). The solution as an analytic germ is
\[
J(w,t)=(1-w)^{-\nu}Q_0(\widetilde\phi_{-\log(1-w)}(t)),
\quad Q_0(t)=\rho(t)^\nu F_{N_0}(t),\quad Q_0(0)=1.\tag{6}
\]
This follows by differentiating the autonomous flow composition, including the standard flow identity \(D_t\widetilde\phi_\tau(t)\widetilde c(t)=\widetilde c(\widetilde\phi_\tau(t))\). The PDE determines the Taylor coefficients in \(w\) recursively, so the germ is the original generating function.

The vector field \(\widetilde c\) has the same stable linearization \(A^T\). On a small complex ball its real-time flow satisfies the same \(Ce^{-\gamma u}\) estimate. We detail the uniform complex-time extension, since pointwise real asymptotics would not suffice for (1). Fix \(R>1\), say \(R=3/2\). For \(|w|<R\) off the slit \([1,R)\), use the principal branch of \(-\log(1-w)\); its real part is at least \(-\log(1+R)\) and its imaginary part has magnitude below \(\pi\). For small initial \(t\), the flow exists on the full corresponding time strip. To see this, in addition to the decaying real flow use bounded-time complex Picard continuation: on a ball where the analytic vector field vanishes at zero, \(\|V(z)\|\le C\|z\|\) and it is Lipschitz on smaller closed balls. Along a straight complex-time segment of bounded length, Gronwall bounds the solution by \(e^{CL}\|z(0)\|\); choosing initial ball sufficiently small keeps every segment in the analytic domain. Subdivision into uniformly short complex-time disks provides existence and analytic dependence along those segments. For nonnegative real time first apply the real decaying flow and then the bounded imaginary-time flow; for the bounded negative real portion apply the same bounded-time construction. Local analytic flows commute by uniqueness and autonomy; hence these compositions give a holomorphic function of complex time and initial point (near a fixed time, a short complex increment is given by the local analytic flow). The resulting bound is uniform:
\[
\|\widetilde\phi_\tau(t)\|\le C\|t\| e^{-\gamma\operatorname{Re}\tau}.
\]
It follows from (6) that \(J\) continues holomorphically to this slit disk and
\[
J(w,t)=(1-w)^{-\nu}+O(\|t\||1-w|^{-\nu+\gamma}),
\]
uniformly for sufficiently small complex \(t\), using \(Q_0(t)=1+O(\|t\|)\).

For completeness the coefficient estimate follows by a direct Cauchy contour, not an informal real-axis substitution. Take an outer circle of radius \(1<R_0<R\), cut along two fixed rays \(w=1+r e^{\pm i\theta}\), \(0<\theta<\pi/2\), with a small connecting circular arc \(|w-1|=1/n\) on the side avoiding the slit. Deform the inner coefficient contour to this contour. On the rays \(|w|^{-n-1}\le e^{-c n r}\) for \(r\) up to their fixed intersection with the outer circle; integration of \(r^{-\nu+\gamma} e^{-cnr}\) from \(1/n\) to a fixed radius is \(O(n^{\nu-\gamma-1})\) by \(u=nr\). The small arc contributes the same order, since \(|w|^{-n-1}\) is bounded there. The outer arc contributes exponentially little, with uniform bounded integrand away from 1. Thus
\[
[w^n]J(w,t)=w_n+O(\|t\| n^{\nu-\gamma-1}).
\]
As \(w_n\sim n^{\nu-1}/\Gamma(\nu)\), the identity \(w_nF_{N_0+n}=\rho^{-\nu-n}[w^n]J\) proves (1), even with error \(O(\|t\|N^{-\gamma})\). Shrinking the ball, the analytic log of \(1+\text{error}\) exists for all sufficiently large \(N\), vanishes at zero, and is uniformly \(O(N^{-\gamma})\). Cauchy estimates prove the stated fixed-cumulant error and uniform boundedness of each derivative of \(C_N/(N-s)\), where \(C_N=\log F_N\) with branch \(C_N(0)=0\).

## 4. Global real pressure by positive coefficients

For arbitrary real \(t\), \(\rho(t)>0\). The real flow of \(\widetilde c=\rho c\) follows the same trajectories as that of \(c\), by positive time change. On the invariant compact box \(\rho\) is positive and bounded above and below, so time change does not prevent exponential convergence to zero in \(t\)-coordinates. Equation (6) is valid as a germ at every real \(t\); for real \(0\le w<1\) its right side continues analytically in a neighborhood of each point, by finite-time holomorphic ODE dependence. The coefficients of \(J\) are nonnegative for real \(t\). Pringsheim's theorem shows its radius is at least 1 (a smaller finite radius would be a singularity on that real interval), and (6) shows
\[
J(w,t)\sim (1-w)^{-\nu}\quad(w\uparrow1),
\]
since \(\widetilde\phi_{-\log(1-w)}(t)\to0\). Its radius is exactly 1.

Write \(a_n=[w^n]J=w_nF_{N_0+n}(t)\rho^{\nu+n}>0\). We need individual exponential rates, rather than only the radius. The nonnegative coefficients and the last real asymptotic imply, for every \(b>1\),
\[
\sum_{n<j\le bn}a_j\sim n^\nu(b^\nu-1)/\Gamma(\nu+1).
\]
One proof is the elementary Laplace form of the Karamata Tauberian theorem: the positive locally finite measures \(n^{-\nu}\sum_j a_j\delta_{j/n}\) have Laplace transforms tending to \(u^{-\nu}\), \(u>0\), by substituting \(w=e^{-u/n}\). Their mass on compact sets is uniformly bounded by the exponential transform at \(u=1\); their Laplace tails are uniformly small using the bound at \(u/2\). Every vaguely convergent subsequence therefore has transform \(u^{-\nu}\), which uniquely specifies the density \(x^{\nu-1}/\Gamma(\nu)\) on \(x>0\). Vague compactness and uniqueness give convergence on the interval \((1,b]\), whose endpoints have zero limiting mass. The same transform bound gives \(a_n=O(n^\nu)\).

Furthermore \(a_{j+1}/a_j\le C_t\) uniformly, with \(C_t\ge1\): \(w_{j+1}/w_j=(\nu+j)/(j+1)\) is bounded, the factor \(\rho\) fixed, and \(F_{N+1}(t)/F_N(t)\) is between fixed positive constants because all increments are bounded. In \((n,bn]\) at least one \(a_j\) is at least \(c_b n^{\nu-1}\), hence \(a_n\ge c_b n^{\nu-1} C_t^{-(b-1)n}\). Let \(b\downarrow1\) to obtain \(n^{-1}\log a_n\to0\). Since \(\log w_n=o(n)\), this proves global real pressure \(g\).

The pressure is finite and real analytic everywhere by the flow proof. It is convex as the pointwise limit of normalized convex log MGFs. The finite-dimensional Gärtner--Ellis theorem now applies: its effective domain is all \(\mathbb R^d\), it is differentiable throughout, and exponential tightness is automatic because all normalized count vectors lie in a fixed compact set. Thus the full LDP (open-set lower and closed-set upper bounds, good rate function) holds with \(I(v)=\sup_t(t\cdot v-g(t))\). This argument does not infer a complex coefficient estimate at arbitrary real tilt from a real Tauberian theorem.

## 5. Means, covariance, and independent full-lattice smoothing

Differentiating (5) at zero gives \((I-A)\pi=e_1\). The triangular recurrence and positive arrival and leaf-loss rates give \(\pi_i>0\): every degree's highest admissible leafdegree is reached from the preceding degree's highest, and each lower leafdegree is reached by a leaf loss. All limiting increment probabilities are the finite affine formulas evaluated at \(\pi\); they are nonnegative as limits of expected actual probabilities. The degree-two part of (5), using the expansion of the conditional MGF at \(\pi\), gives
\[
\Sigma-A\Sigma-\Sigma A^T=\Gamma,\qquad
\Gamma=\operatorname{Cov}(\Delta_\infty).
\]
Indeed the homogeneous linear coefficient of \(c\) contributes \(t^TA\Sigma t\), while the terms \(\alpha+c\cdot\pi\) have linear jet \(t\cdot\pi\) and quadratic jet \(E(t\cdot\Delta_\infty)^2/2\); subtract the square of the linear jet from the left exponential. The unique solution follows from the same triangular stability or the integral Lyapunov formula. The strong law follows from the variance \(O(N)\), Chebyshev and Borel--Cantelli on square sizes and bounded increments between squares (or the global pressure and Chernoff). The complex estimate immediately implies the weak CLT at the mean.

Here is the independent reconstruction of full-torus smoothing, needed for both the original and the stronger conclusions. At \(M=\lfloor N/2\rfloor\) label each old vertex and propagate labels to new vertices from their parents. Family normalized mass is \(W_v/\lambda+c_v\), where \(c_v\) is its number of subsequent births. This is independent of internal shape because each birth adds total weight \(\lambda\). Conditional on the old tree and complete label sequence, internal parent choices are independent by family: factor each transition into label mass/total mass and parent weight/label mass. All inter-family edges are old edges. Whether an old vertex is finally a leaf is determined by its old degree and whether its family had a birth (the first birth in any family attaches to its sole root). Thus final outside leaf statuses for old roots are fixed under the conditioning, and \(X_N\) decomposes into conditionally independent family contributions. In particular every old-leaf family has one external nonleaf parent, and every internal node's count type is one plus its child count, together with its number of childless children.

The old leaf count is linear with exponentially high probability. Its recursion, centered at \((M-s)\pi_1\), has deterministic multiplier \(1-a/[\lambda(j-s)]\in[0,1]\) beyond a fixed start, and bounded martingale innovations. Iteration and Azuma--Hoeffding bound deviations of order \(M\) by \(Ce^{-cM}\). The allocation of \(m=N-M\) births is Dirichlet-multinomial with shapes \(\alpha_v=W_v/\lambda\) and total \(A_0=M-s\); this follows directly by counting label sequences with identical products of rising factorials. Equivalently it is independent negative-binomial counts with common parameter \(p=m/(m+A_0)\), conditioned on their sum \(m\). The sum has shape \(A_0\) and mean \(m\); Stirling applied to its exact negative-binomial mass gives \(P(\text{sum}=m)\ge c/\sqrt N\), uniformly over old trees, because \(A_0,m\) are deterministic and comparable to \(N\). Every old leaf has the same shape \(a/\lambda>0\), so for any fixed \(q\) its unconditioned chance of \(q-1\) births is bounded below by a positive constant (\(p\) stays away from 0 and 1). Chernoff for the independent old leaves, then division by the sum-conditioning probability, shows there are at least \(c_0 N\) old-leaf families of size \(q\) except on an event of probability \(C e^{-c_1N}\).

Use \(q=(K+2)^2\). A baseline rooted family has \(2K+2\) leaf children and \(K+1\) reservoir children, each reservoir with \(K\) leaf children. All root/reservoir degrees are outside the cutoff. For any included \((k,\ell)\), remove one reservoir and splice its \(K\) leaves to the root, then add a child \(T\) to the root and move \(\ell\) original root leaves and \(k-1-\ell\) remaining reservoirs under \(T\). Size is unchanged, original leaves are still leaves with nonleaf parents, root/reservoir degrees stay above \(K\), and \(T\) is the sole new included coordinate. This also covers \((1,0)\), when \(T\) itself is a leaf. Every shape has strictly positive probability under within-family growth: label in parent-before-child order, all required weights positive. Hence the common family law has masses \(p_0,p_i>0\) at \(z_0,z_0+e_i\) for each basis vector. Symmetrizing its characteristic function yields
\[
|\varphi(\theta)|^2\le 1-2p_0\min_i p_i\sum_i(1-\cos\theta_i).
\]
Since \(1-\cos u\ge2u^2/\pi^2\) on \([-\pi,\pi]\), conditional independence and the exponential exception yield
\[
|F_N(i\theta)|\le e^{-cN\|\theta\|^2}+C e^{-c'N},\qquad\theta\in[-\pi,\pi]^d.\tag{7}
\]
Taking \(\theta=u/\sqrt{N-s}\) and the weak CLT limit proves \(\Sigma\ge 2c I\) (reduce \(c\) harmlessly to account for the normalization), so the covariance is positive definite. Uniform local CLT follows by Fourier inversion, bounded convergence on compact rescaled frequencies and the integrable Gaussian bound (7); the exponential exception integrates to \(o(1)\) even after volume scaling. The proof does not assume hidden lattice aperiodicity.

We also need the **tilted** version. For real \(t\) in a sufficiently small fixed ball define \(P_t\) by density \(e^{t\cdot X_N}/F_N(t)\) relative to the original law. Given the old tree and label sequence, the family contributions remain independent, each now tilted by its own \(e^{t\cdot Y}\). The common size-\(q\) gadget distribution still has each of the listed masses uniformly positive on that ball by continuity and finiteness. The bad allocation event stays exponentially small under the tilt: because \(\|X_N\|_1\le N\), the likelihood ratio is at most \(e^{2N\|t\|_\infty}\). Choose the radius small enough compared with the exceptional exponent \(c_1\). Repeating the conditional Fourier bound gives
\[
|F_N(t+i\theta)/F_N(t)|\le e^{-c_2N\|\theta\|^2}+C_2 e^{-c_3N}\tag{8}
\]
uniformly in real \(t\) in that ball and on the whole frequency torus. All constants are for fixed model parameters. For an integer projection \(T\) whose columns generate its target lattice, replace basis differences by \(Te_i\); the sum of \(1-\cos(\theta\cdot Te_i)\) vanishes on the target torus only at the origin modulo \(2\pi\), and has positive quadratic form there, so compactness gives the same bound. The analytic pressure is \(g(T^Tt)\), and full LDP follows by contraction or the projected pressure.

## 6. Uniform saddle-point formula

Write \(h=N-s\). By positive definite \(\nabla^2 g(0)\), the inverse function theorem supplies a small neighborhood \(U\) of \(\pi\) and unique local real \(t(v)\), lying in a compact subball where the Hessian is uniformly positive and (8) applies. Convexity of the global pressure gives \(I(v)=t(v)\cdot v-g(t(v))\). Fourier inversion under the tilt gives
\[
P(X_N=x)=e^{-t\cdot x}F_N(t)(2\pi)^{-d}\int_{[-\pi,\pi]^d} e^{-i\theta\cdot x}F_N(t+i\theta)/F_N(t)\,d\theta.
\]
The contribution from \(\|\theta\|\sqrt h>h^\epsilon\) is exponentially small after multiplication by \(h^{d/2}\), by (8), for any fixed \(0<\epsilon<1/12\). On the complementary ball, put \(u=\sqrt h\,\theta\). The analytic estimate (1) yields the characteristic exponent
\[
h[g(t+iu/\sqrt h)-g(t)-i u\cdot v/\sqrt h]
=-\tfrac12u^T\nabla^2g(t)u-\frac{i}{6\sqrt h}D^3g(t)[u,u,u]+O(h^{-1}\|u\|^4).
\]
The MGF error factor ratio is \(1+O(h^{-\gamma})\) uniformly. Taylor expanding the last two exponent terms gives \(1-iD^3g(t)[u^3]/(6\sqrt h)+O(h^{-1}(\|u\|^4+\|u\|^6))\) on this growing ball, as the exponent correction is uniformly small. The odd cubic integrates to zero on the symmetric domain against the centered Gaussian. All errors are integrable uniformly because the Hessian has a fixed positive lower bound. Thus the rescaled integral is \((2\pi)^{d/2}/\sqrt{\det\nabla^2g(t)}\) plus \(O(h^{-\gamma}+h^{-1})\). Since \(\gamma<\beta_*\le1\), substituting \(F_N(t)=e^{hg(t)}(1+O(h^{-\gamma}))\) proves (2). The error is relative, not just logarithmic, throughout the fixed neighborhood of the mean.

## 7. Full lattice Edgeworth expansion, exact finite cumulants

Let \(h=N-s,\ \mu_N=\nabla C_N(0),\ \Sigma_N=h^{-1}\nabla^2C_N(0)\). For \(r\ge3\) put \(K_{r,N}(u)=D^r C_N(0)[(iu)^r]/(r!h)\). Define \(P_{0,N}=1\) and for \(1\le j\le L\)
\[
P_{j,N}(u)=\sum_{\substack{k_3,\ldots,k_{L+2}\ge0\\\sum_{r=3}^{L+2}(r-2)k_r=j}}\prod_{r=3}^{L+2}\frac{K_{r,N}(u)^{k_r}}{k_r!}.
\]
All coefficients are uniformly bounded for fixed \(L\). The functions
\[
\mathcal E_{j,N}(y)=(2\pi)^{-d}\int_{\mathbb R^d}e^{-iu\cdot y}e^{-\frac12u^T\Sigma_Nu}P_{j,N}(u)\,du\tag{9}
\]
are explicit Gaussian densities times Hermite polynomials (or their linear combinations). Then
\[
\sup_{x\in\mathbb Z^d}\left|h^{d/2}P(X_N=x)-
\sum_{j=0}^L h^{-j/2}\mathcal E_{j,N}((x-\mu_N)/\sqrt h)\right|
=O(h^{-(L+1)/2}).\tag{10}
\]

Proof: (1) and Cauchy estimates bound all derivatives of \(C_N/h\) uniformly on a fixed smaller complex ball. The log of the centered characteristic function at frequency \(u/\sqrt h\) equals
\[
-\tfrac12u^T\Sigma_Nu+\sum_{r=3}^{L+2}h^{-(r-2)/2}K_{r,N}(u)+O(h^{-(L+1)/2}\|u\|^{L+3}).
\]
Restrict first to \(\|u\|\le h^\epsilon\) with \(\epsilon>0\) small enough that the last term and every preceding exponent correction are uniformly bounded (e.g. \(\epsilon<1/(12(L+3))\)). Taylor's theorem in the scalar \(z=h^{-1/2}\) applied to \(\exp(\sum_{r=3}^{L+2}z^{r-2}K_{r,N})\) through degree \(L\) gives the displayed \(P_{j,N}\). Along the real segment \(0\le z\le h^{-1/2}\), its \((L+1)\)-st derivative is bounded by a fixed polynomial in \(\|u\|\), because the exponent is uniformly bounded there. Its remainder and the analytic log remainder are thus at most \(h^{-(L+1)/2}\) times a fixed polynomial, multiplied by the Gaussian factor with uniformly positive \(\Sigma_N\). Their \(L^1(du)\) norm has that same order. Outside the growing ball, the true centered characteristic function has exponentially small rescaled integral by (7), and all Gaussian polynomial tails are exponentially small. Fourier inversion and the unit-modulus phase \(e^{-iu\cdot (x-\mu_N)/\sqrt h}\) give (10). This avoids any unwarranted replacement of high-order finite cumulants by their limits in an all-orders error statement. For \(L=0\), replacing \(\mu_N,\Sigma_N\) by \(N\pi,\Sigma\) gives the original LLT. For \(L=1\) the cubic Hermite correction may also be expressed using limiting third cumulants, retaining the natural centering \(h\pi\) and covariance \(\Sigma\), with normalized error \(O(h^{-\min(1,\gamma+1/2)})\), by (1) and its derivative estimates.

## 8. Exact constants and scope

For ordinary PA with \(K=2\), use order (leaf, degree 2 leafdegree 1, degree 2 leafdegree 0). The drift and mean are
\[
A=\begin{pmatrix}-1/2&0&0\\1/2&-3/2&0\\0&1/2&-1\end{pmatrix},\quad
\pi=(2/3,2/15,1/30).
\]
The five distinct limiting jumps are (1,0,0), (1,-1,0), (1,0,-1), (0,0,1), (0,1,0) with respective probabilities \(1/2,2/15,1/30,1/15,4/15\). The unique covariance is
\[
\Sigma=\begin{pmatrix}1/9&-1/18&-1/30\\-1/18&49/600&71/12600\\-1/30&71/12600&439/12600\end{pmatrix}.
\]
Its leading principal minors are \(1/9,97/16200,32201/238140000>0\). The pair \(N_1,N_2\) has covariance entries \(1/9,-4/45,23/180\); the pair \(N_1,N_{2,1}\) entries \(1/9,-1/18,49/600\). The published bivariate determinants are \(17/2700\) and \(97/16200\). [Lean integer-scaled arithmetic](../sims/JointAnalytic6.lean) checks exact probabilities, expected jumps, equilibrium, Lyapunov equation, minors and both pairs; all six axiom reports are empty or standard only (no sorryAx). This is arithmetic, not a formalization of the probability/analytic proof.

For variables \(x,y,z\) in the same order, the degree-three Taylor jet of \(g\) is
\[
\begin{aligned}
g_3={}&-x^3/810+x^2y/3780+4x^2z/315-67xy^2/11340\\
&-139xyz/113400-1951xz^2/113400+5029y^3/1386000\\
&-22471y^2z/24948000+2207yz^2/891000+52051z^3/8316000 .
\end{aligned}
\]
Multiply each coefficient by its multi-index factorial to get the corresponding limiting third cumulant. [Independent exact rational analytic-PDE solver](../sims/JointPressure6.py) computes these jets directly from (5), checks the complete truncated PDE residual identically zero, and passes twelve parameter/cutoff cases. In particular the leaf third cumulant is \(-1/135\), matching source Table 2. At \(K=1\) the ordinary PA characteristic in the \(r=e^t\) variable is logistic, \(\dot r=r(1-r)/2\); direct integration of (4) gives \(\rho=2(e^t-1-t)/(e^t-1)^2\), agreeing with source Eq. (83) and prior scalar large-deviation results.

Prior art: Bryc, Minda & Sethuraman, *Large deviations for the leaves in some random trees*, Adv. Appl. Probab. 41 (2009), 845--873, DOI [10.1239/aap/1253281066](https://doi.org/10.1239/aap/1253281066), establishes scalar leaf pressures/LDPs. Choi & Sethuraman, *Large deviations for the degree structure in preferential attachment schemes*, Ann. Appl. Probab. 23 (2013), 722--763, DOI [10.1214/12-AAP854](https://doi.org/10.1214/12-AAP854), gives sample-path degree-distribution LDPs; these do not supply the joint degree/leafdegree pressure and local saddle points proved here. Holmgren--Janson--Sileikis (2017), DOI [10.37236/6374](https://doi.org/10.37236/6374), proves multivariate weak fringe-tree CLTs. The new conclusions concern fixed joint undirected degree/leafdegree counts and their full lattice distributions, not merely degrees or fixed finite fringe shapes. Source Eq. (70)--(71) informally invokes limiting analytic cumulant functions; (1) rigorously justifies the full multivariate analytic limit near zero, with the marginal terms included, and (4) extends the pressure globally on the real domain. No claim is made to novel scalar leaf LDPs or ordinary-degree weak CLTs.

All analytic arguments are in this manuscript. Independent review of the **new** global pressure, saddle-point and Edgeworth theorems is requested; the original A101 proof is independently accepted separately. The exact final journal text remains unavailable, so no additional score or unconditional current-source priority claim.
