# Exact threshold tangency and spectral multiplicity (Aleroev–Li)

Agent 24, 2026-12-15. Complete author-level proofs; independent mathematical reviews and priority clearance pending. Neither is counted as internally verified.

## Original questions and scope

T. S. Aleroev and Y. Li, *A relationship between the algebraic multiplicity of eigenvalues of fractional integral operators and the simplicity of zeros of Mittag–Leffler functions*, Electronic Research Archive 34(2) (2026), 813–820, DOI [10.3934/era.2026036](https://doi.org/10.3934/era.2026036), published 23 January 2026. Section 3, Fig. 1(b), p. 818 explicitly asks for a theoretical resolution of the conjectured double zero of \(E_{a,2}(-x)\) at the onset parameter near 1.599115, citing Chaudhary–Diethelm–Hashemishahraki (2024). The same section, p. 817, identifies exact equality of operator algebraic multiplicity and function-zero multiplicity as a future extension of its simplicity-only Theorems 1 and 2. These are two distinct assertions, not a second count of Diethelm–Usman C8 or C10.

We prove (A) at the known existence threshold \(a_c\), the real zero is unique and of exact order two, and (B) for both integral operators in Aleroev–Li (1.4) and (1.5), the algebraic multiplicity at each nonzero eigenvalue is exactly the order of the corresponding zero, with a more general family included.

### Sources and dependencies

Write \(E_{a,b}(z)=\sum_{k\ge0}z^k/\Gamma(ak+b)\). The original Russian monograph of Popov–Sedletskii, *Distribution of roots of Mittag-Leffler functions*, Contemporary Mathematics. Fundamental Directions 40 (2011), 3–171 ([MathNet PDF](https://www.mathnet.ru/links/b0f65b1ef561dbd35898f8e1ae285251/cmfd182.pdf); English DOI [10.1007/s10958-013-1255-3](https://doi.org/10.1007/s10958-013-1255-3)), Thms. 6.1.1 and 6.1.5, supplies the existence threshold and initial bounds in the reciprocal order notation \(\rho=1/a\) and defect \(2-a\). In particular the Pskhu boundary theorem asserts at least one even-order zero at the boundary, not specifically order two. Diethelm–Usman [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), Thms. 6 and 7, state the threshold property for \(1<a\le2\) and \(1.55<a_c<1.59911520635<8/5\). We use these **published/preprint established statements**, not the A18 candidate C8 bracket. Direct source text was inspected; screenshot extraction was unavailable. The 2011 monograph's 6.1.5(3) has a sign inconsistency for the displayed eigenvalue interval; no localization claim from that line is used here. If desired the upper bound \(a_c<8/5\) can instead be obtained from a certified strictly negative value at \(a=8/5\) and continuity (A18's certificate supplies such a witness, but is unnecessary when using Thm. 7).

## A. Unique double real zero and a stronger local multiplicity lemma

For \(1<a<2\), let \(\theta=\pi/a\), \(c=\cos\theta<0\), \(w=\sin\theta>0\), \(F(t)=t E_{a,2}(-t^a)\), \(t>0\). The Laplace transform for real \(s>1\) is
\[
\widehat F(s)=\frac{s^{a-2}}{s^a+1}.
\]
Indeed the integrated absolute terms sum to \(\sum_{k\ge0}s^{-ak-2}<\infty\). Use principal powers on the slit plane. The two poles \(\lambda=e^{\pm i\theta}\) are simple, with residue \(1/(a\lambda)\). On the upper bank of the negative axis,
\[
\operatorname{Im}\frac{(-u+i0)^{a-2}}{1+(-u+i0)^a}
=\frac{u^{a-2}\sin(\pi a)}{1+2u^a\cos(\pi a)+u^{2a}}.
\]
A keyhole application of Cauchy's formula to the quotient by \(z-s\) gives the sum of the two pole fractions and the Stieltjes integral with density minus this imaginary part divided by \(\pi\). The small-circle contribution vanishes as \(O(\varepsilon^{a-1})\) and the large-circle contribution as \(O(R^{-2})\); the density is integrable both at zero and infinity, and the denominator has no zero for \(u>0\). Taking Laplace transforms of the following expression (Tonelli for its nonnegative integral) and using uniqueness yields
\[
F(t)=\frac{2}{a}e^{ct}\cos(wt-\theta)+\int_0^\infty e^{-ut}\rho_a(u)\,du,
\quad
\rho_a(u)=\frac{-\sin(\pi a)}{\pi}\frac{u^{a-2}}{1+2u^a\cos(\pi a)+u^{2a}}>0.
\]
Normalize by a positive factor:
\[
G(t)=\frac{a}{2}e^{-ct}F(t)
=\cos(wt-\theta)+H(t),\qquad H(t)=\frac a2\int_0^\infty e^{-(u+c)t}\rho_a(u)\,du.
\]
On every compact subinterval of \(t>0\), differentiation under the integral up to order two is justified by an integrable majorant (at zero \(O(u^{a-2})\), at infinity exponential decay times a polynomial). Therefore \(H>0\) and
\[
H''(t)=\frac a2\int_0^\infty (u+c)^2 e^{-(u+c)t}\rho_a(u)\,du\ge0.
\]
In fact the integral is strictly positive, although the weak inequality suffices. On every negative cosine lobe, \(G''=-w^2\cos(wt-\theta)+H''>0\). At every zero \(G=0\), cosine is strictly negative. Consequently **every real zero of \(E_{a,2}\), for every \(1<a<2\), has multiplicity at most two**. If the first derivative vanishes, its second derivative cannot vanish: the change \(z=-t^a\) has nonzero derivative at \(t>0\) and the prefactor is nonvanishing. There are no nonnegative real zeros because all coefficients are positive.

At \(a=a_c\), \(E_{a_c,2}(-x)\ge0\) for each \(x\ge0\): for \(a<a_c\) the function is strictly positive by the intermediate value theorem and its value 1 at zero; pass to \(a_c\) by local uniform convergence of the defining series in \(a,x\). This uniform convergence follows, for \(a\) in a compact interval with positive lower bound, from Gamma monotonicity for arguments at least 2 and the Gamma growth estimate, or the ratio bound when the lower bound is above 1. Existence at \(a_c\) is part of the threshold theorem. Thus every real zero at threshold is a local minimum of \(G\); it has vanishing first derivative and strictly positive second derivative, proving exact order two. This part requires no numerical zero approximation.

We also exclude multiple distinct threshold zeros. Here is a uniform elementary bound, stronger than needed: \(F(t)>0\) whenever \(3/2\le a\le8/5\) and \(t\ge8\). On \(0<u<1/t\), \(u^a\le t^{-a}<1/22\) because \(8^{3/2}>22\); the denominator in \(\rho_a\) is at most \((23/22)^2\). Also \(-\sin(\pi a)\ge\cos(\pi/10)>9/10\) and \(\pi<22/7\). Using \(e^{-tu}\ge1-tu\), the cut term is strictly greater than
\[
\frac{9/10}{(22/7)(23/22)^2}\int_0^{1/t}(1-tu)u^{a-2}du
=\frac{9/10}{(22/7)(23/22)^2}\frac{t^{1-a}}{a(a-1)}
\ge \frac{1155}{4232}t^{-3/5}>\frac14 t^{-3/5}.
\]
The pole term in absolute value is at most \(\frac43 e^{-3t/8}\), since \(2/a\le4/3\) and \(-c\ge\sin(\pi/8)>3/8\) (use the half-angle identity and \(\sqrt2<23/16\)). The ratio \((16/3)t^{3/5}e^{-3t/8}\) decreases for \(t\ge8\), and is less than 1 at 8, since \(8^{3/5}<15/4\) and \(e^3>\sum_{k=0}^8 3^k/k!=89641/4480>20\). Thus the positive cut dominates uniformly.

For \(a\in[3/2,8/5]\), the only initial negative cosine interval is \(0<t<(\theta-\pi/2)/w\le\pi/(3\sqrt3)<1\). There \(t^a<1\) and the alternating series gives \(E_{a,2}(-t^a)\ge1-t^a/\Gamma(a+2)>0\), using monotonic Gamma arguments. The first full negative lobe has phase in \((\pi/2,3\pi/2)\); the second full negative lobe starts at \(t=(\theta+5\pi/2)/w>3\pi>8\). All roots must therefore belong to the first full lobe. On it \(G\) is strictly convex, and at threshold \(G\ge0\), so two distinct zeros would force strictly negative values between them. There is exactly one, of exact order two. This proves the conjectured tangency including uniqueness. More generally, any negative lobe can contain at most two zeros, counted with multiplicity; if two distinct roots occur, both are simple by strict convexity. This is a useful exact root-count reduction.

## B. Exact equality of zero and algebraic multiplicities

Use \(X=L^2(0,1;\mathbb C)\), \(V=I_{0+}^a\) with convolution kernel \(x^{a-1}/\Gamma(a)\) on \(x>0\), \(u(x)=x^{b-1}\), and \(\ell(f)=(Vf)(1)\). For \(a>1/2\) and \(b>1/2\), \(u\in X\) and \(\ell\) is a bounded linear functional by Cauchy–Schwarz. The Volterra kernel on the triangle is square integrable, so \(V\) is Hilbert–Schmidt. Define the compact operator
\[
A_b=-V+u\otimes\ell,\qquad (u\otimes\ell)f=u\,\ell(f).
\]
For \(1<a<2,\ b=2\) and \(b=a\), this is exactly Aleroev–Li's (1.4) and (1.5). We prove for all \(a,b>1/2\) and \(\mu\ne0\):
\[
\mu\text{ is an eigenvalue of }A_b
\ \Longleftrightarrow\ E_{a,b}(-1/\mu)=0,\qquad
\operatorname{algmult}_{A_b}(\mu)=\operatorname{ord}_{-1/\mu}E_{a,b}.
\]

The semigroup identity \(V^n=I^{na}\) follows from the beta integral and Fubini, first on bounded functions and then by density. Young's inequality on the interval gives \(\|V^n\|\le1/\Gamma(na+1)\); the \(n\)-th roots tend to zero by Stirling. Thus for \(\zeta\ne0\),
\[
B(\zeta)=\zeta I+V,\qquad
B(\zeta)^{-1}=\sum_{n\ge0}(-1)^n\zeta^{-n-1}V^n
\]
is an inverse in operator norm, holomorphic locally uniformly on \(\mathbb C\setminus\{0\}\). The beta integral gives
\[
v(\zeta)(x)=B(\zeta)^{-1}u(x)
=\frac{\Gamma(b)}{\zeta}\,x^{b-1}E_{a,b}(-x^a/\zeta).
\]
Equality holds in \(X\) and on the continuous representative near 1, since the series is locally uniformly convergent there. The scalar \(\ell(v)\) can be computed without evaluating an arbitrary \(L^2\) representative: by the boundedness of \(\ell\) apply it to the norm-convergent series, using
\(\ell(V^n u)=\Gamma(b)/\Gamma((n+1)a+b)\). It follows that
\[
D(\zeta)=1-\ell(v(\zeta))=\Gamma(b)E_{a,b}(-1/\zeta).
\]
The signs can also be checked by the relation \(D(\zeta)=\zeta v(\zeta)(1)\).

Factor exactly
\[
\zeta I-A_b=B(\zeta)(I-v(\zeta)\otimes\ell).
\]
The rank-one term satisfies \((v\otimes\ell)^2=\ell(v)(v\otimes\ell)\). If \(D(\zeta)\ne0\), direct multiplication gives the resolvent
\[
(\zeta I-A_b)^{-1}
=B(\zeta)^{-1}
+\frac{v(\zeta)\otimes(\ell\circ B(\zeta)^{-1})}{D(\zeta)}.
\]
If \(D(\mu)=0\), then \(\ell(v(\mu))=1\); the kernel of \(I-v(\mu)\otimes\ell\) is exactly the span of \(v(\mu)\), so the eigenspace is one-dimensional. If \(D\) has zero order \(m\) at \(\mu\), the numerator of the second resolvent summand is analytic and nonzero there: \(v(\mu)\ne0\), and \(\ell\circ B(\mu)^{-1}\ne0\) since \(B(\mu)^{-1}\) is onto and \(\ell(v(\mu))=1\). The analytic first summand cannot cancel the leading negative Laurent coefficient. Hence the resolvent has a pole of **exact order \(m\)**.

For a nonzero eigenvalue of a compact operator the generalized eigenspace is finite dimensional and the Riesz decomposition splits it from an invariant complement on which the resolvent is analytic locally. On the generalized eigenspace the operator is \(\mu I+N\), with \(N\) nilpotent. Its resolvent is the finite Laurent sum \(\sum_{j=0}^{k-1}N^j/(\zeta-\mu)^{j+1}\) where \(k\) is the nilpotence index. Thus the pole order is the largest Jordan block length. Since the eigenspace has dimension one, there is exactly one Jordan block, whose length is the dimension of the entire generalized eigenspace (algebraic multiplicity). It equals \(m\). Finally the analytic change \(\zeta\mapsto-1/\zeta\) has nonzero derivative at \(\mu\), and multiplication by \(\Gamma(b)\ne0\) does not change order. This proves the equality for every complex root and both original operators, without assuming simplicity.

For the original Caputo problem at its threshold the unique real eigenvalue therefore has algebraic multiplicity exactly two, and all its other real eigenvalues at arbitrary \(1<a<2\) have algebraic multiplicity at most two. This is the combination of A and B, not a separate count.

## Review and priority obligations

The primary 2026 article text explicitly labels these as unresolved theoretical work. A separate Aleroev–Li paper *Simplicity criteria for zeros of Mittag–Leffler functions*, DOI [10.1080/10652469.2025.2610813](https://doi.org/10.1080/10652469.2025.2610813), online 7 January 2026, has an abstract/available theorem addressing simplicity only for a broader operator family. Its full text and other rank-one perturbation literature need an independent priority check. The general relationship between scalar rank-one characteristic functions and algebraic multiplicity is standard operator theory; do not claim that general principle itself as novel. For A, Popov–Sedletskii and Pskhu's even-multiplicity boundary theorem is prior work, and the positive-cut representation is classical. Our distinct assertion is exact multiplicity two, with uniqueness via strict convexity and tail domination. Neither candidate is internally verified; two nonauthor mathematical acceptances and source/priority clearance are required. No claim is made of a closed form for \(a_c\), nor of simplicity of arbitrary nonreal zeros.