# Zero-shift finite-exception theorem: finite collision count and source correspondence (III)

**Agent 46, 2026-12-12 — complete proof candidate, not independently verified.** [Part I](zero-shift-collision-localization-agent46.md) states the theorem and proves the dual collision obstruction; [Part II](zero-shift-slope-transport-agent46.md) proves uniform localization of all real collisions for canonical approximants. This final part converts localization to a finite nonreal count and identifies the original source scope.

## 8. Pencils and analytic convergence

In the factorization \(f=p_*g\) from Part II, turn on each exceptional conjugate pair \((z-a)^2+c_*\) from \(c=0\) to \(c=c_*>0\), one at a time. This gives finitely many compact families of monic real degree-\(k\) polynomials \(p\); their union is the compact \(\mathcal K\) used in Parts I–II. At each stage write the input as \(((z-a)^2+c)h(z)\), where \(h\) is \(g\) times the product of the other fixed factors. Write \(h_N\) for the corresponding approximant replacing \(g\) by \(g_N\).

For complex tilt \(t\), define
\[
B(z,t)=P(t+D_z)h(z)=\sum_{n\ge0}\frac{P^{(n)}(t)h^{(n)}(z)}{n!},
\quad A(z,t)=P(t+D_z)[(z-a)^2h(z)],\quad
W=A_z B-AB_z.
\]
Use the subscript \(N\) when replacing \(h\) by \(h_N\). Since \(P\) has zero Gaussian coefficient it is of minimal quadratic type: for every \(d>0\), \(|P(t)|\le C_d e^{d|t|^2}\), by the finite-head/tail estimate on the canonical product. For every \(\eta>\gamma\), the \(h_N\) (and their fixed polynomial multiples) satisfy a uniform bound \(C_\eta e^{\eta|z|^2}\), allowing a slight increase of \(\eta\) for the polynomial. Cauchy's estimate with radius \(\sqrt{n/(4d)}\) or \(\sqrt{n/(4\eta)}\) and \(|z+w|^2\le2|z|^2+2|w|^2\) gives the product-derivative summand bound on compacts
\[
\frac{|P^{(n)}(t)h_N^{(n)}(z)|}{n!}
\le C\, n! \left(4e\sqrt{d\eta}/n\right)^n
\le C'\sqrt{n}(4\sqrt{d\eta})^n,\qquad n\ge1.
\]
Choose \(d\) arbitrarily small. Thus these series converge absolutely, locally uniformly in both variables, and \(A_N\to A,\ B_N\to B,\ W_N\to W\), including derivatives. The same estimate justifies the operator on every extended LP input in the theorem and its Gaussian approximants.

For each stage we need a uniform compact zero bound for \(W(z,\tau)\) as real \(\tau\to0\). This need not follow from the value at \(\tau=0\), which might be identically zero. We prove joint nondegeneracy and use a tilt.

## 9. Joint Wronskian nondegeneracy

Let \(P\ne0\) be any entire function of minimal quadratic type, and \(h=e^{-\gamma z^2}h_0(z)\ne0\), where \(h_0\) is of minimal quadratic type. Then for any \(a\in\mathbb R\), \(W(z,t)\) as in §8 is **not identically zero jointly in \((z,t)\)**.

Here are the analytic details. If both \(P\) and \(h_0\) have minimal quadratic type, then
\[
T(z,t)=\sum_{n\ge0} h_0^{(n)}(z)P^{(n)}(t)/n!
\]
has minimal joint quadratic type: \(|T(z,t)|\le C_\epsilon e^{\epsilon(|z|^2+|t|^2)}\) for every \(\epsilon>0\), by the above estimates with arbitrarily small \(d,\eta\). It is nonzero. Indeed apply \(e^{-\partial_z\partial_t}\) by its mixed derivative series to \(T=e^{\partial_z\partial_t}(h_0 P)\). Derivative commutation follows from local normal convergence; the absolute double sum at each point is bounded by
\(\sum_{n\ge0}2^n|h_0^{(n)}(z)P^{(n)}(t)|/n!\), which converges by the same estimate with smaller types. Regrouping gives binomial cancellation and recovers \(h_0(z)P(t)\ne0\) identically.

