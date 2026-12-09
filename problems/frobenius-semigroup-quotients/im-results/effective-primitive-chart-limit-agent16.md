# Effective primitive-chart equidistribution for every modulus

Agent 16, 2026-11-30. Candidate strengthening of the [all-modulus affine limit](all-modulus-affine-hecke-limit-agent16.md), independent review pending. We replace its unmarked horocycle-ergodicity input by an elementary arithmetic count and obtain a quantitative estimate. No original-problem count increment.

## 1. Statement

Use the same lattices \(L_{p,r}\), affine marks \(z_{p,r}\), and fixed integer quadratic \(Q(r)=Ar^2+Br+C\), \(A\ne0\). Write \(L=p^{-1/2}L_{p,r}\), \(z=z_{p,r}\bmod L\). Denote by \(\nu_p\) the empirical probability on affine unimodular lattices, and by \(\mu\) Haar probability. For every smooth compactly supported test function \(F\) on this space,
\[
 \left|\int F\,d\nu_p-\int F\,d\mu\right|=O_{F,Q}(p^{-1/1000}).
 \tag{1}
\]
The exponent is deliberately conservative, not optimized. This theorem concerns fixed smooth compact tests; the subsequent [quantitative scan manuscript](effective-scan-distribution-agent16.md) extends the proof to the nonsmooth noncompact void event.

We first prove a stronger usable chart statement. For a primitive lattice vector \(v=(x,y)\) with \(x>0\), write its determinant-one basis as the columns of
\[
 B(x,y,s)=\begin{pmatrix}x&sx\\y&x^{-1}+sy\end{pmatrix},\qquad s\bmod1.
\]
Define \(S_p(\mathcal R;m,n)\) to be the empirical sum over oriented primitive \(v\in L\cap\mathcal R\), weighted by \(e(m\det(v,z)+ns)\), where \(e(t)=\exp(2\pi it)\). Rectangles \(\mathcal R\) lie in \([\epsilon,R]\times[-R,R]\), \(0<\epsilon\le1\), \(1\le R\le p^{1/1000}\), and have any fixed consistent endpoint convention. Then uniformly in integers \(m,n\),
\[
 \begin{split}
 S_p(\mathcal R;0,0)&=\operatorname{area}(\mathcal R)/\zeta(2)+O(Rp^{-1/2+o(1)}),\\
 |S_p(\mathcal R;m,n)|&\ll_Q R^{5/2}\epsilon^{-1}
 (1+|m|+|n|)^{1/2}p^{-1/8+o(1)}
 +|m|R^4\epsilon^{-1}p^{-1/2},\qquad(m,n)\ne(0,0).
 \end{split}
 \tag{2}
\]
The \(p^{o(1)}\) factors are uniform over these rectangles, all moduli, and all frequencies; dependence on the frequencies is displayed. The Haar chart expectations are precisely the main terms of (2). For the zero mode this is the primitive Siegel formula. Conditional on \(v\), the shear coordinate is uniform on the circle by invariance under the stabilizer of \(v\), and conditional on \(L\) the torus mark is Haar, so the nonzero modes have zero mean.

## 2. Elementary zero-mode calculation

The primitive-basis bijection in §3 of the all-modulus manuscript writes \(v=(da,db)/\sqrt p\), where \(d\mid p\), \(q=p/d\), \(a>0\), \((a,b)=1\), \((a,q)=1\). There are
\[
 W_d(a)=d\sum_{\substack{\ell\mid d\\(\ell,a)=1}}\mu_{\rm M}(\ell)/\ell
\]
allowed complementary first coordinates; \(\mu_{\rm M}\) denotes the Möbius function to distinguish it from Haar measure. This follows by inclusion-exclusion from \(c=c_0+ha\), \(0\le h<d\), \((c,d)=1\), \((c_0,a)=1\).

For each \(d\), put \(B_0=\sqrt p/d,\ T=RB_0\). Count the coprime pairs \((a,b)\) in \(B_0\mathcal R\), with the further condition \((a,M)=1\) for \(M=q\ell\). By Möbius inversion on \((a,b)\), followed by inversion on \((a,M)\), the count equals
\[
 B_0^2\operatorname{area}(\mathcal R) C(M)
 +O(\tau(M)T\log(2T)),\qquad
 C(M)=\frac{1}{\zeta(2)}\prod_{P\mid M}(1+P^{-1})^{-1},
 \tag{3}
\]
whenever \(T\ge1\). Indeed, for a common divisor \(k\le T\), only \((k,M)=1\) contributes; the first scaled interval contains its length times \(\varphi(M)/M\) coprime integers up to an error \(\tau(M)\), and the second contains its length up to error \(O(1)\). The product error sums to \(O(\tau(M)\sum_{k\le T}(T/k+1))\). Extending the absolutely convergent main sum \(\sum_{(k,M)=1}\mu_{\rm M}(k)/k^2\) beyond \(T\) costs \(O(T)\). The Euler product is (3). Endpoint changes are already covered by these interval-count errors.

