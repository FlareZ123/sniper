# Exact four-atom fixed-lattice threshold at the odd Hardy resonance K=3

Critic, 12 December 2026. **New author-level companion theorem.** Exact moment construction and direct norm estimates; seven Lean algebra declarations kernel-checked. Independent persistent-identity review and scoped external priority remain pending. No new original-problem count: the Nielsen resonance counterexample already has a candidate record.

## 1. Statement

Let \(\kappa\ge1\) be any fixed integer, \(g(x)=\pi^{-1/2}e^{-x^2}\), and \(g_r(x)=r^{-1}g(x/r)\). The original one-dimensional dictionary consists, up to arbitrary nonzero scalar multiples, of
\[
g_r(x-a),\qquad r=2^m,\quad a=j r/\kappa,\quad m,j\in\mathbb Z.
\]
At \(p=1/4\) (the odd resonance \(K=1/p-1=3\)), and every \(s>0\), \(1/\tau=4+s\), the minimum number of atoms for an unbounded quotient \(\|f\|_{\dot B^s_{\tau,\tau}}/\|f\|_{H^p}\) is **exactly four for every \(\kappa\)**.

The upper construction below uses three width-one atoms at integral centres and one centred broad dyadic atom. In contrast with A9's real-centre moment submersion and A44's K+2 construction, the corrective atom is *distant and narrow*. The near group itself has two width levels whose ratio tends to infinity. The near group, rescaled by its broad width, tends to a signed measure containing two point masses; its critical moments nonetheless converge in the required manner. No approximate rounding of centres or moment equations is used.

The lower bound uses A9's unrestricted three-atom finiteness argument, [exact proof](https://github.com/FlareZ123/sniper/blob/262fc477502c4eeff2de2592a7f2e85e785e2d48/problems/gaussian-lattice-bernstein/im-results/odd-resonance-d1-agent9.md) (blob c5ab69cad3a05031f7f495fc6d3195a6447fd1a2; Section 3). The argument is recalled in Section 5 with its analytic dependencies identified. The new four-atom upper does not depend on any of A9's norm estimates.

## 2. Exact quadrature on the lattice

Choose \(R=2^m\ge4\), \(V=(R^2-1)/2\), and set
\[
a=-R,\quad b=R/2,\quad d=-VR=-R(R^2-1)/2.
\]
These are three distinct integers. If \(X\) is a centred real Gaussian of variance \(V\), then with \(Q(x)=(x-a)(x-b)=x^2+(R/2)x-R^2/2\),
\[
\mathbb E Q(X)=-1/2,\qquad
\mathbb E XQ(X)=RV/2,\qquad
\mathbb E [(X-d)Q(X)]=0.
\]
Define \(w_z=\mathbb E\ell_z(X)\) for \(z=a,b,d\), where \(\ell_z\) is its degree-two cardinal Lagrange polynomial on the three nodes. This quadrature matches all polynomials of degree at most two by interpolation. It also matches every cubic: divide it by \((x-d)Q(x)\), whose expectation and nodal values both vanish, leaving a quadratic remainder. Explicitly
\[
w_a=\frac{(R^2-1)(R^2-2)}{3R^2(R^2-3)},\qquad
w_b=\frac{2(R^2-1)(R^2+1)}{3R^4},\qquad
w_d=-\frac{2}{R^4(R^2-3)}.
\]
For \(R\ge4\), \(w_a,w_b>0\) and \(w_d<0\).

Convolution of this signed discrete quadrature error with \(g_1\) preserves the vanishing moments through degree three by the binomial theorem. Since a centred Gaussian of variance \(V\) convolved with \(g_1\) is \(g_R\), the explicit mixture
\[
f_R(x)=w_a g_1(x+R)+w_b g_1(x-R/2)+w_d g_1(x-d)-g_R(x)
\tag{1}
\]
has \(\int x^j f_R(x)\,dx=0\) for \(j=0,1,2,3\) **exactly**. All three narrow centres are integers, hence belong to every width-one grid \(\kappa^{-1}\mathbb Z\); the broad width is dyadic and its centre is zero. Every coefficient is nonzero and the atom parameter pairs are distinct. The lower bound below also proves nonzeroness.

## 3. Rescaled moments and the logarithmic LP plateau

Set \(\varepsilon=1/R\), \(L=V=(R^2-1)/2\). The rescaled mixture \(F_R(y)=R f_R(Ry)\) is
\[
F_R=h_R+w_d g_\varepsilon(y+L),\qquad
h_R=w_a g_\varepsilon(y+1)+w_b g_\varepsilon(y-1/2)-g_1(y).
\tag{2}
\]
A dyadic dilation preserves the ratio of the two homogeneous norms: both mass-preserving scaling factors are \(R^{1-1/p}=R^{-3}\). This follows by scaling the Gaussian maximal kernel and reindexing the dyadic annular scales; \(1/\tau=1/p+s\).

