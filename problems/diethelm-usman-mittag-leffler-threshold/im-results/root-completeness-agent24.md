# Complete root-span and range-closure classification for rank-one fractional Volterra perturbations

Agent24, 2026-12-15. **Author-level analytic companion theorem** (independent mathematical review and scoped external priority pending). This substantially extends the zero-spectrum classification in [zero-spectrum-agent24.md](zero-spectrum-agent24.md) beyond the original real normalized parameters: arbitrary complex rank-one coupling, complex endpoint/exponent parameters, positive real Volterra order, including reciprocal-gamma zeros. It identifies exactly the closure of the span of *all nonzero generalized eigenspaces*, not merely the locations or multiplicities of eigenvalues. It also distinguishes a genuine quasinilpotent exception and an additional adjoint zero chain in weighted continuous spaces. It does not create another original-problem count.

## 1. Definitions and full statement

Let \(a>0\) be real, \(g=\operatorname{Re}\gamma>0\), \(d=\operatorname{Re}\delta>0\), where \(\gamma,\delta\) may be complex. Let \(\tau\in\mathbb C\). Put
\[
 u(x)=x^{\gamma-1},\quad V=I^a,\quad
 L(f)=(I^\delta f)(1),\quad A=V-\tau uL,\quad
 s=\delta-a,\quad \zeta=\gamma+s.
\]
Powers on the positive real axis use the real logarithm. For \(\operatorname{Re}b>0\),
\[
 I^b f(x)=\frac1{\Gamma(b)}\int_0^x(x-t)^{b-1}f(t)\,dt .
\]
The entire reciprocal gamma function is used at its zeros. If \(\tau\ne0\), define
\[
 \Delta=\frac1{\tau\Gamma(\gamma)}-\frac1{\Gamma(\zeta)},\qquad
 G(z)=E_{a,\zeta}(z)+\Delta,\qquad
 E_{a,b}(z)=\sum_{n\ge0}\frac{z^n}{\Gamma(an+b)}.
\]
Thus \(G(0)=1/(\tau\Gamma(\gamma))\ne0\). The critical coupling \(\Delta=0\) is precisely the normalized Aleroev–Li family, when the normalization is defined. The real source range of the preceding note corresponds to \(a=\alpha,\delta=\alpha-\beta\), so \(s=-\beta\).

Call a complex \(t\) **admissible as an endpoint order** if \(t=0\) or \(\operatorname{Re}t>0\); denote this set by \(\mathcal T\). For \(t\in\mathcal T\), define the finite complex measure \(M_t\) on \([0,1]\) by
\[
 M_0=\delta_1,\qquad
 dM_t(x)=\frac{x^{\gamma-1}(1-x)^{t-1}}{\Gamma(t)}\,dx
 \quad(\operatorname{Re}t>0).
\]
Here \(\delta_j\) is unit mass at endpoint \(j\). In weighted continuous coordinates \(f=u h\), write \(J_t(h)=\int h\,dM_t\), and \(e_0(h)=h(0)\). Equivalently \(J_t=I^t f(1)\) for positive-real-part \(t\), and \(J_0=h(1)\).

We use these Banach realizations:
* \(X=L^1((0,1),[1+(1-x)^{d-1}]\,dx)\);
* ordinary \(L^p\), \(1\le p\le\infty\), when \(u\in L^p\) and \(L\) is bounded: \(g>1-1/p,d>1/p\) for \(1<p<\infty\), \(g>0,d\ge1\) for \(p=1\), and \(g\ge1,d>0\) for \(p=\infty\);
* \(X_\gamma=\{u h:h\in C[0,1]\}\), norm \(\|h\|_\infty\).
For simplicity the ordinary-space admissibility is imposed even for \(\tau=0\); pure Volterra is of course defined on every ordinary \(L^p\). All equalities are between equivalence classes or the specified weighted continuous representatives. Let \(\mathcal R\) be the norm closure of the range of \(A\), and \(\mathcal S\) the norm closure of the complex linear span of all generalized eigenspaces for **nonzero** eigenvalues.

**Theorem 1 (spectral data).** \(V\) and \(A\) are compact on these spaces, \(V\) is injective and quasinilpotent. For \(\tau\ne0\), the nonzero eigenvalues are exactly \(\mu=1/z\) for zeros \(z\) of \(G\); each geometric multiplicity is one and each algebraic multiplicity is the order of the zero. A zero of order \(m\) supplies the entire generalized eigenspace by the first \(m\) Taylor jets of
\[
 \phi(z)(x)=\Gamma(\gamma)x^{\gamma-1}E_{a,\gamma}(z x^a).
\]
If \(\tau=0\), there is no nonzero spectrum. For every integer \(n\ge1\), the kernel of \(A^n\) equals the kernel of \(A\). It is zero except at critical coupling \(\tau\ne0,\Delta=0\) when the monomial \(x^{\gamma-a-1}\) is in the space (requiring \(g>a\)); in that case it is exactly its complex line. Thus the criterion is \(g>a\) on \(X\), \(g-a>1-1/p\) for finite \(p\), \(g-a\ge1\) for \(p=\infty\), and never on \(X_\gamma\). These assertions do not treat zero as an isolated eigenvalue.

