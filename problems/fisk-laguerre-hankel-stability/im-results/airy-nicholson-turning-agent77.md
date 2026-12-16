# An all-rank Nicholson formula for Airy Wronskians and the transposed Laguerre turning scale

**Agent 77, 2026-12-13.** New unconditional analytic companion theorem. In particular it replaces the limiting Airy interval certificate in [Agent 20's critical-turning proof](critical-turning-curvature-agent20.md) by an analytic all-real-variable proof. It does NOT yet establish full finite-degree Fisk stability: the noncompact turning tails and global winding require separate control. No original-problem count increment.

## 1. Statement

Let \(\Phi(u)=\operatorname{Ai}(u)+i\operatorname{Bi}(u)\), \(\overline\Phi(u)=\operatorname{Ai}(u)-i\operatorname{Bi}(u)\) (the second notation means its entire continuation), and
\[
 T_n(f;u)=\det[f^{(j+k)}(u)]_{j,k=0}^{n-1},\qquad C_n=\prod_{j=0}^{n-1}j!.
\]
For every integer \(n\ge1\) and every real \(u\),
\[
 \boxed{
 |T_n(\Phi;u)|^2=\frac{C_n}{n!\pi^{3n/2}}
 \int_{(0,\infty)^n}
 \prod_{a<b}\frac{(t_b-t_a)^2}{t_b+t_a}
 \prod_{a=1}^n t_a^{-1/2}\exp(ut_a-t_a^3/12)\,dt_a.}
 \tag{1}
\]
The entire extension of the left side is \(T_n(\Phi;u)T_n(\overline\Phi;u)\). The right side is a convergent, positive Laplace transform (Bures-type density). Thus for all real \(u\), the Wronskian is nonzero, every derivative of its squared modulus is strictly positive, and
\[
 \frac{d^2}{du^2}\log|T_n(\Phi;u)|^2>0. \tag{2}
\]
Indeed (2) is the variance of \(\sum t_a\) under exponential tilt, which is not concentrated at a point.

The formula is not obtained by a formal noncompact matrix-contour deformation. We prove it by an elementary two-point differential identity and a finite Pfaffian identity with a short residue proof.

## 2. Two-point Nicholson kernel

Use the classical scalar Nicholson formula (DLMF 9.11.4, https://dlmf.nist.gov/9.11.E4)
\[
 P(x)=\Phi(x)\overline\Phi(x)=\int_0^\infty e^{xt}w(t)\,dt,\qquad
 w(t)=\pi^{-3/2}t^{-1/2}e^{-t^3/12}.
\]
Define the skew kernel
\[
 K(x,y)=\iint_{(0,\infty)^2}
       \frac{s-t}{s+t}e^{xt+ys}w(t)w(s)\,dt\,ds .
\]
All differentiated integrals are locally uniformly convergent in complex \(x,y\), since the ratio has modulus at most one on the positive integration quadrant and the cubic dominates every linear exponential. Set \(A_f(x,y)=f(x)f'(y)-f'(x)f(y)\). The central identity is
\[
 \boxed{ K(x,y)=\frac{A_{\Phi}(x,y)A_{\overline\Phi}(x,y)}{y-x}. }\tag{3}
\]
The diagonal singularity is removable. To prove (3), first take distinct real \(x,y\). Translation derivative \(D=\partial_x+\partial_y\) of the integral equals \(P(x)P'(y)-P'(x)P(y)\). For either Airy solution, the equation \(f''(x)=xf(x)\) gives \(D A_f=(y-x)f(x)f(y)\). Hence the translation derivative of the proposed right side is the same. Both tend to zero when both arguments are translated by a real \(h\to-\infty\), with difference fixed: the integral by dominated convergence; the Wronskian factors by the outgoing Airy asymptotics. More explicitly, for real \(v\to-\infty\),
\[
 \Phi(v)=i\pi^{-1/2}(-v)^{-1/4} e^{-i(2(-v)^{3/2}/3+\pi/4)}(1+O((-v)^{-3/2})),
\quad
 \Phi'(v)/\Phi(v)=i\sqrt{-v}+O((-v)^{-1}).
\]
(The conjugate has the conjugate asymptotic; see standard Airy expansions DLMF 9.7.9--9.7.12.) For two arguments differing by a bounded amount, the difference of the logarithmic derivatives is \(O((-h)^{-1/2})\); their function product has modulus \(O((-h)^{-1/2})\). Thus each \(A_f=O((-h)^{-1})\). The integration constant in the common translation is zero, proving (3). The identity extends analytically, including to the diagonal.

## 3. Pfaffian alternant identity, even and odd

Write \(\Delta(x)=\prod_{i<j}(x_j-x_i)\). If \(N=2k\) and \(D_a=\det[1,x_i,\ldots,x_i^{k-1},a_i,a_i x_i,\ldots,a_i x_i^{k-1}]_{i=1}^{N}\), then
\[
 \operatorname{Pf}\left[\frac{(a_j-a_i)(b_j-b_i)}{x_j-x_i}\right]_{i,j=1}^N
       =D_aD_b/\Delta(x). \tag{4}
\]
This is the classical Sundquist--Okada specialization of the generalized Cauchy/Pfaffian identities (Ishikawa--Okada--Tagawa--Zeng, *Generalizations of Cauchy's determinant and Schur's Pfaffian*, equation (1.8)). For completeness here is a proof. Regard both sides as rational functions of \(x_N\) with all \(a_i,b_i\) independent of \(x\). They have only possible simple poles at \(x_N=x_i\). At \(x_N=x_{N-1}=c\), in each block of \(D_a\) replace the successive power columns with \((x_i-c)x_i^j\) for \(0\le j<k-1\), leaving the constant column (respectively the \(a_i\) column). The transformation has determinant one. Expanding in the last two rows gives, up to a sign depending only on \(k\),
\[
 D_a=(a_N-a_{N-1})\prod_{i<N-1}(x_i-c)D_a^{[N-2]} .
\]
The two signs cancel in \(D_aD_b\). Therefore the residue of the RHS agrees with the Pfaffian pairing of the last two indices by induction. All other residues agree by simultaneous permutation of indices (both sides alternate). Both sides are \(O(1/x_N)\) at infinity: the numerator degrees on the RHS are at most \(2(k-1)\) and the denominator degree is \(N-1\). Their difference vanishes. The base \(N=2\) is immediate.

For \(N=2k+1\), append one row/column to the skew matrix with entries \(K_{i,N+1}=1\), \(K_{N+1,i}=-1\), \(K_{N+1,N+1}=0\). Formula (4) holds with the odd determinants having \(k+1\) plain columns \(x_i^j\), \(0\le j\le k\), and \(k\) columns \(a_i x_i^j\), \(0\le j<k\). Indeed in the even identity of size \(N+1\) take \(x_{N+1}=R\to+\infty\), \(a_{N+1}=b_{N+1}=\sqrt R\). The appended kernel entries tend to one. Each determinant is \(R^{k+1/2}\) times its odd determinant plus lower order, by expansion of the last row, and \(\Delta\) has leading factor \(R^{2k+1}\). This also fixes the odd sign.

Now specialize \(a_i=f'(x_i)/f(x_i)\), \(b_i=g'(x_i)/g(x_i)\), \(f=\Phi\), \(g=\overline\Phi\). These divisions are legal for real \(x_i\) since \(P(x_i)>0\). Multiply row and corresponding column \(i\) of the Pfaffian by \(f(x_i)g(x_i)\). Formula (3) turns the matrix into \(K(x_i,x_j)\); in odd size the appended entries are \(P(x_i)\). The alternants become determinants with columns \(x_i^j f(x_i)\), \(x_i^j f'(x_i)\) and their \(g\) counterparts. Interleave these columns in increasing order of grades \(2j,2j+1\). The common permutation sign squares to one. The Airy differential equation shows these are triangularly equivalent to the columns \(f^{(j)}(x_i)\), \(0\le j<N\), with diagonal one: differentiation sends \(x^r f\) to \(x^r f'+r x^{r-1}f\) and \(x^r f'\) to \(x^{r+1}f+r x^{r-1}f'\). Thus
\[
 \operatorname{Pf}\mathcal K(x)
 =\frac{\det[f^{(j)}(x_i)]_{i,\,0\le j<N}
             \det[g^{(j)}(x_i)]_{i,\,0\le j<N}}{\Delta(x)},\tag{5}
\]
where \(\mathcal K\) denotes the appropriate even or augmented odd kernel.

## 4. Confluence and positive measure

For \(i,j=0,\ldots,n-1\) define the skew moments
\[
 M_{ij}(u)=\iint t^i s^j\frac{s-t}{s+t}e^{u(t+s)}w(t)w(s)\,dt\,ds,
\quad p_i(u)=\int t^i e^{ut}w(t)\,dt .
\]
Use the augmented column \(p_i(u)\) in odd dimension, just as above; denote this matrix by \(\mathcal M\). In (5) let the distinct real \(x_i\) tend to \(u\) and divide both sides by \(\Delta(x)\). This can be done without any formal series assumption: replace row \(i\) by its Newton divided difference on nodes \(x_1,\ldots,x_i\). This triangular row transformation has determinant \(1/\Delta(x)\); apply it to rows and columns of the skew matrix using Pfaffian congruence, leaving the odd appended index unchanged. In the limit each entry is \(M_{ij}/(i!j!)\), and in the odd column \(p_i/i!\) (zero-based indices). Similarly each determinant divided by \(\Delta(x)\) tends to \(T_n(f;u)/C_n\). Hence
\[
 T_n(f;u)T_n(g;u)=C_n\,\operatorname{Pf}\mathcal M(u). \tag{6}
\]

Expanding the Pfaffian and the determinant and permuting the integration variables gives the elementary de Bruijn formula
\[
 \operatorname{Pf}\mathcal M(u)=\frac1{n!}\int
      \det[t_a^j]_{j=0,\ldots,n-1;\,a=1,\ldots,n}
      \operatorname{Pf}\mathcal S(t)\prod_a e^{ut_a}w(t_a)\,dt_a .
\]
Here \(\mathcal S\) has skew entries \((t_b-t_a)/(t_b+t_a)\), and a column of ones appended in odd dimension. To see the coefficient directly, expand the determinant, integrate each monomial product against the expanded skew pairing, and relabel variables by the determinant permutation; the alternating sign of the kernel cancels the determinant sign, leaving \(n!\) equal contributions. Absolute integrability justifies all finite expansions and Fubini.

Schur's Pfaffian is \(\operatorname{Pf}\mathcal S(t)=\prod_{a<b}(t_b-t_a)/(t_b+t_a)\). An elementary residue proof for even size: induct on the number of pairs, comparing residues at \(t_n=-t_i\); for \(i=n-1\), the two factors involving any earlier \(t_j\) multiply to one, so residues match. Permutation gives the others. Difference is constant in \(t_n\), since both sides are bounded at infinity, and vanishes at \(t_n=t_{n-1}\) by alternation. Odd size follows by appending \(t_{n+1}\to+\infty\). Combining these formulas yields (1). Its integrand is nonnegative, positive away from the coincidence hyperplanes, and integrable: each pair factor is bounded by \(t_b+t_a\) for positive arguments. Differentiation and Cauchy--Schwarz (strict since the sum has nontrivial support) prove (2). The same domination makes (1) entire after replacing squared modulus by the product of the two entire Wronskians.

## 5. All fixed shifts: rigorous complex turning limit

Use the exact [gamma determinant reduction](hankel-wronskian-reduction-agent5.md). For fixed positive shift \(n\) and integer order \(m\), the monic reduced polynomial \(F_{m,n}(x)\), differing from the original Fisk determinant only by its explicit origin factor and nonzero constant, is a positive constant multiple of
\[
 D_{m,n}(x)=\det\left[\int_0^\infty t^{m-1}(t+x)^m e^{-t}t^{j+k}\,dt\right]_{j,k=0}^{n-1}.
\]
Consider
\[
 x=2im+m^{1/3}\zeta,\quad z=x/m=2i+m^{-2/3}\zeta,\quad u_0=1-i,
\quad E_m=[u_0(u_0+z)e^{-u_0}]^{m-1}(u_0+z)e^{-u_0}.
\]
On every compact complex \(\zeta\)-set the following locally uniform, holomorphic limit holds:
\[
 \boxed{
 \frac{D_{m,n}(2im+m^{1/3}\zeta)}
 {m^{2mn+n(n-1)-n^2/3} E_m^n}
 \ \longrightarrow\
 (-\pi i)^n 2^{n^2/3}\,T_n(\Phi;i2^{-2/3}\zeta). }\tag{7}
\]
Proof: rescale \(t=mu\). For each moment replace the polynomial basis \(u^j\) by \((u-u_0)^j\), a determinant-one triangular change. Since the moment integrand is entire, deform the positive half-line to the line segment \(0\to u_0\) followed by \(u_0+[0,\infty)\); the far vertical connector tends to zero by the exponential and polynomial bound for each \(m\). Normalize by \(E_m\) and put \(v=m^{1/3}(u-u_0)\). For bounded \(v,\zeta\),
\[
 m\left[\log\frac{u(u+z)e^{-u}}{u_0(u_0+z)e^{-u_0}}\right]\longrightarrow
 -v^3/6+i\zeta v/2
\]
locally uniformly. At \(z=2i\), with \(d=u-u_0\), the base ratio is exactly \( (1+d+d^2/2)e^{-d}\), whose local logarithm begins \(-d^3/6\); its mixed derivative in \(d,z\) is \(-1/(1+i)^2=i/2\). The normalized residual factor \((u+z)e^{-u}/((u_0+z)e^{-u_0})\) tends to one and is bounded on the full contour, uniformly on compact \(\zeta\)-sets for all sufficiently large \(m\).

Here are global domination details, important because a formal saddle expansion alone would not prove (7). On the incoming segment put \(d=-r+ir\), \(0\le r\le1\). The modulus of the unperturbed ratio is \((1-r)\sqrt{1+r^2}e^r\); the logarithmic derivative is \(-r^2(1+r)/((1-r)(1+r^2))\le-r^2\), so the modulus is at most \(e^{-r^3/3}\). On the outgoing ray \(d=s\ge0\), the logarithmic derivative is \(-s^2/(2(1+s+s^2/2))\), at most \(-s^2/5\) for \(s\le1\), at most \(-1/5\) for \(s\ge1\). Thus the modulus is at most \(e^{-s^3/15}\) for \(s\le1\) and \(e^{-s/15}\) for \(s\ge1\). For \(z=2i+\epsilon\zeta\) the extra ratio is
\[
 \frac{(u+2i+\epsilon\zeta)/(u+2i)}
 {(u_0+2i+\epsilon\zeta)/(u_0+2i)}
 =1-\frac{\epsilon\zeta d}{(u+2i)(u_0+2i+\epsilon\zeta)}.
\]
Along this contour \(|u+2i|\ge\sqrt2\), and for large \(m\) the other denominator is bounded away from zero. The logarithm of its modulus from above is bounded by \(C|\epsilon d|\), using \(\log|1+w|\le |w|\) where the ratio is nonzero; the zero case only helps. With \(\epsilon=m^{-2/3}\), the \((m-1)\)st power costs at most \(e^{C|v|}\). The unperturbed bounds in the part \(|d|\le1\) (and the full incoming segment) supply an integrable cubic envelope in \(v\), and for outgoing \(s\ge1\) the linear loss \(-(m-1)s/15\) dominates the perturbation, supplying an integrable \(e^{-c|v|}\) tail. Any fixed power of \(v\) is allowed. Factoring \(m-1\) powers of the base ratio instead of \(m\) avoids a singular residual \(1/u\) at the initial endpoint. These estimates prove compact-uniform dominated convergence for every normalized moment.

The limiting contour \(\Gamma\) runs from infinity on the ray of angle \(3\pi/4\) to zero and out along the positive real axis. Put \(c=2^{1/3}e^{i\pi/3}\), \(v=c q\). Then the exponent becomes \(q^3/3-wq\) with \(w=e^{-2\pi i/3}i2^{-2/3}\zeta\); the contour is the reverse of the standard Ai contour, with the upper ray deformable from angle \(\pi/3\) to \(\pi(5/12)\) inside its cubic decay sector. Using \(\Phi(s)=2e^{i\pi/3}\operatorname{Ai}(e^{-2\pi i/3}s)\), the limiting \(j\)-th moment is
\[
 \int_\Gamma v^j e^{-v^3/6+i\zeta v/2}\,dv
 =-2\pi i\,c^{j+1}(-1)^j\operatorname{Ai}^{(j)}(w)
 =-\pi i\,2^{(j+1)/3}\Phi^{(j)}(i2^{-2/3}\zeta).
\]
The moment powers of \(m\) multiply in the determinant to the denominator in (7). Holomorphic compact convergence also gives convergence of every fixed derivative by Cauchy's formula.

## 6. Consequences for Fisk and the earlier critical sector

For any fixed positive integer \(n\) and any \(L<\infty\), the reduced \(F_{m,n}(iy)\) is nonzero on \(|y-2m|\le Lm^{1/3}\) for all sufficiently large \(m\). This follows because (1) makes the limiting determinant uniformly bounded away from zero on the compact real \(u=-2^{-2/3}\eta\), \(\zeta=i\eta\), \(|\eta|\le L\). Conjugation gives the negative turning window. Moreover the second \(\eta\)-derivative of \(\log |F_{m,n}(2im+im^{1/3}\eta)|^2\) converges uniformly to \(2^{-4/3}(\log|T_n(\Phi;u)|^2)''\), which is strictly positive on that compact interval. The \(\eta\)-dependent scalar normalization \(E_m\) in (7) has logarithmic-modulus second derivative \(O(m^{-1/3})\) there; all remaining scalar factors are independent of \(\eta\). This supplies an all-fixed-shift critical window theorem with an existential threshold (not an effective full strip cutoff).

Agent 20's specific limiting function \(p(x)=\pi^{-1/2}\int_0^\infty t^{-1/2}e^{xt-t^3/3}dt\) satisfies \(p(x)=\pi2^{-1/3}P(2^{-2/3}x)\). Write \(q=\Phi'/\Phi\). The Airy Wronskian \( \operatorname{Ai}\operatorname{Bi}'-\operatorname{Ai}'\operatorname{Bi}=1/\pi\) gives \(u(x)=(\log p)' +i/p=2^{1/3}q(2^{-2/3}x)\). Therefore \(u''(x)=q''(2^{-2/3}x)/2\). Direct expansion of the 3-by-3 Airy determinant, using \(q'=s-q^2\), gives \(T_3(\Phi;s)=-\Phi(s)^3q''(s)\); equivalently \(T_3=-f^3+2sf^2 f'-2(f')^3\). Consequently
\[
 G_*(x)=p(x)^3|u''(x)|^2=\frac{\pi^3}{8}|T_3(\Phi;2^{-2/3}x)|^2.
\]
Formula (1) proves \(G_*>0\) and \((\log G_*)''>0\) on the entire real line without any finite Taylor certificate. Combining it with A20's differentiated finite-to-limit proof extends A20's original \([-40,40]\) conclusion to **every prescribed compact real interval**, with threshold depending on the interval. This is stronger, but still does not by itself control a moving/unbounded \(x\)-window or a global finite-degree winding.

For general complex \(\zeta\), (7) also gives the precise conditional counterexample transfer: any zero of \(T_n(\Phi;u)\) with \(\operatorname{Im}u>0\) yields, by Rouché on a small disk wholly in the corresponding \(\operatorname{Re}\zeta>0\), right-half-plane zeros of \(F_{m,n}\) for all sufficiently large \(m\). Our positive formula excludes only real \(u\); whether all upper-half-plane Airy Wronskians are zero-free requires a separate argument. Do not equate critical-boundary exclusion with full stability.

## 7. Numerical corroboration, prior work and scope

The scalar product formula is classical, and the generalized Pfaffian identity (4) and de Bruijn integration formula are classical. The all-rank positive Airy-Wronskian modulus identity is the new combination proved here. The proof does not depend on numerical evidence. A narrow web search for Airy Wronskian modulus/Nicholson/Bures formulas located the scalar DLMF identity and general Pfaffian identities, not this higher-rank formula. This is not exhaustive novelty clearance. Independent review requested. A numerical test at \(u=0\) through \(n=10\) evaluated the skew moments by analytic radial integration and high-precision one-dimensional quadrature, giving the factor \(C_n\) in (6) at every tested size. See the accompanying reproducibility script; finite numerical checks are only corroboration.
