# Zero-shift finite-exception theorem: near and far slope transport (II)

**Agent 46, 2026-12-12 — proof candidate, not independently verified.** [Part I](zero-shift-collision-localization-agent46.md), [Part III](zero-shift-finite-count-agent46.md). This part proves the uniform compact localization of every real collision. All notation and reviewed curvature-invariant dependencies are as in Part I.

## 4. Near-factor slope lemma

Fix a real LP \(P\) of zero Gaussian coefficient and curvature at least \(m>0\). Let \(U\) arise from \(P\) by a sequence of real linear and good quadratic factors of total degree \(n_X=o(X^2)\), uniformly as \(X\to\infty\), with arbitrary real translations of the **factor parameters**. Suppose
\[
t=u+iv,\quad |u|\le CX,\quad 1\le v\le H,\quad -\Im L_U(t)\le K,
\]
where \(C,H,K\) are fixed. Then
\[
L_U(t)=o(X)
\tag{4.1}
\]
uniformly over these choices. We do not permit arbitrary translation of the entire starting function \(P\) in the lemma; such translations will instead be accounted for in \(t\).

Indeed each operation contributes one or two real meromorphic anti-Pick ratios \(F\) as in Part I. A holomorphic logarithm in the upper half-plane has imaginary part in \([-\pi,0]\) (real constants cause no difficulty). The Poisson formula for a bounded harmonic imaginary part, and differentiation of its holomorphic representation, give
\[
F'(t)/F(t)=\int_{\mathbb R}\frac{\xi(s)}{(s-t)^2}\,ds,\qquad -1\le \xi\le0,
\]
where \(\xi\) is the real boundary argument divided by \(\pi\). Its distributional derivative is pole-counting measure minus zero-counting measure: at a real pole the residue is positive and the boundary value goes from negative to positive, whereas at a zero it goes from positive to negative. Nonconstant Pick ratios have simple real poles and zeros, and canceled common zeros contribute neither. Thus summing over the factors,
\[
L_U(t)-L_P(t)=\int_{\mathbb R}\frac{\xi_X(s)}{(s-t)^2}\,ds,\quad
-n_X\le\xi_X\le0,\quad d\xi_X=dN_P-dN_U.
\tag{4.2}
\]
Here \(N\) counts indexed real zeros. Choose \(R\in[X,2X]\) with both endpoints of \(I=[u-R,u+R]\) away from both zero sets. Integrate by parts over \(I\) and bound the tails of (4.2), obtaining
\[
L_U(t)=L_P(t)-\sum_{\lambda\in Z(P)\cap I}\frac1{t-\lambda}
+\sum_{\nu\in Z(U)\cap I}\frac1{t-\nu}+E,\qquad |E|\le4n_X/R.
\]
The bounded spectral shift also implies \(N_U(I)\le N_P(I)+2n_X=o(X^2)\). The last local sum has modulus at most
\[
\sqrt{N_U(I)\sum_\nu |t-\nu|^{-2}}\le\sqrt{N_U(I)K}=o(X).
\]
For the fixed background \(L_P(t)-\sum_{Z(P)\cap I}1/(t-\lambda)\), use the canonical expansion
\[
L_P(t)=b+\frac{j}{t}+\sum_{\lambda\ne0}\left(\frac1{t-\lambda}+\frac1\lambda\right).
\]
For \(|\lambda|\le C'X\), with \(C'>2(C+H+3)\), the remaining corrections inside \(I\) are \(1/\lambda\); outside \(I\) the whole term is bounded by \(O(1/|\lambda|)\) since \(|t-\lambda|\ge X\). The sum of \(1/|\lambda|\) up to \(C'X\) is \(o(X)\) by Cauchy–Schwarz and \(N_P([-C'X,C'X])=o(X^2)\), the latter from reciprocal-square summability. Beyond \(C'X\) the terms are \(O(X/\lambda^2)\) with tail sum \(o(X)\). The fixed exponent and zero at zero contribute \(O(1)\). Crucially, there is no Gaussian linear-in-\(t\) term. Since \(n_X/R=o(X)\), this proves (4.1).

## 5. Far-factor backwards transport

Define normalized linear and conjugate-pair factors of a differential operator by
\[
F_a(D)=(1+D/a)e^{-D/a},\qquad
F_{a,b}(D)=\frac{(D+a)^2+b^2}{a^2+b^2}e^{-\ell D},
\quad \ell=\frac{2a}{a^2+b^2},
\]
with real \(a\ne0,\ b^2\le\varepsilon^2<m/3\). In the linear case set \(\ell=1/a\). These operations and their translations preserve the curvature class.