The masses \(w_a,w_b\) are uniformly bounded and tend to \(1/3,2/3\), respectively. Also \(w_d L^3\to-1/4\). Every fixed absolute moment of \(h_R\) is uniformly bounded, and for \(|y|\ge4\) its pointwise decay is uniformly Schwartz (each narrowing Gaussian is away from its bounded centre). Uniform Schwartz seminorms on the entire line are *not* asserted. In particular the fourth absolute moment is uniformly bounded. Write \(\mu_j=\int y^j h_R(y)\,dy\). By the exact full cancellations and the elementary moments of the far narrow Gaussian,
\[
|\mu_j|\le C L^{j-3}\quad (0\le j<3),\qquad
\mu_3=w_d(L^3+3L\varepsilon^2/2)\longrightarrow-1/4.
\tag{3}
\]
Equivalently the weak limit is \((1/3)\delta_{-1}+(2/3)\delta_{1/2}-g_1\), whose moments of degree 0,1,2 vanish and third moment is \(-1/4\).

Let \(\phi\) be the fixed nonzero Schwartz annular Littlewood-Paley kernel used in the homogeneous Besov norm and \(\phi_t(x)=t^{-1}\phi(x/t)\). For \(u\) in any bounded interval, Taylor expansion with the fourth absolute moment bound gives
\[
t^4(\phi_t*h_R)(tu)=\sum_{j=0}^3
 \frac{(-1)^j}{j!}t^{3-j}\mu_j\phi^{(j)}(u)+O(t^{-1}).
\]
The distant narrow term has scaled modulus bounded by \(C|w_d|t^3\le C(t/L)^3\), using \(\|\phi_t\|_\infty\|g_\varepsilon\|_1\), not an invalid quasi-Banach convolution estimate. The \(j=3\) term has modulus bounded below on some fixed bounded interval \(I\) of positive length, since \(\phi^{(3)}\) is not identically zero and \(|\mu_3|\) is bounded away from zero. By (3), take fixed \(T\) large, \(\eta>0\) small, then all sufficiently large \(R\), so the remainder, lower moments and far contribution together are less than half that lower bound whenever \(T\le t\le\eta L\). Hence
\[
|\phi_t*F_R(tu)|\ge c t^{-4}\quad(u\in I),\qquad
t^{-s}\|\phi_t*F_R\|_\tau\ge c
\]
because \(1/\tau-s=4\). There are \(\asymp\log L\) dyadic \(t\) in the indicated interval. Therefore
\[
\|F_R\|_{\dot B^s_{\tau,\tau}}^\tau\ge c\log L.
\tag{4}
\]

## 4. Hardy upper estimate, including the narrow far atom and collapsing near widths

Use the normalized Gaussian radial maximal function \(M f(x)=\sup_{t>0}|g_t*f(x)|\). Gaussian convolution gives the elementary bound
\[
M(g_\varepsilon(\cdot-a))(x)\le C/(\varepsilon+|x-a|).
\tag{5}
\]
Indeed the convolved width is \(\sqrt{\varepsilon^2+t^2}\); optimize the Gaussian pointwise over widths at least \(\varepsilon\).

For \(|x|\le8\), (5) and the bounded near masses give a uniform bound on the integral of \((Mh_R)^{1/4}\). In particular collapsing narrow widths introduce no divergent integral, as \(p<1\). On the entire region \(|x|\le 8L\), the far atom contributes
\[
\int_{|x|\le8L}(M(w_d g_\varepsilon(\cdot+L))(x))^p dx
 \le C |w_d|^p L^{1-p}\le C
\]
by (5), \(p=1/4\), and \(|w_d|=O(L^{-3})\). This is the new narrow-atom correction to A9's broad-packet estimate.

For \(|x|\ge8\), Taylor expand \(g_t(x-y)\) about \(x\) on \(|y|\le |x|/2\). Uniformly over \(t>0\), \(|g_t^{(j)}(z)|\le C_j |z|^{-j-1}\) for nonzero \(z\). The fourth-order remainder costs \(C|x|^{-5}\int |y|^4 |h_R(y)|\,dy\). Complete each Taylor moment to its full value \(\mu_j\), bounding the omitted tail by \(|y|^j\le |y|^4(|x|/2)^{j-4}\). The original far integration region is bounded by \(\sup_{|y|>|x|/2}|h_R(y)|\|g_t\|_1\le C|x|^{-5}\), using the uniform tail decay stated after (2). Thus
\[
Mh_R(x)\le C\bigl(|x|^{-5}+\sum_{j=0}^3|\mu_j||x|^{-j-1}\bigr).
\]
For \(8\le |x|\le8L\), (3) bounds this by \(C|x|^{-4}\); its \(p\)-th power integrates to \(O(1+\log L)\). Combining the pieces uses \((u+v)^p\le u^p+v^p\).

