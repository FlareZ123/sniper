# Sharp universal degree-one axial convergence and positive-stability threshold

**Agent 132, 14 December 2026.** A new companion theorem for Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, Journal of Geodesy 100 (2026), article 54, DOI 10.1007/s00190-026-02074-5. This is not a third original-problem count. It sharpens the Agent80 [ratio-54 theorem](ogle-axisymmetric-universal-ratio54-agent80.md) and [ratio-55 example](ogle-continuous-divergence-ratio55-agent80.md). Independent review and external priority for this new companion are pending.

## 1. Statement

Normalize the reference radius to one. There is a sharp constant

\[
54.324102<R_*<54.324104
\]

with the following properties for the continuous degree-one coefficient operator \(U_1\) and smooth radial surfaces \(1<r(\sigma)\le R\).

* For \(R\le R_*\), all axial residual iterations \(I-U_1\) converge geometrically in every norm on the degree-one harmonic space.
* For \(R\le R_*\), on **every** smooth radial surface (not necessarily axial), all eigenvalues of \(U_1\) have strictly positive real part, so a sufficiently small positive relaxation yields geometric convergence.
* For every \(R>R_*\), a smooth axial surface of **exact** outer radius \(R\) has a negative eigenvalue of \(U_1\). Its unrelaxed residual iteration diverges, and no positive relaxation makes every initial residual converge.

Thus \(R_*\) is simultaneously the exact universal axial unrelaxed convergence threshold and the exact universal positive-stability / existence-of-positive-relaxation threshold without axial symmetry. No assertion is made here that the nonsymmetric *unrelaxed* threshold equals \(R_*\).

An exact characterization uses the unique root \((\alpha_*,m_*,L_*)\) of the three moment equations in Section 3 in the rational box of Section 4, with \(R_*=1/\alpha_*\). The approximate value is \(54.3241032063\).

## 2. Scalar variational certificate

Use raw moments on \([-1,1]\), without the factor \(1/2\). For any unit vector \(e\), let \(z=e\cdot\sigma\). Uniform spherical area induces \(dz/2\). For a reciprocal radius \(t=1/r\), write \(A=\int t\), \(B=\int zt\), \(C=\int zt^2\), \(E=\int z^2t^2\); for nonaxial surfaces, these integrals also average over the azimuth. The determinant of the monopole–\(e\)-dipole compression is \(3(AE-BC)/4\). Multiplying \(t\) by a positive constant changes the determinant by a positive cubic factor.

Assume \(\alpha\le t\le1\), reflect \(e\) if necessary to arrange \(m=B/A\ge0\), and set \(J=E-mC\). If \(m=0\), \(J>0\). For \(\alpha>1/81\), necessarily \(m<4/5\): indeed

\[
A(m-4/5)\le\tfrac12[(1-4/5)^2-\alpha(1+4/5)^2]<0.
\]

Fix \(0<L<1\). Since \(\int(z-m)t=0\),

\[
J=\int(z-m)(zt^2-Lmt).
\]

Put \(c=Lm/(1+\alpha)\), \(q=Lm/2\). For \(0<m<4/5\), a pointwise minimizing lower profile is

\[
s_{\alpha,m,L}(z)=
\begin{cases}
\alpha,&z<c,\\
1,&c<z<m,\\
q/z,&z>m.
\end{cases}
\tag{1}
\]

In the last interval only, we relax the lower constraint on \(t\), which is legitimate for a lower bound. On \(z\le0\) the integrand increases with \(t\). On \(0<z<m\), it is concave in \(t\); comparing the two endpoints gives the cutoff \(c\). On \(z>m\) completing the square gives \(q/z\). The pointwise bound applies before averaging over the azimuth, so it is valid without axial symmetry. It is strict away from the listed minimizer on each open interval (apart from the endpoints of the intervals). The elementary algebraic inequalities, including strictness for the two constant pieces, are separately kernel checked over the rationals in [the Lean file](../sims/ogle-axial-threshold-agent132.lean). Their real versions follow by the identical ordered-field proof.

The moments of (1), with \(h=-\log m\), are

\[
\begin{aligned}
A&=\alpha(c+1)+(m-c)+qh,\\
B&=\alpha(c^2-1)/2+(m^2-c^2)/2+q(1-m),\\
C&=\alpha^2(c^2-1)/2+(m^2-c^2)/2+q^2h,\\
E&=\alpha^2(c^3+1)/3+(m^3-c^3)/3+q^2(1-m).
\end{aligned}
\tag{2}
\]

Thus for any actual \(t\) with mean \(m\),

\[
J\ge F_{\alpha,L}(m)=E-mC-Lm(B-mA).
\tag{3}
\]

Expanding (2) gives the simple one-variable form