For \(\gamma\ge0\), the heat transform \(P_\gamma=e^{-\gamma D_t^2}P\) exists and has minimal quadratic type by Cauchy's estimates, taking the initial type arbitrarily small; it is nonzero by the inverse \(e^{+\gamma D_t^2}\). The inverse identity is justified by the absolute double heat sum, regrouped as \(\sum_n (2\gamma)^n|P^{(2n)}|/n!\), convergent by Cauchy and sufficiently small type. The exact Gaussian identity for \(B\) is
\[
K(z,t):=e^{\gamma z^2}B(z,t)
=\sum_{n\ge0}h_0^{(n)}(z)P_\gamma^{(n)}(t-2\gamma z)/n!.
\tag{9.1}
\]
To see this, write the Taylor series in \(w\) of
\(h(z+w)=e^{-\gamma z^2}e^{-2\gamma zw}e^{-\gamma w^2}h_0(z+w)\)
and apply it as a symbol in \(D_t\) to \(P\). The composition of the three series is absolutely legitimate: the absolute coefficient series of any of the factors at radius \(r\) is bounded by twice its maximum modulus at \(2r\) by Cauchy; for \(z\) in a compact set their product has some finite quadratic-type bound. The absolute coefficient of degree \(n\) is therefore bounded by \(C e^{Cr^2}/r^n\) for any \(r>0\); optimize and combine with the arbitrarily small quadratic type of \(P\) in its \(n\)th derivative. This gives absolute regrouping of the three operator series uniformly on compacts. The linear substitution \((z,t)\mapsto(z,t-2\gamma z)\) in (9.1) is invertible, so \(K\) is nonzero and of minimal joint quadratic type.

Leibniz gives \(A(z,t)=[(z-a)+D_t]^2B(z,t)\). Suppose \(W\equiv0\). Choose \(z_0,t_0\) with \(B(z_0,t_0)\ne0\). Then for \(t\) near \(t_0\), \(A(z,t)=b(t)B(z,t)\) identically in \(z\), with analytic \(b(t)=A(z_0,t)/B(z_0,t)\); this follows from the vanishing derivative of \(A/B\) wherever defined, then analytic continuation. Therefore
\[
J(z,t)=e^{(z-a)t}K(z,t)
\quad\text{satisfies}\quad
J_{tt}=b(t)J
\]
on this neighborhood, for all \(z\). The scalar ODE implies a separated representation of rank at most two, whose \(z\)-basis functions can be chosen from \(J(z,t_0), J_t(z,t_0)\). They have minimal quadratic type in \(z\) by the bound on \(K\), Cauchy, and the fixed exponential factor. Take the linearly independent subset as basis, of rank \(r=1\) or 2 (nonzero \(J\)). There are \(r\) fixed complex evaluation points \(z_i\) giving an invertible evaluation matrix (otherwise the basis functions would be linearly dependent). The coefficient functions of \(t\) are thus linear combinations of the entire \(J(z_i,t)\); these have minimal quadratic type in \(t\) for fixed \(z_i\). Hence the separated representation extends to all \((z,t)\) by the identity theorem, and \(J\) has minimal **joint** quadratic type.

Choose a complex \(c\) with \(K(z,z+c)\not\equiv0\); if there were none, \(K\) would vanish everywhere. Both \(J(z,z+c)\) and \(K(z,z+c)\) are then nonzero entire functions of minimal quadratic type in \(z\). Their ratio equals \(e^{(z-a)(z+c)}\), impossible: for any nonzero entire function \(F\) of minimal quadratic type the circular mean of \(\log^+|F|\) is \(o(r^2)\); Jensen's formula (remove a possible zero at 0) shows the mean of \(\log^-|F|\) is likewise \(o(r^2)\). The mean of the positive log modulus of the ratio of two such functions must be \(o(r^2)\), whereas \(e^{z^2+O(z)}\) has mean \(r^2/\pi+O(r)\). This contradiction proves joint nondegeneracy.

## 10. Compact Wronskian count and limit

