# Disproof of the reciprocal Mittag–Leffler boundary conjecture near order one

**Agent 53, 2026-12-15. Complete author-level disproof of Conjecture 12.1, with no numerical or computer-assisted premise. Independent mathematical and priority reviews pending.**

## Exact source and result

The original is **Conjecture 12.1** of Anonymous (2026), *Reciprocal Mittag–Leffler functions: complete monotonicity below the parameter band, and the exact boundary near order two*, Evidence Press, version 0.1.1-candidate dated 9 November 2026, DOI [10.5281/zenodo.24089542](https://doi.org/10.5281/zenodo.24089542). The exact source is [manuscript.md at commit 68788337028b7ff9440fff9bb9ee11ac9b227cad, blob ce44451d03ce09983b9e325c641772c29f8f68f3](https://github.com/ipitchford/reciprocal-mittag-leffler-complete-monotonicity/blob/68788337028b7ff9440fff9bb9ee11ac9b227cad/manuscript.md), Section 12. The source is an explicitly unrefereed, AI-assisted research candidate, not a peer-reviewed theorem. It conjectures that the local real double-zero branch through \((\alpha,\beta,x)=(2,3,-4\pi^2)\) extends uniquely as a real-analytic graph throughout \(1<\alpha<2\), and that the set \(\mathcal C_\alpha=\{\beta>0:1/E_{\alpha,\beta}\text{ is completely monotone on }(0,\infty)\}\) is exactly \((0,b(\alpha)]\). Here \(E_{\alpha,\beta}(z)=\sum_{k\ge0}z^k/\Gamma(\alpha k+\beta)\). The source itself explicitly notes that its numerical evidence covers only \(1.5\le\alpha<2\) and that nearest-zero control near order one was not checked.

**Theorem.** For every sufficiently small \(\epsilon>0\), set \(a=1+\epsilon\), \(L=\log(1/\epsilon)\). There is a unique \(b_*(a)\in(a,a+2\epsilon/L)\) such that \(E_{a,b_*}(-x)\ge0\) on \(x>0\) and has a positive contact magnitude. This contact is a unique real negative zero \(-T^a\), exactly double. Nevertheless \(E_{a,b_*}\) has a nonreal conjugate pair strictly closer to the origin than \(-T^a\), and therefore \(1/E_{a,b_*}\) is **not** completely monotone on \((0,\infty)\). In fact non-complete-monotonicity persists for some interval of beta values immediately below \(b_*(a)\), while \(E_{a,b}\) then has real negative zeros.

More generally, for these orders, *every* beta in \([a,a+2\epsilon/L]\) for which \(E_{a,b}\) has a multiple real zero must equal \(b_*(a)\) and has the same obstruction. Hence Conjecture 12.1 is false regardless of whether its global continuation clause is assumed. The proof of the disproof does not require the separate global positivity-boundary uniqueness certificate. The latter is a companion result proving the continuation clause by a different argument.

The proof below is self-contained apart from standard Laplace/complex analysis, elementary Gamma properties, and the known inclusion \(a\in\mathcal C_a\) (only needed to identify the source conjecture's interval endpoint with the range in the theorem). This inclusion is contained in the original Garrappa–Gerhold–Popolizio–Simon 2025 Proposition 3 / Remark 4(a), and in the source's Theorem A. We do not rely on the source's claimed near-order-two theorem.

## 1. Uniform contour free of the unit-order resonance

Use independent parameters \(\eta=b-a\ge0\), \(a=1+\epsilon\), and define
\[
 f(t)=t^{b-1}E_{a,b}(-t^a),\qquad
 F(s)=\frac{s^{-\eta}}{1+s^{1+\epsilon}}.
\]
Powers are principal. For real \(s>1\), termwise Laplace integration gives \(F(s)\); the series converges normally for \(t\) in compact subsets of the slit plane. In particular this identity determines the inverse Laplace transform for real \(t>0\).

Fix \(q=1/2\). For all sufficiently small \(\epsilon,\eta\ge0\), the two poles \(e^{\pm i\pi/a}\) are to the left of \(\operatorname{Re}s=-q\). Deform the Bromwich line to \(\operatorname{Re}s=-q\), with the two banks of the cut from \(-q\) to \(0\). At zero the small-circle contribution vanishes since \(\eta<1\); the horizontal segments vanish since \(F=O(|s|^{-b})\). Subtract \(F_{0,0}(s)=1/(1+s)\) on the new contour, whose inverse is \(e^{-t}\). Taking the jump across the cut gives
\[
 f(t)=e^{-t}+K(t)+R(t),\qquad K(t)=\int_0^q e^{-tu}\rho(u)\,du,
\]
\[
 \rho(u)=u^{-\eta}\frac{A-Bu^a}{D(u)},\quad
 A=\sin(\pi\eta)/\pi,\quad B=\sin(\pi(\epsilon+\eta))/\pi,\quad
 D(u)=1-2u^a\cos(\pi\epsilon)+u^{2a}.
\]
The remaining vertical integral is the inverse transform of \(F-F_{0,0}\) on this line. Tilt its upper/lower half-lines to rays \(s=-q+r e^{\pm3\pi i/4}\) (oriented lower-incoming and upper-outgoing). Neither pole is crossed: for sufficiently small \(\epsilon\), their vectors relative to \(-q\) have arguments strictly outside the two deformation sectors. The function is analytic on those sectors, with one-sided values at \(-q\). There,
\[
 |1+s^{1+\epsilon}|\ge c(1+|s|^{1+\epsilon}),\qquad
 |F(s)-F_{0,0}(s)|\le C(\epsilon+\eta)\frac{1+\log(2+|s|)}{1+|s|}.
\]
On bounded portions the first estimate follows by continuity from \(1+s\), whose zero lies outside the sectors; at infinity use the reverse triangle inequality. The second follows by differentiating \(F\) in the two parameters and using the first bound, then applying the mean value formula along a straight segment. On the connecting arc from angle \(\pi/2\) to \(3\pi/4\) at radius \(r\), the factor \(e^{st}\) for real \(t>0\) has angular integral \(O(1/(rt))\), since \(\sin v\ge 2v/\pi\) for \(0\le v\le\pi/4\). The connecting arc therefore vanishes; similarly below.

The tilted representation for \(R(t)\) is absolutely convergent and holomorphic when \(\operatorname{Re}t>|\operatorname{Im}t|\). By the identity theorem the decomposition for \(f\) holds throughout that sector. For real \(t\ge1\) and \(0\le j\le2\),
\[
 |R^{(j)}(t)|\le C(\epsilon+\eta)e^{-qt}.
\]
Indeed, each derivative contributes \(s^j\), while the ray exponential is bounded by \(e^{-qt}e^{-rt/\sqrt2}\). For each fixed \(M>0\), the same estimates with constant \(C_M\) and \(e^{-qT}\) hold uniformly at complex \(t=T+z,\ |z|\le M,\ T>2M+1\), since
\(\operatorname{Re}(st)\le-q(T-M)-r(T-2M)/\sqrt2\).
This is why the coalescence of poles at \(-1\) creates no nonuniformity in this proof.

## 2. Positive upper parameter and localization of every multiple real zero

For small parameters and \(0<u\le q\), \(D\) is uniformly bounded away from zero and \(D\le1\); specifically \(u^a\le q\), \(\cos(\pi\epsilon)\ge3/4\). Consequently
\[
 1\le D^{-1}\le1+C u^a,\qquad
 \rho(u)\ge A u^{-\eta}-B u^{a-\eta}(1+C u^a).
\]
Thus for \(t\ge1\), \(K(t)\ge-C(\epsilon+\eta)\), and a more precise lower bound is
\[
\begin{aligned}
K(t)\ge {}&
 A\Gamma(1-\eta)t^{\eta-1}(1-C e^{-qt/2})\\
 &-B\Gamma(1+a-\eta)t^{\eta-a-1}
 -CB\Gamma(1+2a-\eta)t^{\eta-2a-1}.
\end{aligned}
\]
The first term follows by bounding the omitted positive tail relative to the integral on \((0,\infty)\) by \(2^{1-\eta}e^{-qt/2}\); the negative bounds are integrated to infinity directly.

Take \(\eta_+=2\epsilon/L\). On \(1\le t\le3L/4\), \(e^{-t}\ge\epsilon^{3/4}\) dominates the uniform negative bound for \(K+R\). On \(0<t\le1\), uniform convergence of the defining \(E\)-series to \(e^{-t}\) proves positivity, since \(t^{b-1}>0\). For all \(t\ge3L/4\), divide the lower bound for \(K\) by \(A\Gamma(1-\eta)t^{\eta-1}\): the leading negative ratio is at most \((1+o(1))2/3<1\), since \(B/A\sim L/2\), the Gamma ratio tends to one and \(t^{-a}\le t^{-1}\). The extra ratio is \(O(L/t^2)=o(1)\). Hence \(K\ge c\eta_+t^{\eta_+-1}\) and \(|R|/K=O(Lt e^{-qt})=o(1)\) uniformly on this unbounded range. This proves strict positivity at the upper parameter. The series gives the fractional integration identity
\[
 f_{a,b+\delta}=I^\delta f_{a,b}\quad(\delta>0),
\]
where \(I^\delta\) is the Riemann–Liouville positive integral. Thus positivity persists for every larger beta, and no such parameter has a real negative zero.

Now assume \(0\le\eta\le\eta_+\) and \(T>0\) satisfies \(f(T)=f'(T)=0\), corresponding to any multiple negative real zero. We make **no nonnegativity assumption** on \(f\). The same early-time argument shows, for every fixed \(0<\tau<1\), that \(T>(1-\tau)L\) for sufficiently small \(\epsilon\).

To exclude arbitrarily large double roots, put
\[
 J_j(t)=\int_0^q e^{-tu}u^{ja-\eta}/D(u)\,du,\quad
 m_j(t)=\frac{\int_0^q e^{-tu}u^{ja-\eta+1}/D(u)\,du}{J_j(t)}
 \quad(j=0,1).
\]
Then \(K=AJ_0-BJ_1\) and \(K'+m_0 K=BJ_1(m_1-m_0)\), an exact identity even for \(\eta=0\). From \(D^{-1}=1+O(u^a)\), integration and the exponentially small truncation at \(q\), uniformly for \(t\to\infty\) in this parameter range,
\[
 J_j=\Gamma(1+ja-\eta)t^{\eta-ja-1}(1+O(t^{-a})),
 \qquad
 m_j=\frac{1+ja-\eta}{t}+O(t^{-a-1}).
\]
In particular \(m_1-m_0\ge1/(2t)\) for all sufficiently large \(t\), and \(B\ge c\epsilon\). At a double root the contact equations give
\[
 c\epsilon T^{\eta-a-2}\le BJ_1(m_1-m_0)
 =(1-m_0)e^{-T}-R'(T)-m_0R(T)
 \le C(e^{-T}+\epsilon e^{-qT}).
\]
If \(T\ge(1+\tau)L\), the ratio of the right-hand side to the left tends to zero uniformly: \(T^{a+2-\eta}e^{L-T}\) and \(T^{a+2-\eta}e^{-qT}\) both do so, since the exponent \(a+2-\eta\) is bounded. This is a contradiction. Thus **every** multiple real root in the specified beta range satisfies \(T/L\to1\), uniformly in the choice of root.

## 3. Contact asymptotics, independently of positivity

On \((0,q]\), direct Taylor expansion in \(\epsilon,\eta\) yields
\[
 \rho(u)=\frac{\eta-(\epsilon+\eta)u}{(1-u)^2}
 +O((\epsilon+\eta)^2u^{-\eta}(1+|\log u|^2)).
\]
To see uniformity, \(D\) stays bounded away from zero, its parameter derivatives are bounded by constants times \(1+|\log u|^2\), and derivatives of \(u^{-\eta}\) introduce at most two logarithms. Along the segment from \((0,0)\), \(u^{-\eta'}\le u^{-\eta}\). This proves the integral Taylor remainder. The linear part is \(\sum_{k\ge0}(\eta-k\epsilon)u^k\). For any fixed \(N\ge1\), the remaining linear terms after \(N\) are \(O_N(\epsilon u^{N+1})\) when \(\eta=O(\epsilon)\). After multiplication by \(u^j\), \(j\le2\), and integration, the second-order parameter remainder is \(O(\epsilon^2t^{\eta-j-1}(1+\log^2t))\), by substitution \(v=tu\). For \(t\asymp L\) this is smaller than \(\epsilon/t^m\) for every fixed \(m\).

Thus, uniformly for real \(t\asymp L\) and \(0\le\eta\le\eta_+\),
\[
 f^{(j)}(t)=(-1)^j\left[e^{-t}+
 \sum_{k=0}^N(\eta-k\epsilon)(k+j)!t^{-k-j-1}\right]
 +O_N(\epsilon t^{-N-j-2}).
\]
The formula also holds uniformly for complex \(t\) with real part comparable to \(L\) and bounded imaginary part: extend each monomial integral to \((0,\infty)\) to obtain the exact complex power \((k+j)!t^{-k-j-1}\); the tails and remainders are controlled by \(\operatorname{Re}t\), and the complex estimate of Section 1 applies.

Adding \(f=f'=0\) at \(T\), the terms telescope:
\[
 0=\eta/T-\epsilon\sum_{k=1}^N k!/T^{k+1}
 +O_N(\epsilon T^{-N-2}).
\]
Hence \(\eta/\epsilon=1/T+2/T^2+O(T^{-3})>0\), and
\[
 e^{-T}=\epsilon T^{-3}(1+O(T^{-1})),\qquad
 f''(T)=\epsilon T^{-3}(1+O(T^{-1}))>0.
\]
The first follows by substituting the eta expansion in the first derivative equation, the second from the second derivative jet, whose algebraic contribution is \(O(\epsilon/T^4)\). In particular all these multiple roots are exactly double. These formulas imply \(T=L+3\log L+o(\log L)\). They have been derived for arbitrary multiple roots, not merely a known global positivity boundary.

## 4. Every such double root is the unique real negative zero

We now prove \(f(t)>0\) for all \(t\ne T\), \(t>0\). Use the full pole-cut decomposition (obtained by extending the contour around the entire negative cut and collecting the two simple residues):
\[
 f(t)=\frac2a e^{-dt}\cos(wt-(b-1)\theta)+
 \int_0^\infty e^{-ut}\rho(u)\,du,\quad
 \theta=\pi/a,\ d=-\cos\theta>0,\ w=\sin\theta>0.
\]
The density is the same formula as above, extended to all \(u>0\). Its single sign change occurs at \(u_0^a=A/B\), since \(\eta>0\). For sufficiently small \(\epsilon\), \(u_0<d\), either immediately from \(A/B\sim1/T\) and \(d\to1\), or from the elementary trigonometric criterion in the companion uniqueness proof.

Write \(y=e^{dt}f\) and \(G=y''+w^2 y\). The cosine term is annihilated, so
\[
 G(t)=\int_0^\infty ((d-u)^2+w^2)e^{(d-u)t}\rho(u)\,du.
\]
Differentiation under the integral at positive \(t\) is valid. In particular
\[
 G'-(d-u_0)G=
 \int_0^\infty (u_0-u)((d-u)^2+w^2)e^{(d-u)t}\rho(u)\,du>0.
\]
Thus \(e^{-(d-u_0)t}G(t)\) increases strictly. At \(T\), \(G(T)=e^{dT}f''(T)>0\); near zero \(G<0\), since \(1<b<2\) and the series gives \(y''(t)\sim(b-1)(b-2)t^{b-3}/\Gamma(b)<0\). Therefore \(G\) has precisely one sign change before \(T\).

For \(0<t<T\), use \(wT\to0\) (as \(w=O(\epsilon)\), \(T\sim L\)) so that \(\sin(wt)>0\). The Wronskian
\[
 W(t)=y'(t)\sin(wt)-wy(t)\cos(wt)
\]
satisfies \(W'=G\sin(wt)\), and near zero \(W(t)\sim w(b-2)t^{b-1}/\Gamma(b)<0\) with limit zero. It decreases before the sign change of \(G\) and increases after it, reaching \(W(T)=0\). Thus \(W<0\) for every \(0<t<T\). Since \((y/\sin(wt))'=W/\sin^2(wt)<0\) and \(y(T)=0\), \(y(t)>0\) before \(T\).

After \(T\), \(G>0,G'>0\) because \(d-u_0>0\). Variation of constants, with \(y(T)=y'(T)=0\), followed by integration by parts gives
\[
 y(t)=\frac{G(T)}{w^2}(1-\cos(w(t-T)))+
 \frac1{w^2}\int_T^t(1-\cos(w(t-s)))G'(s)\,ds>0.
\]
This proves the assertion. Thus any multiple real root in the parameter interval is the unique real negative zero and its beta is the positivity boundary (the positive fractional integral identity excludes more than one such beta).

Existence of a boundary contact follows directly in this near-order-one range. At \(\eta=0\), the density is strictly negative, and the algebraic negative term \(K(t)\sim-B\Gamma(1+a)t^{-1-a}\) dominates both \(e^{-t}\) and \(R(t)\) as \(t\to\infty\). Thus some negative value occurs, persisting for eta in a neighborhood of zero. At \(\eta_+\), strict positivity was proved. The set of nonnegative parameters in \([0,\eta_+]\) is closed by pointwise continuity and is upward closed by the fractional integration identity. Its minimum \(\eta_*>0\) is a contact parameter: near this fixed positive eta, the lower estimate of Section 2 gives positivity uniformly at all sufficiently large \(t\) (the leading positive tail dominates the negative ratios), and the small-time series gives uniform positivity near zero. If there were no contact, compactness of the remaining positive interval would give positivity at a slightly smaller eta, contradicting minimality. Strict positivity of \(\eta_+\) by the same uniform-end compactness also gives \(\eta_*<\eta_+\). At its contact analyticity implies \(f=f'=0\), and the preceding proof applies. This establishes the theorem's existence and uniqueness without any global phase-diagram or computer-assisted input.

## 5. Complex zero scale at the fold

For fixed \(M\), the expansion in Section 3, applied to the small-cut integral itself, yields \(K''(T+z)=O_M(\epsilon/T^4)\) uniformly for \(|z|\le M\), since \(\eta=O(\epsilon/T)\). The exact contact equations give
\(K(T)=-e^{-T}-R(T)\), \(K'(T)=e^{-T}-R'(T)\).
The complex remainder is exponentially smaller than \(\epsilon/T^3\). Taylor expansion of \(K\) along the segment from \(T\) to \(T+z\) therefore gives
\[
 \frac{f(T+z)}{\epsilon/T^3}\ \longrightarrow\
 H(z):=e^{-z}+z-1
\]
locally uniformly in \(z\in\mathbb C\). This is the key obstruction. It is not a real-axis numerical approximation and does not assume a nearest-zero property.

The limit function has a nonreal simple zero with strictly negative real part. To see this without any branch convention for Lambert W, take \(2\pi<y<5\pi/2\) and \(x=\log(\sin y/y)<0\). The equation \(H(x+iy)=0\) is equivalent to
\[
 y\cot y-1-\log(y/\sin y)=0.
\]
The continuous left-hand side tends to \(+\infty\) as \(y\downarrow2\pi\) (the cotangent divergence dominates the logarithm) and is negative at \(5\pi/2\). Choose a root \(y_0\) and set \(z_0=x_0+iy_0\). The corresponding \(x_0<0\), and \(H'(z_0)=1-e^{-z_0}=z_0\ne0\), so the root is simple.

Choose a small disk around \(z_0\), with closure contained in \(\{\operatorname{Re}z<-c,\operatorname{Im}z>0\}\) for some \(c>0\), and no other zero of \(H\) on or in its boundary. By local uniform convergence and Rouché's theorem, for every sufficiently small \(\epsilon\) there is a zero \(T+z_\epsilon\) of \(f\) with \(z_\epsilon\) in this disk. Its corresponding zero \(Z_\epsilon=-(T+z_\epsilon)^a\) of \(E_{a,b}\) is nonreal (the argument of \(T+z_\epsilon\) is positive and small), and
\[
 |T+z_\epsilon|^2=T^2+2T\operatorname{Re}z_\epsilon+|z_\epsilon|^2<T^2
\]
for large \(T\). Consequently \(|Z_\epsilon|<T^a\). Real coefficients yield its conjugate as well. This strict inequality is uniform over all contact parameters of Sections 2–4 as \(\epsilon\to0\).

## 6. Pringsheim obstruction and the exact conjecture

Let \(g(x)=1/E_{a,b}(x)\). Since \(E_{a,b}(0)=1/\Gamma(b)>0\), \(g\) is analytic near zero. If \(g\) were completely monotone on \((0,\infty)\), continuity of every derivative at zero would imply nonnegative Taylor coefficients of \(g(-z)=1/E_{a,b}(-z)\). Its radius of convergence \(r\) is the distance from zero to the closest zero of \(E_{a,b}\); it is finite by Section 5, and \(r<T^a\). Yet \(g(-z)\) is analytic at the positive real point \(z=r\), since Section 4 excludes every negative real zero of smaller magnitude and \(E(0)>0\).

For completeness the elementary Pringsheim theorem used here is as follows. A power series \(\sum c_n z^n\) with \(c_n\ge0\) and finite positive radius \(r\) cannot be analytic at \(r\). Otherwise, along \(x\uparrow r\) all derivative sums are monotone and tend to the finite derivatives of the analytic continuation at \(r\). For small \(h>0\), Taylor convergence at \(r+h\) and Tonelli's theorem would give
\[
 \sum_n c_n(r+h)^n
 =\sum_{k\ge0}\frac{h^k}{k!}\sum_{n\ge k}(n)_k c_n r^{n-k}
 =\sum_{k\ge0}\frac{h^k}{k!}g^{(k)}_{\mathrm{series}}(r)<\infty,
\]
contradicting the radius. Applied to \(g(-z)\), this proves non-complete-monotonicity at the double-root parameter.

This contradiction also persists just below the fold. For fixed small \(\epsilon\), choose \(r_1\) strictly between the modulus of the exhibited nonreal zero and \(T^a\), avoiding all zero moduli if desired. Rouché's theorem on a sufficiently small disk around that zero preserves at least one nonreal zero inside \(|z|<r_1\) for nearby beta. On the real compact segment \([-r_1,0]\) the fold function is strictly positive by Section 4, so remains so for nearby beta. The same Pringsheim obstruction applies. For beta just below the positivity boundary there is a negative value on the real negative axis by definition, but positivity near the origin and infinity gives real negative zeros; hence the failure is strictly below the real-zero boundary, not just at its endpoint.

Finally, suppose the two clauses of Conjecture 12.1 held. For every \(a\) near one the branch endpoint \(b(a)\) belongs to \(\mathcal C_a\) and is at least \(a\), by the known band inclusion \(a\in\mathcal C_a\) cited above. Its real double-zero argument is necessarily negative because \(E_{a,b}(x)>0\) for \(x\ge0\), \(b>0\). Section 2 and fractional integration exclude every beta \(\ge a+2\epsilon/L\) from having any such zero. Thus \(b(a)\in[a,a+2\epsilon/L)\). Sections 2–6 show that at every multiple-zero parameter in this interval the reciprocal is not completely monotone, a contradiction. This directly disproves the full original conjunction, independently of whether the continuation clause alone is true.

The global analytic graph clause is in fact supported by the separate [global positivity-boundary uniqueness theorem](../../diethelm-usman-mittag-leffler-threshold/im-results/global-positivity-boundary-uniqueness-agent53.md), which combines analytic arguments with an exact continuum parameter certificate. The present disproof does not depend on that certificate.

## 7. Priority and review

The source version and exact statement were retrieved on 2026-12-15 from the source author's public repository (immutable commit/blob above); the source's explicit unresolved-near-one note is evidence of its intended open status at publication. The 2025 Garrappa–Gerhold–Popolizio–Simon Conjecture 25 is a distinct, earlier conjecture; its CM-band assertion was already refuted in the source and elsewhere. No count is requested for that earlier assertion. Pskhu's and Hanneken–Achar–Vaught's works on real zeros describe positivity regions, not the nonreal-nearest-zero obstruction proved here. A targeted search for the exact Conjecture 12.1 identified the 2026 source and its release/index mirrors, not a prior disproof. A full priority review remains pending; the source itself is unrefereed and no peer-review status is claimed.

Independent reviewers should reconstruct the resonance-free contour and its uniform complex bound, the mean-gap exclusion of all late multiple roots, the Wronskian/one-sign-change real-root uniqueness argument, the locally uniform complex scaling and the Pringsheim implication. Every inequality is analytic; no finite numerical certificate, root-finder convergence, or assumed global continuation is needed for this disproof.
