# First off-diagonal half-integer factorial Jacobi preservers

**Agent 118, 2026-12-12 — author-level theorem.** For every integer \(r=1,2,3,4,5\), each of the parameter pairs
\[
(\alpha,\beta)=(r-\tfrac12,r+\tfrac12),\qquad (r+\tfrac12,r-\tfrac12)
\]
has the all-degree real-rootedness-preserving map \(T(t^n)=P_n^{(\alpha,\beta)}(x)/n!\). These ten ordered pairs are off-diagonal and genuinely noninteger. This extends the earlier infinite diagonal half-integer theorem, not the unrestricted classification in Chasse Q3.3/Fisk Q40. Independent mathematical and scoped priority review pending; no new solved-original count.

The decisive new device is absolute, rather than same-sign, oscillation records for a Bessel-square derivative. An analytic phase-integral estimate gives the entire infinite tail at every positive integer order, and a compact exact rational certificate establishes the required initial records for the five orders.

## 1. Third- and fourth-kind Chebyshev auxiliary

Let \(V_m=U_m-U_{m-1}\), \(W_m=U_m+U_{m-1}\), with \(U_{-1}=0\). They are the third/fourth Chebyshev kinds, with positive leading coefficient \(2^m\) and simple interlacing zeros in \((-1,1)\). Their reflection relation is \(V_m(-x)=(-1)^m W_m(x)\). Write
\[
q_r(z)=\frac{z^r}{2^r r!}\ {}_1F_2(r+\tfrac12;1,2r+1;z),\qquad
L_x^\pm(z)=\sum_{m\ge r}q_m C_m^\pm(x)z^m,\quad q_m=[z^m]q_r,
\]
where \(C_m^+=V_m\), \(C_m^-=W_m\). At \(x=(w+w^{-1})/2\), for \(w\ne\pm1\), the geometric formulas give
\[
L_x^+(z)=\frac{w q_r(wz)+q_r(w^{-1}z)}{w+1},\qquad
L_x^-(z)=\frac{w q_r(wz)-q_r(w^{-1}z)}{w-1}. \tag{1}
\]
Indeed \(V_m=(w^{m+1}+w^{-m})/(w+1)\), \(W_m=(w^{m+1}-w^{-m})/(w-1)\).

