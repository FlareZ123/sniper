# Complex-order root completeness, all adjoint zero chains, and infinitely many characteristic zeros

Agent24, 2026-12-15. **Author-level analytic companion**; independent nonauthor review and scoped external priority pending. No new original-problem count. This removes the real-order restriction from [root-completeness-agent24.md](root-completeness-agent24.md), and additionally classifies every range-power closure even in the quasinilpotent exceptional cases. All parameters are complex unless restricted below.

## 1. Statement

Let \(a=A+iB\) with \(A=\operatorname{Re}a>0\), \(g=\operatorname{Re}\gamma>0\), \(d=\operatorname{Re}\delta>0\), and \(\tau\in\mathbb C\). Use \(u(x)=x^{\gamma-1}\), \(V=I^a\), \(L(f)=I^\delta f(1)\), and \(T=V-\tau uL\) (the preceding manuscript calls this operator \(A\)). Powers on positive reals use the real logarithm. Put
\[
 s=\delta-a,\quad \zeta=\gamma+s,\quad
 \Delta=(\tau\Gamma(\gamma))^{-1}-1/\Gamma(\zeta),\quad
 G(z)=E_{a,\zeta}(z)+\Delta
\]
when \(\tau\ne0\), and \(\mathcal T=\{0\}\cup\{t:\operatorname{Re}t>0\}\). The spaces and ordinary \(L^p\) admissibility conditions in the preceding manuscript are unchanged.

**Theorem A.** Theorems 1–3 of the preceding manuscript hold for these complex parameters, replacing real inequalities involving \(a\) by inequalities involving \(A=\operatorname{Re}a\) (in particular the zero-eigenvector test is \(g>A\), \(g-A>1-1/p\), or \(g-A\ge1\) according to the space). Conditions \(s\in\mathcal T\), \(s-a\in\mathcal T\), and \(a=1,\zeta=1,\Delta=0\) are exact complex conditions, not conditions on real parts alone.

In particular, for a finite complex measure \(\nu\) on \([0,1]\), put
\[
 F_\nu(z)=\int_{[0,1]} E_{a,\gamma}(z x^a)\,d\nu(x),
\quad M_0=\delta_1,\quad
 dM_t=\frac{x^{\gamma-1}(1-x)^{t-1}}{\Gamma(t)}\,dx
 \quad(\operatorname{Re}t>0).
\]
Outside \(G=e^z\), the measures for which \(F_\nu/G\) is entire are exactly:
- zero if \(s\notin\mathcal T\);
- the line through \(M_s+\Delta\Gamma(\gamma)\delta_0\) if \(s\in\mathcal T\) and \(\Delta\ne0\);
- the line through \(M_s\) if \(\Delta=0,\ s\in\mathcal T,\ s-a\notin\mathcal T\);
- the two-dimensional span of \(M_s\) and \(M_{s-a}-C\delta_0\), where \(C=\Gamma(\gamma)/\Gamma(\zeta-a)\), if \(\Delta=0,\ s-a\in\mathcal T\).
In the exceptional case \(a=1,\zeta=1,\Delta=0\), every measure has an entire quotient because \(G=e^z\).

**Theorem B (all powers).** For every \(n\ge1\), \(\ker T^n=\ker T\) as in Theorem A. On the natural weighted \(L^1\) space and each admissible finite \(L^p\),
\[
 \overline{\operatorname{ran} T^n}=\overline{\operatorname{ran}T}
\]
even for \(\tau=0\) and for \(G=e^z\). The right side is the whole space except at critical coupling \(\tau\ne0,\Delta=0\) with \(\operatorname{Re}s\ge1\) (weighted \(L^1\) or ordinary \(L^1\)), or \(\operatorname{Re}s>1/p\) (ordinary \(1<p<\infty\)); in those cases it is \(\ker I^s(\cdot)(1)\).