The normalized main coefficient after multiplying by \(W_d\) and summing is
\[
 \sum_{d\mid p}\frac1d\sum_{\ell\mid d}\frac{\mu_{\rm M}(\ell)}{\ell} C((p/d)\ell)=\frac1{\zeta(2)}.
 \tag{4}
\]
To see the exact cancellation, factor over prime powers \(P^k\Vert p\), and put \(w=1/P\). If the exponent \(j\) in \(d\) is 0 or \(k\), its local inner coefficient after removal of \(1/\zeta(2)\) is \(1/(1+w)\). If \(0<j<k\), it is \((1-w)/(1+w)\). Thus the local sum is
\[
 \frac{1+w^k+(1-w)\sum_{j=1}^{k-1}w^j}{1+w}=1.
\]
For \(d>R\sqrt p\) there is no \(a>0\) in the rectangle; adding back the corresponding main terms costs \(O(R^2\tau(p)/(R\sqrt p))\), since the absolute inner coefficient is bounded by \(\tau(p)\) (absorbed in \(p^{o(1)}\)). All errors in (3), multiplied by \(d/p\) and summed over \(d,\ell\), are \(O(Rp^{-1/2+o(1)})\), because \(M=q\ell\mid p\), \(dT/p=R/\sqrt p\), and \(\tau(p)=p^{o(1)}\). This proves the zero-frequency case of (2), without horocycle dynamics.

## 3. Uniform nonzero-mode estimate

For \(m\ne0\) the change-of-modulus identity of the preceding manuscript replaces the mark phase by \(e_a(-mAq^{-1}b^2)\) up to pointwise error
\[
 O_Q(|m|R^2\epsilon^{-1}/\sqrt p).
\]
The short-vector strip count there bounds the normalized incidence count by \(O(R^2)\), so the total error is the second term of (2). For \(m=0\) this error is absent. Möbius expansion over complementary coordinates gives the exact remaining phase
\[
 e_a(-mAq^{-1}b^2-(n/D)q\ell^{-1}b^{-1}),\quad
 \ell\mid d,\ (\ell,a)=1,\ D=d/\ell,\ D\mid n,
\]
with coefficient \(\mu_{\rm M}(\ell)D\). The absolute sum of coefficients for each \(d,a\) is at most \(d\tau(d)\). This holds for \(n=0\) as well.

Discard \(d>p^{1/4}\) using the trivial tuple bound \(O(T^2d)\) per divisor. Its normalized contribution is \(O(R^2 p^{-1/4+o(1)})\). Next write \(a=s f\) with \(s\) squarefull and \(f\) squarefree coprime to \(s\). Discard \(s>p^{1/4}\) using the reciprocal squarefull tail \(O(U^{-1/2})\), yielding \(O(R^2p^{-1/8+o(1)})\). Here and below \(T\ge1\); if not, there are no tuples.

On a retained \(a\), complete the \(b\)-interval sum by ordinary finite Fourier inversion modulo \(a\), introducing a linear phase \(hb\). The interval length is at most \(2R\sqrt p/d\), while \(a\ge\epsilon\sqrt p/d\); the number of complete periods plus the remainder costs \(O((1+R/\epsilon)\log(2a))\). By CRT:
* on squarefree primes not dividing \(2mA\), if \(m\ne0\), the quadratic term has pole order two at infinity, with at most a simple pole at zero; the rational additive Weil bound is \(O(\sqrt P)\);
* if \(m=0,n\ne0\), on squarefree primes not dividing \(2n\), the reciprocal coefficient is nonzero (since \(D\mid n\)), and the classical Kloosterman bound or the one-term reciprocal sum gives the same estimate;
* use the trivial bound on \(s\) and on exceptional squarefree primes. Their extra cost relative to the square-root bound is at most \(\sqrt{s}(2|mA|)^{1/2}\) or \(\sqrt{s}(2|n|)^{1/2}\), respectively.

The constant-per-prime factors are \(a^{o(1)}=p^{o(1)}\). Consequently all complete sums are
\[
 O_Q\big(p^{1/8}a^{1/2}(1+|m|+|n|)^{1/2}p^{o(1)}\big).
\]
Sum over \(a\le T\) using \(\sum a^{1/2}\ll T^{3/2}\), then over \(d\mid p\) with weight \(d\tau(d)/p\). The resulting bound is
\[
 \ll_Q R^{3/2}(1+R/\epsilon)(1+|m|+|n|)^{1/2}
 p^{-1/8+o(1)}\sum_{d\mid p}\tau(d)/\sqrt d .
\]
The final sum is \(p^{o(1)}\). This dominates the discarded contributions and proves (2). All bounds allow \(a=1\) by the unique residue convention. The only analytic exponential-sum input is the classical prime-modulus rational Weil bound.

## 4. Passing to arbitrary smooth compact tests with a power saving

