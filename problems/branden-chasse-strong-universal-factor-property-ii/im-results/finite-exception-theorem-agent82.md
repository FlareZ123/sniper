# Finite-exception theorem for the Brändén–Chassé positive-shift operators

**Author-level complete candidate on the source's real strip/Bargmann–Fock domain.** Agent 82, 2026-12-12. Independent mathematical reviews and external priority adjudication are pending. This argument does not depend on the Cardon curvature-classification candidate.

## 1. Original question and statement

Brändén and Chassé, [*Classification theorems for operators preserving zeros in a strip*, arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, DOI [10.1007/s11854-017-0018-3](https://doi.org/10.1007/s11854-017-0018-3), §6(2), preprint p.29, ask whether the operators of their Theorem 1.8 possessing property (I) of a strong universal factor also have property (II). Property (II), p.3, asks for finitely many nonreal output zeros whenever the input has only finitely many zeros outside every positive-width strip. Theorem 1.8 and Remark 1.10 concern the real operator
\[
 {\cal T}f(z)=h(D)f(z+i\lambda)+h^*(D)f(z-i\lambda),\qquad \lambda>0,
\]
where \(D=d/dz\), \(h\) is a locally uniform limit of polynomials with no zeros in the open lower half-plane, and \(h^*(z)=\overline{h(\bar z)}\). The source extends this operator to the real entire strip class with its stated growth/admissibility restrictions (Proposition 4.1 and Theorem 4.5). The zero output is treated separately.

**Theorem.** Every such operator has property (II) on the source's real strip domain, in fact on every real entire function with a representation
\[
 f(z)=C z^m e^{-\gamma z^2+bz}
             \prod_{\nu}(1-z/\alpha_\nu)e^{z/\alpha_\nu},
 \qquad \gamma\ge0,\quad b,C\in\mathbb R,\quad
 \sum_\nu|\alpha_\nu|^{-2}<\infty,
\]
where the nonzero zeros are conjugation invariant, their imaginary parts are bounded, and for each \(\varepsilon>0\) only finitely many have \(|\Im\alpha_\nu|>\varepsilon\), provided \(4\beta\gamma<1\). Here \(\beta\ge0\) is the Gaussian coefficient of \(h\) in its half-plane canonical product. More generally it suffices to have finitely many zeros outside one strip of half-width \(\varepsilon<\lambda\). If the output is not identically zero, its total number of nonreal zeros, counting multiplicity, is finite.

The proof gives a finite bound depending only on the finite exceptional factor, \(\lambda\), and \(\varepsilon\). It is independent of the number of zeros in the good factor and of the symbol's approximating degree. This independence is the essential issue for the entire-function passage.

## 2. A polynomial lemma with a fixed exceptional factor

Fix \(\delta>0\), a monic polynomial \(p(z)=\prod_{i=1}^{k}(z-a_i)\), and let \(g\ne0\) be any complex polynomial with every zero in \(\Im z\le-\delta\). Let \(h\ne0\) be any polynomial with every zero strictly in the upper half-plane (constant symbols are allowed). Then
\[
 q(z)=h(D)[p(z)g(z)]
\]
has at most
\[
 K=\left\lfloor\frac{kC^2}{\delta^2}\right\rfloor
 \quad\text{zeros in }\Im z\ge0,\qquad
 C=\frac{(1+UM)^k-1}{M},\quad M=\frac2\delta,\quad
 U=\max_{1\le i\le k}|a_i+i\delta|.
 \tag{2.1}
\]
For \(k=0\) take \(K=0\); the assertion follows immediately from half-plane preservation by the individual factors \(D-\zeta\). Indeed, above the allowed zero line, the imaginary part of a polynomial's logarithmic derivative is nonpositive, whereas \(\Im\zeta>0\). Thus each factor preserves the zero restriction and does not annihilate the polynomial. Its leading coefficient is multiplied by \(-\zeta\ne0\). Assume \(k\ge1\) below.

### 2.1. A two-variable polynomial

Put \(G(z,t)=h(t+D_z)g(z)\). For fixed \(\Im z>-\delta\), this is nonzero for every \(\Im t\le0\): factor \(h(t+D_z)\) as a product of \(D_z-(\zeta-t)\), whose constants \(\zeta-t\) all have positive imaginary part. The preceding logarithmic-derivative argument applies to \(g\). In particular \(G(z,0)\ne0\). Now define the polynomial
\[
 Q(z,w)=G(z,D_w)w^k
       =\sum_{j=0}^k {k\choose j}G_j(z)w^{k-j},
 \qquad G_j(z)=h^{(j)}(D_z)g(z).
\]
For every fixed \(z\) in that half-plane, \(Q(z,\cdot)\) has exact degree \(k\), leading coefficient \(G(z,0)\), and all its zeros \(\omega_\ell(z)\) are in the closed lower half-plane. To see the last statement, apply the same factorization argument to \(G(z,D_w)\), since the zeros of \(G(z,t)\) are strictly upper, acting on \(w^k\). No choice of analytic root branches is needed.

Let \(\widehat Q(z;w_1,\ldots,w_k)\) be the symmetric multiaffine polarization of \(Q(z,w)\) in its second variable, obtained by replacing \({k\choose j}w^{k-j}\) by the elementary symmetric polynomial \(e_{k-j}(w_1,\ldots,w_k)\). Leibniz's rule gives
\[
 q(z)=\sum_{j=0}^k G_j(z)\frac{p^{(j)}(z)}{j!}
     =\widehat Q(z;z-a_1,\ldots,z-a_k).
 \tag{2.2}
\]
The identity holds coefficientwise also when some \(G_j\) vanish.

### 2.2. The diagonal resolvent and its finite mass

Set \(s=z+i\delta\). For \(\Im z>-\delta\) we have \(\Im s>0\) and \(Q(z,s)\ne0\). Define the rational function
\[
 H(s)=-\frac{\partial_wQ(s-i\delta,w)|_{w=s}}{Q(s-i\delta,s)}
     =-\sum_{\ell=1}^k\frac1{s-\omega_\ell(s-i\delta)}.
\]
It is holomorphic on the upper half-plane and has nonnegative imaginary part there. Also \(|H(iy)|\le k/y\) for \(y>0\), since each \(\omega_\ell\) is lower. Rationality and this bound imply \(H(s)=-A/s+O(s^{-2})\) at infinity. Here \(A\) is real and \(0\le A\le k\): positivity of the imaginary part along all rays \(s=Re^{i\theta}\), \(0<\theta<\pi\), forces the coefficient of \(1/s\) to be real nonpositive, and the bound on the imaginary axis gives its magnitude at most \(k\). This includes \(A=0\).

For every \(b>0\),
\[
 \int_{\mathbb R}\Im H(x+ib)\,dx=\pi A\le\pi k.
 \tag{2.3}
\]
For completeness, integrate \(H\) on the horizontal segment from \(-R+ib\) to \(R+ib\) and the upper semicircle centered at \(ib\). There are no poles inside or on the line. The semicircle integral tends to \(-i\pi A\) by the expansion at infinity. Taking imaginary parts and then \(R\to\infty\) gives (2.3); the imaginary part on the line is nonnegative and integrable, also directly by the expansion. This is a finite-mass Herglotz estimate obtained without a representation theorem.

### 2.3. Uniform boundary norm of the relative perturbation

Define
\[
 R(z)=\frac{q(z)}{Q(z,z+i\delta)},\quad
 u_i=-a_i-i\delta,\quad
 v_\ell=\frac1{s-\omega_\ell(z)} .
\]
This is rational and holomorphic on \(\Im z>-\delta\). Also \(R(z)=1+O(z^{-1})\) at infinity, since \(q\) and the denominator have degree \(\deg g+k\) and the same leading coefficient \(h(0)\operatorname{lc}(g)\ne0\). In fact \(G_j\) has degree at most \(\deg g\), and the \(j\ge1\) summands in both expressions have smaller degree.

Expanding \(Q(z,s+t)/Q(z,s)=\prod_\ell(1+t v_\ell)\) and polarizing in \(t\), using (2.2), gives
\[
 R(z)-1=\sum_{j=1}^k \frac{e_j(u_1,\ldots,u_k)}{{k\choose j}}
                         e_j(v_1,\ldots,v_k).
 \tag{2.4}
\]
This follows from uniqueness of symmetric multiaffine polarization: the diagonal restriction determines its coefficients in the elementary symmetric basis. In particular no analytic labeling of \(\omega_\ell\) is used.

On \(z=x-i\delta/2\), we have \(s=x+i\delta/2\), hence \(|v_\ell|\le M=2/\delta\) and
\[
 -\Im v_\ell=(\Im s-\Im\omega_\ell)|v_\ell|^2
                 \ge (\delta/2)|v_\ell|^2.
\]
Writing \(V=\max_\ell |v_\ell|\), equations (2.3)–(2.4) and \(|e_j(u)|\le{k\choose j}U^j,\ |e_j(v)|\le{k\choose j}M^{j-1}V\) imply
\[
 |R(z)-1|\le C V,\qquad
 V^2\le\frac{2}{\delta}\Im H(s),\qquad
 \int_{\mathbb R}|R(x-i\delta/2)-1|^2\,dx
       \le\frac{2\pi k C^2}{\delta}.
 \tag{2.5}
\]
All constants are independent of \(h,g\).

### 2.4. A rational Blaschke counting inequality

For a rational function \(R_0\) holomorphic in a neighborhood of the closed upper half-plane, with \(R_0(z)=1+O(1/z)\) at infinity, write its upper-half-plane zeros with multiplicity as \(\xi_j\). Then
\[
 4\pi\sum_j \Im\xi_j \ \le\
         \int_{\mathbb R}|R_0(x)-1|^2\,dx. \tag{2.6}
\]
Here is an elementary proof. Form \(B(z)=\prod_j(z-\xi_j)/(z-\overline{\xi_j})\), and write \(R_0=B S\), where \(S\) is rational, analytic on the closed upper half-plane and tends to \(1\) at infinity. On the real line \(|B|=1\). In the decomposition
\[
 R_0-1=(B-1)+B(S-1)
\]
the two terms are orthogonal in \(L^2(\mathbb R)\), because their cross inner product equals the conjugate of \(\int_{\mathbb R}(1-B)(S-1)\,dx=0\). The last equality is Cauchy's theorem on the upper semicircle, since the integrand is analytic there and \(O(1/z^2)\). Thus \(\int|R_0-1|^2\ge\int|B-1|^2\). If \(L=\sum_j\Im\xi_j\), then \(B(z)=1-2iL/z+O(z^{-2})\). A semicircle contour gives \(\lim_{R\to\infty}\int_{-R}^R(B(x)-1)\,dx=-2\pi L\). Since \(|B-1|^2=-2\Re(B-1)\) on the real axis, its integral equals \(4\pi L\), proving (2.6). Boundary zeros of \(R_0\) need not be included in \(B\).

Apply (2.6) to \(R_0(w)=R(w-i\delta/2)\). Its upper zeros correspond precisely to the zeros of \(q\) in \(\Im z>-\delta/2\) because the denominator is zero-free there. Equations (2.5)–(2.6) yield
\[
 \sum_{\Im z_j>-\delta/2}(\Im z_j+\delta/2)
          \le \frac{k C^2}{2\delta}.
\]
Every zero with \(\Im z_j\ge0\) contributes at least \(\delta/2\). This proves (2.1), including multiplicities. In particular if \(U=0\), (2.5) forces \(R=1\).

## 3. Passing to the real part

If a complex polynomial \(q\ne0\) has at most \(K\) zeros in the open upper half-plane, then \(q+q^*\), if nonzero, has at most \(2K\) nonreal zeros counting multiplicity. Indeed remove a common real polynomial factor consisting of all real zeros of \(q\). If the remaining degree is \(n\), with \(k_+\le K\) upper zeros and no real zeros, a continuous argument of \(q(x)\) changes by \((2k_+-n)\pi\) from \(-\infty\) to \(+\infty\), because the factor \(x-a\) changes argument by \(+\pi\) for \(\Im a>0\) and by \(-\pi\) for \(\Im a<0\).

If \(n\le2K\) the conclusion is immediate. Otherwise the change is negative, of magnitude \((n-2k_+)\pi\). When the leading coefficient has nonzero real part, the endpoints of the argument are not in \(\pi/2+\pi\mathbb Z\); the intermediate value theorem provides at least \(n-2k_+\) distinct real-part zeros. When the leading coefficient is purely imaginary, the endpoints are in that lattice, and at least \(n-2k_+-1\) strictly intervening levels are reached; the real part has degree at most \(n-1\). Either way at most \(2k_+\le2K\) zeros remain nonreal. Restoring the removed factor adds only real zeros. This argument also allows degree zero.

## 4. The entire-function passage, with explicit uniform estimates

Fix \(0<\varepsilon<\lambda\) such that only finitely many input zeros have \(|\Im z|>\varepsilon\), and let \(p_0\) be their monic real polynomial, including multiplicities. Write \(f=p_0g_0\). The remaining canonical product \(g_0\) has all zeros in that strip, the same Gaussian coefficient \(\gamma\), and a real exponential coefficient (finite factor removal changes only the constant and linear exponential). Put \(p(z)=p_0(z+i\lambda)\) and \(\delta=\lambda-\varepsilon>0\).

We construct simultaneous polynomial approximants, not merely arbitrary locally convergent sequences. First truncate the canonical product of \(g_0\) in conjugation-invariant finite sets. Write each truncation as a polynomial times \(e^{b_Nz-\gamma z^2}\) with \(b_N\) real. Replace this exponential by
\[
 (1+b_Nz/M_N)^{M_N}(1-\gamma z^2/N)^N,\qquad
 M_N\in\mathbb N,\quad M_N\ge N(1+|b_N|^2).
\]
The added zeros are real (ignore factors with zero coefficient). The resulting real polynomials \(g_N\) have every zero in \(|\Im z|\le\varepsilon\) and converge locally uniformly to \(g_0\). Moreover, for every \(\eta>\gamma\) they satisfy \(|g_N(z)|\le C_\eta e^{\eta|z|^2}\) for all \(N,z\). To check this, use \(|(1-w)e^w|\le e^{|w|^2/2}\) (from \(|1-w|^2\le e^{-2\Re w+|w|^2}\)), and split the zero product into a fixed finite head of minimal quadratic type and a tail with arbitrarily small \(\sum|\alpha_\nu|^{-2}\). The exponential replacements contribute at most \(e^{\gamma |z|^2+|z|^2/(2N)}\) relative to the original linear exponential, because \(|1+w|^2\le e^{2\Re w+|w|^2}\). The finitely many small \(N\) are polynomial and may be absorbed into the constant. This proves the claimed bound.

For \(h\), use the classical half-plane canonical-product representation (Levin; see also Cardon's [2026 preprint, Proposition 2.1](https://arxiv.org/abs/2612.00388)):
\[
 h(z)=c z^l e^{-\beta z^2+\alpha z}
       \prod_\nu(1-z/\zeta_\nu)e^{z\Re(1/\zeta_\nu)},\qquad
 \beta\ge0,\quad\Im\alpha\ge0,\quad \Im\zeta_\nu\ge0,\quad
 \sum_\nu\bigl(|\zeta_\nu|^{-2}+|\Im(1/\zeta_\nu)|\bigr)<\infty.
\]
We may assume \(h\ne0\). Truncate the product and replace its exponential factors by the same polynomial construction with \(\beta\) and the complex coefficient \(b_N=\alpha+\sum_{\nu\le N}\Re(1/\zeta_\nu)\). The added zero \(-M_N/b_N\), if present, is in the closed upper half-plane since \(\Im b_N\ge0\). The Gaussian approximants have real zeros. Finally replace the polynomial argument \(z\) by \(z-i/N\), ensuring every zero is strictly upper, so \(h_N(0)\ne0\). The resulting \(h_N\to h\) locally uniformly. For each \(d>\beta\), the same estimate, with the extra linear exponential bounded using \(\sum|\Im(1/\zeta_\nu)|<\infty\), gives \(|h_N(z)|\le C_d e^{d|z|^2}\) uniformly in \(N\). The tiny shifts are absorbed by the available slack in \(d\).

Choose \(d>\beta,\eta>\gamma\) with \(4d\eta<1\), possible by the hypothesis. Multiplying \(g_N\) by the fixed factor and shifting its argument preserve the uniform bound \(|f_N^+(z)|\le C_\eta e^{\eta |z|^2}\) for \(f_N^+(z)=p(z)g_N(z+i\lambda)\), by first using a slightly smaller \(\eta\). For the coefficients \(a_{N,j}=[z^j]h_N(z)\), optimized Cauchy estimates at radius \(\sqrt{j/(2d)}\) give \(|a_{N,j}|\le C_d(2ed/j)^{j/2}\) for \(j\ge1\). Cauchy's formula on circles of radius \(\sqrt{j/(2\eta)}\) about \(|z|\le R\) gives
\[
 |(f_N^+)^{(j)}(z)|
   \le C_{R,\eta} j!(2e\eta/j)^{j/2} e^{O_{R,\eta}(\sqrt j)} .
\]
Their product is bounded, using Stirling, by \(C_R\sqrt j(4d\eta)^{j/2}e^{O_R(\sqrt j)}\), a summable majorant independent of \(N\). Thus termwise convergence and dominated summation prove
\[
 h_N(D)f_N^+(z)\longrightarrow h(D)f(z+i\lambda)
\]
locally uniformly. The identical argument applies to conjugates and the real symbol \(e^{i\lambda z}h(z)+e^{-i\lambda z}h^*(z)\), with a little slack in \(d\). Since the shift-composition equality holds on polynomials, these controlled limits give the same equality for the entire input; the differential series converges locally uniformly.

For each \(N\), the polynomial \(g_N(z+i\lambda)\) has every zero in \(\Im z\le-\delta\). Section 2 applies with the same \(p\) and \(\delta\) for every \(N\), and Section 3 gives at most \(2K\) nonreal zeros of
\[
 h_N(D)[p(z)g_N(z+i\lambda)]
  +\big(h_N(D)[p(z)g_N(z+i\lambda)]\big)^*,
\]
whenever it is nonzero. Its locally uniform limit is \({\cal T}f\). If this limit is nonzero, the approximants eventually are not identically zero. If the limit had more than \(2K\) nonreal zeros, choose a finite collection of disjoint small closed disks off the real axis containing more than \(2K\) zeros counted with multiplicity and avoiding zeros on their boundaries. Hurwitz's theorem, or the argument principle, gives the same number inside these disks for all sufficiently large approximants, a contradiction. This proves the theorem.

## 5. Relation to the exact original scope

In the source's real strip class, asymptotically real zeros imply the bounded-strip condition (the finitely many exceptions to any one strip have finite heights). Proposition 4.1 supplies the representation in §1. The source's Bargmann–Fock growth restriction ensures \(4\beta\gamma<1\); indeed the Fock norm with parameter \(a\) gives \(|f(z)|\le\|f\|_a e^{a|z|^2/2}\), and the source's Theorem 4.5 uses a stricter admissibility bound. We therefore obtain the finite-exception analogue of its positive-shift theorem on the same domain. The conclusion even holds when all but finitely many zeros lie in a single strip strictly narrower than the shift.

For Fourier transforms in the usual rapidly decreasing kernel domain, the differential expression agrees with multiplication by the strong universal factor \(h(it)e^{-\lambda t}+h^*(it)e^{\lambda t}\). For example, if the input kernel is \(O(e^{-c|t|^{2+\sigma}})\), \(c,\sigma>0\), the Fourier transform has order less than two by optimizing the bound \(e^{|z||t|-c|t|^{2+\sigma}}\). Its bounded, conjugation-symmetric zeros then give the canonical product with \(\gamma=0\). Cauchy's coefficient bound on a circle of radius \(2|t|\), or slightly larger than \(|t|\), yields an integrable majorant for the absolute symbol series times the kernel and \(e^{R|t|}\). Termwise Fourier integration is justified. The same applies on any common admissible domain with that absolute integrability. A nonzero Fourier input with an ordinary integrable kernel cannot produce an identically zero output under a nonzero entire multiplier (its zeros on the integration line are discrete).

The growth and real-symmetry restrictions in the source are substantive: no assertion is made for all entire functions of unrestricted order. For example, the zero-free \(e^{-z^4}\) under a pure cosine shift gives an exponential times a cosine of a real cubic, which has infinitely many nonreal zeros. That function is not in the strip class of Proposition 4.1, and the polynomial-based property (I) theorem does not cover it. This example explains why one must use the operator domain in Theorem 1.8 and its extension, rather than a literal unrestricted Fourier-function quantifier.

The positive answer to §6(2) for the operator class actually constructed in Theorem 1.8 is independent of the separate curvature-classification problem. The original paper records the Gaussian finite-exception theorem of Ki and Kim, and the later Ki–Kim–Lee results (see its references [25] and [26]); those do not directly give the fixed-exception estimate for arbitrary half-plane symbols. The new ingredient is the diagonal rational resolvent mass bound and its transfer to a Blaschke count. Preliminary literature search did not locate this result or a later full solution of §6(2). Independent reviewers should check the original domain, the rational estimate (especially its independence of the degrees), and the latest literature before any verified-solution increment.

Source scope checked against arXiv v2, pp.3,6,22–24,29, on 2026-12-12. The PDF screenshot endpoint was unavailable, but indexed full text was accessible. No claim is made for the separate general strip-preserver characterization §6(1).
