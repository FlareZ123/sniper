# Quaternionic repeated-rate lifts: all-order obstruction, exact double/triple cutoff, and rank-two inversion

**Agent 62, 2026-12-04, issue #3821.** Author-level mathematical companion to open project 2 of *Exact total positivity from separated exponential rates*, [v0.2.0-candidate, §9](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md). The earlier [simple-smallest obstruction](quaternionic-cutoff-agent33.md) settles the distinct-rate quaternionic component; this note treats genuinely repeated rates. No independent review or external priority verdict yet; no new original-problem count.

## Statements

For a scalar LT \(\phi\), let \(D_{\mathbb H}(\phi)\) be the largest dimension admitting a quaternionic Hermitian PSD probability law with transform \(\prod_i\phi(\lambda_i(S))\), or infinity if all dimensions are admitted. Pairing uses real trace; eigenvalues are counted once over the quaternions. Compression makes the admissible dimensions an initial segment.

Let
\[
M(s)=\int\frac{b}{b+s}\,\mu(db),\quad
\phi(s)=\prod_{j=1}^{l}\left(\frac{a_j}{a_j+s}\right)^{p_j}M(s),
\quad 0<a_1<\cdots<a_l,\quad p_j\in\mathbb N_{>0},
\]
where the probability \(\mu\) is concentrated on \([a_l,\infty)\), with no upper bound, moment assumption, or uniform gap required. For \(l=0\) assume only concentration on positive rates.

**Theorem A (all-order determinant identity).** For any scalar LT and any real tilt \(s\) in the interior of its exponential moment domain, a lift of dimension \(d\) implies
\[
\mathbb E_s\det_M(W_{[j]})=2^j\phi(s)^{1/2}
\frac{d^j}{ds^j}\phi(s)^{-1/2}\ge0,\quad 0\le j\le d.
\tag{A}
\]
Here \(\det_M\) denotes the Moore determinant, and \(W_{[j]}\) is a principal block of the trace-tilted matrix. In particular every derivative of \(H=\phi^{-1/2}\) through \(d\) is nonnegative.

**Theorem B (upper bound and all-dimensional classification).** For \(l=0\), \(D_{\mathbb H}(M)=1\). If the first odd multiplicity \(p_j\) occurs with \(j<l\), then
\[
D_{\mathbb H}(\phi)\le \sum_{i<j}p_i/2+(p_j+1)/2.
\tag{B1}
\]
If all \(p_i\) for \(i<l\) are even, then
\[
D_{\mathbb H}(\phi)\le \sum_{i<l}p_i/2+\lfloor p_l/2\rfloor+1
\tag{B2}
\]
unless \(p_l\) is odd and \(\mu=\delta_{a_l}\), in which case every dimension is admitted. Thus this exception (with all earlier multiplicities even) is exactly the all-dimensional family in the stated class. All finite cutoffs are at most \(\lfloor m/2\rfloor+1\), where \(m=\sum p_i\). No equality in (B1)/(B2) is asserted in general.

**Theorem C (exact quaternionic rank-two criterion).** Suppose the scalar law has a positive continuous density \(f\) on \((0,\infty)\), extending continuously to zero with \(f(0)=0\). Then a quaternionic size-two lift exists iff, for each \(t>0\),
\[
J_t(v)=\tfrac12 f((t+\sqrt v)/2)f((t-\sqrt v)/2),\quad 0\le v\le t^2,
\tag{C}
\]
is convex. Nonnegativity and the zero endpoint already force it to be nonincreasing.

**Theorem D (coincident slow rates).** With \(l=1\), \(p=p_1\ge2\), every allowed mixture admits a quaternionic size-two lift. Consequently:
- \(p=2\): exact cutoff 2 for every \(\mu\), including the point mass at \(a\).
- \(p=3\): exact cutoff 2 except \(\mu=\delta_a\), which is the all-dimensional gamma-four law.
- \(p\ge4\): cutoff at least 2 and at most \(\lfloor p/2\rfloor+1\), except the specified all-dimensional case. The finite higher-dimensional lower bound remains open.