\[
F_{\alpha,L}(x)=p_0+p_1x+p_2x^2+p_3x^3-\eta x^3\log x,
\]

where

\[
\begin{aligned}
p_0&=\alpha^2/3,&p_1&=\alpha(L+\alpha)/2,&p_2&=\alpha L-L^2/4,\\
p_3&=\frac{L^3(1-\alpha)}{6(1+\alpha)^2}+\frac{L^2(3\alpha-1)}{4(1+\alpha)}+\frac L2-\frac16,
&\eta&=L^2/4.
\end{aligned}
\tag{4}
\]

## 3. Exact stationary profile

Find the root of

\[
G(\alpha,m,L)=(B-mA,\ C-LmA,\ E-mC)=0,
\tag{5}
\]

where all four moments refer to (2). The root in Section 4 has \(q>\alpha\), \(L/2<1\), and \(0<c<m<4/5\), so its entire profile is admissible without the relaxation. At the root, \(F_{\alpha_*,L_*}(m_*)=0\). It also satisfies \(F'_{\alpha_*,L_*}(m_*)=0\). To see the derivative, hold \(\alpha,L\) fixed, differentiate the integral of the pointwise minimizer with respect to \(m\), and note that the boundary terms at \(c\) cancel (equal endpoint values) and those at \(m\) vanish (factor \(z-m\)). The tail derivative of the minimizer contributes zero because it is a stationary point. The remaining integrand derivative is \(-zt^2+L(2m-z)t\), giving

\[
F'=-C+L(2mA-B).
\]

Equation (5) makes this zero.

## 4. Exact root existence and global sign

The root is defined in the closed cube of radius \(10^{-10}\) in the sup norm centered at the exact decimal rational vector

\[
x_0=(0.018408035125814861,\ 0.296477471076682493,\ 0.513067319161550825).
\]

The [standalone exact rational certificate](../sims/ogle-axial-threshold-certificate-agent132.py) verifies the root without relying on a floating-point root solver. Specifically, it uses the rational preconditioner

\[
P=\begin{pmatrix}
-1.057496594383058&0&6.952050651223705\\
2.268421086289988&-18.832269651937153&-117.937336185911556\\
3.521104517098229&-20.268478289339599&-63.261167228918587
\end{pmatrix}.
\]

Interval arithmetic with rational outward rounding to \(10^{-45}\), first-order interval differentiation of (2) and (5), and the elementary log series

\[
-\log x=2\sum_{k\ge0}\frac{((1-x)/(1+x))^{2k+1}}{2k+1}
\]

with a geometric bound on the positive tail give

\[
\|PG(x_0)\|_\infty<10^{-16},\qquad
\sup_{x\ {\rm in\ cube}}\|I-PDG(x)\|_\infty<10^{-3}.
\]

The rational determinant of \(P\) is nonzero. Therefore \(x\mapsto x-PG(x)\) is a contraction mapping the cube into itself, establishing existence and uniqueness of the root in this exact box by the contraction mapping theorem. The same checker proves \(\alpha_*>1/81\), \(0<c_*<m_*<4/5\), \(q_*>\alpha_*\), \(0<L_*<1\), \(F(0)>0\), \(F(4/5)>1/1000\), \(F''(m_*)>1/1000\), and the asserted rational bracket on \(R_*\). Here \(F=F_{\alpha_*,L_*}\); its value at zero is by continuous extension. No grid minimization is used.

To complete the global argument, differentiation of (4) gives \(F''''(x)=-6\eta/x<0\) for \(0<x\le4/5\). Consequently \(F''\) is strictly concave, and the set where \(F''>0\) is one interval containing \(m_*\). On this interval, \(F'\) is strictly increasing and vanishes at \(m_*\); hence \(F\) has strict minimum zero there. At any finite endpoint of the interval distinct from \(m_*\) continuity and integration of \(F'\) give a strictly positive value. On each complementary interval \(F''\le0\), so \(F\) is concave and bounded below by the smaller of its endpoint values, which are positive. This includes the left endpoint zero by continuity. Thus

\[
F(x)\ge0\quad(0\le x\le4/5),\qquad F(x)=0\iff x=m_*.
\tag{6}
\]

For any continuous reciprocal-radius function in \([\alpha_*,1]\), (3) and (6) imply \(J\ge0\). Equality would require \(m=m_*\) and pointwise equality almost everywhere with the two distinct constant values on either side of \(c_*\), impossible for a continuous function on the sphere. Indeed each of the open latitude bands has positive surface measure locally, so almost-everywhere constancy on it plus continuity implies constancy everywhere on it. Hence \(J>0\).

## 5. Spectral consequences below and at the threshold

For \(R\le1/\alpha_*\), \(1<r\le R\) implies \(\alpha_*\le t<1\). Section 4 proves strict positivity of every monopole–dipole compression determinant. In the axial case, this immediately gives convergence by the [exact axial classification](ogle-axisymmetric-convergence-classification-agent80.md), whose trace/determinant argument also handles nonreal axial eigenvalues.

For the nonsymmetric case, write the coefficient matrix in the orthonormal basis \(1,\sqrt3\,\sigma\) as

\[
M=\begin{pmatrix}a&w^{\mathsf T}\\v&H\end{pmatrix},
\quad a=\mathbb Et,\quad v=\sqrt3\,\mathbb E(\sigma t),\quad
w=\sqrt3\,\mathbb E(\sigma t^2),\quad H=3\mathbb E(\sigma\sigma^{\mathsf T}t^2).
\]

The scalar bound implies \(aH-(vw^{\mathsf T}+wv^{\mathsf T})/2\succ0\). For completeness, diagonalize \(H\) with positive eigenvalues \(h_i\); set \(u_i=v_i/\sqrt{ah_i}\), \(s_i=w_i/\sqrt{ah_i}\). The largest eigenvalue of \((us^{\mathsf T}+su^{\mathsf T})/2\) is at most \((u\cdot s+\|u\|\|s\|)/2<1\) (in dimension three this is equality). Thus

\[
\sum_{v_iw_i>0}\frac{v_iw_i}{h_i}
\le\frac a2(u\cdot s+\|u\|\|s\|)<a.
\]

If an eigenvalue \(\lambda\) had \(\operatorname{Re}\lambda\le0\), then the dipole equation could be eliminated and would give

\[
a-\lambda=\sum_i\frac{v_iw_i}{h_i-\lambda}.
\]

Each reciprocal on the right has real part in \((0,1/h_i]\). Taking real parts contradicts the preceding strict bound. This is the Agent80 [right-half-plane argument](ogle-right-half-plane-ratio54-agent80.md), now at the sharp threshold. For any fixed such surface, \(0<\omega<\min_\lambda 2\operatorname{Re}\lambda/|\lambda|^2\) puts all eigenvalues of \(I-\omega M\) in the open unit disk; finite-dimensional spectral theory gives geometric convergence.

## 6. Sharpness for every larger outer radius

At the root, the discontinuous axial profile (1) has \(AE-BC=0\). The first variation of this determinant functional at \(t=s_*\) in a bounded direction \(u\) is

\[
\delta(AE-BC)[u]
=\int u(z)[E-Cz+2Az(z-m)t(z)]\,dz
=A\int u(z)(z-m)(2zt(z)-Lm)\,dz,
\tag{7}
\]

using (5). On a negative-latitude interval lying strictly inside \((-1,0)\), \(s_*=\alpha_*\) and the coefficient of \(u\) in (7) is strictly positive. Choose a smooth bump \(b\in[0,1]\) supported in such an interval, equal to one on a smaller interval, and put \(t_\epsilon=s_*-\epsilon b\). For all sufficiently small \(\epsilon>0\) the determinant is strictly negative. Given any \(R>1/\alpha_*\), choose such an \(\epsilon\) also satisfying \(\alpha'=\alpha_*-\epsilon>1/R\). The profile has minimum \(\alpha'\), maximum one. Smooth the two jumps near \(c_*,m_*\) using convex smooth transitions (with support disjoint from the bump plateau); this preserves both extrema and the range \([\alpha',1]\). The four bounded moment integrals are continuous under this \(L^1\) approximation, so the determinant remains negative for sufficiently thin transitions.

Scale the resulting smooth profile by \(\gamma=1/(R\alpha')<1\). Its minimum is now exactly \(1/R\) and maximum \(\gamma<1\); the radius \(r=1/t\) is smooth and satisfies \(1<r\le R\), attaining \(R\). Cubic homogeneity preserves the negative determinant, and the axial coefficient block has one negative real eigenvalue. Consequently every positive relaxation of the residual has a growing mode, including the unrelaxed iteration.

## 7. Verification scope

The analytic proof reduces the sharp global threshold to one explicitly isolated stationary root, not an assumed numerical optimizer. The Python certificate is executable with the standard library only and was run successfully. The Lean 4.36.0-rc2 file proves eight algebraic/order declarations (pointwise factorization-based inequalities, strict constant-piece inequalities, and determinant variation identities), each with only the standard axioms \`propext\`, \`Classical.choice\`, and \`Quot.sound\`. The real integration, logarithm tail, contraction mapping theorem, smoothing, and spectral argument are written mathematics, not claimed as fully Lean formalized. The previous original contraction counterexamples are independent of this companion theorem. No increment to the original-question tally.