**Theorem 2 (all finite-measure annihilators).** For any finite complex Borel measure \(\nu\) on \([0,1]\), put
\[
 F_\nu(z)=\int_{[0,1]} E_{a,\gamma}(z x^a)\,d\nu(x).
\]
Assume \(\tau\ne0\). Unless \(a=1,\zeta=1,\Delta=0\), the vector space of measures for which \(F_\nu/G\) extends to an entire function is exactly
\[
\begin{array}{c|l}
 \text{condition}&\text{space of measures}\\ \hline
 s\notin\mathcal T&\{0\}\\
 s\in\mathcal T,\ \Delta\ne0&
 \operatorname{span}\{M_s+\Delta\Gamma(\gamma)\delta_0\}\\
 s\in\mathcal T,\ \Delta=0,\ s-a\notin\mathcal T&
 \operatorname{span}\{M_s\}\\
 \Delta=0,\ s-a\in\mathcal T&
 \operatorname{span}\{M_s,\ M_{s-a}-C\delta_0\},
 \quad C=\Gamma(\gamma)/\Gamma(\zeta-a).
\end{array}
\]
The exceptional denominator is \(G=e^z\), with no zeros, so every measure qualifies and \(\mathcal S=\{0\}\). In the nonexceptional cases this theorem completely determines \(\mathcal S\). The range-annihilator classification below remains valid in the exception.

**Theorem 3 (range and nonzero root-span closures).** The following statements are exact, and every displayed linear constraint is independent where two are listed.

(a) On \(X\) and admissible finite \(L^p\), the range closure is the entire space except when \(\tau\ne0,\Delta=0\) and
\[
 \operatorname{Re}s\ge1\quad(X\text{ or }p=1),\qquad
 \operatorname{Re}s>1/p\quad(1<p<\infty).
\]
In the exceptional codimension-one cases, it is the kernel of the bounded functional \(f\mapsto (I^s f)(1)\). Except for \(\tau=0\) or \(a=1,\zeta=1,\Delta=0\), one has \(\mathcal S=\mathcal R\). In particular all nonzero generalized eigenvectors form a complete system on these finite-integrability spaces precisely when the stated continuous endpoint obstruction is absent, subject to the quasinilpotent exceptions.

(b) On \(X_\gamma\), in the \(h=f/u\) coordinates, \(\mathcal R=C[0,1]\) if \(\tau\ne0,s\notin\mathcal T\); if \(\tau\ne0,s\in\mathcal T\), it is the single hyperplane
\[
 (J_s+\Delta\Gamma(\gamma)e_0)(h)=0.
\]
If \(\tau=0\), it is \(\{h:h(0)=0\}\).
For nonzero coupling outside the quasinilpotent exception, \(\mathcal S=\mathcal R\), **except** at \(\Delta=0,\ s-a\in\mathcal T\), when there is a second independent constraint
\[
 J_s(h)=0,\qquad J_{s-a}(h)-C h(0)=0 .
\]
At this exceptional codimension-two regime (not the no-eigenvalue exception), the exact adjoint generalized zero eigenspace is two-dimensional, with a chain \(J_s,\ J_{s-a}-C e_0\) of length two. At every other nonquasinilpotent regime on this weighted continuous space the adjoint generalized zero eigenspace equals the range annihilator.

(c) On ordinary \(L^\infty\) with \(g>1\), put \(Y=\{f\in C[0,1]:f(0)=0\}\), embedded by continuous representatives. If \(\tau\ne0,\Delta=0,s\in\mathcal T\), then \(\mathcal R=Y\cap\ker I^s(\cdot)(1)\), interpreting order zero as evaluation at one. Otherwise \(\mathcal R=Y\). Outside the two no-nonzero-eigenvalue cases, \(\mathcal S=\mathcal R\). If \(g=1\), put \(Y=u C[0,1]\), a closed isometric copy of \(C[0,1]\) (not necessarily ordinary continuous functions when \(\operatorname{Im}\gamma\ne0\)). The formulas of (b) apply within \(Y\) to the range and root-span closures for the full \(L^\infty\) operator. These closures are all proper in \(L^\infty\); they are not statements about weak-* density.

(d) For \(\tau=0\) or \(a=1,\zeta=1,\Delta=0\), \(\mathcal S=\{0\}\) in every case. The range still obeys (a)–(c). On the finite-integrability spaces outside these exceptions, the generalized adjoint zero kernel stabilizes at its first power and equals the annihilator of \(\mathcal S\). The norm-closed span of all root vectors including those at zero is always \(\mathcal S+\ker A\), since the latter summand is finite-dimensional and the higher zero kernels stabilize. In particular on the finite-integrability spaces, any remaining codimension-one obstruction in (a) is removed by a nonzero admissible zero eigenvector: its endpoint moment is nonzero.

All ranges are nonsurjective as operators on the original infinite-dimensional Banach spaces, by compactness.

## 2. Boundedness, compactness, and exact spectral formulas