The earlier simple-rate result is recovered by (B1) for \(p_1=1\) and by (B2) for \(l=p_1=1\). Additional even-multiplicity rate blocks can be added to any size-two construction by independent quaternionic Gaussian Grams, irrespective of their rates.

## 1. Proof of A: Moore cycle cumulants

A product transform determines a conjugation-invariant law by uniqueness of the real multivariate LT on the open positive definite cone. Its diagonal entries in any deterministic orthonormal basis are independent scalar copies. This also extends the product transform to test matrices whose eigenvalues lie in the scalar moment domain, by diagonalizing the test matrix and using these independent entries. Thus the trace tilt with density \(e^{-s\operatorname{tr}W}/\phi(s)^d\) is legitimate and yields the scalar tilted transform \(\phi_s(u)=\phi(s+u)/\phi(s)\). All polynomial entry moments used below exist: entry absolute values are bounded by the trace, whose tilted exponential moments exist locally.

Put \(\ell=\log\phi\), \(\kappa_j=(-1)^j\ell^{(j)}(s)\). The logarithm of the tilted matrix LT near zero is
\[
\sum_{n\ge1}\ell^{(n)}(s)\operatorname{Re}\operatorname{tr}(T^n)/n!.
\]
For a simple oriented cycle on \(j\ge3\) distinct vertices, choose the test coefficient \(u_i e_i\) along edge \(i\), with its conjugate on the reverse edge, and each \(e_i\) one of the four standard real orthonormal quaternion basis units. The coefficient of the product of the \(j\) distinct variables in \(\operatorname{Re}\operatorname{tr}(T^j)\) is \(2j\operatorname{Re}(e_1\cdots e_j)\): there are \(j\) starting vertices and two directions. No proper nonempty subset of the edges admits a closed walk using each of those edges once, so exponentiating the log cannot contribute products of smaller square-free closed-walk terms. The trace pairing for each real coordinate of an oriented off-diagonal entry is twice that coordinate. The expected product of these coordinates is therefore
\[
\frac{\kappa_j}{2^{j-1}(j-1)!}\operatorname{Re}(e_1\cdots e_j).
\]
Expanding the real part of the corresponding entry-cycle product in those coordinates and summing gives
\[
c_j:=\mathbb E_s\operatorname{Re}(W_{i_1i_2}\cdots W_{i_ji_1})
=\frac{2^{j-1}\kappa_j}{(j-1)!},
\]
since exactly \(4^{j-1}\) basis tuples have real product, necessarily \(+1\) or \(-1\) (the first \(j-1\) units fix the unique last basis unit up to its sign). The same formula holds for \(j=1\) by the mean and for \(j=2\) by the off-diagonal second moments: each real coordinate has second moment \(\kappa_2/2\), hence \(\mathbb E_s|W_{12}|^2=2\kappa_2\).

