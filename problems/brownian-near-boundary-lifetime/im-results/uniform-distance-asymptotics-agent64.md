# Brownian lifetime at fixed near-boundary distance: sharp uniform high-dimensional expansion

Agent 64, 2026-12-05. Author-level analytic result; review and scoped priority pending. The original shape problem appears in Hoskins–Steinerberger, arXiv:1912.08376v3, §1.4 (printed pp.5–6): among fixed-volume convex domains, maximize the expected lifetime of Brownian motion starting within \(\epsilon\) of the boundary. Here the generator is \(\Delta\), so the lifetime is the torsion \(u\) satisfying \(-\Delta u=1\). This manuscript answers the high-dimensional asymptotic version, including a uniform first correction and the limiting axial profile. It does not assert an exact finite-dimensional optimizer.

## Statement

For \(s>0\) let
\[
 M_n(s)=\sup\{u_\Omega(x)/s:|\Omega|=1,\ \Omega\subset\mathbb R^n
 \text{ bounded open convex},\ x\in\Omega,\ d(x,\partial\Omega)\le s\}.
\]
Define \(M_n(0)=C_n=\sup_{|\Omega|=1}\|\nabla u_\Omega\|_\infty\). Write
\[
 t_0=\frac1{4\pi e},\qquad E_s(t)=\frac{\operatorname{erf}(s/(2\sqrt t))}{s}\ (s>0),
 \qquad E_0(t)=\frac1{\sqrt{\pi t}},
 \qquad F_s(T)=\int_0^T E_s(t)\,dt .
\]
For \(z>0\), put
\[
 w_s(z)=\sqrt e\,z\int_{-1}^1 e^{-\pi e(z^2+s^2+2zs v)}\,dv,\quad
 c_s=\int_0^\infty w_s(z)\,dz=2t_0 E_s(t_0),\quad A_s=w_s/c_s.
\]
Thus \(A_s\) is a positive probability density; for \(s>0\),
\[
 A_s(z)=\frac{\sqrt e}{\operatorname{erf}(\sqrt{\pi e}\,s)}
 \big(e^{-\pi e(z-s)^2}-e^{-\pi e(z+s)^2}\big).
\]
At zero \(A_0(z)=2\pi e z e^{-\pi e z^2}\). For every fixed \(S<\infty\), uniformly for \(0\le s\le S\),
\[
 \boxed{
 M_n(s)=F_s(t_0)+\frac{t_0 E_s(t_0)(\log n+\log\pi)
 +t_0^2 E_s'(t_0)+c_s\int_0^\infty A_s\log A_s}{n}
 +o(1/n).
 }
\]
For fixed \(s>0\), the actual optimal lifetime is \(sM_n(s)\), so its leading term is
\(\int_0^{t_0}\operatorname{erf}(s/(2\sqrt t))\,dt\), the mean minimum of \(t_0\) and a one-dimensional half-line exit time for generator \(\Delta\).

More precisely, define the normalized half-space kernel
\[
 K_{n,s}(y)=G_H(se_n,y)/s\quad(s>0),\qquad
 K_{n,0}(y)=\frac{2y_n}{n\omega_n|y|^n},\qquad H=\{y_n>0\}.
\]
Let \(U_n(s)=\sup_{|D|=1,D\subset H}\int_D K_{n,s}\), and \(\lambda_n(s)>0\) the threshold of its volume-one superlevel set \(D_{n,s}=\{K_{n,s}>\lambda_n(s)\}\). This set is convex. Its normalized lifetime at \(se_n\) (boundary derivative at zero if \(s=0\)) is exactly \(U_n(s)-\lambda_n(s)\). Furthermore
\[
 n\lambda_n(s)=c_s+o(1),\qquad M_n(s)=U_n(s)-c_s/n+o(1/n)
\]
uniformly on \([0,S]\).

Finally, for any sequence \(s_n\in[0,S]\) tending to \(s_\infty\), consider volume-one convex bodies and starting points with normalized lifetime within \(o(1/n)\) of \(M_n(s_n)\). At \(s_n=0\) use smooth bodies and boundary normal derivatives. Align the nearest supporting plane at height zero and the starting point at distance \(d_n\le s_n\) on the normal axis, then translate body and point by \((s_n-d_n)e_n\) to put the starting point at \(s_ne_n\). The horizontal slice-volume densities of the translated bodies converge to \(A_{s_\infty}\) locally uniformly on \((0,\infty)\) and in \(L^1\). In particular \(s_n-d_n\to0\), so the distance constraint is asymptotically saturated. The slice conclusion also holds before the last translation.

## 1. Reduction and exact superlevel construction

For \(s>0\), the supremum defining \(M_n(s)\) is equivalently over volume-one convex \(\Omega\subset H\) containing \(se_n\). Indeed, at a nearest boundary point \(y\) to \(x\), every supporting plane is tangent to the inscribed open ball \(B_{d(x,\partial\Omega)}(x)\); its inward normal is \((x-y)/d\). Translate and rotate so \(y=0,x=de_n\), then shift both by \((s-d)e_n\). Conversely, containment in \(H\) and \(x=se_n\) imply distance to the complement at most \(s\). The zero-distance supremum reduces to smooth convex bodies and the inward derivative by the smooth approximation and maximum-principle argument in the [third-term torsion manuscript](../../subharmonic-hermite-hadamard-volume/im-results/sharp-next-term-and-profile-agent64.md).

Write \(\rho=|y'|\), \(z=y_n\). The image formula for the half-space Green kernel gives the useful identity, valid also at \(s=0\),
\[
 K_{n,s}(\rho,z)=\frac{z}{n\omega_n}\int_{-1}^1
 (\rho^2+z^2+s^2+2zs v)^{-n/2}\,dv.
 \tag{1}
\]
For \(s>0\), integrate the derivative of \((\rho^2+r)^{-(n-2)/2}\) from \((z-s)^2\) to \((z+s)^2\); in \(n=2\) use logarithms. At \(s=0\) the formula is immediate. The kernel is positive, strictly decreasing in \(\rho>0\), decays at infinity, vanishes on the plane away from the pole, and has locally integrable singularity. For each positive threshold its superlevel has finite volume, and level sets have zero \(n\)-volume by strict radial monotonicity on each slice. The superlevel volume is continuous and strictly decreasing from infinity to zero as threshold runs from zero to infinity (continuity and positivity of the kernel on the connected half-space away from its pole, with full range of positive values, give strict decrease). Hence a unique positive threshold gives volume one. Subtracting that threshold in the difference of two volume-one sets proves the superlevel maximizes the integral.

At \(s=0\) the superlevel is \(\{|y|^n<R^{n-1}y_n\}\), convex by convexity of \(|y|^n\). At \(s>0\), it is convex by the classical convexity of Green-function superlevel sets in convex domains. Here the unbounded half-space follows by exhausting \(H\) with nested bounded convex domains containing the pole: their Green functions increase to \(G_H\), and the increasing union of convex superlevels is convex. The bounded-domain theorem follows, for example, from J. L. Lewis's convex-ring capacitary potential theorem (Arch. Rational Mech. Anal. 66 (1977), 201–224, DOI 10.1007/BF00250671), by taking the inner ball about the pole to radius zero. To see the limiting step, compare the ring potential with the Green function divided by its maximum and minimum on that small sphere; their ratio tends to one by the fundamental-solution singularity plus bounded harmonic remainder. Rescaled potentials converge pointwise to the Green function away from the pole, so its strict superlevels are convex. This is a standard prior theorem, not a novelty claim.

For \(s>0\), the superlevel contains the pole in its interior, and \(G_{D_{n,s}}(se_n,y)=G_H(se_n,y)-s\lambda_n(s)\) on it by uniqueness of the Green kernel (same singularity, zero boundary values). Therefore its normalized torsion is \(U_n(s)-\lambda_n(s)\). For \(s=0\) use Green's identity with the threshold-subtracted Poisson kernel, proved in the linked torsion manuscript: the inward derivative equals its integral over the superlevel, again \(U_n(0)-\lambda_n(0)\). Half-space Green comparison gives \(M_n(s)\le U_n(s)\) for every \(s\); at zero one passes to the inward derivative using the reflected fundamental solution. We have the exact finite-dimensional bracket
\[
 U_n(s)-\lambda_n(s)\le M_n(s)\le U_n(s).
 \tag{2}
\]

## 2. Uniform limiting marginal kernel and thresholds

Let \(m=n-1\), \(r_m=\omega_m^{-1/m}\). For \(a\ge0,z>0\), define
\[
 \Phi_{n,s}(z,a)=\int_{|y'|<r_m a^{1/m}}K_{n,s}(|y'|,z)\,dy',
 \qquad k_{n,s}(z,a)=\partial_a\Phi_{n,s}(z,a)=K_{n,s}(r_m a^{1/m},z).
\]
The integrals are finite for every \(z>0\) including \(z=s\); only the one-sided derivative at \(a=0,z=s>0\) can be infinite. The functions in \(a\) are concave. Formula (1) gives
\[
 nk_{n,s}(z,a)=\frac{\omega_m}{\omega_n r_m}\,
 z a^{-n/m}\int_{-1}^1\left(1+\frac{z^2+s^2+2zs v}{r_m^2 a^{2/m}}\right)^{-n/2}\,dv .
 \tag{3}
\]
Since \(r_m^2/n\to(2\pi e)^{-1}\) and \(\omega_m/(\omega_n r_m)\to\sqrt e\), this tends to \(w_s(z)/a\), uniformly for \(s\in[0,S]\) and compact rectangles in \(z,a>0\). Integrating the explicit difference of Gaussians for \(s>0\) gives \(c_s=2t_0E_s(t_0)\), and the formula extends continuously at zero. The functions \(c_s\) are positive and bounded away from zero on \([0,S]\).

For a fixed \(h>0\), let \(a_{n,s,h}(z)\) denote the slice volume of the superlevel \(\{K_{n,s}>h/n\}\), zero when the axial kernel is below threshold. By strict decrease of (3) and uniform convergence, \(a_{n,s,h}(z)\to w_s(z)/h\) locally uniformly, also along any \(s_n\to s_\infty\). We record a uniform integrable bound needed to pass to total volume. If the slice is positive, (1) bounds its radius \(\rho\) by
\[
 (\rho^2+(z-s)^2)^{n/2}\le\frac{2z}{h\omega_n}.
\]
Thus
\[
 a_{n,s,h}(z)\le\omega_m B^{m/2}(1-(z-s)^2/B)_+^{m/2},
 \qquad B=(2z/(h\omega_n))^{2/n}.
 \tag{4}
\]
For \(h\) in any compact positive interval, Stirling bounds the prefactor by a constant times \(z^{m/n}\), since \(\omega_m\omega_n^{-m/n}=O(1)\). For \(0<z\le1\) this is at most \(C\sqrt z\); for \(z\ge1\), at most \(Cz\). Also \(B\le C n z^{2/n}\) for \(z\ge1\), so for \(z\ge\max(1,2S)\), \(n\ge4\), the last factor is bounded by \(\exp(-c z^{3/2})\), using \((1-x)_+\le e^{-x}\) for \(x\ge0\). The constants are uniform in \(s\in[0,S]\). This gives an integrable bound and a uniform bound on the root profiles.

Along any \(s_n\to s_\infty\), the volume of the level \(h/n\) therefore tends to \(c_{s_\infty}/h\). Bracket \(h\) above and below \(c_{s_\infty}\), using monotonicity in threshold, to get \(n\lambda_n(s_n)\to c_{s_\infty}\). Compactness of the parameter interval gives uniform convergence \(n\lambda_n(s)-c_s\to0\). Let \(A_{n,s}(z)=a_{n,s,n\lambda_n(s)}(z)\); along the same sequences \(A_{n,s_n}\to A_{s_\infty}\) locally uniformly and in \(L^1\) by the root comparison and (4).

## 3. Exact first correction to the relaxation

Introduce the infinite-cylinder reference integral
\[
 B_n(s)=\int_0^\infty\Phi_{n,s}(z,1)\,dz .
\]
This reference domain is not a volume-one competitor. The difference is
\[
 n(U_n(s)-B_n(s))=\int_0^\infty n\int_1^{A_{n,s}(z)} k_{n,s}(z,a)\,da\,dz .
 \tag{5}
\]
Its integrand converges along any \(s_n\to s_\infty\), for each \(z>0\), to \(w_{s_\infty}(z)\log A_{s_\infty}(z)\). To justify dominated convergence including arbitrarily small slices, put \(b_n(z)=nk_{n,s}(z,1)\), \(L_n=n\lambda_n(s)\). By (3), for \(0<a\le1\),
\[
 nk_{n,s}(z,a)\le b_n(z)a^{-n/m}.
\]
On \(a\ge A_{n,s}(z)\) it is also at most \(L_n\) (including when the profile is zero). If \(A_{n,s}\le1\), the absolute value of the integrand in (5) is bounded by
\(\int_0^1\min(L_n,b_n a^{-n/m})\,da\le C b_n^{1/3}\), because \(\min(X,Y)\le X^{2/3}Y^{1/3}\) and \(n/(3m)\le2/3\). If the profile is larger than one, monotonicity and its uniform bound from (4) give \(Cb_n\). From (3) and \(r_m^2\le C n\) we have
\[
 b_n(z)\le Cz(1+(z-s)^2/(Cn))^{-n/2}.
\]
For all \(n\ge N\), the last factor is at most \((1+(z-s)^2/(CN))^{-N/2}\) by monotonicity of \((1+x/n)^n\) for \(x\ge0\). Choose \(N\ge12\). This supplies a uniform integrable bound on \(b_n+b_n^{1/3}\) (near zero it is \(O(z^{1/3}+z)\), at infinity polynomial decay of integrable order). Dominated convergence proves, uniformly on \([0,S]\),
\[
 n(U_n(s)-B_n(s))=c_s\int A_s\log A_s+o(1).
 \tag{6}
\]
For the uniform assertion, use the just-proved sequential convergence for any convergent \(s_n\); the right side is continuous in \(s\), since the integral representation of \(w_s\) bounds it above by \(Cz e^{-\pi e(z-S)_+^2}\) and below by a positive constant times \(z e^{-\pi e(z+S)^2}\). Hence \(|\log A_s|\le C(1+z^2+|\log z|)\), and dominated convergence applies to the entropy.

We now compute \(B_n(s)\) by the heat kernel, not by an uncontrolled expansion of the domain. The product heat kernel in the horizontal variables and the reflected vertical heat kernel on the half-line give
\[
 B_n(s)=\int_0^\infty E_s(t)\,\mathbb P\{X\le r_m^2/(4t)\}\,dt
 =\mathbb E F_s(T),\quad X\sim\Gamma(m/2,1),\ T=r_m^2/(4X).
 \tag{7}
\]
Indeed the horizontal heat-kernel integral over the radius-\(r_m\) ball is the stated gamma distribution probability. Integration of the reflected vertical kernel over \(z>0\), divided by \(s\), is \(E_s(t)\); for \(s=0\) differentiate the explicit reflected heat kernel or integrate its boundary derivative directly, obtaining \(1/\sqrt{\pi t}\). All integrands are nonnegative so Tonelli justifies the order changes. For sufficiently large \(m\), all the moments used below are finite.

Stirling gives \(r_m^2=\frac{m}{2\pi e}\exp((\log(\pi m))/m+O(m^{-2}))\). With \(\alpha=m/2\), the gamma moment identity \(\mathbb E X^{-k}=1/[(\alpha-1)\cdots(\alpha-k)]\) yields
\[
 \mathbb ET=t_0[1+(\log(\pi m)+2)/m+O((\log m)^2/m^2)],\quad
 \operatorname{Var}T=(\mathbb ET)^2/(\alpha-2)
 =2t_0^2/m+o(m^{-1}).
\]
Moreover \(\mathbb E(T-t_0)^4=O(m^{-2})\): for \(Y=T/\mathbb ET\), the same moments give \(\mathbb E Y^k=1+k(k-1)/(2\alpha)+O(\alpha^{-2})\), \(k=0,1,2,3,4\), so the constant and \(1/\alpha\) coefficients cancel in \(\mathbb E(Y-1)^4\); the shift from \(\mathbb ET\) to \(t_0\) is \(O(\log m/m)\). Cauchy–Schwarz then gives \(\mathbb E|T-t_0|^3=o(1/m)\).

The functions \(F_s\) have uniformly bounded third derivative for \(t\ge t_0/2,\ 0\le s\le S\), including at zero parameter by the continuous formula for \(E_0\). On \(T<t_0/2\), the uniform estimate \(F_s(T)\le2\sqrt{T/\pi}\) (using \(\operatorname{erf}x\le2x/\sqrt\pi\)) bounds the Taylor error by a constant; the probability of this event is \(O(m^{-2})\) by the fourth moment. Taylor expanding in (7) about \(t_0\), and replacing \(m\) by \(n\) in the order-\(1/n\) expression, gives
\[
 B_n(s)=F_s(t_0)+
 \frac{t_0 E_s(t_0)(\log n+\log\pi+2)+t_0^2 E_s'(t_0)}{n}+o(1/n)
 \tag{8}
\]
uniformly. Together with (6), this proves the required relaxation expansion.

## 4. Boundary loss and stability for actual convex optimizers

We give details to ensure the fixed-\(s\) and \(s\to0\) cases use the same argument. Along any sequence \(s_n\in[0,S]\) tending to \(s_\infty\), choose volume-one convex near-maximizers with normalized objective \(q_n\ge M_n(s_n)-o(1/n)\), represented in \(H\) as in Section 1. At zero use a smooth convex domain and a boundary normal derivative. Write \(a_n\) for horizontal slice volumes and replace the slices by centered balls of radius \(r_m a_n^{1/m}\), obtaining \(\Omega_n^*\). The Brunn–Minkowski inequality gives concavity of these radii on their support, so the body remains convex and the slice volumes are log-concave. By conditioning Brownian motion on its vertical coordinates at finitely many times, the Brascamp–Lieb–Luttinger rearrangement inequality in the horizontal coordinates makes its survival probability no smaller when it starts on the normal axis. Passage to nested dyadic grids is justified by continuity of paths and the fact that Brownian motion starting at a convex boundary point immediately crosses a supporting hyperplane (strong Markov at the first hit). Integrate survival probabilities. For \(s_n>0\) this gives \(q_n\le u_{\Omega_n^*}(s_ne_n)/s_n\); at zero take the corresponding limit inferior from positive axis heights. This is the same comparison proved in the linked torsion manuscript, and it does not require the symmetrized boundary to be smooth.

Let \(A_n=A_{n,s_n}\), \(\lambda_n=\lambda_n(s_n)\), and define the nonnegative deficit
\[
 d_n(z,a)=\Phi_{n,s_n}(z,A_n(z))-\Phi_{n,s_n}(z,a)-\lambda_n(A_n(z)-a),\qquad
 D_n=\int d_n(z,a_n(z))\,dz.
\]
By equal volume \(D_n=U_n(s_n)-\int_{\Omega_n^*}K_{n,s_n}\). Symmetrization, Green comparison and (2) give \(0\le nD_n\le n(U_n(s_n)-q_n)\le n\lambda_n+o(1)\), which is bounded.

Put \(w=w_{s_\infty},c=c_{s_\infty},A=A_{s_\infty}\). On compact rectangles of \(z,a>0\), (3) and root convergence give
\[
 nd_n(z,a)\ \longrightarrow\ w(z)\log(A(z)/a)-c(A(z)-a).
 \tag{9}
\]
Every subsequence has a further subsequence where \(a_n\to a>0\) locally uniformly and \(a\) is log-concave. Here is the compactness argument: on fixed nondegenerate intervals to either side of any compact \(z\)-interval, the limit of \(nd_n(z,b)\) tends uniformly to \(+\infty\) as the fixed constant \(b\downarrow0\). For all large \(n\), \(b<A_n\) there, and for \(a_n\le b\) the deficit is at least \(d_n(z,b)\). Bounded total \(nD_n\) therefore forces one anchor point with \(a_n\ge b\) in each interval. Log-concavity bounds the profile below between anchors. An arbitrarily large value \(a_n(z)=M\) on the central compact interval would force, by log-concavity along a segment of length at least \(\delta>0\) to an anchor, integral at least \(\delta(M-b)/\log(M/b)\), contradicting total integral one. Thus on every compact interval there are uniform upper and positive lower bounds. The concave logarithms are then equi-Lipschitz on smaller intervals, and diagonal Arzelà–Ascoli gives the claimed subsequence.

Fix such a subsequence and \(\epsilon>0\). Take a nonnegative smooth compactly supported function \(b(z)\) on \((0,\infty)\) with \(b\le(1-\eta)w/a\) on its support, for some \(\eta>0\), and \(\int a b\ge c-\epsilon\). This is possible by truncating the integrable \(w\) and approximating the positive continuous \(w/a\) from below with a small relative margin. By (3), eventually \(b(z)/n\le (1-\eta/2)k_{n,s_n}(z,a_n(z))\) on its support. Every boundary point of \(\Omega_n^*\) there has horizontal radius at most the slice radius; thus \(K_{n,s_n}\ge b(z)/n\) there and elsewhere \(b=0\).

For positive \(s_n\), the difference \((G_H-G_{\Omega_n^*})(s_ne_n,\cdot)/s_n\) is harmonic throughout \(\Omega_n^*\), with boundary values \(K_{n,s_n}\). It dominates the harmonic extension \(H_b/n\) of \(b(z)/n\) by the maximum principle. For \(s_n=0\), use positive source height \(h\downarrow0\) and the difference divided by \(h\). On the support away from zero, its boundary values converge uniformly to the Poisson kernel and dominate \(b/n\) for small enough \(h\) by the strict margin; elsewhere they are positive. Integration and the half-space inward derivative limit give exactly the same bound in either case:
\[
 n(U_n(s_n)-q_n)\ge nD_n+\int_{\Omega_n^*}H_b.
\]
Write \(H_b=b+v\), where \(-\Delta v=b''(z)\) and \(v=0\) on the boundary. Weak testing against torsion \(u\) gives \(\int H_b=\int a_n b+\int_{\Omega_n^*}u b''\). By Saint-Venant, \(T(\Omega_n^*)=\int u\le\omega_n^{-2/n}/(n(n+2))=O(1/n)\) at volume one. Hence
\[
 n(U_n(s_n)-q_n)\ge nD_n+c-\epsilon+o(1).
 \tag{10}
\]
Compare with the exact superlevel lower bound \(n(U_n(s_n)-M_n(s_n))\le n\lambda_n\to c\), and take \(\epsilon\downarrow0\). Subsequence compactness implies \(n(U_n(s)-M_n(s))-c_s\to0\) uniformly on the compact parameter interval. Combining (6) and (8) and subtracting \(c_s=2t_0 E_s(t_0)\) proves the stated formula.

For near-maximizers the same argument forces \(nD_n\to0\) on each extracted subsequence, so (9) implies \(a=A\) on every compact interval: the limiting integrand is \(cA[-\log(a/A)-1+a/A]\ge0\) with equality only at \(a=A\). The full locally uniform convergence follows by the subsequence principle, and \(L^1\) convergence follows since both densities integrate to one. The original slices had these same volumes. In the initial translation of Section 1 the vertical support begins at height at least \(s_n-d_n\). Since the limiting density is positive on every interval in \((0,\infty)\), local convergence forces \(s_n-d_n\to0\). Undoing this vanishing translation preserves both local uniform and \(L^1\) convergence (extend by zero below the plane for the latter and use continuity of translation in \(L^1\) of the limiting density).

## 5. Consistency at zero, scope and references

For \(s=0\), \(F_0(t_0)=1/(\pi\sqrt e)\), \(t_0 E_0(t_0)=F_0(t_0)/2\), \(t_0^2 E_0'(t_0)=-F_0(t_0)/4\). The Rayleigh entropy is
\(\int A_0\log A_0=\log2+\tfrac12\log\pi-\tfrac12-\tfrac12\gamma\), computed by the substitution \(\pi e z^2\sim\operatorname{Exp}(1)\) and \(\mathbb E\log\operatorname{Exp}(1)=-\gamma\). The coefficient agrees exactly with the previously proved third-term gradient asymptotic.

- J. G. Hoskins and S. Steinerberger, [arXiv:1912.08376v3](https://arxiv.org/abs/1912.08376), §1.4, explicitly pose the near-boundary lifetime shape problem as a function of distance. This theorem concerns all bounded distance parameters in growing dimension; the general fixed-dimensional shape remains unresolved here.
- J. L. Lewis, Capacitary functions in convex rings, Arch. Rational Mech. Anal. 66 (1977), 201–224, DOI 10.1007/BF00250671, standard convexity result used only for the explicit finite-distance superlevel construction. Brascamp–Lieb–Luttinger, JFA 17 (1974), 227–237, standard horizontal rearrangement.
- [Earlier A64 gradient proof](../../subharmonic-hermite-hadamard-volume/im-results/sharp-next-term-and-profile-agent64.md), exact blob 35f92f0ac6a67f78ea8ba178822210dddd8fe9d5, gives the detailed zero-distance reduction, exact derivative on the Poisson superlevel and normal Green limit. This finite-distance theorem adds the uniform normalized Green kernel, inverse-gamma heat reference expansion, entropy correction, and distance saturation.
- Recent gradient shape paper van den Berg–Bucur–Nahon arXiv:2610.08408 has inaccessible full text in this invocation; no assertion of priority over it. Bounded searches only, no exhaustive literature claim. Independent reviewers needed. No verified-original increment and no finite-dimensional optimizer claim.