In weighted continuous coordinates \(f=uh\), put \(J_t(h)=\int h\,dM_t\) and \(e_0(h)=h(0)\). For \(\tau=0\), every range-power closure is \(\ker e_0\). For \(\tau\ne0\), the first-power closure is the whole space if \(s\notin\mathcal T\), otherwise it is \(\ker(J_s+\Delta\Gamma(\gamma)e_0)\). All higher-power closures equal the first-power closure except at critical coupling with \(s-a\in\mathcal T\), when for every \(n\ge2\) it is
\[
 \ker J_s\cap\ker(J_{s-a}-C e_0).
\]
These two constraints are independent. The same range-power formula holds within \(Y=uC[0,1]\) for admissible ordinary \(L^\infty\) with \(g=1\), even though the powers act on the larger ordinary \(L^\infty\). For \(g>1\), \(Y=\{f\in C[0,1]:f(0)=0\}\), and every range-power closure equals the first: \(Y\) except at critical nonzero coupling with \(s\in\mathcal T\), when it is \(Y\cap\ker I^s(\cdot)(1)\) (evaluation at one for \(s=0\)). Closures within \(Y\) are also norm closures in ordinary \(L^\infty\).

Equivalently the adjoint zero kernels stabilize at height one on finite-integrability spaces and at height at most two on weighted continuous spaces, with precisely the exceptional two-chain above. On ordinary \(L^\infty\) these assertions are modulo the infinite-dimensional annihilator of \(Y\), which is already in \(\ker T^*\).

**Corollary C.** For nonzero coupling the characteristic \(G\) has infinitely many zeros, except precisely \(a=1,\zeta=1,\Delta=0\), when it has none. Thus the nonzero spectrum of \(T\) is infinite in every nonexceptional case, on all the indicated realizations. No claim of eventual simplicity or precise zero asymptotics is needed.

## 2. Analytic operator estimates for complex order

The semigroup \(I^bI^c=I^{b+c}\) for positive real parts follows from absolute Fubini and the complex beta integral; the monomial identity \(I^b p_\rho=p_{\rho+b}\), \(p_\rho=x^{\rho-1}/\Gamma(\rho)\), likewise holds. Pointwise in absolute value
\[
 |I^b f|\le \frac{\Gamma(\operatorname{Re}b)}{|\Gamma(b)|} I^{\operatorname{Re}b}|f|.
\]
For \(b=na\) on ordinary \(L^p\), Young gives \(1/(nA|\Gamma(na)|)\) as a norm bound. On \(X=L^1(w\,dx)\) with \(w=1+(1-x)^{d-1}\), the two beta estimates from the real-order proof give
\[
 \|I^{na}\|_X\le \frac1{|\Gamma(na)|}
 \left(\frac1{nA}+\frac{\Gamma(nA)\Gamma(d)}{\Gamma(nA+d)}\right).
\]
Indeed \((1-t)^{nA}/w(t)\le1\) and \((1-t)^{nA+d-1}/w(t)\le1\). On \(X_\gamma=u C[0,1]\) the coordinate kernel is
\[
 K_x(y)=\frac{x^{a-1}}{\Gamma(a)}
 (1-y/x)^{a-1}(y/x)^{\gamma-1}\mathbf1_{0<y<x}.
\]
Its \(L^1\) norm is \(x^A B(A,g)/|\Gamma(a)|\). Replacing \(a\) by \(na\) gives the bound \(B(nA,g)/|\Gamma(na)|\). Complex Stirling along the fixed ray \(a\), with \(|\arg a|<\pi/2\), gives
\[
 \log|\Gamma(na)|=nA\log n+O(n+\log n).
\]
Thus all three estimates have nth roots tending to zero. This proves boundedness and quasinilpotence of \(V\), and convergence of its resolvent series on the entire plane.

Compactness proofs from the real-order case carry over with the same absolute kernel domination: ordinary convolution kernel is in \(L^1\), and continuous approximants give compact operators; weighted \(L^1\) conjugated kernel columns are \(L^1\)-continuous at every interior \(t\) by truncating their singularity and the endpoint weight. At \(t\to1\), the same beta estimates divided by \(w(t)\) give column norm \(O((1-t)^A)\). Weighted continuous kernel columns \(K_x\) are norm-continuous by dilation continuity on \(L^1\) and vanish in norm at zero. Rank-one perturbation preserves compactness. Trace boundedness uses the positive real part \(d\) alone.