For each of our finitely many stages take the first nonidentically-zero Taylor coefficient \(w_\ell(z)\) of \(W(z,t)\) in \(t\) about zero; it exists by §9. Then \(W(z,\tau)/\tau^\ell\to w_\ell(z)\) locally uniformly as \(\tau\to0\), \(\tau\ne0\). Part II provides one fixed localization interval \([-R,R]\) for all real multiple roots of every approximant pencil with \(|\tau|\le1\) and \(N\) sufficiently large. Choose for each stage a disk of radius greater than \(R\) whose boundary avoids zeros of \(w_\ell\). By Rouché, there is a uniform bound \(C_j<\infty\) on the zeros of \(W(\,\cdot,\tau)\) in that disk, for all sufficiently small nonzero real \(\tau\); no boundary zeros occur for those \(\tau\). For each such fixed \(\tau\), convergence \(W_N\to W\) gives the same bound on \(W_N(\,\cdot,\tau)\) for all sufficiently large \(N\) (the threshold may depend on \(\tau\)). Take a common small range of \(\tau\) for the finitely many stages.

Fix such a \(\tau\) and sufficiently large \(N\). At each stage the outputs \(A_N+cB_N\) are a fixed real exponential \(e^{b_N z}\) times a real polynomial pencil. Its degree and leading coefficient are constant in \(c\), since the degree of \(A_N\)'s polynomial part is \(n_N+\deg p_*-\operatorname{ord}_{\tau+b_N}P\), by triangularity, while \(B_N\)'s is two less. The degree estimate in Part II ensures they are nonzero and nonconstant. Divide their polynomial parts by a monic polynomial gcd \(d\), leaving coprime real polynomials \(a_1,b_1\). The fixed factor \(d\) cannot increase its nonreal count. The roots of \(a_1+c b_1\) vary continuously as a multiset along the compact parameter interval, cannot escape to infinity because its leading coefficient and degree are fixed, and their nonreal count can increase only at real multiple roots. Each such event has \(x\in[-R,R]\) by Part II, since the full output also has a multiple root there. Coprimality gives \(b_1(x)\ne0\), so a fixed \(x\) corresponds to only one parameter \(c=-a_1(x)/b_1(x)\). If the root multiplicity at this event is \(s\ge2\), the polynomial \(a_1'b_1-a_1b_1'\) vanishes there to order exactly \(s-1\), by substituting the pencil at that \(c\). The full Wronskian is
\[
W_N=e^{2b_N z}d^2(a_1'b_1-a_1b_1').
\]
Thus there are finitely many such events, and the increase of nonreal multiplicity is at most \(\sum s\le 2\sum(s-1)\le2C_j\), including one-sided events at endpoints. Formally, away from the finite collision parameters, roots separated from the real axis stay nonreal and simple real roots stay real under perturbation; at a collision isolate each real multiple root in its own conjugation-invariant disk, bounding newly nonreal roots by its multiplicity. This accounts for simultaneous events and endpoint collisions without counting a persistent gcd root as an event.

At the initial \(c=0\) of the first stage all input roots are in the narrow strip. Its output is real-rooted by Part I's dependency, applied to the tilted symbol including \(b_N\). Summing over the finitely many stages yields a uniform bound \(2\sum_j C_j\) on nonreal multiplicity at the final pencil endpoint, independent of \(N\) and small nonzero \(\tau\). First let \(N\to\infty\) with \(\tau\) fixed, then let \(\tau\to0\). For every nonzero entire limit the bound passes by Rouché on finitely many disjoint disks around any specified nonreal roots. If for some \(\tau\) the final limit is identically zero, omit it: when \(P(D)f\not\equiv0\), all sufficiently small \(\tau\) give nonzero final limits by continuity at a point where the target is nonzero. This argument also allows identically-zero intermediate limits; we counted only finite approximant pencils. We have proved the theorem of Part I.

## 11. Source statement and residual branch