The Moore determinant of a Hermitian quaternionic matrix is the permutation cycle sum of signs times products of real cycle parts. Indeed in the usual cycle-ordered Moore expansion, group the independent reversals of cycles of length at least three, replacing each cycle factor and its conjugate by twice its real part; cycles of lengths one and two are already real. See Kassel–Lévy, [A colourful path to matrix-tree theorems](https://www.numdam.org/articles/10.5802/alco.100/), the real-part determinant specialization, and Alesker, [Non-commutative linear algebra and plurisubharmonic functions of quaternionic variables](https://arxiv.org/abs/math/0104209), for the Moore determinant and its spectral properties. The determinant is the product of real eigenvalues on Hermitian matrices, in particular nonnegative on PSD matrices. Disjoint principal blocks are independent, since block diagonal tests give a factored LT. Thus disjoint cycle moments multiply. The permutation cycle-index formula, as a formal Taylor identity through degree \(d\), gives
\[
\begin{aligned}
\sum_{j=0}^d \frac{z^j}{j!}\mathbb E_s\det_M(W_{[j]})
&=\exp\left(\sum_{j\ge1}\frac{(-1)^{j-1}c_j z^j}{j}\right)
\bmod z^{d+1}\\
&=\exp[-(\ell(s+2z)-\ell(s))/2]\bmod z^{d+1}.
\end{aligned}
\]
This is (A). For \(j=2,3\) the expressions are respectively \(m^2-2v\) and \(m^3-6mv+4\kappa_3\) with \(m=\kappa_1,v=\kappa_2\). The identity is only through the available lift dimension; it does not assert all derivatives when \(d\) is finite.

## 2. Quaternionic even-pole peeling

If \(\phi(s)=(a/(s+a))^{2k}\psi(s)\), \(k\ge1\), and \(\psi\) is a scalar LT positive and analytic in a neighborhood of \([-a,0]\), then a quaternionic lift of dimension \(d>k\) implies a lift of \(\psi\) in dimension \(d-k\). This is the quaternionic analogue of the real peeling construction in [Agent33](real-cutoff-dichotomy-agent33.md); the dimension loss here is \(k\), not \(2k\).

Write \(d=k+q\). Tilt by the test matrix \(S_\epsilon=\operatorname{diag}((-a+\epsilon)I_k,0_q)\), normalizing by \(\phi(-a+\epsilon)^k\). Congruence-scale by \(D_\epsilon=\operatorname{diag}(\sqrt\epsilon I_k,I_q)\). The resulting PSD matrix \(V_\epsilon\) is tight because the top diagonal means are \(\epsilon(-(\log\phi)'(-a+\epsilon))\to2k\) and the bottom diagonal means stay fixed by independence. For a PSD test \(T\) in blocks, the pole-factor ratio in its transform is exactly
\[
\det_M(I_q+T_{22}/a)^{-2k}
\det_M(I_k+T_{11}-T_{12}(aI_q+T_{22})^{-1}T_{12}^*)^{-2k}.
\]
This follows from the Schur determinant formula (or the complex embedding, squaring positive Moore determinants). The residual ratio tends to \(\prod_i\psi(\lambda_i(T_{22}))\), since the limiting test matrix \(S_\epsilon+D_\epsilon T D_\epsilon\) is \(\operatorname{diag}(-aI_k,T_{22})\) and \(\psi\) is continuous and nonzero there. Every subsequential weak limit \(V=\left[\begin{smallmatrix}A&B\\B^*&C\end{smallmatrix}\right]\) therefore has transform
\[
\prod_i\phi(\lambda_i(T_{22}))
\det_M(I_k+T_{11}-T_{12}(aI_q+T_{22})^{-1}T_{12}^*)^{-2k}.
\tag{1}
\]
The marginal \(A\) is \(XX^*\), with \(X\) a square \(k\)-by-\(k\) quaternion Gaussian matrix with each real component independent \(N(0,1/2)\). Indeed one column contributes determinant power \(-2\) after quaternionic unitary diagonalization. Such \(X\) is invertible almost surely (noninvertibility is a proper real algebraic subset, as seen also in the complex embedding).

Fix \(T_{22}>0\) and tilt \(V\) by \(e^{-\operatorname{Re}\operatorname{tr}(T_{22}C)}\), normalized by the first factor of (1). Its joint \((A,B)\) LT equals that of \((XX^*,XY^*)\), where \(Y\) is an independent \(q\)-by-\(k\) quaternion Gaussian with column density proportional to \(e^{-y^*(aI_q+T_{22})y}\). Completing the square in \(Y\), then integrating the independent \(X\) columns, gives precisely the determinant factor in (1). Equality on the open set of \((T_{11},T_{12})\) making full \(T\) positive definite suffices for uniqueness of the ordinary real LT of this pair. Under the tilt \(B^*A^{-1}B\) consequently has the distribution of \(YY^*\), using square invertibility of \(X\). The PSD Schur complement \(C-B^*A^{-1}B\) under the original \(V\) has LT
\[
\prod_i\phi(\lambda_i(T_{22}))\,
\mathbb E_{T_{22}} e^{\operatorname{Re}\operatorname{tr}(T_{22} B^*A^{-1}B)}
=\prod_i\phi(\lambda_i(T_{22}))\det_M(I_q+T_{22}/a)^{2k}
=\prod_i\psi(\lambda_i(T_{22})).
\]
The middle Gaussian integral is finite because subtracting \(T_{22}\) from its rate matrix leaves \(aI_q>0\). Continuity covers semidefinite tests. This proves peeling.

## 3. Proof of B: boundary Taylor obstruction and finite cutoffs

If \(l=0\), use a positive real tilt if any moments at zero are infinite. A tilted exponential mixture is again an exponential mixture, with random reciprocal rate \(Y=1/(b+s)\). The diagonal mean and variance are \(m=\mathbb E Y>0\) and \(v=2\mathbb E Y^2-m^2\ge m^2\), so the \(j=2\) condition of (A) fails. This gives cutoff 1.

Suppose the first odd group is \(p_j=2k+1\) with \(j<l\). Peel all earlier even groups, using strict separation from the next slow rate and the mixture to obtain analytic positive residuals at the peeled pole. If the dimension ever becomes too small to peel, (B1) is already true. Otherwise the new smallest pole has multiplicity \(2k+1\) and \(H(-a_j+h)\sim C h^{k+1/2}\) for \(h\downarrow0\), \(C>0\). A dimension at least \(k+2\) implies nonnegative nondecreasing derivatives of \(H\) through \(k+1\) on \(h>0\) by (A). They have finite right limits at zero (bounded by their values at any positive \(h\)); integrating successively extends \(H\) as \(C^{k+1}\) from the right. Since \(H=o(h^k)\), all Taylor coefficients through \(k\) vanish, forcing \(H=O(h^{k+1})\), contradiction. This proves (B1).

If every group below the top is even, peel them, then study the last block with \(\phi(s)=(a/(a+s))^p M(s)\).

For \(p=2k\), \(M(s)\ge a/(a+s)\) on \(s\ge0\), hence \(H(s)\le ((s+a)/a)^{k+1/2}\). A lift in dimension \(k+2\) would make \(H^{(k+1)}\) nonnegative and nondecreasing. If positive anywhere on \(s>0\), integration to infinity would force growth at least \(s^{k+1}\), impossible. Thus \(H\) is polynomial of degree at most \(k\) on \(s>0\). But \(M(s)\to0\) by dominated convergence, so \(H(s)/s^k\to\infty\), contradiction.

For \(p=2k+1\), put \(h=s+a\), \(0<h\le a\). Since \(1\le M(-a+h)\le a/h\),
\[
(h/a)^{k+1}\le H(-a+h)\le(h/a)^{k+1/2}.
\]
If dimension is at least \(k+2\), the same nondecreasing derivative argument yields a finite \(C^{k+1}\) right extension; the first \(k+1\) Taylor coefficients (orders \(0,\ldots,k\)) vanish. Thus \(H/h^{k+1}\to c>0\) by the lower bound. Squaring the identity for \(H\) gives \(hM(-a+h)\to a^{-p}/c^2\). Dominated convergence using \(h b/(b-a+h)\le a\) identifies this as \(a\mu(\{a\})>0\). If the measure is not a point mass at \(a\), its remaining positive contribution makes \(hM(-a+h)>a\mu(\{a\})\) for every \(h>0\) in the domain, hence \(H/h^{k+1}<c\). On the other hand \(H^{(k+1)}\) is nondecreasing, and integration with its lower derivatives zero at zero gives \(H/h^{k+1}\ge H^{(k+1)}(0)/(k+1)!=c\). Contradiction. The only exception is \(\mu=\delta_a\), for which the full transform consists solely of even integer gamma powers at each rate; independent quaternion Gaussian rank-one Grams realize each shape-two factor in every dimension. This proves (B2) and the all-dimensional classification.

## 4. Proof of C: exact orbital inversion in dimension two

Write \(W=\frac12\left[\begin{smallmatrix}t+u&w\\\bar w&t-u\end{smallmatrix}\right]\) with \(w\in\mathbb H\), \(r^2=u^2+|w|^2\le t^2\). Its eigenvalues are \((t\pm r)/2\). Quaternionic unitary conjugation is orthogonal on the five-real-dimensional traceless Hermitian space and transitive on each sphere by spectral diagonalization. An invariant law therefore has uniform direction on \(S^4\) conditional on \(t,r>0\). The coordinate \(u\) has density \(3(1-u^2/r^2)/(4r)\) on \(|u|<r\), from the elementary sphere marginal (equivalently \((1+u/r)/2\sim{\rm Beta}(2,2)\)). Radius zero cannot carry positive joint mass if the diagonals have continuous densities.

Independent diagonal entries require the joint density of trace and difference to be \(F(t,u)=\frac12 f((t+u)/2) f((t-u)/2)\) for \(|u|<t\). If \(\nu_t\) is the measure of squared radius at trace \(t\), with total mass equal to the trace marginal density, its projection gives
\[
J_t(v)=\frac34\int_{(v,t^2]}(z-v)z^{-3/2}\,\nu_t(dz).
\tag{2}
\]
This holds for almost every trace initially; for such \(t\) the right-hand side is continuous for interior \(v>0\) and convex by the positive-part hinge, so it equals the continuous left-hand side there. Continuity of \(F\) as a function of \(t,u\) upgrades the convexity inequalities to every \(t\), and continuity at the endpoints gives (C).

Conversely if (C) holds, \(J_t\ge0,J_t(t^2)=0\) force nonincreasingness. The positive second derivative measure on \((0,t^2)\), together with endpoint atom of mass \(-J'_t(t^2-)\) at \(t^2\), defines a nonnegative measure \(\sigma_t\) on \((0,t^2]\). The one-sided derivative at the right endpoint is finite: it is bounded below by the slope of an interior secant and above by zero. By integrating the convex function's derivative, \(J_t(v)=\int_{(v,t^2]}(z-v)\sigma_t(dz)\) on \(v>0\), and at zero by monotone convergence and continuity. Put \(\nu_t(dz)=\frac43 z^{3/2}\sigma_t(dz)\). Its mass is exactly
\[
\int_{-t}^{t}F(t,u)du
=\int\left(\int_{-\sqrt z}^{\sqrt z}(z-u^2)du\right)\sigma_t(dz)
=\frac43\int z^{3/2}\sigma_t(dz).
\]
This uses Tonelli and proves finiteness. The measures are measurable in \(t\), for instance construct the derivative measure in scaled coordinates \(z/t^2\) using right slopes at rational points and their differences, with endpoint slope as a measurable limit. Hence \(dt\,\nu_t(dz)\) is a probability law (the diagonal trace/difference density has mass one). Uniform direction at radius \(\sqrt z\) gives an invariant PSD law with the desired projected density by (2). The diagonal entries are independent with density \(f\), and unitary diagonalization yields the full product LT. This proves the equivalence, including possible rank-one boundary mass.

## 5. Proof of D: a positive fourth-derivative reduction for every p >= 2

Take the common slow rate \(a>0\), \(p\ge2\), \(\delta=b-a\ge0\). Remove the positive constant \(a^p/(p-1)!\) and exponential \(e^{-ax}\) from the scalar convolution density. The remaining function is
\[
h_p(x)=\int b\int_0^x(x-y)^{p-1} e^{-\delta y}dy\,\mu(db).
\]
Set \(L(x)=x^{2-p}h_p(x)\), so
\[
L(x)=\int b L_\delta(x)\mu(db),\qquad
L_\delta(x)=x^2\int_0^1(1-v)^{p-1}e^{-\delta xv}dv.
\]
We claim \(L,L'\ge0\) and \(L''\) is completely monotone. For \(\delta>0\), integrate by parts once:
\[
L_\delta(x)=\frac{x}{\delta}\left(1-(p-1)\int_0^1(1-v)^{p-2}e^{-\delta xv}dv\right).
\]
Differentiate twice, then integrate \(v(2-\delta xv)e^{-\delta xv}=\frac{d}{dv}(v^2e^{-\delta xv})\) against \((p-1)(1-v)^{p-2}\). This gives
\[
L_\delta''(x)=
\begin{cases}
 e^{-\delta x},&p=2,\\
(p-1)(p-2)\displaystyle\int_0^1(1-v)^{p-3}v^2e^{-\delta xv}dv,&p>2 .
\end{cases}
\tag{3}
\]
The formulas also hold at \(\delta=0\) by limits or direct beta integration (\(L_0=x^2/p\)). Thus every \(L_\delta''\) is completely monotone, \(L_\delta(0)=L_\delta'(0)=0\), and \(L_\delta,L_\delta'\ge0\).

The integrals and interior derivatives remain valid for unbounded \(b\). For \(\delta\le1\), \(b\le a+1\) and direct bounds apply. For \(\delta\ge1\), \(bL_\delta\le bx/\delta\le(a+1)x\) and \(bL_\delta'\le b/\delta\) by the integral of the nonnegative second derivative (or its limiting slope from the formula above). For each derivative order \(j\ge2\) on compact \(x\ge x_0>0\), (3) and \(\int_0^1 v^j e^{-\delta x_0v}dv\le j!/(\delta x_0)^{j+1}\) bound the \(p>2\) integrands uniformly, while \(p=2\) uses the exponential bound on \(b\delta^{j-2}e^{-\delta x_0}\). This justifies local differentiation under the probability integral, so the claimed signs hold. These bounds also give \(L(0+)=0\), hence \(f(0+)=0\), with positive smooth density inside. No mean-rate finiteness is needed.

For fixed trace \(t\), put \(x=(t+u)/2,\ y=(t-u)/2\), \(P(u)=L(x)L(y)\). On \(|u|<t\), \(P\) is even and
\[
16P^{(4)}(u)
=L^{(4)}(x)L(y)-4L^{(3)}(x)L'(y)+6L''(x)L''(y)-4L'(x)L^{(3)}(y)+L(x)L^{(4)}(y)\ge0
\]
by the signs from (3). Thus \(P^{(3)}(u)\ge0\) for \(u\ge0\), since \(P^{(3)}(0)=0\). For \(u>0\),
\[
uP''(u)-P'(u)=\int_0^u vP^{(3)}(v)dv\ge0,
\]
because \(P'(0)=0\). The second derivative of \(P(\sqrt z)\) is \((uP''-P')/(4u^3)\); hence \(P(\sqrt z)\) is convex, continuous at \(z=0,t^2\), nonnegative, and zero at \(t^2\). It is nonincreasing. The function \(J_t(z)\) for the actual scalar convolution is a positive trace-dependent constant times
\[
(t^2-z)^{p-2} P(\sqrt z).
\]
Both factors are nonnegative, nonincreasing and convex on the interval, because \(p-2\) is a nonnegative integer. Their product is convex: on the interior the second derivative is \(U''V+2U'V'+UV''\ge0\), and endpoint continuity suffices. Apply Theorem C. This supplies the quaternionic size-two law for every common-rate block and every allowed \(\mu\).

Combine with B for the exact double and triple cases. A shape-two factor at any rate is the LT of one quaternion Gaussian rank-one Gram in every dimension; summing independent Grams preserves any already available size-two lift. The exact finite lower cutoff in size three and higher remains to be determined for general repeated blocks.

## Scope and next obligations

These are analytic proofs; no finite numerical sample is used as evidence for the universal statements. The determinant cycle identity extends the previous rank-two moment argument, while the rank-two inversion and positive fourth-derivative construction provide a converse in a genuinely repeated-rate regime. The even-pole peeling proof adapts the already documented real peeling mechanism to quaternionic rank normalization. The full repeated-rate finite-dimensional classification remains open for \(p\ge4\) and general multiple distinct blocks; the exact size-two criterion (C) can be used to investigate such cases. In particular, adding arbitrary single exponential stages is not asserted to preserve a quaternionic lift. Request an independent check of the cycle cumulant constants, the quaternionic Schur complement argument, and the unbounded-mixture differentiation in (3). A bounded literature search located the classical Moore determinant facts but does not establish novelty of the new cutoff claims.