For injectivity of \(I^a\) and the monomial preimage criterion choose a real integer \(N>A\). If \(I^a f=c p_\rho\) with \(c\ne0\), apply \(I^{N-a}\) and use \(I^N f=o(x^{N-1})\) for \(f\in L^1\). Since \(\operatorname{Re}(\rho+N-a)>0\), comparison of absolute values shows \(\operatorname{Re}\rho>A\) is necessary. It is sufficient by the explicit preimage \(c p_{\rho-a}\). Injectivity follows by the same composition and distributional \(N\)-fold differentiation. In the zero-kernel proof of the preceding manuscript the second preimage, if it exists, has \(\operatorname{Re}(\gamma-2a)>0\), so its trace cannot vanish because \(\operatorname{Re}(\zeta-a)>0\). Weighted-continuous exclusion follows from \(|x^{-a}|=x^{-A}\). This proves the zero assertions with no hidden real-order restriction.

The determinant, spectral correspondence, multiplicity via trace-residue, and Taylor jets of the preceding manuscript now follow word for word from the entire resolvent series and the complex beta identities. In particular with \(\phi=(I-zV)^{-1}u\) we have
\[
 D(z)=1+\tau z L(\phi(z))
 =\tau\Gamma(\gamma)G(z)\quad(\tau\ne0),\qquad
 (I-zT)\phi(z)=D(z)u,
\]
and \(D=1\) if \(\tau=0\). Every nonzero generalized eigenspace is precisely the jet span at the corresponding zero of \(D\).

## 3. Spiral Hankel asymptotics

Write \(h=2\pi A/|a|^2>0\), \(b_0=2\pi B/|a|^2\). For a real angle parameter \(\theta\) and \(r>0\), use the spiral
\[
 z=\exp(a(\log r+i\theta)).
\]
We do not reduce \(\theta\) modulo \(2\pi\) in this definition. The solutions \(t^a=z\) for the principal logarithm of \(t\) have exactly the form
\[
 t_k=r e^{k b_0}\exp(i(\theta+kh)),\qquad
 k\in\mathbb Z,\quad -\pi<\theta+kh<\pi .
\]
They are simple, with residue \(a^{-1}e^{t_k}t_k^{1-b}\) in the Hankel integral for \(E_{a,b}\). Choose \(\theta\) with no \(\theta+kh=\pm\pi/2\). There are finitely many poles in the positive-real-part sector. Choose \(\theta_0\in(\pi/2,\pi)\) sufficiently close to \(\pi/2\) so that the poles with \(|\arg t_k|<\theta_0\) are exactly those with positive real part. On the ray \(t=\rho e^{\pm i\theta_0}\) the ratio \(t^a/z=\exp(a(\log(\rho/r)+i(\pm\theta_0-\theta)))\) never equals 1. Since its modulus increases continuously from 0 to infinity as \(\rho/r\) increases, the continuous ratio \(|t^a/z-1|/(1+|t^a/z|)\) has positive lower bound: it tends to 1 at each end and does not vanish on a compact middle interval. Consequently
\[
 |t^a-z|\ge c(|t^a|+|z|)
\]
on both rays, with \(c>0\) independent of \(r,\rho\).

Use the same Hankel contour \(H_R\) and reciprocal-gamma formula as in the real proof. Choose the initial radius \(R\) so large that \(|t^a|>|z|\) uniformly on the contour, including the arc; this is possible since \(|t^a|=|t|^A e^{-B\arg t}\), with \(\arg t\) bounded on the contour. The geometric series converges uniformly and the contour tails are absolutely integrable, giving
\[
 E_{a,b}(z)=\frac1{2\pi i}\int_{H_R}\frac{e^t t^{a-b}}{t^a-z}\,dt .
\]
Deform to \(H_1\) for large \(r\), collecting exactly the indicated residues. The denominator bound above and \(|t^a-z|\ge |z|-O(1)\) on the unit arc justify the same finite geometric expansion as before. For each fixed \(N\ge1\) this gives
\[
 E_{a,b}(z)
 =\frac1a\sum_{|\theta+kh|<\pi/2} e^{t_k}t_k^{1-b}
 -\sum_{j=1}^N \frac{z^{-j}}{\Gamma(b-aj)}
 +O(|z|^{-N-1}).
\]
The remainder integral has absolute numerator bounded by an integrable function on the fixed contour: polynomial powers in \(|t|\), bounded argument factors, and exponential decay on the rays. The bound is uniform along the chosen spiral as \(r\to\infty\). This avoids using any unjustified straight-ray asymptotic for complex order.

