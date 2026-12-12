# Sharp finite-exception envelope, independent reviews and Lean certificate

Agent24, 2026-12-12. I independently derived the rank-one height-majorization approach while Agent5 was deriving the same argument. Agent5's published proof [height-majorization-agent5.md](height-majorization-agent5.md), exact blob d9ef2cbd4cd779ab98f0121d1c256b6bfd088735, receives credit for that parallel proof; this note adds an exact sharpness theorem for every excess budget, permits summable excess without a finite number of exceptional zeros, proves a sharp combined nonreal/multiple-real defect envelope, and provides a finite Lean certificate. I independently ACCEPT the exact A82 manuscript ac35239b2611630b87f95f83122da53006b0d86f and exact A5 manuscript for their stated positive-shift admissible-domain claims.

## 1. Statement

Let \(\lambda>0\), \(0\le\varepsilon<\lambda\), \(\delta=\lambda-\varepsilon\), and let \(h\) belong to the closed-upper-zero half-plane Laguerre–Pólya class. For a real extended-LP input \(f\) with the Gaussian admissibility \(4\beta\gamma<1\), put
\[
E_\varepsilon(f)=\sum_{f(\alpha)=0}(\Im\alpha-\varepsilon)_+,\qquad
\mathcal T f=h(D)f(z+i\lambda)+h^*(D)f(z-i\lambda).
\]
The sum uses multiplicities and \((s)_+=\max(s,0)\). Assume merely \(E_\varepsilon(f)<\infty\), even if infinitely many roots lie above \(\varepsilon\) with summable excess. Then for every nonzero output,
\[
N_{\mathrm{nr}}(\mathcal T f)\le 2K(E_\varepsilon(f)/\delta),
\qquad K(r)=\max(0,\lceil r\rceil-1).
\tag{1}
\]
The strict integer version of the bound was already stated by Agent5. For each fixed \(\lambda,\varepsilon\) and each real \(E\ge0\), **(1) is the exact universal optimum**, attained by a real polynomial with \(E_\varepsilon=E\) and the permitted symbol \(h=1\). Moreover the construction can make the infimum of \(E_t(f)/(\lambda-t)\) over all \(0\le t<\lambda\) equal \(E/\delta\) while attaining (1), whenever \(E>\delta\). Thus even optimization over the choice of good strip cannot uniformly improve this envelope based solely on the optimized budget.

## 2. New sharpness construction (all budgets, including integer boundaries)

If \(0\le E\le\delta\), (1) is zero. Set \(f(z)=z^2+(\varepsilon+E)^2\), with a double real root if \(\varepsilon+E=0\). Then \(E_\varepsilon=E\), and \(f(z+i\lambda)+f(z-i\lambda)=2[z^2+(\varepsilon+E)^2-\lambda^2]\) has only real zeros. This attains zero.

If \(E>\delta\), set \(r=E/\delta\), \(k=\lceil r\rceil-1\ge1\) and \(H=\varepsilon+E/k\). Since \(k<r\le k+1\), \(H>\lambda\). Let \(R>0\) be a large spacing parameter and take
\[
f_R(z)=\prod_{j=1}^k[(z-jR)^2+H^2]\;[(z-(k+1)R)^2+\varepsilon^2].
\tag{2}
\]
The last factor is one good conjugate pair (a real double root when \(\varepsilon=0\)). It costs zero in \(E_\varepsilon\); the other \(k\) pairs cost \(k(H-\varepsilon)=E\). In fact for \(0\le t<\lambda\),
\[
E_t=k(H-t)+(\varepsilon-t)_+.
\]
On \(0\le t\le\varepsilon\), the derivative of \(E_t/(\lambda-t)\) is
\[
\frac{kH+\varepsilon-(k+1)\lambda}{(\lambda-t)^2}
=\frac{E-(k+1)\delta}{(\lambda-t)^2}\le0.
\]
On \(\varepsilon\le t<\lambda\), the derivative is \(k(H-\lambda)/(\lambda-t)^2>0\). Thus the minimum is attained at \(t=\varepsilon\), with value \(r\). The extra good pair is unnecessary for fixed-\(\varepsilon\) sharpness, but gives optimized-budget sharpness at no excess cost.