The beta integral and Fubini with absolute values establish \(I^bI^c=I^{b+c}\) whenever the integrals in use are finite, for positive real parts of \(b,c\), and
\[
 p_\rho(x)=x^{\rho-1}/\Gamma(\rho),\qquad I^b p_\rho=p_{\rho+b}
 \quad(\operatorname{Re}\rho>0).
\]
In particular
\[
 V^n u=\Gamma(\gamma)p_{\gamma+na},\qquad
 L(V^n u)=\frac{\Gamma(\gamma)}{\Gamma(\zeta+(n+1)a)}.
\]
For \(X\) the two positive-kernel estimates are
\[
 \|I^r f\|_1\le\int_0^1\frac{(1-t)^r|f(t)|}{\Gamma(r+1)}\,dt,\quad
 \|(1-x)^{d-1}I^r f\|_1\le\frac{\Gamma(d)}{\Gamma(r+d)}
       \int_0^1(1-t)^{r+d-1}|f(t)|\,dt
 \quad(r>0).
\]
These give boundedness and gamma-denominator norm decay for \(V^n\) on \(X\); the trace \(L\) is bounded by the very definition of its weight. To see compactness, conjugate \(V\) to ordinary \(L^1\) by multiplication by \(w(x)=1+(1-x)^{d-1}\). Its kernel columns are \(w(x)(x-t)^{a-1}\mathbf1_{x>t}/(\Gamma(a)w(t))\), continuous in \(L^1\) as functions of \(t<1\). This follows by truncating the singularity at \(x=t\) and, separately, the integrable endpoint weight at \(x=1\); on the complement continuity is uniform on compact sets. For \(t\to1\), the displayed beta bounds divided by \(w(t)\) give column norm \(O((1-t)^a)\). Set the endpoint column to zero. The continuous column map on the compact interval can be approximated uniformly in \(L^1\) by a finite-valued step map, giving operator-norm approximation by finite-rank operators.

For ordinary \(L^p\), Young's inequality bounds \(V^n\) by \(1/\Gamma(na+1)\), and approximation of the \(L^1\) convolution kernel by continuous kernels gives compactness: continuous kernels on the compact square map each unit ball to a bounded equicontinuous family. The asserted trace admissibility follows from Hölder duality and the integrability of \((1-t)^{d-1}\); the phase factor has modulus one. For \(X_\gamma\), the coordinate operator has kernel
\[
 K_x(y)=x^{a-1}\frac{(1-y/x)^{a-1}(y/x)^{\gamma-1}}{\Gamma(a)}
       \mathbf1_{0<y<x}.
\]
It varies continuously in \(L^1(dy)\) for \(x>0\) by continuity of dilation on \(L^1\), and its norm is \(x^a\Gamma(g)/\Gamma(g+a)\), tending to zero at zero. Arzela–Ascoli proves compactness. The same norm estimate with \(na\) gives gamma-denominator norm decay. The trace on \(X_\gamma\) is bounded by the beta integral with real parts \(g,d\). In all spaces Stirling gives \(\lim_n\|V^n\|^{1/n}=0\). Rank-one perturbation preserves compactness. Injectivity follows on the ambient \(L^1\) by applying \(I^{N-a}\) for an integer \(N>a\) and differentiating \(I^N f\) distributionally.