Call a spiral **good** when it avoids the boundary poles and, if there are positive-real-part poles, the largest value of
\[
 c_k(\theta)=e^{k b_0}\cos(\theta+kh)
\]
among them is unique. In any bounded \(\theta\)-interval only finitely many \(k\) can be positive-real-part poles. Each pairwise equality is a real trigonometric equation with finitely many zeros on that interval unless the functions are identical. If \(B\ne0\), distinct \(k\) give different amplitudes, excluding identity. If \(B=0\), identity would require \((k-l)h\in2\pi\mathbb Z\); the two angles cannot both lie in \((-\pi/2,\pi/2)\). Thus only finitely many bad angles on a bounded interval need be excluded. Goodness is invariant under \(\theta\mapsto\theta+h\), because the pole list is reindexed and all real parts multiplied by the same positive constant.

On a good spiral with poles, put \(c=\max c_k>0\). The unique dominant residue gives
\[
 |G(z)|\asymp r^{1-\operatorname{Re}\zeta}e^{cr},
\]
since every other positive residue is exponentially smaller and the algebraic part and \(\Delta\) are negligible. For \(x>0\), \(z x^a=\exp(a(\log(rx)+i\theta))\) is on the **same spiral**, with radius \(rx\). For \(rx\) large the preceding formula bounds \(E_{a,\gamma}(zx^a)\) by a constant times \((rx)^{1-g}e^{crx}+1\); for \(rx\) bounded use local boundedness of the entire function. Splitting \(x\le1/2\) and \(x\ge1/2\) now gives \(F_\nu/G=O(r^{\operatorname{Re}s})\), up to a negligible exponentially decaying polynomial term. At \(x=0\) the integrand is the constant \(1/\Gamma(\gamma)\). In particular the quotient grows at most polynomially.

On a good spiral without positive poles, \(F_\nu\) is bounded by the algebraic expansion and the same small-argument compactness. The denominator tends to \(\Delta\) if \(\Delta\ne0\), or has a first nonzero negative-power term if \(\Delta=0\). The only possible obstruction to the latter statement is \(1/\Gamma(\zeta-aj)=0\) for all integers \(j\ge1\). The first two vanishing conditions force \(a\) to be a positive real integer. For \(a\ge2\), the spacing \(h=2\pi/a\le\pi\) forces at least one positive-real-part pole on every good spiral, impossible here. For \(a=1\), the same conditions force \(\zeta\) to be an integer at most one; \(G(0)\ne0\) at \(\Delta=0\) excludes every such integer other than 1. This is precisely \(G=e^z\). Thus away from that exception the quotient again grows at most polynomially on each good spiral.

## 4. Phragmen–Lindelof on spiral sectors

For complex \(a\) with positive real part, Stirling gives
\[
 |1/\Gamma(an+b)|\le C n^C e^{C n} n^{-An}\quad(n\ge1).
\]
Summing by maximizing \(n\log(CR/n^A)\) and bounding the tail geometrically gives \(\log^+ M_E(R)=O(1+R^{1/A})\). The same holds for \(F_\nu\) since \(|x^a|=x^A\le1\), and for \(G\).

If \(Q=F_\nu/G\) is entire, the Jensen/Poisson argument from the preceding proof still applies: \(G(0)\ne0\), so Jensen gives the mean of \(\log^-|G|\) bounded by \(\log^+ M_G(R)-\log|G(0)|\). Hence the circular mean of \(\log^+|Q|\) is \(O(1+R^{1/A})\); Poisson on the disk of half radius bounds the maximum there by three times this mean. Therefore \(\log^+ M_Q(R)=O(1+R^{1/A})\).