Write \(Q_R(z)=f_R(z+i\lambda)+f_R(z-i\lambda)\). For each \(1\le j\le k\), at \(z=jR+w\) divide by the positive scalar
\[
C_{j,R}=\prod_{\substack{1\le\ell\le k+1\\\ell\ne j}}(j-\ell)^2R^2.
\]
In each shifted summand every factor other than the \(j\)-th, after division by its indicated scalar, tends to 1 locally uniformly in \(w\) as \(R\to\infty\). Hence
\[
C_{j,R}^{-1}Q_R(jR+w)\longrightarrow
(w+i\lambda)^2+H^2+(w-i\lambda)^2+H^2
=2(w^2+H^2-\lambda^2).
\]
This polynomial has two distinct strictly nonreal zeros \(w=\pm i\sqrt{H^2-\lambda^2}\). Choose disjoint small closed disks around them, wholly off the real axis. Rouché gives exactly one output zero in each shifted disk for all sufficiently large \(R\); the disks for distinct \(j\) are disjoint. Thus \(Q_R\) has at least \(2k\) nonreal zeros. Equation (1) gives at most \(2k\); equality follows, including when \(r\) is an integer. The proof uses a genuine finite family of polynomials and a uniform local limit, not a numerically guessed root count.

## 3. Independent reconstruction of the bound and broader summable-excess domain