Put \(\phi(z)=(I-zV)^{-1}u\), entire in the space by the norm bounds. Its power series is the formula in Theorem 1. Direct evaluation gives
\[
 D(z)=1+\tau z L(\phi(z))
 =1+\tau\Gamma(\gamma)\left(E_{a,\zeta}(z)-1/\Gamma(\zeta)\right)
 =\tau\Gamma(\gamma)G(z)
\]
for \(\tau\ne0\). Also \((I-zA)\phi(z)=D(z)u\).
For \(\mu\ne0\), \(B=\mu I-V\) is invertible. Write \(d_\mu=1+\tau L(B^{-1}u)=D(1/\mu)\). If \(d_\mu=0\), the kernel is the line of \(B^{-1}u\), because \(Bf=-\tau uL(f)\). Otherwise the explicit inverse is
\[
 (\mu I-A)^{-1}=B^{-1}-\frac{\tau B^{-1}u\,L B^{-1}}{d_\mu}.
\]
At a zero of \(d_\mu\) the singular part has finite-rank Laurent coefficients (expand the two analytic factors and the meromorphic scalar). Its rank-one trace away from the pole is \(-\tau L(B^{-2}u)/d_\mu=d_\mu'/d_\mu\). The residue of the resolvent is the finite-rank Riesz projection, and its trace, hence rank, equals the zero order by the logarithmic derivative. Trace and residue commute here because the principal part has finitely many finite-rank coefficients and its trace is the scalar principal part of the analytic rank-one numerator divided by the denominator. The map \(\mu\mapsto1/\mu\) has nonzero derivative. This proves the claimed algebraic multiplicity independently of pole-order heuristics.

For a zero \(z_0\) of order \(m\), let \(p_j=\phi^{(j)}(z_0)/j!\), \(N_0=I-z_0 A\). Comparing Taylor coefficients gives \(N_0p_0=0\), \(N_0p_j=Ap_{j-1}\) for \(1\le j<m\). Since \(N_0\) commutes with \(A\),
\[
 N_0^j p_j=A^j p_0=z_0^{-j}p_0\ne0,\qquad N_0^{j+1}p_j=0.
\]
Here \(p_0=(I-z_0V)^{-1}u\ne0\). Thus the jets are linearly independent (apply the highest nonzero power to a putative dependence) and, by the algebraic multiplicity, span the full generalized eigenspace. This covers multiple zeros without a simplicity assumption.

For zero, the exact \(L^1\) preimage criterion from the earlier note extends to complex \(\rho\): if \(I^a f=c p_\rho\) with \(c\ne0,\operatorname{Re}\rho>0\), applying \(I^{N-a}\) and comparing \(I^N f=o(x^{N-1})\) shows \(\operatorname{Re}\rho>a\) is necessary. It is sufficient with the unique preimage \(c p_{\rho-a}\). The comparison uses absolute values and the positive-real-axis definition of complex powers. If \(g>a\), put \(v=\Gamma(\gamma)p_{\gamma-a}\). Then \(Vv=u\), \(L(v)=\Gamma(\gamma)/\Gamma(\zeta)\), with \(\operatorname{Re}\zeta>0\). The kernel condition forces \(f=\tau L(f)v\); a nonzero vector requires \(\tau L(v)=1\), precisely \(\Delta=0\). If \(v\) is absent from the domain there is no such vector. At critical coupling \(Af=v\) would give \(V(f-\tau L(f)v)=v\). If \(g\le2a\) there is no preimage even in \(L^1\). Otherwise the unique preimage is \(w=\Gamma(\gamma)p_{\gamma-2a}\), with \(L(w)=\Gamma(\gamma)/\Gamma(\zeta-a)\ne0\) since \(\operatorname{Re}(\zeta-a)>0\). Yet \(L(f-\tau L(f)v)=0\), contradiction. This excludes every nonzero scalar multiple of \(v\) from the range and proves stabilization of all iterated kernels. For \(X_\gamma\), \(v/u\) is proportional to \(x^{-a}\), not continuous at zero. The ordinary integrability criteria follow from \(|v(x)|\) proportional to \(x^{g-a-1}\). This completes Theorem 1.

## 3. Entire quotient lemma: growth and ray estimates

We prove Theorem 2, using only the classical gamma/Hankel formula, Stirling, elementary complex analysis, and finite-measure moment uniqueness. The details below avoid relying on an asserted global uniform asymptotic for complex order (the order \(a\) here is real).

First, for every fixed complex \(b\), the series \(E_{a,b}\) is entire with \(\log^+M(R)=O(1+R^{1/a})\). Indeed Stirling bounds its large-\(n\) term in modulus by \(C n^C(e R^{1/a}/(an))^{an}\). For \(an\le 2eR^{1/a}\), the exponential factor is at most \(\exp(R^{1/a})\) by maximizing \(x\log(e R^{1/a}/x)\); there are \(O(1+R^{1/a})\) terms with only polynomial extra factors. The tail has a geometric bound times a polynomial. The finitely many small indices do not affect the claim. Local uniform convergence also shows \(F_\nu\) entire and of the same growth bound.

We need the following fixed-ray asymptotic. For \(z=R e^{i\theta}\), choose rays with \(\theta\not\equiv\pm a\pi/2\pmod{2\pi}\), and avoid the negative real ray if \(a\ge2\). For any integer \(N\ge1\),
\[
 E_{a,b}(z)=\frac1a
 \sum_{|\theta+2\pi k|<a\pi/2} e^{t_k}t_k^{1-b}
 -\sum_{j=1}^N \frac{z^{-j}}{\Gamma(b-aj)}
 +O(R^{-N-1}),\quad
 t_k=R^{1/a}\exp(i(\theta+2\pi k)/a).
\]
Here the finite sum includes the roots in the indicated open sector. A direct derivation: use the classical reciprocal gamma Hankel integral, on the contour \(H_r\) from infinity on the ray \(-\theta_0\) to radius \(r\), along the increasing-angle arc to \(+\theta_0\), and back to infinity, where \(\pi/2<\theta_0<\pi\). For \(r>R^{1/a}\), expansion of \(1/(t^a-z)\) by its uniformly convergent geometric series proves
\[
 E_{a,b}(z)=\frac1{2\pi i}\int_{H_r}\frac{e^t t^{a-b}}{t^a-z}\,dt .
\]
The absolute integral permits the expansion because \(|t|\ge r\) and the tails have exponential decay. Choose \(\theta_0\) just above \(\pi/2\) so that exactly the listed poles have \(|\arg t|<\theta_0\); the excluded ray condition ensures a positive separation. Deform \(r\) to 1, adding the residues \(e^{t_k}t_k^{1-b}/a\) by the residue theorem. The denominator on the two straight rays of \(H_1\) has modulus bounded below by \(c(|t|^a+R)\), since the arguments of \(t^a,z\) are separated; on the unit arc it is at least \(R-1\). Now expand to order \(N\):
\[
 \frac{t^{a-b}}{t^a-z}
 =-\sum_{j=1}^N t^{aj-b}z^{-j}
 +\frac{t^{a(N+1)-b}}{z^N(t^a-z)}.
\]
The first terms are reciprocal gamma Hankel integrals. The remainder is \(O(R^{-N-1})\) since the integral of the absolute numerator is finite on the fixed contour. This proves the expansion including all reciprocal-gamma degeneracies.

For \(0<a<2\), the sum has exactly one term on inner rays \(|\theta|<a\pi/2\), and none on outer rays \(|\theta|>a\pi/2\). On outer rays \(G\) either tends to \(\Delta\ne0\), or has a first nonzero algebraic term of order \(R^{-m}\). Indeed if all \(1/\Gamma(\zeta-aj)\) vanish for \(j\ge1\), then \(\zeta-a,\zeta-2a\) are nonpositive integers, so \(a=1\), \(\zeta\) is an integer at most one. For \(\Delta=0\), \(G(0)\ne0\) then forces \(\zeta=1\), the excluded \(e^z\) case. On an outer ray the numerator integrand \(E_{a,\gamma}(z x^a)\) is uniformly bounded in \(0\le x\le1\), by the same expansion for large argument and compactness for small argument. Hence \(|F_\nu/G|=O((1+R)^m)\) there (take \(m=0\) if \(\Delta\ne0\)).

For \(a\ge2\), at any allowed \(|\theta|<\pi\) the principal exponential uniquely dominates the finite sum because \(t_0\) has strictly largest real part, which is positive. For \(a<2\) inner rays the same holds. Write \(r=R^{1/a}\) and \(c=\cos(\theta/a)>0\). In either regime,
\[
 |G(z)|\asymp r^{1-\operatorname{Re}\zeta}e^{cr}.
\]
For \(x\ge1/2\), the expansion bounds \(|E_{a,\gamma}(zx^a)|\le C r^{1-g}e^{crx}\) when \(r\) is large. For \(x\le1/2\), the compact small-argument bound and the same large-argument estimates yield \(|E_{a,\gamma}(z x^a)|\le C(1+r)^C e^{cr/2}\). Consequently \(|F_\nu/G|=O(r^{\operatorname{Re}s})\) on inner rays; any polynomial bound is enough. All constants here may depend on the ray, parameters, and total variation of \(\nu\), but not on \(R\).

Suppose \(Q=F_\nu/G\) is entire. The quotient has the same order bound, as follows without an appeal to an unspecified factorization theorem. Jensen's formula for \(G(0)\ne0\) implies that the circular mean of \(\log^-|G|\) is at most \(\log^+M_G(R)-\log|G(0)|\). Since \(\log^+|Q|\le\log^+|F_\nu|+\log^-|G|\) off the finitely many circle zeros, its circular mean is \(O(1+R^{1/a})\). The Poisson bound for the nonnegative subharmonic function \(\log^+|Q|\) on the disk of radius \(R\), evaluated at \(|z|\le R/2\), has Poisson kernel at most three times its circular mean. Thus
\[
 \log^+M_Q(R/2)=O(1+R^{1/a}).
\]
One may choose radii avoiding zeros of \(G\); the bound for all radii follows by monotonicity.

Choose finitely many allowed rays around the circle with every gap less than \(\min(a\pi,2\pi)\), so a common integer polynomial exponent \(K\ge0\) bounds \(Q\) on them. In each sector use \(Q(z)/(z-z_*)^K\) with \(z_*\) strictly outside the closed sector, so the function is holomorphic there, of the same exponential growth bound and bounded on the boundary. The Phragmen–Lindelof argument is elementary here: for a sector of opening \(\omega<a\pi\), choose \(1/a<\eta<\pi/\omega\), multiply by \(\exp(-\epsilon(ze^{-i\theta_c})^\eta)\) where \(\theta_c\) is the central angle and the power branch is defined in that sector. Its real part in the exponent dominates a positive constant times \(|z|^\eta\) throughout the sector. Apply the maximum principle on truncated sectors (including a small fixed inner arc), let the outer radius tend to infinity, then \(\epsilon\downarrow0\). This bounds the function throughout. Hence \(Q\) has global polynomial growth, and Cauchy's coefficient estimate makes it a polynomial.

## 4. Entire quotient lemma: exact measure recovery

Let \(Q(z)=\sum_{j=0}^k q_j z^j\ne0\), \(q_k\ne0\), and \(m_n=\int x^{an}d\nu(x)\). Coefficient comparison in \(F_\nu=QG\) for \(n>k\) gives
\[
 m_n=\sum_{j=0}^k q_j
      \frac{\Gamma(an+\gamma)}{\Gamma(an+\zeta-aj)}
 \sim q_k(an)^{ak-s}.
\]
The gamma ratio asymptotic for fixed complex shifts is a direct consequence of Stirling; the terms of lower degree are smaller by positive powers of \(n\). The finite-measure moments are bounded and converge to \(\nu(\{1\})\) by dominated convergence. Thus \(\operatorname{Re}(s-ak)\ge0\); if equality holds, \(\operatorname{Im}s=0\), since a nonconstant phase \((an)^{-i\operatorname{Im}s}\) has no limit (choose integer subsequences approaching exponential progressions with phases differing by \(\pi\)). Therefore every \(t_j=s-aj\), \(j\le k\), belongs to \(\mathcal T\). In particular \(s\in\mathcal T\).

For each such order the beta integral, including the atom case \(t_j=0\), gives
\[
 \int x^{an}\,dM_{t_j}(x)
 =\Gamma(an+\gamma)/\Gamma(an+\zeta-aj),\qquad
 F_{M_{t_j}}(z)=E_{a,\zeta-aj}(z).
\]
Consequently the finite measure \(\nu'=\nu-\sum_{j=0}^k q_j M_{t_j}\) has transform equal to the polynomial
\[
 F_{\nu'}(z)=\Delta Q(z)-R(z),\qquad
 R(z)=\sum_{j=1}^k q_j\sum_{n=0}^{j-1}
            \frac{z^n}{\Gamma(\zeta-a(j-n))}.
\]
This follows simply by splitting the first \(j\) terms off \(E_{a,\zeta-aj}\).

A finite measure whose transform is a polynomial is necessarily supported at zero. Indeed all its moments \(m_n\) vanish for \(n\ge N\) for some \(N\ge1\). The measure \(x^{aN}d\nu'\) then annihilates all polynomials in \(x^a\), dense in \(C[0,1]\) by the homeomorphism \(x\mapsto x^a\) and Weierstrass. It vanishes identically; on compact subintervals away from zero divide by the positive weight to conclude that \(\nu'\) is supported at zero. Thus \(F_{\nu'}\) is constant, and it determines \(\nu'\) as this constant times \(\Gamma(\gamma)\delta_0\). The same moment argument proves injectivity of the transform on finite measures.

If \(\Delta\ne0\) and \(k\ge1\), \(\Delta Q-R\) has nonzero leading term \(\Delta q_k z^k\), impossible. Hence \(k=0\), with \(\nu=q_0(M_s+\Delta\Gamma(\gamma)\delta_0)\).

If \(\Delta=0\), the highest term of \(R\) for \(k\ge1\) is \(q_k z^{k-1}/\Gamma(\zeta-a)\), nonzero since \(\operatorname{Re}(\zeta-a)=g+\operatorname{Re}s-a>0\) for \(k\ge1\). If \(k\ge2\) this contradicts constancy. If \(k=1\), necessarily \(s-a\in\mathcal T\), and
\[
 \nu=q_0 M_s+q_1\left(M_{s-a}-\Gamma(\gamma)\delta_0/\Gamma(\zeta-a)\right).
\]
The \(k=0\) case is \(q_0M_s\). Conversely each displayed measure has transform \(G\), or \(zG\) for the second measure at critical coupling, by the same beta and initial-term identities; thus it qualifies. If \(Q=0\), moment injectivity gives \(\nu=0\). This proves Theorem 2, including independence by the different quotient degrees. It also pinpoints the extra possible atom at the origin: for a measure with no origin atom, the linear quotient at critical coupling is impossible; for a noncritical coupling even the constant quotient is impossible. At \(s=0\), \(M_s\) is an endpoint-one atom rather than an integrable density.

## 5. From measures to all Banach-space closures

On \(X\) and finite \(L^p\) each continuous linear functional has the form \(\Lambda(f)=\int f(x)h_*(x)\,dx\), with \(|h_*|\le Cw\) on \(X\), or \(h_*\in L^{p'}\) on ordinary spaces (conjugation can be incorporated in \(h_*\)). Put \(d\nu=u h_*dx\); it is finite, absolutely continuous and the representation \(\Lambda\mapsto\nu\) is injective. On \(X_\gamma\) the Riesz representation theorem gives all finite measures via \(\Lambda(u h)=\int h\,d\nu\).

For ordinary \(L^\infty\), first observe that \(Vf\) has continuous representative vanishing at zero, by translation continuity of the \(L^1\) convolution kernel and \(|Vf(x)|\le\|f\|_\infty x^a/\Gamma(a+1)\). If \(g>1\), \(u\) is continuous and vanishes at zero, so both the range and nonzero root vectors lie in the closed space \(Y=C_0[0,1]\) (here subscript zero means vanishing at the left endpoint). Every functional on \(Y\) extends to \(C[0,1]\) and is represented by a finite measure \(\eta\) modulo origin atoms. Set \(d\nu=u\,d\eta\); this removes the atom at zero and the map is injective on the dual of \(Y\), since \(u\ne0\) for \(x>0\). If \(g=1\), multiplication by \(u\) is an isometry from \(C[0,1]\) onto \(Y=u C[0,1]\). The image \(Vf/u\) extends continuously by zero at the origin, because \(|u|=1\), so range and root vectors lie in \(Y\); use arbitrary finite coordinate measures as on \(X_\gamma\). In both cases \(Y\) is norm-closed and proper in \(L^\infty\), since a discontinuity at any interior point cannot be removed by modification on a null set. All closure calculations can thus be made in \(Y\).

In every representation \(\Lambda(\phi(z))=\Gamma(\gamma)F_\nu(z)\). By the Taylor-jet spanning result, annihilating the full nonzero generalized eigenspaces is equivalent to vanishing of this transform at every zero of \(G\) to its full multiplicity, i.e. to entire divisibility. Hahn–Banach then identifies \(\mathcal S\) as the common kernel of the measures from Theorem 2 that represent continuous functionals on the particular space. On \(X\) and finite \(L^p\), absence of origin atoms forces \(\Delta=0\) and constant quotient, and absence of endpoint-one atoms also excludes \(s=0\). For \(\operatorname{Re}s>0\) the density to be represented is \(h_*=(1-x)^{s-1}/\Gamma(s)\). It is bounded relative to \(w\) iff \(\operatorname{Re}s\ge1\): if \(d\ge1\), \(w\) is bounded, and if \(d<1\), the ratio behaves as \((1-x)^{-a}\), unbounded. For ordinary \(p=1\), boundedness is the same; for \(1<p<\infty\), \(L^{p'}\) integrability is exactly \(\operatorname{Re}s>1/p\). These tests yield (a). On \(X_\gamma\) and \(Y=uC\) all measures qualify as continuous functionals, giving exactly the one or two coordinate constraints of (b). For ordinary \(L^\infty,g>1\), absence of origin atoms again forces \(\Delta=0\) and only constant quotients; \(M_s\) for \(s\in\mathcal T\) is represented by the finite measure \((1-x)^{s-1}dx/\Gamma(s)\) or \(\delta_1\), because division by \(u\) cancels the origin power. This proves the root-span assertions of (c).

For clarity the range closure can be computed independently, even when there are no eigenvalues. Let \(\Lambda\) be any functional on the space (or \(Y\) as just described) annihilating \(A\) of the entire domain. Testing on \(V^n u\) gives for \(n\ge1\), with \(m_n=\int x^{an}d\nu\),
\[
 m_n=\tau m_0\,\frac{\Gamma(an+\gamma)}{\Gamma(an+\zeta)}.
\]
Indeed use the two exact beta identities in Section 2; every test vector belongs to the domain. If \(\tau=0\), moments vanish for all \(n\ge1\), hence \(\nu=m_0\delta_0\). This is available on \(X_\gamma\) and \(Y=uC\), where it annihilates \(V\); it is not available on the other spaces. If \(\tau\ne0,m_0=0\), then all moments vanish so \(\nu=0\). Otherwise convergence and boundedness of the gamma-ratio moments force \(s\in\mathcal T\), by the same argument as Section 4. Matching moments at \(n\ge1\) shows \(\nu-\tau m_0 M_s\) supported at zero, and matching total mass gives
\[
 \nu=\tau m_0(M_s+\Delta\Gamma(\gamma)\delta_0).
\]
This is also sufficient whenever the displayed functional is continuous: write \(J_s(f)=I^s f(1)\) for positive-real-part \(s\) (or the weighted value at one if \(s=0\)). The semigroup gives \(J_s(Vf)=L(f)\); absolute Fubini is justified by the endpoint weight of order \(d=\operatorname{Re}(\delta)>0\). Also \(J_s(u)=\Gamma(\gamma)/\Gamma(\zeta)\), and if \(e_0\) is present, \(e_0(Vf)=0,e_0(u)=1\). Thus
\[
 (J_s+\Delta\Gamma(\gamma)e_0)(Af)
 =L(f)\{1-\tau\Gamma(\gamma)[1/\Gamma(\zeta)+\Delta]\}=0.
\]
When the origin atom is not available, continuity already requires \(\Delta=0\), so the formula is just \(J_s(Af)=0\) and needs no \(e_0\). For order zero this evaluation occurs only on the stated continuous subspaces; the endpoint integrals then agree with their representatives. This proves every range-closure assertion by Hahn–Banach, including purely imaginary nonzero \(s\), where no continuous endpoint obstruction exists.

Finally at critical coupling with \(s-a\in\mathcal T\), in the weighted continuous space put \(J=J_{s-a}-C e_0\). The beta/semigroup identities give \(J_{s-a}(Vf)=J_s(f)\), \(J_{s-a}(u)=C\) and the same weighted origin identities. Therefore
\[
 A^*J=J_s,\qquad A^*J_s=0,\qquad J_s(u)=\Gamma(\gamma)/\Gamma(\zeta)\ne0 .
\]
They are independent and form a chain of length two. Every generalized adjoint zero vector annihilates the nonzero root spaces because \(A\) restricts to an invertible linear map on each finite-dimensional nonzero generalized eigenspace. Theorem 2 bounds the annihilator dimension exactly and proves there are no additional generalized adjoint zero vectors. In the nonexceptional finite-integrability spaces, where \(\mathcal S=\mathcal R\), the same observation proves stabilization of the adjoint kernel. This completes Theorem 3.

## 6. Consequences, examples, and scope

* On the original normalized real family \(a=\alpha,\delta=\alpha-\beta,\gamma>\beta\ge0\), one has \(s=-\beta\). Except for \(\alpha=1,\gamma-\beta=1\), all nonzero root vectors are complete on \(X\) and every admissible finite \(L^p\). They are complete in weighted continuous coordinates for \(\beta>0\); at \(\beta=0\) their closure is exactly the endpoint-one-zero space. This strengthens the earlier dense-range statement.
* With \(\beta<0\), the sharp finite-\(p\) completeness transition is \(-\beta>1/p\) for \(1<p<\infty\) and \(-\beta\ge1\) for \(p=1\) or \(X\), at the critical coupling; the logarithmic endpoint \(-\beta=1/p\) for \(p>1\) remains dense. The distinction follows from the dual moment characterization, not an inconclusive endpoint-bump estimate.
* For \(\alpha=\gamma=1,\delta=2,\tau=1\), \(s=1,\zeta=2,\Delta=0\), the characteristic is \((e^z-1)/z\). The nonzero root span in \(C[0,1]\) is precisely the continuous periodic-endpoint, mean-zero functions: \(\int_0^1 h=0,\ h(1)=h(0)\). The range closure requires only the mean-zero constraint. This verifies the codimension-two effect in a familiar explicit example.
* For \(\alpha=\gamma=\delta=1,\tau=1\), \(G=e^z\) and \(Af(x)=-\int_x^1 f(t)dt\). Thus dense range in finite \(L^p\) does not by itself imply completeness of nonzero root vectors. The exception is real and cannot be omitted from an all-parameter theorem.
* For arbitrary \(\tau\ne0\) with \(\Delta\ne0\), even gamma-pole cases, nonzero root vectors are complete on \(X\) and admissible finite \(L^p\); the critical endpoint hyperplane disappears. In weighted continuous coordinates the single possible obstruction is the explicitly coupled endpoint functional \(J_s+\Delta\Gamma(\gamma)e_0\).
* On the finite-integrability spaces, at a critical codimension-one case, adding a zero eigenvector when it exists gives completeness of the full root system because \(I^s v(1)=\Gamma(\gamma)/\Gamma(\zeta-a)\ne0\). The zero vector itself cannot have a generalized lift; this is not in conflict with a nontrivial adjoint zero kernel.
* Complex Volterra order \(a\), noncompact unbounded realizations, Riesz-basis properties and external priority are not claimed. For the unbounded trace on ordinary \(L^p\) with \(u\in L^p,\tau\ne0\), the closed-graph-relation proof of the preceding note works unchanged with the complex trace: the closure is \(\{(f,Vf+c u):f\in L^p,c\in\mathbb C\}\), since any unbounded linear functional on a dense domain has vectors of arbitrarily small norm with prescribed scalar value.

Relevant prior context: M. Aleroev, H. Aleroeva, T. Aleroev, *Proof of the completeness of the system of eigenfunctions for one boundary-value problem for the fractional differential equation*, AIMS Mathematics 4 (2019), 714–720, DOI 10.3934/math.2019.3.714; T. S. Aleroev and Y. Li, *A relationship between the algebraic multiplicity of eigenvalues of fractional integral operators and the simplicity of zeros of Mittag–Leffler functions*, ERA 34 (2026), 813–820, DOI 10.3934/era.2026036. These establish important prior completeness or multiplicity results in specific fractional boundary-value families; the corresponding exact special cases are not claimed novel. Classical Mittag–Leffler asymptotic background: H. J. Haubold, A. M. Mathai, R. K. Saxena, *Mittag-Leffler functions and their applications*, J. Appl. Math. 2011, article 298628, DOI 10.1155/2011/298628. Section 3 instead supplies the fixed-ray expansion used here directly. Current literature search found the cited 2019 completeness theorem and later related work, but not a scoped priority clearance for the full classification. This is a new author-level supporting theorem, not an assertion that the entire statement was posed as an open original in the source.

## 7. Strict Lean certificate and review obligations

[RootCompleteness24.lean](../sims/RootCompleteness24.lean), exact Git blob 9152c267433a22710ab99378786072aef786d1c8, formalizes the finite coefficient remainder and additional adjoint-chain algebra over an arbitrary field. In the coefficient certificate, the forward array is \(b(n)=1/\Gamma(\zeta+an)\), the backward array is \(g(j)=1/\Gamma(\zeta-aj)\), and \(q_j\) is the finite polynomial coefficient array. The recursive convolution is the coefficient of \(QE\); the mixture is the coefficient of the sum of shifted full Mittag–Leffler series. The formal identity isolates the remainder, proves its leading coefficient \(q_k g(1)\), and proves that a nonzero highest shift cannot be at least two when all positive-degree residuals vanish, or even one when all residuals vanish. The exact constant correction in the linear case is also checked. The formal adjoint identities use the stated beta/semigroup linear-functional equations, with \(f_0=e_0,\ f_s=J_s,\ f_t=J_{s-a}\), and \(l=\tau L\); the two-step vanishing and nontriviality are proved. These algebraic hypotheses are ordinary theorem arguments, not additional Lean axioms.

Local Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: eleven named axiom audits passed under strict trust zero, warningAsError and error=hasSorry; only standard propext/Classical.choice/Quot.sound or no axioms. Separate leanchecker replay passed. The entire-function asymptotic, Phragmen–Lindelof growth, gamma-ratio moment convergence, beta measure representation, domain and Hahn–Banach arguments are mathematical prose, **not** Lean-formalized. The existing [ZeroSpectrum24.lean](../sims/ZeroSpectrum24.lean) separately checks the zero-kernel/preimage algebra. Independent review should focus on the ray asymptotic in arbitrary real order, the imaginary-order boundary moment argument, the atom-at-zero correction, and distinction between weighted continuous and ordinary sup-norm closures.