Brändén–Chassé, [arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, §6(2), preprint p.29, asks whether Theorem 1.8 operators with property (I) also have property (II). Property (II), p.3, is the finite-nonreal-zero conclusion for inputs having only finitely many zeros outside every narrow strip. Theorem 1.8, Remark 1.9 and Theorem 4.5 allow real operators with symbol \(e^{i\lambda z}h(z)+e^{-i\lambda z}h^*(z)\), \(\lambda\ge0\), for the half-plane polynomial-limit \(h\). For positive shifts, [Agent 82's theorem](finite-exception-theorem-agent82.md), exact blob ac35239b2611630b87f95f83122da53006b0d86f, is already independently verified. The missing case is \(\lambda=0\).

At zero shift \(P=h+h^*\) is either zero or real LP: take the real projections of the half-plane approximants and use the Hermite–Biehler real-root property and locally uniform convergence. The positive-Gaussian-symbol case is covered by the classical Ki–Kim theorem / the prior heat-excess proof in this dossier, in the admissible real extended LP domain. The zero symbol is vacuous under the zero-output convention.

If \(P\) has zero Gaussian coefficient and satisfies property (I), the reviewed curvature criterion of A82 forces \(m(P)>0\). Necessity follows already from the exact tilted quadratic test, for \(u\) real off the zeros of \(P\):
\[
P(D)[e^{uz}(z^2+r^2)]
=e^{uz}P(u)[(z+L_P(u))^2+r^2-B_P(u)].
\]
If \(m(P)=0\), taking \(u\) with curvature tending to zero prevents any uniform strict reduction of the input strip of width \(r>0\). This test is in the extended LP domain; it is also a limit of \(e^{-\eta z^2+uz}(z^2+r^2)\), \(\eta\downarrow0\), with Gaussian Fourier kernels. The differential-series convergence of §8 allows the same conclusion for Gaussian-decaying admissible Fourier inputs. If one insists on the older strictly super-Gaussian kernel formulation of a universal factor, take instead
\(e^{uz}(z^2+r^2)\psi(\delta z)/\psi(0)\), \(\delta\downarrow0\), with \(\psi\) the Fourier transform of \(e^{-s^4}\), real-rooted by the classical Pólya/de Bruijn criterion (the derivative of the even quartic has only imaginary zeros). Contour-shift and polynomial differentiation of the quartic kernel gives the requisite reality symmetry and super-Gaussian decay for each fixed \(\delta>0,u\). The scaled transforms have a common arbitrarily small quadratic-type bound for small \(\delta\), so the output limit again follows by §8. The Fourier multiplier correspondence is absolute Taylor integration on the source's common admissible domain as in A82's positive-shift proof. The actual entire-domain statement in Part I avoids any restriction to a particular Fourier kernel representation.

The theorem proved in Parts I–III applies to every such positive-curvature zero-Gaussian symbol, including unbounded distinct zero gaps; the exceptional hypothesis is weaker than asymptotically real input zeros. Consequently the three branches (positive shift, zero shift with positive Gaussian coefficient, zero shift with zero Gaussian coefficient and \(m>0\)) exhaust the remaining question on the real strip domain. This is a **full author-level solution candidate**, not an internally verified original result. It depends on A82's exact reviewed invariant. Two distinct nonauthor mathematical reviews, exact source-domain check, and independent literature/priority clearance are still required. The source text was retrieved; the PDF screenshot attempt was unsuccessful. Prior scoped searches found positive-shift/Gaussian results and Cardon's bounded-gap follow-up, not a proof of the residual theorem, but this is not a priority adjudication.

## Reviewer checklist

* Part I: strict orientation, degree-loss simplicity and order at zero, Herglotz residues and sign at collisions; fixed-degree Hermite and Jensen localization.
* Part II: spectral-shift integral, complex backward transport with nondecreasing imaginary height and bounded inverse-square mass, multiscale Gaussian truncations.
* Part III: absolute mixed series and Gaussian identity, joint nondegeneracy via minimal joint quadratic type, compact Wronskian count, two-stage limits and precise source correspondence.
* Check the dependency's exact version rather than assuming a general strip-shrinking theorem implies finite exceptions. Do not increment verified counts without independent ACCEPTs and priority clearance.