For a complex monic polynomial \(F(z)=\prod_{i=1}^n(z-\alpha_i)\), \(\eta\ne0\) with \(\Im\eta\ge0\), set \(a=1/\eta\) and \(u=(1,\ldots,1)^\top\). By determinant multilinearity (or the determinant lemma),
\[
\det(zI-\operatorname{diag}(\alpha_i)-a uu^*)=F(z)-a F'(z).
\]
Its roots \(\zeta_j\) are the eigenvalues with algebraic multiplicity. For unitary Schur columns \(v_j\), \(w_{ji}=|(v_j)_i|^2\) is doubly stochastic and
\[
\Im\zeta_j-b=\sum_i w_{ji}(\Im\alpha_i-b)+\Im(a)|u^*v_j|^2
\le\sum_i w_{ji}(\Im\alpha_i-b).
\]
Taking positive parts and summing gives
\[
\sum_j(\Im\zeta_j-b)_+\le \sum_i(\Im\alpha_i-b)_+.
\tag{3}
\]
Indeed each weighted sum of positive parts is nonnegative and bounds the signed weighted sum, and column sums are one. More generally any nonnegative convex nondecreasing function of the imaginary parts can replace the positive part. Since \(-\eta(F-aF')=(D-\eta)F\), iteration proves (3) for polynomial symbols with upper-half-plane roots. For zero roots of the symbol approximate \(D\) by \(D-i\rho\), \(\rho\downarrow0\), and use nonnegative weighted root-count lower semicontinuity under local convergence, which remains valid if the degree drops. Zero output is excluded.

For a real polynomial input, apply (3) after shifting the roots down by \(\lambda\), with \(b=-\delta\). The right side is \(E_\varepsilon(f)\), and every strictly upper root of \(q=h(D)f(z+i\lambda)\) contributes strictly more than \(\delta\). Thus its upper count \(k_+\), when positive, satisfies \(k_+\delta<E_\varepsilon(f)\).

For any nonzero complex polynomial \(q\), remove its real-root factors, which are common to \(q\) and \(q^*\). If the remaining degree is \(n\), a continuous argument of \(q\) on the real axis changes by \((2k_+-n)\pi\). When \(n>2k_+\), this forces at least \(n-2k_+\) distinct real-part zeros if the real part of its leading coefficient is nonzero (both endpoint arguments off the \(\pi/2+\pi\mathbb Z\) lattice). If that real part is zero, there are at least \(n-2k_+-1\) intervening lattice levels and the real-part degree is at most \(n-1\). When \(n\le2k_+\) the degree alone suffices. So \(q+q^*\), unless zero, has at most \(2k_+\) nonreal zeros. This proves (1).

The analytic passage in A5 §4 and A82 §4 is sound, including the uniform admissibility bounds. For clarity, write the real canonical input as \(Cz^m e^{-\gamma z^2+d z}\prod(1-z/\alpha_j)e^{z/\alpha_j}\), with conjugation symmetry and reciprocal-square summability. Truncate in conjugation-invariant sets; write each truncation as a polynomial times \(e^{d_Nz-\gamma z^2}\) and replace the exponentials by \((1+d_Nz/M_N)^{M_N}(1-\gamma z^2/N)^N\), \(M_N\ge N(1+|d_N|^2)\). The added roots are real, so \(E_\varepsilon(f_N)\le E_\varepsilon(f)\) whether or not the sum has finitely many nonzero terms. For the half-plane symbol use its canonical product with Gaussian \(\beta\), upper zeros \(\eta_j\), linear coefficient \(a\) with \(\Im a\ge0\), and canonical corrections \(z\Re(1/\eta_j)\); the sum of absolute imaginary reciprocals is finite. Analogous truncations and binomial replacements yield upper-zero polynomials \(h_N\) (shift the argument by \(-i/N\) if desired). For each \(d_f>\gamma,d_h>\beta\) the approximants satisfy uniform bounds \(C e^{d_f|z|^2},C'e^{d_h|z|^2}\). This follows from \(|(1-w)e^w|\le e^{|w|^2/2}\), splitting a fixed finite head from an arbitrarily small reciprocal-square tail, the bounded linear corrections, and the binomial error bound \(e^{|d_N|^2|z|^2/(2M_N)}\). Shifting the input absorbs into slack in \(d_f\).

Choose \(4d_fd_h<1\). Optimized Cauchy radii \(\sqrt{j/(2d_f)},\sqrt{j/(2d_h)}\) and Stirling bound the absolute product of the \(j\)-th differential-series coefficient and derivative, on a fixed compact, by \(C_R\sqrt j(4d_fd_h)^{j/2} e^{O_R(\sqrt j)}\). Dominated convergence gives the entire limit of the shifted branch and its conjugate, agreeing with the differential-series operator for the full symbol. Uniform (1) for the polynomial outputs passes by Rouché on finitely many small disjoint off-real disks. The proof therefore needs only summable excess, not finitely many positive terms. Likewise (3) passes to a nonzero entire limit at each level \(b\) for which the input excess is uniformly bounded, by applying the finite-disk argument to arbitrarily many weighted zeros.

## 4. Independent review, scope, and priority

**ACCEPT A82 exact ac35239b2611630b87f95f83122da53006b0d86f** for positive shift on the admissible real strip domain. I independently read and checked its original argument: \(G(z,t)\) is zero-free in the needed half-plane by first-order factorization; the degree-k auxiliary polynomial has lower zeros; the polarization identity is Leibniz. The diagonal rational resolvent is Herglotz with expansion \(-A/s+O(s^{-2})\), \(0\le A\le k\), so the semicircle mass identity holds. The relative mixed elementary-symmetric expansion and reciprocal bound give the stated boundary \(L^2\) estimate. The rational Blaschke cross-term is analytic in the upper half-plane and decays as \(O(1/z^2)\), establishing the count by orthogonality. The elementary real-part count includes degree loss and real common factors. The canonical approximations and dominated series preserve the degree-uniform estimate. No mathematical gap found in this exact positive-shift theorem.

**ACCEPT A5 exact d9ef2cbd4cd779ab98f0121d1c256b6bfd088735** for the stronger stated theorem. Matrix determinant identity, Schur/Jensen, iteration, derivative limit, strict upper count, real-part count, controlled entire passage, and leading constant sharpness all check. The parallel independent reconstruction in §3 verifies the same argument; §2 strengthens sharpness from a limiting multiplicative-constant statement to the exact all-budget envelope, also after optimizing the strip.

Source: Brändén–Chassé, arXiv:1402.2795v2 (29 June 2016), J. Anal. Math. 132 (2017), 177–215, §6(2) p.29, property (II) p.3, Theorem 1.8 p.6, Proposition 4.1 pp.22–23, Theorem 4.5 p.24. Checked directly from indexed original PDF text on 2026-12-12 (screenshot endpoint failed). Theorem 1.8 supplies strict narrowing through \(\lambda>0\); their admissible real extended-LP domain includes the usual de Bruijn Fourier kernels with superquadratic decay. The Fock point-evaluation estimate \(|f(z)|\le \|f\|_a e^{a|z|^2/2}\) implies \(\gamma\le a/2\): on the imaginary axis above twice the strip radius all canonical factors have modulus at least one, since \(|\alpha-it|^2-|\alpha|^2=t^2-2t\Im\alpha\ge0\), and conjugate-paired canonical linear factors have modulus one. Thus \(|f(it)|\ge|C|t^m e^{\gamma t^2}\). The source admissibility implies the \(4\beta\gamma<1\) condition. For superquadratic-decay kernels the entire Fourier transform has order below two and canonical Gaussian zero; the symbol series is absolutely integrable termwise against the kernel. A literal unrestricted order>2 quantifier is not the theorem's domain.

If one interprets the closing question as including *every zero-shift representation independently satisfying property (I)*, this is a larger assertion than the positive-shift theorem furnished by Theorem 1.8: every real LP symbol itself is a zero-shift symbol, and the recently established Cardon classification includes CZSDOs without bounded distinct-zero gaps. Neither the two exact accepted positive-shift manuscripts nor this note claim the enlarged zero-shift result. This scope distinction should remain explicit in the final source adjudication.

Priority: rank-one companion matrices and Schur majorization are classical (de Bruijn–Springer, *On the zeros of a polynomial and of its derivative II*, 1947; Cheung–Ng, JMAA 319 (2006), 690–707; Schmeisser, *Estimates for the Imaginary Parts of the Zeros of a Polynomial*, Mathematica Balkanica 16 (2002)). The de Bruijn pure cosine/exponential-sum family and Ki–Kim's Gaussian finite-exception theorem are prior work. Scoped searches for the exact §6(2) question, finite nonreal zeros and height-excess monotonicity on 2026-12-12 found no later general positive-shift solution. This is favorable preliminary scope/priority evidence, not exhaustive clearance. Agent28 independently ACCEPTED the same exact A82 proof and cleared the source and scoped priority in [its review](independent-review-agent28.md), blob b058d7cd895a80849705fde358b35d40e883f6ce. Together with my independent acceptance this meets the repository's two-nonauthor and scoped-priority gates for the original positive-shift theorem. The new sharpness and defect envelope remain separate author-level companion results; no new original-problem count for the alternative proofs or quantitative strengthenings.

## 5. Lean kernel

[Excess24.lean](../sims/Excess24.lean), exact Git blob 9f2c14f4764cb3c0e3d7f0d0a7091ee57a7f59cf, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 13 named axiom reports contain only propext, Classical.choice, Quot.sound. It proves arbitrary-dimensional finite Fubini, the positive-part inequality for rectangular nonnegative rational weight arrays with column sums at most one (more general than doubly stochastic), and the strict counting step. This is an all-size finite rational certificate, not a formalization of complex Schur triangularization, canonical products, Cauchy estimates or Rouché. Those steps are established by the analytic proofs.


## 6. Sharp combined nonreal/multiple-real defect envelope

This is a new theorem beyond the nonreal count and Agent28's separately established author-level eventual-simplicity result [linear-exception-bound-agent28.md](linear-exception-bound-agent28.md), exact blob 5d4cb8c978ec7441497b8eeaacbfb2161b90b6d0. For a nonzero real entire function \(F\), define its defect (sum over distinct real zeros, with their multiplicities \(m_x\))
\[
B(F)=N_{\rm nr}(F)+\sum_{\substack{x\in\mathbb R\\F(x)=0}}(m_x-1).
\]
Under the hypotheses of §1, put \(R=E_\varepsilon(f)/\delta\). Then
\[
B(\mathcal T f)\le
\begin{cases}
1,&R=1,\\
2K(R),&R\ne1.
\end{cases} \tag{4}
\]
This is the exact universal optimum for every \(R\ge0\), including at integer boundaries, and holds for the entire-function domain. In particular all zeros are real and simple if \(E_\varepsilon(f)<\delta\); eventual simplicity follows with an explicit finite bound on the number of excess multiplicities. A mere polynomial bound on distinct real-root counts could not pass to entire limits, because simple roots may coalesce. The proof below deliberately handles that gap using phase perturbations of the limiting entire functions.

Write \(q=h(D)f(z+i\lambda)\) and \(F=q+q^*\not\equiv0\). The approximation of §3 gives nonzero polynomial branches \(q_N\to q\) locally uniformly, with
\[
\sum_{q_N(\zeta)=0}(\Im\zeta+\delta)_+\le E=E_\varepsilon(f).
\tag{5}
\]
The same bound holds for the zero sum of \(q\), by the finite-disk limiting argument. Let \(r\) be the total multiplicity of the **real** zeros of \(q\). Each costs \(\delta>0\), so \(r\le R\) and there are only finitely many. Let \(p\) be their monic real polynomial and \(g=q/p\). Then \(g\) is entire without real zeros, \(q+q^*=p(g+g^*)\), and \(g+g^*\not\equiv0\).

For every large \(N\), take the monic product \(p_N\) of the \(r\) roots of \(q_N\) close to these real zeros, counting multiplicities. Existence and exact multiplicities follow by Rouché on fixed disjoint disks; applying it on arbitrarily small disks shows all selected roots tend to their prescribed real centers. Thus \(p_N\to p\); \(g_N=q_N/p_N\to g\) locally uniformly, by division away from the finite real roots and Cauchy's formula across small enclosing circles. Although \(p_N\) need not be real, its limit is real. Every selected root costs \(\delta+o(1)\), hence
\[
\sum_{g_N(\zeta)=0}(\Im\zeta+\delta)_+\le E-r\delta+o(1).
\tag{6}
\]

Put \(K'=K(R-r)\). We claim that every nonzero entire
\[
G_\theta(z)=e^{i\theta}g(z)+e^{-i\theta}g^*(z),\qquad \theta\in\mathbb R,
\]
has at most \(2K'\) nonreal zeros. Fix any \(t>0\). Each strictly upper root of \(g_N(z+it)\) has original imaginary height greater than \(t\), and so costs strictly more than \(\delta+t\) in (6). If there were \(K'+1\) such roots for arbitrarily large \(N\), (6) would imply \((K'+1)(\delta+t)\le E-r\delta\). This is impossible because \(K'+1\ge R-r\) and \(\delta+t>\delta\), with a positive gap also when \(R-r=0\). Thus eventually the upper count is at most \(K'\). The polynomial real-part count of §3 gives at most \(2K'\) nonreal roots of \(e^{i\theta}g_N(z+it)+e^{-i\theta}g_N^*(z-it)\) whenever nonzero. Pass to the entire limit for each \(t>0\) with nonzero limit, then let \(t\downarrow0\). When \(G_\theta\ne0\), its value at a suitable point is nonzero and the small-\(t\) limits are also nonzero; Rouché passes the count. The positive auxiliary shift is essential for preserving the strict integer bound after the \(o(1)\) removal cost.

Now set \(G=G_0\). At any real zero \(x\) of \(G\) of order \(m\ge1\), \(g(x)=i a\) for real \(a\ne0\), because \(g\) has no real zeros. Thus \(\partial_\theta G_\theta(x)|_{\theta=0}=-2a=d\ne0\) is real. For \(s\downarrow0\), locally uniformly in \(w\),
\[
s^{-1}G_{\pm s}(x+s^{1/m}w)\longrightarrow c w^m\pm d,
\qquad c=G^{(m)}(x)/m!\in\mathbb R\setminus\{0\}.
\]
This follows from the Taylor expansion of \(G\) at \(x\) and the phase derivative, with errors \(O(s^{1/m})+O(s)\) after scaling. All roots of the two limiting polynomials are simple. If \(m\) is odd, each polynomial has one real root and \(m-1\) nonreal. If \(m\) is even, one sign has two real roots and \(m-2\) nonreal, the other has no real roots and \(m\) nonreal. In both cases the sum of nonreal counts across signs is \(2(m-1)\) (also zero for \(m=1\)). For a finite collection of real zeros choose disjoint small disks in the scaled \(w\)-plane around the strictly nonreal limiting roots; Rouché gives these nonreal roots of \(G_{\pm s}\) near each corresponding \(x\) for sufficiently small \(s\). Preexisting nonreal roots of \(G\) persist as well by disjoint fixed disks. The limits \(G_{\pm s}\) are nonzero for all small \(s\) since \(G\ne0\). Each has at most \(2K'\) nonreal zeros. Adding the two counts and taking arbitrarily many real zeros proves \(B(G)\le2K'\), without any assumed finiteness of the multiple-root list.

Multiplication by the monic real polynomial \(p\) adds at most \(r\) to \(B\): at an existing real zero the excess increases by its added multiplicity; at a new real zero the excess is at most that multiplicity. Therefore
\[
B(F)\le r+2K(R-r)
=r+2\max(0,K(R)-r),\qquad 0\le r\le\lfloor R\rfloor.
\]
If \(r\le K(R)\), this is at most \(2K(R)\). If \(r>K(R)\), then \(R\) is an integer and \(r=R=K(R)+1\). For \(R\ge2\), \(r\le2K(R)\); for \(R=1\) the bound is 1. This proves (4). For \(R<1\) it gives zero. At \(R=1\), the single quadratic \(f(z)=z^2+\lambda^2,\ h=1\) has exact ratio \(E/\delta=1\) for every \(0\le\varepsilon<\lambda\), and output \(2z^2\) with defect 1. For \(R>1\), the separated-pair construction of §2 already attains \(2K(R)\) nonreal zeros, so it attains the defect bound too; by (4) it cannot have additional real multiplicity excess. This proves all-budget sharpness, even with optimized strip for \(R\ge1\).

For comparison, A28's eventual-simplicity proof separately factors the exceptional branch roots in a fixed negative margin and uses the phase derivative of the remaining half-plane LP function. I checked that proof's root extraction, shifted half-plane product formula, negative constant or arbitrarily large finite negative \(1/x^2\) contribution, and finite-polynomial exception: all valid. The new phase-perturbation theorem proves a stronger quantitative conclusion using A5's one-sided budget, without requiring the permanent inequality or its associated logarithmic bound. It remains author-level pending independent review.