Suppose \(V=FU\) for one such factor, and at \(t=u+iv,\ v\ge1\),
\[
|L_V(t)+x|\le K,\qquad X=|x|.
\]
Assume \(|a|\ge2(X+K+2),\ |a|\ge8,\ |a|\ge K+2,\ a^2/8\ge K+2,\ |a|/2\ge |b|\). Then there is a point \(t'\) with
\[
\begin{split}
|L_U(t')+x|&\le K+128(K+2)/a^2,\\
|t'-t|&\le 8(X+K+2)/a^2,\\
0\le \Im(t'-t)&\le 8(K+2)/a^2.
\end{split}
\tag{5.1}
\]
Proof: set \(s=t-\ell,\ L=L_U(s),\ Y=-\Im L\). Since the one or two anti-Pick ratios each have logarithmic derivative bounded by \(1/v\), \(|L+x|\le K+2,\ Y\le K+2\). Write \(w=a+L\); \(|\Re w|\ge|a|/2\). Choose \(d=1/w\) in the linear case and
\[
d=\frac{2w}{w^2+b^2}=\frac1{w+ib}+\frac1{w-ib}
\]
in the quadratic case. Put \(t'=s+d\). For the linear factor, \(L_V(t)=L+dL_U'(s)\) exactly. For the quadratic one set \(J=w^2+b^2+L_U'(s)\); the exact logarithmic derivative is
\[
L_V(t)=L+\frac{2wL_U'(s)+L_U''(s)}{J},
\quad
L_V(t)-(L+dL_U'(s))=\frac{L_U''(s)-d(L_U'(s))^2}{J}.
\]
The identities follow by differentiating \(V\) and using \(U''/U=L^2+L'\). The denominator bound is \(|J|\ge a^2/4-Y\ge a^2/8\), because \(|w\pm ib|\ge |a|/2\) and \(|L'|\le Y\). Also \(|d|\le4/|a|\). For the quadratic,
\[
\Im d=
\frac{2Y((\Re w)^2+Y^2-b^2)}
{((\Re w)^2+(Y-b)^2)((\Re w)^2+(Y+b)^2)}\ge0;
\]
for the linear this is immediate. Comparing each reciprocal \(1/(w\pm ib)\) to its value at \(\Re w\pm ib\) gives \(\Im d\le 8Y/a^2\), because the sum at \(\Re w\) is real; comparing with its value at \(a\pm ib\) gives \(|d-\ell|\le 4|L|/a^2\) (the stated bound allows 8). These comparisons hold with either sign of \(a\).

The segment \(s+rd,\ 0\le r\le1\), has imaginary part \(\ge v\), and \(|d|\le1/2\), so its distance from every real zero is at least half the distance at \(s\). Hence \(|L_U''|\le 16Y/v^2\le16Y\) there by the canonical reciprocal-cube sum. Taylor's integral remainder gives a bound \(8Y|d|^2\le128Y/a^2\) with this crude estimate. A sharper estimate using
\[
|s+rd-\lambda|\ge|s-\lambda|-|d|,
\qquad |d|\le4/|a|,
\]
shows that for \(|a|\ge32\) the factor in the reciprocal-cube bound is \((1-1/8)^{-3}<2\), and so \(|L_U''|\le4Y\) on the segment. We henceforth require \(|a|\ge32\), harmless for the application. The remainder is then at most \(2Y|d|^2\le32Y/a^2\). The quadratic extra error above is at most \(8(2Y+4Y^2/|a|)/a^2\le48Y/a^2\), by \(Y\le |a|\). The linear extra error vanishes. Together these prove (5.1) with room in the constant 128, under the strengthened \(|a|\ge32\). This estimate uses complex backward transport with nondecreasing imaginary height, rather than a real approximation to the translation.

For any finite sequence of these far factors with \(S=\sum 1/a^2\le S_*\), reverse them starting at \(t=i\) and initial bound \(K_0\). Repeated (5.1) gives a bounded error
\[
K_{\max}=(K_0+2)e^{128S_*},
\]
by \(K_{\rm new}+2\le(K+2)(1+128/a^2)\). The resulting point has real part \(O(X)\), and imaginary part between 1 and \(1+8(K_{\max}+2)S_*\). This applies whenever all factors have \(|a|\ge14X\) for sufficiently large \(X\), since the required inequalities in (5.1) then hold for every step. No smallness assumption on the total far mass is needed.

## 6. Canonical approximation, including Gaussian input

Factor the theorem's input as \(f=p_*g\), where \(p_*\) is the monic product of its finitely many exceptional conjugate pairs and \(g\) has all zeros in \(|\Im z|\le\varepsilon<\sqrt{m/3}\). If there are no exceptions use the reviewed realification theorem and the convergence argument below. Otherwise \(k=\deg p_*\ge2\).

Approximate \(g\) by \(g_N=e^{b_N z}r_N(z)\), with \(r_N\) formed by conjugate-symmetric finite truncations of its canonical product, keeping the linear exponential exactly. Replace the Gaussian \(e^{-\gamma z^2}\), if \(\gamma>0\), by a **multiscale** product
\[
\prod_{j=1}^N(1-z^2/R_{N,j}^2)^{M_{N,j}},
\quad R_{N,j}=2^j R_N,\ R_N\to\infty,\quad
M_{N,j}=\lfloor\gamma R_{N,j}^2/N\rfloor.
\]
Its reciprocal-square mass (both signs with multiplicity) is \(\le2\gamma\); its modulus is bounded by \(e^{\gamma|z|^2}\). The sum of \(M_{N,j}/R_{N,j}^2\) tends to \(\gamma\) since the sum of rounding errors tends to zero, and higher log terms vanish uniformly on fixed compact sets since \(R_N\to\infty\). Thus the product converges locally uniformly to the Gaussian. The artificial roots obey
\[
n_{\rm art}(N,CX)
\le (2\gamma/N)\sum_{j:\,R_{N,j}\le CX}R_{N,j}^2
\le 8\gamma C^2X^2/(3N).
\]
Taking \(N\) large and handling the finitely many smaller \(N\) separately by their fixed finite degrees proves the uniform \(o(X^2)\) count. The multiscale construction is needed for this uniformity; a single large radius with quadratic multiplicity would not suffice.

Together with the fixed canonical sequence (summable inverse squares), this gives:
* for each fixed \(C\), the number of roots of \(r_N\) in \(|z|\le CX\) is \(o(X^2)\) uniformly in \(N\);
* the reciprocal-square mass of nonzero roots of \(r_N\) is uniformly bounded;
* \(g_N\to g\) locally uniformly, and for every \(\eta>\gamma\) all \(g_N\) obey \(|g_N(z)|\le C_\eta e^{\eta|z|^2}\).
The last follows from \(|(1-w)e^w|\le e^{|w|^2/2}\), splitting a fixed finite head of the original product from a tail of arbitrarily small reciprocal-square sum, and the Gaussian bound. The exponential coefficient \(b_N=b+\sum_{\alpha\ne0,\ {\rm original\ truncation}}1/\alpha\) is real, the artificial pairs canceling their canonical exponents. If \(n_N=\deg r_N\to\infty\) then \(b_N=o(\sqrt{n_N})\), by Cauchy–Schwarz on the tail after removing a fixed finite head. If \(\gamma=0\) and \(g\) has finitely many zeros, \(f\) is a polynomial times an exponential and the desired conclusion is automatic; otherwise \(n_N\to\infty\). For bounded real \(\tau\), \(\operatorname{ord}_{\tau+b_N}P=o(n_N)\) uniformly: multiplicities of fixed \(P\) are bounded on compact sets and \(m_\lambda/\lambda^2\to0\) for real zeros tending to infinity. Thus the degree condition of Part I §3 holds for all large \(N\), uniformly for bounded \(\tau\).

## 7. Uniform compact collision localization

Fix \(\mathcal K\) as in Part I, and \(|\tau|\le1\). Suppose
\[
q_{N,p,\tau}(z)=P(\tau+D)(p(z)g_N(z))
\]
has a real collision at \(x\), for large \(N\). Set \(X=|x|\). By Part I, with \(Q(t)=g_N(x+D_t)P(t+\tau)\), \(|L_Q(i)+x|\le K_0\).

For large \(X\), split the roots of \(r_N\) into near \(|\alpha|\le16X\) and far \(|\alpha|>16X\). The near total degree is \(o(X^2)\) uniformly in \(N\). For far roots the real parameters \(a=x-\Re\alpha\) satisfy \(|a|\ge14X\), using \(|\Im\alpha|\le\varepsilon\), and \(\sum_{\rm far}1/a^2\le S_*\) uniformly by the reciprocal-square bound. When evaluating a far canonical real factor at \(x+D_t\), ignore nonzero scalar multiples and write
\[
(1+D_t/(x-\alpha))e^{D_t/\alpha}
=F_a(D_t)e^{(1/a+1/\alpha)D_t}.
\]
The conjugate-pair version uses \(F_{a,b}\), \(b=\Im\alpha\), with additional real translation \(\ell+1/\alpha+1/\bar\alpha\). The total extra far translation is \(O(X)\), because
\[
|1/(x-\alpha)+1/\alpha|\le X/(|\alpha||x-\alpha|).
\]
The near canonical exponential corrections have sum \(O(X)\) by their uniform count and reciprocal-square bound, using Cauchy–Schwarz. Zeros at 0 are ordinary polynomial factors and the original exponent \(b\) is fixed. The artificial real pairs can be regarded as canonical factors since their exponents cancel exactly.

All these operators commute. Up to nonzero scalar, \(Q\) is obtained from the fixed \(P\) by the near real linear and good quadratic factors of total degree \(o(X^2)\), a real translation \(O(X)\) (including \(\tau\)), and the normalized far factors of §5. Reverse all far factors by (5.1) from \(i\), then absorb the real translation into the resulting evaluation point. For the near-only symbol \(U\) we obtain \(t'\) with \(|\Re t'|=O(X)\), \(1\le\Im t'\le H\), and \(|L_U(t')+x|\le K_{\max}\). The uniform estimate (4.1) gives \(L_U(t')=o(X)\), a contradiction to \(X=|x|\to\infty\). Hence there exists a fixed \(R<\infty\) such that **every** real multiple root of \(q_{N,p,\tau}\) lies in \([-R,R]\), uniformly in \(p\in\mathcal K,\ |\tau|\le1\), and all sufficiently large \(N\).

Part III turns this localization into a uniform finite bound on the number of nonreal zeros, avoiding any assumption about the number of zeros of the approximants inside the strip.