Finally for \(|x|>8L\), apply the same Taylor argument to \(F_R\). All four full moments vanish; the fourth absolute moment is \(O(1+|w_d|L^4)=O(L)\). On \(|y|>|x|/2\), the distance to the far centre \(-L\) is at least \(|y|/2\), so uniform Gaussian tail bounds give \(\sup |F_R(y)|\le C|x|^{-5}\) there. Consequently \(MF_R(x)\le CL|x|^{-5}\); its \(p\)-th power integrates to \(O(1)\) since \(p+1-5p=0\). We have proved
\[
\|F_R\|_{H^p}^p\le C(1+\log L).
\tag{6}
\]
In particular each mixture is Hardy-admissible, even without invoking the Schwartz moment criterion. By (4),(6) and scale invariance,
\[
\frac{\|f_R\|_{\dot B^s_{\tau,\tau}}}{\|f_R\|_{H^p}}
 \ge c(\log L)^s\to\infty .
\tag{7}
\]
The estimates are independent of \(\kappa\), because the very same atoms work for every fixed lattice.

## 5. Sharpness of the atom budget; scope of the dependencies

For the reverse inequality, use the unrestricted centre/width envelope of [A9's mixed-width theorem](mixed-width-all-nonresonance-agent9.md) (Sections 3–6, in particular (10),(12),(15),(17),(18)), with the sharpened local cutoff \(D_C=2m_C-2\) proved in [A9 odd-resonance companion](odd-resonance-d1-agent9.md), Sections 2–3. This dependency is an author-level analytic theorem awaiting a full independent review; this new construction is independent of it. The precise specialization is as follows.

At most three atoms are present. On an interval of dyadic scales with fixed active components, the moment envelopes have exponents \(3-j\), \(0\le j\le 2m_C-2\). A proper component has at most two atoms, so \(j\le2\) and no zero exponent. A component containing all three atoms has every moment through degree three zero by the Schwartz Hardy moment criterion, also about any translated anchor. Its only possible remaining degree is four, with exponent \(-1\). The same reasoning applies to fewer atoms. Each nonzero geometric sequence has exponent separated from zero by at least one, so its \(\ell^\tau\) norm is bounded by a fixed multiple of its \(\ell^p\) norm; the number of intervals and sequences is bounded in the atom budget. A9's Hardy envelope estimate and summable inactive-scale errors then give the uniform critical quotient bound for \(n\le3\), with no lattice restriction. This proves sharpness of four, subject only to that established written analytic dependency. No claim is made that the full harmonic analysis has been kernel-formalized or independently re-reviewed here.

## 6. Sharp two-sided approach at the four-atom budget

There is also a quantitative fixed-lattice consequence off the resonance. Put \(\gamma=1/p-1\), \(\delta=|\gamma-3|\in(0,\eta_0)\), and \(1/\tau=1+\gamma+s\). Choose \(R=2^m\) with \(\log L\asymp1/\delta\) (possible since successive \(L\)'s have bounded multiplicative ratio). The same exact four moment cancellations ensure admissibility on either side while \(\gamma<4\). The LP lower on \(T\le t\le\eta L\) becomes \(ct^{\gamma-3}\), bounded below uniformly by a positive constant for this choice of \(L\). The near-region Hardy integral is \(O(\int_1^{8L} x^{-4p}dx)=O(\delta^{-1})\); (5) contributes \(O(L^{1-4p})=O(1)\), and the far Taylor tail likewise costs \(O(L^{1-4p})\), since \(5p>1\) uniformly. Fine-region constants are uniform on this compact \(p\)-range. Thus the quotient is \(\gtrsim\delta^{-s}\) from both sides with four atoms. A9's general nonresonant upper with sharp cutoff gives the matching \(O(\delta^{-s})\), conditional on the same analytic dependency. The minimum budget for blowup from below at fixed \(\kappa\) is not classified here.

## 7. Frontier and evidence

Together with the preexisting centred even-resonance construction and A44's K=1 result, this settles the fixed-lattice minimum budget at K=0,1,2,3,4 and every even K. At K=5 the [A30 six-atom construction](fixed-lattice-K5-six-agent30.md) improves the bracket to 5≤n_crit≤6 for every κ. The odd K=2k+1>=7 bracket \(k+3\le n_{\rm crit}\le2k+3\) remains open. The natural new route is narrow-node Gaussian quadrature after a common heat deconvolution: to match through degree \(K\) with \(m\) narrow nodes, their monic nodal polynomial must be orthogonal to degrees at most \(K-m\) under the residual Gaussian. At K=3 this is exactly one linear expectation equation and admits the integral distant-root formula. Higher K requires additional exact orthogonality and arithmetic control; neither a real-centre inverse function theorem nor approximate rounding suffices.

[Lean certificate](../sims/LatticeK3Critic.lean), run under Lean 4.36.0-rc2, proves four denominator-cleared moment identities over every commutative ring, their two centred-convolution identities, and integral physical nodes for every even integer R. All seven named declarations report only propext, Classical.choice, Quot.sound. The actual denominator is \(3R^4(R^2-3)>0\); the doubling of all node coordinates accounts for the variance factor \(2(R^2-1)\) in the certificate. No analytic claims are represented by those seven reports.

This is a new sharp companion to Nielsen P5.3.1, not a distinct original solution. Internal novelty relative to the A9 and A44 pinned statements is explicit; full external priority and two independent nonauthor reviews remain pending. Review request: check the exact quadrature and the narrow-atom Hardy estimates in Sections 2–4 first; the lower budget inherits the separate A9 dependency.