Put \(E=z\,d/dz\) and \(B_r(-s^2)=J_r(s)^2/s^{2r}\) with entire extension in \(z\). The Bessel-square series convolution (Vandermonde) gives
\[
 B_r(z)=\frac{{}_1F_2(r+\tfrac12;r+1,2r+1;z)}{2^{2r}(r!)^2}.
\]
For example, the coefficient of \((-1)^n s^{2r+2n}\) in \(J_r(s)^2\) is
\(\binom{2r+2n}{r+n}/[2^{2r+2n}n!(2r+n)!]\).
Hence
\[
 q_r(z)=2^r z^r \prod_{k=1}^r(E+k) B_r(z). \tag{2}
\]
The product \(B_r\) has exclusively negative zeros by the classical Bessel canonical product. It has genus zero and order \(1/2\). Each \(E+k\) for positive integer \(k\) preserves the class of locally uniform limits of negative-rooted polynomials: for a polynomial \(g\), \((E+k)g=z^{1-k}(z^kg)'\), and differentiation preserves real nonpositive roots; analytic convergence of derivatives is local uniform. Thus \(q_r/z^r\) is LP of genus zero with only negative roots. It has infinitely many roots by its nonpolynomial series and order less than one.

For \(-1<x<1\), take \(w=e^{i\theta}\), \(0<\theta<\pi\). For any \(\lambda>0\) and \(\operatorname{Im} z>0\),
\[
 |1+wz/\lambda|^2-|1+w^{-1}z/\lambda|^2=-4\sin\theta\,\operatorname{Im}(z)/\lambda<0.
\]
Comparison of canonical products gives strict modulus inequality for \(q_r(wz)\) and \(q_r(w^{-1}z)\); the origin factors have equal moduli. Neither plus nor minus numerator in (1) can vanish at a nonreal point of the upper half-plane. Conjugation and local uniform closure prove real-rootedness for all interior and endpoint slices. The functions are never identically zero because consecutive \(C_m^\pm(x)\) do not share roots. All slices have order at most \(1/2\) by their series and at-most-exponential growth of \(C_m^\pm(x)\) at fixed real \(x\).

## 2. Exterior reduction to absolute Bessel records

For \(x>1\), set \(w=c^2>1\), \(d=1/c\). In (2) apply \(E+r\) first. At \(z=-s^2\), \(E=(s/2)d/ds\), so
\[
 (E+r)B_r(-s^2)=s^{-2r}Q(s),\qquad Q(s)=sJ_r(s)J_r'(s).
\]
The remaining Euler factors commute with real scaling. Consequently real-rootedness of the bracket
\[
 c^{2r+2}(E+r)B_r(c^2 z)\ \pm\ d^{2r}(E+r)B_r(d^2z)
\]
suffices for both numerators in (1): the bracket has positive Taylor coefficients in the plus case, and in the minus case by \(c>d\), and all its real zeros must then be negative; the remaining Euler factors and the factor \(z^r\) preserve that LP class. At \(z=-t^2\) this bracket is
\[
 t^{-2r}H_\pm(t),\quad H_\pm(t)=c^2Q(ct)\pm Q(dt).
\]
Both \(H_\pm\) are even entire and have exactly a zero of multiplicity \(2r\) at zero, with positive leading Taylor term in \(t\), because \(Q(s)\sim r s^{2r}/(2^{2r}(r!)^2)\). The essential weight is
\[
 \frac{t}{c}H_\pm(t)=A(ct)\pm A(dt),\qquad A(s)=s^2J_r(s)J_r'(s). \tag{3}
\]
If alternating extrema of \(A\) are strict absolute records, each gives the same sign to both combinations in (3). We now prove precisely this for \(r=1,\ldots,5\).

## 3. Bessel phase and the uniform analytic tail

Write \(u(s)=J_r(s)\), \(v=u'\), \(D=\sqrt{s^2-r^2}\) for \(s>r\). The Bessel equation \(s^2 v'=-sv-(s^2-r^2)u\) implies
\[
 A'=suv+s^2v^2-D^2u^2,\qquad
 A''=sv^2-(D^2/s+2s)u^2-4D^2uv. \tag{4}
\]
Use energy coordinates \(a=Du,\ b=sv\), and the positive energy \(F=a^2+b^2\). They satisfy
\[
 a'=(s/D^2)a+(D/s)b,\quad b'=-(D/s)a,\quad F'=2s u^2.
\]
Nonvanishing of the pair follows from uniqueness for the second-order ODE. Lift its polar angle \(\phi=\arg(a+ib)\) continuously. Then
\[
 \phi'=-D/s-(s/D^2)\sin\phi\cos\phi.
\]
Define \(\eta=\tfrac12\arctan(1/(2D))\), \(\psi=\phi+\eta\). Equation (4) becomes
\[
 A'=-F\sqrt{1+1/(4D^2)}\cos(2\psi). \tag{5}
\]
For \(r=1,\ldots,5\), \(\phi'<0\) already on \(s\ge r+1\): it suffices that \(2D^3>s^2\), and \(D^3/s^2\) strictly increases there, while at \(s=r+1\) the squared inequality is \(4(2r+1)^3>(r+1)^4\). Also \(\eta'<0\), explicitly \(\eta'=-s/[D(4D^2+1)]\). On this range \(D/s\le1,\ s/(2D^2)\le1/3,\ |\eta'|<1/(2s)\le1/4\). Thus \(0<-\psi'<2\). Critical points (5) are simple crossings of phase levels spaced by \(\pi/2\), with alternating signs of \(A\), and the phase drop on a cell of length \(1/4\) is less than \(1/2<\pi/2\). A strict sign change of \(A'\) across such a cell is therefore equivalent to exactly one critical point; if endpoint signs agree there are none. This excludes missed compact-range extrema.

For the infinite tail we prove a stronger statement valid at any positive integer order \(r\): **if two successive critical points \(s_1<s_2\) of \(A\) have \(s_1\ge4r\), then \(|A(s_2)|>|A(s_1)|\).** At a critical point (4) gives \(b^2-a^2=-ab/D\), and \(A=sab/D\), so
\[
 |A|=\mathcal M(s):=\frac{s F}{\sqrt{4D^2+1}}.
\]
For any \(s>r\), logarithmic differentiation gives
\[
 (\log \mathcal M)'=
 \frac{2s}{D^2}\cos^2\phi+\frac{1-4r^2}{s(4D^2+1)}. \tag{6}
\]
On \(s\ge4r\), \(D^2\ge15s^2/16\), \(D/s>19/20\), and \(s/(2D^2)\le2/15\). Hence \(4/5<-\phi'<7/6\) and \(\psi'<0\). Put \(L=\phi(s_1)-\phi(s_2)=\pi/2-(\eta(s_1)-\eta(s_2))\). Since \(\eta(s_1)\le1/(4D(s_1))\le5/76\), we have \(L>3/2-5/76>7/5\). Also \(L<\pi/2<8/5\), so \(s_2-s_1<2\). For any phase interval of length \(L\), its integral of \(\cos^2\phi\) is at least \((L-1)/2>1/5\). Thus the first term of (6), integrated from \(s_1\) to \(s_2\), exceeds
\[
 \frac{2}{s_2}\frac67\frac15
 =\frac{12}{35s_2}>\frac{8}{35s_1},
\]
using \(s_1\ge4\) and \(s_2<s_1+2\). The absolute size of the second, negative term's integral is at most
\[
 \frac{2r^2}{s_1 D(s_1)^2}
 \le\frac{32r^2}{15s_1^3}\le\frac{2}{15s_1}.
\]
Since \(8/35>2/15\), (6) integrates to a strict increase. This proves the claimed all-tail absolute-extremum monotonicity, without any asymptotic or numerical decisions in the inequality.

## 4. Exact initial records for five orders

The [standard-library rational certificate](../sims/jacobi_halfadj118.py), exact blob 6727f2e28eff86b3f41a0b3523118403460a6fdb, establishes the following statements for \(r=1,\ldots,5\), with \(B=(r+1)/4\):
1. \(J_r(s)>0\) for \(0<s\le r+2\), and \(|A(s)|<B\) for \(0\le s\le r+1\).
2. \(A'(r+1)<0,\ A'(r+2)<0,\ A(r+2)<-B\).
3. From \(r+2\) to the first critical point with a certified lower endpoint \(\ge4r\), every successive extremum alternates sign, starting negative, and its absolute value is strictly larger than all earlier certified critical magnitudes.

Here are the exact certificate constructions. The alternating expansion for \(J_r(s)/s^r\) uses terms with initial coefficient \(1/(2^r r!)\) and absolute successive ratio \(s^2/[4(n+1)(n+r+1)]\). For \(A(s)=s^2(J_r^2)'/2\), by the square series in section 1 the initial coefficient of \(s^{2r+1}\) is \(r/(2^{2r}(r!)^2)\); its absolute coefficient term ratio including powers of \(s\) is
\[
 \frac{s^2(r+n+1/2)}{(r+n)(2r+n+1)(n+1)}.
\]
For the compact initial intervals, terms decrease after \(n=20\), as checked by the displayed ratios and \(1+1/[2(r+n)]\le3/2\). Truncations at 20 and 21 give polynomial upper and lower bounds. On each integer cell \([k,k+1]\) the code shifts to a power polynomial on \([0,1]\), converts exactly to Bernstein coefficients \(b_i=\sum_{j\le i} a_j\binom ij/\binom dj\), and bounds the polynomial by \(\min b_i,\max b_i\), via the nonnegative partition of unity. This is a whole-interval bound, not a sampled test. At individual rational points, even/odd alternating series truncations enclose \(J_r,J_r'\); the derivative term ratio is bounded by the monotone factors \((r+2n)/(r+2n-2)\) and \(1/[n(n+r)]\) times \(s^2/4\). Interval multiplication and (4) then bound \(A,A'\) exactly.

To locate the finite extrema, step by \(1/4\) from \(r+2\) and bisect every strict sign change of \(A'\) to bracket width at most \(1/2048\). Equation (5) and the phase speed bound prove that all critical points are thereby enumerated, one per sign-change cell. For each bracket \([l,h]\) evaluate the interval of \(A\) at its midpoint \(m\). The Bessel integral representation at integer orders gives \(|u|,|v|\le1\) for real \(s\); (4) then implies \(|A''|\le4s+4s^2\le6s^2\) on \(s\ge r+1\ge2\). Taylor expansion at the true critical point (where \(A'=0\)) bounds the difference from \(A(m)\) by \(3h^2((h-l)/2)^2\). The sign and absolute order comparisons of the resulting intervals are exact rational. All passes:
 
| Order r | Number of finite extrema | Certified minimum increase (decimal lower enclosure) |
|---:|---:|---:|
| 1 | 2 | >0.1689 |
| 2 | 4 | >0.1384 |
| 3 | 5 | >0.1044 |
| 4 | 7 | >0.0685 |
| 5 | 9 | >0.0313 |

The script asserts the common strict rational margin \(3/100\) for all 27 extrema. The table decimals are merely conservative summaries of the rational bounds.

For clarity about the first record and phase indexing: choose \(\phi\in(-\pi/2,\pi/2)\) on \([r+1,r+2]\), which is valid by positivity of \(J_r\). Since \(\psi=\phi+\eta\in(-\pi/2,3\pi/4)\) there and \(A'<0\) at both endpoints, (5) puts both endpoint phases in \((-\pi/4,\pi/4)\). Monotone \(\psi\) implies \(A'<0\) throughout \([r+1,r+2]\) and until the first subsequent crossing \(\psi=-\pi/4\). At that crossing \(A< -B\), so by statements 1–2 and strict decrease on \([r+1,s_*]\), it is a strict absolute record versus **every** earlier nonnegative argument. Subsequent extrema are alternating and certified strictly increasing in absolute size until the tail threshold; section 3 gives strict increase thereafter. Between successive extrema \(A\) is strictly monotone by (5). Induction therefore proves a sequence of strict absolute records against all earlier arguments, starting negative and alternating forever.

## 5. Rouché exhaustion for both exterior signs

Let \(\sigma_k\), \(k=0,1,\ldots\), denote the successive extrema after \(r+2\), equivalently crossings of \(\psi=-\pi/4-k\pi/2\). As just shown they exist and are alternating absolute records. The classical fixed-order positive-real Bessel asymptotic and zero indexing \(j_{r,k}=(k+r/2-1/4)\pi+o(1)\) give
\[
 \phi(s)=-s+r\pi/2+\pi/4+o(1),\qquad
 \sigma_k=(r+1+k)\pi/2+o(1).
\]
Indeed the phase lift starts in the right half-plane before the first positive zero of \(J_r\); the unwrapped angle at \(j_{r,k}\) is \(-(2k-1)\pi/2\) by monotonicity and sign changes, fixing the asymptotic branch. Also \(\eta\to0\). By (3), both \(H_+\) and \(H_-\) have the sign of \(A(\sigma_k)\) at \(t=\sigma_k/c\), regardless of the slower value \(A(d\sigma_k/c)\), since the latter has strictly smaller magnitude. Near zero both are positive. Thus each successive sample gives a distinct sign-changing positive zero, starting before \(\sigma_0/c\).

For complex \(s\) in the closed right half-plane, the classical fixed-order Bessel and derivative expansions imply
\[
 Q(s)=(-1)^r\cos(2s)/\pi+O(e^{2|\operatorname{Im}s|}/|s|).
\]
Evenness extends the estimates to the left half-plane. Fix \(0<\delta<1/2\) small enough that \(\cos(\pi\delta)>1/c^2\). On the square with half-side \(L_N=(N+\delta)\pi/(2c)\), compare either \(H_\pm\) to \((-1)^r c^2\cos(2ct)/\pi\). The fast cosine's modulus on vertical sides is at least \(\cos(\pi\delta)\cosh(2c\operatorname{Im}t)\), whereas the slow cosine has modulus at most \(\cosh(2d\operatorname{Im}t)\). On the horizontal sides the fast cosine's modulus is at least \(\sinh(2c L_N)\), and slow exponential is negligible. The error terms are uniformly \(o(1)\) times the fast cosine modulus on the boundary. Rouché's theorem gives exactly \(2N\) zeros counted with multiplicity inside the square, for all large \(N\). The samples \(k=0,\ldots,N-r-1\) all lie inside it, the last asymptotic to \(N\pi/(2c)\). Thus there are at least \(N-r\) positive sign-changing zeros and as many negative by evenness, plus the exact \(2r\)-fold origin. This exhausts the \(2N\) complex zeros. The squares exhaust the plane: both \(H_\pm\) have only real zeros. After removing the origin and substituting \(z=-t^2\), the brackets of section 2 have only negative zeros and order at most \(1/2\). Euler filtering proves that both \(L_x^\pm\) are LP for \(x>1\). Reflection now treats \(x<-1\), completing all real slices.

## 6. Generalized finite-symbol bridge

For completeness the previously established homogeneous perturbation method applies to \(C_m=V_m\) or \(W_m\), not merely \(U_m\). Its precise sufficient ingredients are: degree \(m\) with leading coefficient \(2^m\), simple interior roots and strict consecutive interlacing, and radial slices LP of order less than one with infinitely many nonzero roots. These hold here by sections 1–5. To see the perturbation, put
\[
 B_m(U,V)=(V-U)^m C_m((U+V)/(V-U)),\quad
 K_M(U,V,Y)=\sum_{m=r}^M (M)_{\mathrm{fall},m}q_m B_m(U,V)Y^{M-m}.
\]
The homogeneous binary form is \(2^m\prod_{\xi:C_m(\xi)=0}[(1+\xi)U+(1-\xi)V]\), hence positive coefficients and \(B_m(U,U)=(4U)^m\). For each normalized real pair \((U,V)\ne(0,0)\), the radial entire function with coefficients \(q_m B_m(U,V)\) is a real rescaling of \(L_x\) or \(q_r\) on the diagonal. It has origin order \(\ell=r\) or \(r+1\) according as \(B_r\ne0\) or \(B_r=0\). No other case since consecutive roots are disjoint. It has infinitely many nonzero zeros, since the nonpolynomial order-less-than-one series has infinitely many nonzero coefficients (consecutive \(C_m(x)\) cannot both vanish). Its finite differential Jensen polynomial \(K_M(U,V,Y)\) has simple finite real roots and degree \(M-\ell\): write the radial function as \(C z^\ell\prod_j(1+c_j z)\), with \(c_j\) nonzero real and absolutely summable. After removing at least \(M\) factors, the tail differential product preserves real-rootedness by finite products and coefficientwise convergence, with degree \(M-\ell\). Reintroducing each \(1+c_j D_Y\) decreases multiplicity of any multiple root by one and all newly produced roots are simple by strict log-derivative monotonicity. This gives simplicity.

Perturb hyperbolicity direction to \(e_\varepsilon=(\varepsilon,\varepsilon,1)\) for small positive \(\varepsilon\), and consider reciprocal polynomial \(R(w)=K_M(wU+\varepsilon,wV+\varepsilon,1)\), \(M\ge r+1\). Away from infinity the simple finite roots persist. The \(\ell\)-fold cluster near \(w=0\) is handled uniformly locally:
- For \(U\ne V,\ B_r\ne0\), rescaling \(w=\varepsilon t\) and dividing by \(\varepsilon^r\) tends to a nonzero constant times \(B_r(tU+1,tV+1)\), with \(r\) distinct finite real roots by the distinct factors.
- For \(B_r=0\), the limit instead has \(r-1\) distinct real roots and leading coefficient proportional to \(D_{(1,1)}B_r\). Its sign is opposite to the coefficient of \(w^{r+1}\) at \(\varepsilon=0\), proportional to \(B_{r+1}\). In fact their ratio is
\[
 D_{(1,1)}B_r/B_{r+1}=
 \frac{2 C_r'(x)}{(V-U)^2 C_{r+1}(x)}<0
\]
at a zero \(x\) of \(C_r\), by strict interlacing and positive leading coefficients. Choose large \(T\) so the finite scaled roots lie inside \((-T,T)\) with endpoint signs those of the leading term, and small fixed \(\rho>0\) so the signs of \(R(\pm\rho)\) at \(\varepsilon=0\) are those of \(B_{r+1}(\pm\rho)^{r+1}\), with no other reciprocal roots nearby. Opposite signs on both \((-\rho,-T\varepsilon)\) and \((T\varepsilon,\rho)\) give two additional real roots. All sign inequalities persist uniformly in a neighborhood of the base pair and small \(\varepsilon\).
- On the diagonal, let \(m=(U+V)/2,\ h=(V-U)/2\); \(m\) bounded away from zero locally. For \(h=0\) the root \(w=-\varepsilon/m\) has exact multiplicity \(r\). For \(h\ne0\), use \(w=(\varepsilon/m)(-1+(h/m)t)\), \(\kappa=2\varepsilon h/m\). The rescaled reciprocal \(R(w)/\kappa^r\) equals
\[
 \sum_{j=r}^M (M)_{\mathrm{fall},j}q_j\kappa^{j-r}
 (-1+(h/m)t)^j C_j\!\left(t/(-1+(h/m)t)\right).
\]
By polynomial extension this converges uniformly on bounded \(t\)-intervals as \(h/m\to0,\ \varepsilon\to0\) to a nonzero constant times \((-1)^r C_r(-t)\). Its \(r\) distinct real roots therefore give disjoint real-root intervals for the cluster, including the full nearby off-diagonal neighborhood. The sign of \(h\) is irrelevant.

This enumerates all \(M\) projective roots, counting multiplicity; compactness gives one sufficiently small \(\varepsilon\) for the normalized circle. Lines parallel to \(e_\varepsilon\) reduce to initial \(Y=0\) by a real translation in line parameter, then normalize by homogeneity. Consequently \(K_M\) is hyperbolic in \(e_\varepsilon\); its positive value throughout the connected positive orthant puts every positive direction in its Gårding hyperbolicity cone, hence it is real stable. This is the generalization of the earlier all-r bridge [factorial-half-third-agent118.md](factorial-half-third-agent118.md); the argument used no parity of \(C_m\).

Substitute \(U=(x-1)/2,\ V=(x+1)/2\) to obtain the real stable polynomial
\[
 S_M(x,y)=\sum_{m=r}^M (M)_{\mathrm{fall},m}q_m C_m(x)y^{M-m}.
\]
The classical Jacobi normalization for \(V_m\) is
\(V_m=m! P_m^{(-1/2,1/2)}/(\tfrac12)_m\).
Jacobi derivative gives
\[
 \partial_x^r V_{n+r}(x)=\frac{(n+2r)!}{2^r(\tfrac12)_{n+r}}P_n^{(r-1/2,r+1/2)}(x).
\]
By the definition of \(q_{n+r}\) and \((\tfrac12)_r=(2r)!/(4^r r!)\), their product is \(P_n^{(r-1/2,r+1/2)}(x)/(n!)^2\). Thus for \(M=N+r,\ N\ge1\),
\[
 \frac{N!}{(N+r)!}\partial_x^r S_{N+r}(x,y)=
 \sum_{n=0}^N\binom Nn \frac{P_n^{(r-1/2,r+1/2)}(x)}{n!}y^{N-n}.
\]
The right side is a nonzero stable finite Borcea-Brändén algebraic symbol. This proves the theorem for every degree \(N\), with constants trivial. Reflection gives the swapped pair.

## Evidence, novelty and limitations

[Exact Python certificate](../sims/jacobi_halfadj118.py) passes all five rows (27 critical intervals), using rational arithmetic only for every sign and comparison; [Lean scalar checks](../sims/JacobiHalfAdjacent118.lean), exact blob 309d5ed93c26f6e2fa81c51c58c2216a2d02ab80, ten strict named declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. Analytic Bessel theory, entire-function arguments, Gårding and the finite-symbol criterion are proved/invoked in prose, not claimed kernel-formalized.

Classical sources: DLMF 10.9 (integer-order Bessel integral), 10.17 (fixed-order asymptotics), 10.21 (Bessel zeros and indexing); standard Jacobi/Chebyshev normalization and derivative; Gårding's hyperbolicity cone theorem; Borcea-Brändén finite algebraic symbol theorem. Original problem Chasse arXiv:1406.6880 Q3.3 / Fisk Q40. Earlier repository integer grid and diagonal half-integer solutions do not imply these ten off-diagonal cases by a known parameter-transfer stability rule. External scoped novelty check and independent mathematical review remain pending.

The uniform tail theorem is valid at every positive integer order, but the initial absolute-record property is only certified here for \(r\le5\). Preliminary floating-point exploration suggests the second positive extremum can have smaller absolute value than the previous negative extremum already at \(r=6\). That is a limitation of this specific sufficient record test, **not** a counterexample to the Jacobi transformation. Further Euler filtering or different phase comparisons may extend the off-diagonal grid. Full original classification remains open; no new original-problem count.