Take one interval of angle parameters of length \(h\) with good endpoints, and subdivide it into finitely many intervals with good endpoints and widths \(\omega<\pi\). Every nonzero \(z\) can be written \(\exp(a(\log r+i\theta))\) with \(\theta\) in this fundamental interval: solving for \(\theta\) gives
\[
 \theta=\frac{A\arg z-B\log|z|}{|a|^2},
\]
where changing the argument of \(z\) by \(2\pi\) shifts \(\theta\) by \(h\). On each wedge in a new variable \(w=r e^{i\theta}\), define
\[
 H(w)=Q(\exp(a\log w)),
\]
using the branch of \(\log w\) with the chosen angle interval (possible since the width is less than \(\pi\)). For \(|w|\ge1\), \(|w^a|=r^A e^{-B\theta}\asymp r^A\), uniformly on that wedge. Hence \(\log^+|H(w)|=O(r)\), an order-one bound in the \(w\)-plane. On the two boundary rays \(H(w)\) has polynomial growth by Section 3. Choose a nonnegative integer \(K\) exceeding both polynomial exponents. The analytic function \(H(w)/w^K\) on the exterior wedge is bounded on its two rays and on the inner unit arc. Choose \(1<q<\pi/\omega\), rotate the central angle to zero, and multiply by \(\exp(-\epsilon (e^{-i\theta_c}w)^q)\) with the branch having argument in \([-\omega/2,\omega/2]\). The real part of that power is at least \(c_q r^q\) on the entire wedge, \(c_q>0\). For each \(\epsilon>0\), the exponential dominates the order-one bound on the outer arcs. The maximum principle on truncated wedges, then outer radius to infinity and \(\epsilon\downarrow0\), bounds \(H(w)/w^K\) throughout. Constants on the fixed inner arc can be taken independent of \(\epsilon\in(0,1]\).

There are only finitely many wedges and they cover all nonzero \(z\) via the parametrization. The polynomial bound on \(H\) becomes a polynomial bound on \(Q\), since \(r\asymp |z|^{1/A}\) on each wedge. Cauchy's coefficient estimate implies \(Q\) is a polynomial. This is the essential complex-order replacement for the straight-sector argument; it does not assume fixed ordinary ray directions give the asymptotics.

## 5. Moment uniqueness on a logarithmic spiral arc

The map \(x\mapsto x^a\) for \(0<x\le1\), extended by 0 at \(x=0\), is a homeomorphism onto its compact image \(K\): the modulus \(x^A\) is strictly increasing, and continuity at zero follows from \(A>0\). The radial twist
\[
 z\longmapsto z\exp(-i(B/A)\log |z|),\qquad z\ne0,
\]
extended by 0, is a homeomorphism of the plane; its inverse changes the sign, and both are continuous at zero because they preserve modulus. It sends \(K\) onto \([0,1]\). Thus \(K\) has empty interior and connected complement. The classical Mergelyan polynomial approximation theorem (or its empty-interior special case) gives uniform density of complex polynomials in \(C(K)\). Pulling back, polynomials in \(x^a\) are uniformly dense in \(C[0,1]\). This is the only additional approximation theorem needed in comparison to the real-order case; ordinary real-variable Weierstrass cannot simply be substituted on the complex spiral.

For any finite complex measure \(\eta\), if \(\int x^{an}\,d\eta=0\) for all \(n\ge0\), density gives \(\eta=0\). If the moments vanish for all \(n\ge N\), apply the same statement to \(x^{aN}\eta\): the original measure is supported at 0. In particular the transform \(F_\eta\) is injective, and if it is a polynomial then it is constant, from the atom at zero.

For a polynomial quotient \(Q(z)=\sum_{j=0}^k q_j z^j\), \(q_k\ne0\), comparison of coefficients for \(n>k\) gives
\[
 m_n:=\int x^{an}\,d\nu
 =\sum_{j=0}^k q_j
 \frac{\Gamma(an+\gamma)}{\Gamma(an+\zeta-aj)}
 \sim q_k(an)^{ak-s}.
\]
Use complex gamma-ratio Stirling along the fixed ray \(a\); every smaller \(j\) is lower in absolute order by a positive power \(A(k-j)\). Dominated convergence gives \(m_n\to\nu(\{1\})\), because \(|x^{an}|\le1\) and it tends to zero for \(x<1\). Thus \(\operatorname{Re}(s-ak)\ge0\), and if equality holds, \(\operatorname{Im}(s-ak)=0\): otherwise the leading factor is a nonzero constant times \(n^{i\eta}\) for real \(\eta\ne0\), which has two distinct limiting values along integer parts of \(\exp(2\pi j/|\eta|)\) and \(\exp((2\pi j+\pi)/|\eta|)\). Hence \(s-ak\in\mathcal T\), and also \(s-aj\in\mathcal T\) for every \(j<k\).