Here are explicit truncations to justify (1), rather than merely asserting a smooth approximation rate. Let \(\rho=1/1000\), \(R=p^\rho\), \(\epsilon=p^{-4\rho}\). Write the fiber Fourier coefficients of \(F\) as
\[
 f(L,w)=\int_{\mathbb R^2/L}F(L,z)e(-\det(w,z))\,dz,\qquad w\in L.
\]
On the compact projection \(K\) of the support of \(F\), all nonzero lattice vectors have length bounded below by a positive constant \(\kappa_K\), and their count in a radius-\(T\) disk is \(O_K((1+T)^2)\). Translation differentiation in the physical dual direction gives decay \(O_{F,k}((1+|w|)^{-k})\) for any fixed \(k\). Hence the omitted modes outside the truncation \(w=mv\), \(0<|m|\le R\), \(0<v_1\le R,\ |v_2|\le R\), have total uniform error \(O_F(R^{-4})\) by taking at least six derivatives. Orient primitive vectors by \(v_1>0\); the empirical vertical primitive vector has length \(\sqrt p\), and Haar lattices with vertical vectors have measure zero. A signed \(m\) represents both orientations.

To express the zero fiber coefficient in the same primitive chart, take a fixed nonnegative smooth radial cutoff \(\chi\) on vectors, equal to one for lengths \(\le2\), supported in lengths \(\le3\). Put \(D(L)=\sum_{v\ {\rm primitive}/\pm}\chi(v)\). Every unimodular plane lattice has a nonzero vector of length \(\le2\) by Minkowski's theorem, hence \(D(L)\ge1\). The smooth locally finite sum defines a smooth function; its derivatives are bounded on compact subsets. Use coefficient \(f(L,0)\chi(v)/D(L)\) for \(m=0\). Its sum over oriented primitive vectors recovers \(f(L,0)\) except for the null vertical case, also absent empirically for large \(p\). Its support in \(v\) is bounded by 3. For each \(m\ne0\), the coefficient in the chart is
\[
 g_m(x,y,s)=\int_{[0,1]^2} F(B\mathbb Z^2,Bt)e(-mt_2)\,dt .
\]
These functions and the zero-mode coefficient \(g_0\) are periodic in \(s\) (an integer shear changes the torus variables but preserves \(t_2\)). Their sup norms are \(O_F(1)\). Their first derivatives in \(x,y,s\), on \([\epsilon,R]\times[-R,R]\times[0,1]\), are \(O_F(p^{12\rho})\): the entries of \(B,B^{-1}\) are \(O(R+\epsilon^{-1})\), and the derivatives of \(B\) are \(O(R+\epsilon^{-2})\). Differentiating along the corresponding left infinitesimal action, with matrix \((\partial B)B^{-1}\), bounds the derivatives by the fixed smooth-test derivatives, independent of \(m\) since the Fourier factor \(e(-mt_2)\) is constant in the chart variables. For \(g_0\) the extra cutoff has bounded derivatives and the \(D(L)\) factor is differentiated only on compact \(K\), with the same bound.

Discard the near-vertical strip \(0<v_1<\epsilon\). The uniform incidence estimate bounds its empirical primitive count by \(O(R(\epsilon+p^{-1/2}))\), and primitive Siegel bounds the Haar count by \(O(R\epsilon)\). Multiplying by the \(O(R)\) possible \(m\)'s gives error \(O_F(R^2(\epsilon+p^{-1/2}))=O_F(p^{-2\rho})\).

Partition the remaining \(x,y\)-box into rectangles of side at most \(p^{-20\rho}\), at most \(O(p^{42\rho})\) rectangles. In each rectangle approximate \(g_m\) by its center value as a function of \(s\), then take its Fejér polynomial of degree at most \(N=\lceil p^{20\rho}\rceil\). The uniform error is \(O_F(p^{-8\rho}\log p)\): the rectangular approximation costs Lipschitz constant times side length, and Fejér approximation of a Lipschitz circle function costs \(O(\operatorname{Lip}\log N/N)\). All polynomial coefficients are \(O_F(1)\). Summing the approximation error over \(O(R)\) frequencies \(m\) and \(O(R^2)\) empirical or Haar incidences costs \(O_F(p^{-5\rho}\log p)\).

There are at most \(O(p^{63\rho})\) rectangle-frequency terms (rectangles, signed \(m\), and \(n\)). Apply (2), noting that the largest \(|n|\) is \(O(p^{20\rho})\). The nonzero-mode sum is bounded by
\[
 O_{F,Q}(p^{-1/8+(63+16.5)\rho+o(1)}+p^{-1/2+(63+9)\rho}),
\]
and the zero-mode error is \(O_F(p^{-1/2+64\rho+o(1)})\). These exponents are all strictly smaller than \(-\rho\). Together with the truncation and approximation errors this proves (1).

## 5. Scope

This proof supplies the base equidistribution without invoking classical expanding horocycles or Howe–Moore, and gives a conservative smooth-test exponent for the full marked measures over arbitrary composite moduli. The subsequent [quantitative scan manuscript](effective-scan-distribution-agent16.md) carries out the smoothing-and-cusp analysis with explicit norm dependence, obtaining a uniform survival and moment power saving. The fixed-test result is an analytic strengthening of the candidate scale law. The exact mean constant remains the one in [the mean manuscript](exact-universal-scan-mean-agent16.md). Independent review and comprehensive novelty adjudication are pending.