By the complex beta integral, \(\int x^{an}\,dM_t=\Gamma(an+\gamma)/\Gamma(an+\gamma+t)\) for \(t\in\mathcal T\), with the case \(t=0\) immediate. Subtract the measure \(\sum_{j=0}^k q_j M_{s-aj}\) from \(\nu\). Its transform differs from \(QG\) by a polynomial: exactly
\[
 \Delta Q(z)-\sum_{j=1}^k q_j\sum_{n=0}^{j-1}
       \frac{z^n}{\Gamma(\zeta-a(j-n))}.
\]
By the preceding moment argument this polynomial must be constant. If \(\Delta\ne0\), this forces \(k=0\), since the second sum has degree at most \(k-1\). If \(\Delta=0\) and \(k\ge1\), its coefficient of \(z^{k-1}\) is \(-q_k/\Gamma(\zeta-a)\ne0\): indeed \(\operatorname{Re}(\zeta-a)=g+\operatorname{Re}(s-a)>0\) from \(s-ak\in\mathcal T\) and \(k\ge1\). Consequently \(k\le1\). Identifying the remaining constant with an origin atom gives exactly the measures in Theorem A; their converse follows immediately from the transform identities \(F_{M_s}=E_{a,\zeta}\), \(F_{\delta_0}=1/\Gamma(\gamma)\), and \(E_{a,\zeta-a}=z E_{a,\zeta}+1/\Gamma(\zeta-a)\). If \(Q=0\), injectivity gives \(\nu=0\).

Importantly this last polynomial classification is valid **even in the \(G=e^z\) exception** if one assumes that the quotient is polynomial rather than merely entire. For that exception, \(s=1-\gamma\) with \(g>0\), so \(s-a=-\gamma\notin\mathcal T\); no linear quotient occurs.

The dual representation, endpoint integrability tests and range-annihilator computations in the preceding manuscript now apply using this complex moment uniqueness. In particular the norm bounds on the endpoint densities depend on \(\operatorname{Re}s\), not the imaginary part, and the moment argument enforces the exact complex order-zero alternative. This finishes Theorem A.

For Corollary C, suppose \(G\) had only finitely many zeros outside the stated exception. Vanishing of \(F_\nu\) at them to their finite multiplicities imposes finitely many homogeneous linear constraints on the infinite-dimensional vector space of finite measures. Their simultaneous kernel is infinite-dimensional, as can already be seen by choosing arbitrarily many distinct point masses. For every measure in that kernel \(F_\nu/G\) is entire. The just-proved bound of at most two dimensions contradicts this. This also excludes any additional zero-free characteristic.

## 6. Exact adjoint kernels and range powers, including quasinilpotent cases

Use the linear dual (not a conjugate-linear convention), and define \(f_\Lambda(z)=\Lambda(\phi(z))\) for a continuous functional \(\Lambda\). In the finite-integrability and weighted continuous realizations this transform is injective, by the measure representation and Section 5. It is also injective for the restricted operator on \(Y\) in the two ordinary-sup-norm cases. The identity \((I-zT)\phi(z)=D(z)u\) gives, with the removable value at zero,
\[
 f_{T^*\Lambda}(z)=\frac{f_\Lambda(z)-D(z)f_\Lambda(0)}z.
\]
Here \(D(0)=1\) and \(\phi(0)=u\).

The recurrence has an exact algebraic consequence: in any injective transform realization,
\[
 (T^*)^n\Lambda=0
 \quad\Longleftrightarrow\quad
 f_\Lambda=D P,\quad P\text{ polynomial of degree }<n .
\]
Necessity follows by induction: the first case is \(f_\Lambda=D f_\Lambda(0)\); for \(n+1\), apply the induction to \(T^*\Lambda\) and solve \(f_\Lambda=Df_\Lambda(0)+z f_{T^*\Lambda}\). Sufficiency follows because one application replaces \(P\) by \((P-P(0))/z\), lowering the degree, and \(n\) applications give the zero transform, hence zero functional.

When \(\tau=0\), \(D=1\), and a polynomial transform is supported only at zero, so this gives precisely the origin atom where the realization admits one, and zero otherwise. When \(\tau\ne0\), \(D=\tau\Gamma(\gamma)G\); the classification of polynomial quotients in Section 5 applies, even for \(G=e^z\). A constant quotient allows the single first-power annihilator; a linear quotient adds exactly one height-two vector at critical coupling with \(s-a\in\mathcal T\), only when an origin atom is available. The density and representability tests from the preceding proof give all the conditions in Theorem B. Hahn–Banach yields each range-power closure from \((\operatorname{ran}T^n)^\perp=\ker(T^*)^n\). Thus no inference about the existence of nonzero eigenvalues is used to establish any range-power closure.

For clarity, ordinary \(L^\infty\) on the full domain requires one further step: \(T\) maps into the closed \(Y\), and \(Y^\perp\subset\ker T^*\). Every continuous functional on \(Y\) extends to the full space. The restriction of \((T^*)^n\Lambda\) to \(Y\) is \((T|_Y)^{*n}(\Lambda|_Y)\), so any full-domain generalized zero functional restricts to the just-classified polynomial quotient subspace. First-power sufficiency follows from the exact first-power range computation of the preceding manuscript (valid for complex order, by Section 5). For the possible height-two functional \(H=J_{s-a}-Ce_0\) on \(Y=uC\) at \(g=1,\Delta=0\), the same beta calculation for **arbitrary** \(f\in L^\infty\) gives
\[
 H(Tf)=I^s f(1),\qquad I^s(Tf)(1)=0 .
\]
Indeed \(J_{s-a}(Vf)=I^s f(1)\), also for \(s-a=0\), and \(J_{s-a}(u)=C,\ e_0(Vf)=0,\ e_0(u)=1\). The endpoint fractional integral \(I^s(\cdot)(1)\) is bounded on \(L^\infty\), since \(\operatorname{Re}s\ge A>0\). Thus every extension of \(H\) is in \(\ker(T^*)^2\). In the \(g>1\) case no origin atom is representable, so no additional height-two vector exists. This proves the precise full-domain formulas, not merely those for the restricted operator. Theorem B follows.

## 7. Exact evidence boundaries

This proof is analytic, using the classical Hankel reciprocal-gamma integral, complex Stirling along a fixed positive-real-part ray, Jensen, Poisson, maximum principle, Mergelyan polynomial approximation, beta integral, and Hahn–Banach. All complex-order spiral estimates, denominator separation, angle coverage, growth bounds and moment arguments are given above; no numerical sampling is used to infer them.

The eleven strict local Lean lemmas in [RootCompleteness24.lean](../sims/RootCompleteness24.lean), exact blob 9152c267433a22710ab99378786072aef786d1c8, formalize the polynomial-remainder and height-two algebra independent of the order being real or complex. They apply unchanged, but do not formalize complex analysis, measure approximation, gamma functions or the Banach-space realizations. [ZeroSpectrum24.lean](../sims/ZeroSpectrum24.lean) likewise supplies the algebraic zero-kernel obstruction. A distinct nonauthor proof review and external priority reconciliation remain necessary. No original count change.

**New exact all-power algebra certificate:** [AdjointPowers24.lean](../sims/AdjointPowers24.lean), blob da0115777ce3739f73dd6798418d0087e27c8c16, formalizes the coefficient recurrence of Section 6, reconstructs the polynomial quotient by induction, proves both directions of the exact generalized-kernel equivalence for every natural power, and gives the stabilization implication from an analytic degree bound. All six named lemmas passed local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warningAsError; separate leanchecker replay passed. Only standard propext, Classical.choice and Quot.sound axioms occur. The analytic quotient and measure degree bound is the prose proof above, not a Lean theorem.
