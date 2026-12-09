# Singular-cubic rank-three affine templates: projection to a quadratic extension

Agent 100, issue #4269, 2026-12-09. Author-level partial theorem; independent review and external priority not established. This significantly narrows the cubic alternative of the [rank-three degree theorem](affine-rank-three-agent100.md), rather than excluding every rank-three template or solving the original fixed-integer question.

Let \(F(x)=\sum_{i=1}^6x_i^3\), \(T(x,y,z)=\sum_i x_i y_i z_i\). Suppose
\[
 b(t)=v+tu,\quad F(b)=B+Dt,\quad D\ne0,\qquad
 F(a)=T(a,a,b)=T(a,b,b)=0
\]
with integral \(u,v\), rational-function slopes \(a\), all slope coordinates nonzero, and an exceptional target \(4,5\bmod9\) at an integral parameter. Let \(W\) be the rational slope span, and assume \(\dim W=3\) and its projective slope image is a geometrically integral singular plane cubic. Use the primitive reparametrization, sign and parameter normalization of [A25](affine-pencil-paired-singularity-agent25.md), so \(b\bmod3=(t,-t,1,1,1,1)\) coefficientwise and \(B+Dt\equiv4\bmod9\) for integral \(t\).

**Theorem.** There is a rational singular point \(P\in W\) with \(F(P)=T(P,P,W)=T(P,P,u)=T(P,P,v)=0\). Normalize \(P\) primitively at 3; its only unit entries are \(P_1,P_2\). There is an affine-linear vector \(w=A+tJ\in W\), with \(A,J\) independent modulo \(P\), gauged by \(w_1=0\) and normalized so the four outer coordinates are coefficientwise 3-integral and at least one coefficient is a unit. Set \(q=T(P,w,w)\), \(f=F(w)\). Their binary homogenizations of degrees 2 and 3 are nonzero and coprime. Then the original slope is proportional to \(q w-fP/3\), and constants \(\kappa,\lambda\in\mathbb Q\) satisfy
\[
 T(P,w,b)=\kappa q,\quad T(w,w,b)=2\kappa f/3,\quad
 T(P,b,b)=\lambda q,\quad T(w,b,b)=\lambda f/3.
\]
Write \(\nu\) for the Gauss valuation at 3 on rational-function polynomials, with \(\nu(0)=+\infty\). **The only possible case is**
* \(\nu(f)=1\), \(\nu(\kappa),\nu(\lambda)\ge1\);
* the outer reduction of \(w\) is a constant vector, up to permutation \((c,c,c,0)\), \(c=\pm1\), and in particular the four outer coefficients of \(J\) are divisible by 3;
* \(\delta=\kappa^2-\lambda=3^{2j}\eta\), \(j\ge1,\ \eta\in\mathbb Z_3^\times,\ \eta\equiv-1\bmod3\).

More precisely, put \(U=u-(u_1/P_1)P\), \(R=U-\kappa J\) and \(n=\min_{i=3,\dots,6}\nu(J_i)\). Then \(n\ge1\),
\[
 \min_{i=3,\dots,6}\nu(R_i)=j+n.
\]
The two reduced outer vectors of \(R/3^{j+n}\) and \(J/3^n\) are linearly independent over \(\mathbb F_3\) and lie in the same opposite-paired two-plane of \(\mathbb F_3^4\) (after one permutation, vectors \((r,-r,s,-s)\)). They are orthogonal for the ordinary dot product and have equal nonzero squared norms over \(\mathbb F_3\). All other valuation/discriminant cases are impossible, including every rational or ramified-quadratic projection root and every nonconstant residual \(w\bmod3\).

## 1. The singular point is common to the quadratic pencil

The [degree theorem](affine-rank-three-agent100.md) shows that the slope map is birational onto the normalization of the cubic \(C\), and that the pullbacks of \(q_v(X)=T(X,X,v)\), \(q_u(X)=T(X,X,u)\) have common zero divisor of degree five. Indeed their ratio is the parameter \(t\), and each pullback is a binary sextic. These quadrics are independent.

There is a unique singular point \(P\) of the geometrically integral plane cubic: two singular points would force the joining line to be a component by Bezout. It is rational by uniqueness and Galois invariance. Both quadrics vanish at \(P\). To see this, work over an algebraic closure. If the quadrics have no common component, the sum of the common vanishing orders on the smooth part of \(C\) is at most four, the intersection length of the two quadrics. Locally at a smooth point, quotienting the local intersection algebra by the equation of \(C\) gives length equal to the smaller of the two vanishing orders on \(C\). If the quadrics share a component, independence implies it is a line. Its pullback has degree three, so the remaining distinct linear forms must have common pullback divisor of degree two. Their common point cannot be smooth on \(C\): at a smooth point at least one of two distinct lines through it is transverse, so the common order is at most one. In either case the common divisor of degree five must contain a preimage of \(P\), proving the claim. Singularity also gives \(T(P,P,W)=0\).

Choose primitive integral \(P\) at 3. Since signed residue representatives of integer cubes modulo 9 sum to zero (the sum has absolute value at most six), the support of \(P\bmod3\) has even cardinality, at least two. The equations \(T(P,P,b(1))=T(P,P,b(-1))=0\bmod3\) forbid support four or six: each coefficient vector has one negative entry and five positive entries, so the squared-support sum is \(h\) or \(h-2\). For support two, the first negative and second negative position in the two tests must both be in the support. Thus \(P_1,P_2\) are the only units. Let \(m\ge1\) be the minimum outer valuation of \(P\). If all outer entries vanish, the gauging below forces \(q=0\), contradicting integrality of \(C\) as an irreducible cubic; hence \(m<\infty\).

## 2. Projection from \(P\)

Projection of \(C\) from its singular point to the pencil of lines through \(P\) is birational, because a general such line has multiplicity two at \(P\) and meets \(C\) in one further point. Composing with the slope parametrization gives a degree-one map of projective lines. Thus choose \(w(s,t)=sA+tJ\) representing the pencil, with \(A,J\) a basis modulo \(P\), and subtract the first-coordinate multiples of \(P\). Choose a common rational scale to make the outer coefficients integral at 3 and primitive. Then \(w_1=0\) and \(T(P,P,w)=0\) implies \(\nu(w_2)\ge2m\); if the outer coefficients had all vanished, \(w\) would vanish. The cubic on \(W\), in the coordinates \(w(s,t)+zP\), is
\[
 f(s,t)+3zq(s,t).
\]
Irreducibility shows \(f,q\) nonzero and relatively prime over the algebraic closure: a common binary factor would be a line component. The slope is therefore proportional to \(q w-fP/3\). In the following formulas \(s=1\), with homogeneity understood.

Substitute the slope in the two mixed moment equations. As \(T(P,P,b)=0\), cancellation gives
\[
 3q\,T(w,w,b)=2f\,T(P,w,b),\qquad
 3q\,T(w,b,b)=f\,T(P,b,b).
\]
The two right-hand polars involving \(P\) have homogeneous degree two. Coprimality gives the constants \(\kappa,\lambda\) in the theorem, including the possibilities of zero polars. In particular for every scalar \(z\) in any extension field,
\[
 F(b-zw)=F(b)-z(z^2-2\kappa z+\lambda)f,\qquad
 T(P,b-zw,b-zw)=q(z^2-2\kappa z+\lambda).
\]
The remaining mixed moment \(T(P,P,b-zw)=0\) is automatic. Every root \(z\) of the displayed quadratic hence gives a fixed-slope affine template \(b'(t)=b(t)-zw(t)\) with slope \(P\), same affine target \(B+Dt\), over the field containing \(z\).

## 3. Fixed-slope obstruction over residue field \(\mathbb F_3\)

Here is a local extension of the [A49 rank-two obstruction](affine-six-obstruction-agent49.md). Let \(K/\mathbb Q_3\) be trivial or ramified quadratic, with ring of integers \(\mathcal O\), residue field \(\mathbb F_3\), and ramification index \(e\le2\). For \(x\in\mathcal O\), choose the signed representative \(r\in\{0,1,-1\}\) of its residue. Binomial expansion shows
\[
 \nu(x^3-r^3)\ge\min(1+1/e,1+2/e,3/e)>1.
\]
Consequently any integral vector on a zero cubic plane has zero signed residue sum as an ordinary integer, since that sum is in \([-6,6]\) and its valuation is greater than one.

Suppose \(F(b'_0+t u'+xP)=N_0+Dt\) with \(b'_0\in\mathcal O^6\), \(N_0\in\mathbb Z_3\) rational integral with residue \(4\) or \(5\bmod9\), \(D\ne0\), \(P\ne0\). The vectors \(P,u'\) are independent (otherwise the target is constant). Their \(K\)-span is a two-dimensional zero cubic space, and the polar \(T(X,X,b'_0)\) vanishes on it. Saturate its integral lattice over the DVR; its reduction is two-dimensional. The six coordinate rows on that reduction are linear forms on \(\mathbb F_3^2\). For each of the four nonzero projective row types choose a representative \(r\) and write \(\sigma_r\) for the count of \(r\) minus the count of \(-r\). The signed residue sum vanishes at every vector. Multiplying by the signed value of any fixed representative \(r\) and summing over the nine vectors gives \(6\sigma_r=0\) over the ordinary integers: two distinct projective forms have independent values and the signed values have sum zero. Thus every nonzero row type consists of opposite pairs, and there are two or three distinct types, since the rank is two.

Reducing the polar at \(b'_0\) gives one weighted sum of row squares. The squares of any at most three distinct projective linear forms in two variables over \(\mathbb F_3\) are linearly independent (Veronese determinant). Hence the sum of the intercept residues in each nonzero row group is zero in \(\mathbb F_3\). If there are two zero rows, the nonzero groups are two pairs, whose signed intercept sums vanish as integers, so the total signed intercept sum lies in \([-2,2]\). Otherwise every row belongs to a nonzero group and the total signed sum is divisible by 3. Neither possibility has residue \(\pm4\bmod9\). The cube congruence above for \(b'_0\), and rational integrality of \(N_0\), imply that its residue modulo 9 is the signed sum, a contradiction.

This proves that any projection root integral in a trivial or ramified quadratic extension is impossible. It permits zero coordinates of \(P\). No corresponding claim is made for an unramified quadratic extension, whose residue field is \(\mathbb F_9\).

## 4. Gauss valuation of the projection polynomial

All valuations in this section are Gauss valuations (the usual coefficient valuation for a constant). Let \(k=\nu(f)\), an integer \(\ge0\). The four outer reduced coordinates of \(w\) are not all zero. Since \(w_2\) is divisible by 9 and \(b_i\equiv1\bmod3\) for the outer four, the reductions of \(T(w,b,b)\) and \(T(w,w,b)\) are respectively the outer sum and sum of squares.

* \(k=0\). Frobenius implies the outer sum is nonzero, so \(\nu(\lambda)=1\). Integrality of the second polar gives \(\nu(\kappa)\ge1\). Thus \(\nu(\delta)=1\), and both roots \(z=\kappa\pm\sqrt\delta\) are integral in a ramified quadratic extension. Impossible by Section 3.
* \(k\ge2\). For the four outer coordinates, their elementary symmetric functions \(e_1,e_3\) vanish modulo 3 by Frobenius and the integer Newton identity \(\sum x_i^3=e_1^3-3e_1e_2+3e_3\). When their sum is zero in characteristic 3, \(e_3=-(x_1+x_2)(x_1+x_3)(x_2+x_3)\). Thus the reduced outer vector consists of opposite pairs over the domain \(\mathbb F_3[t]\). Its squared norm is nonzero: otherwise \(x^2+y^2=0\) for a nonzero pair of rational functions, contradicting the absence of \(\sqrt{-1}\) in \(\mathbb F_3(t)\). Hence \(\nu(\kappa)=1-k\), and the vanishing outer sum gives \(\nu(\lambda)\ge2-k\). The ratio \(\lambda/\kappa^2\) has valuation at least \(k\); by Hensel, \(\sqrt\delta=\kappa\sqrt{1-\lambda/\kappa^2}\) belongs to \(\mathbb Q_3\), with the square-root factor congruent to 1. The root \(\lambda/(\kappa+\sqrt\delta)\) has valuation at least one (also valid when \(\lambda=0\)). Impossible.
* \(k=1\). The outer sum is zero, so \(\nu(\lambda)\ge1,\ \nu(\kappa)\ge0\). If the outer squared norm is nonzero, then \(\kappa\) is a unit and \(\delta\) a square unit by Hensel; the roots are integral and rational over \(\mathbb Q_3\). Otherwise \(\kappa\) is divisible by 3 as well. If \(\delta=0\), a square, or has odd valuation, there is again an integral root in a trivial or ramified quadratic extension. The only other case is the one stated in the theorem: \(\delta=3^{2j}\eta,\ j\ge1,\ \eta\equiv-1\bmod3\). Both roots lie in \(3\mathcal O_K\) for the unramified quadratic extension \(K=\mathbb Q_3(\sqrt\eta)\).

In the remaining case the linear outer reduction of \(w(s,t)\) lies in the sum-zero hyperplane of \(\mathbb F_3^4\) and has identically zero squared norm. The sum-zero hyperplane has nondegenerate restricted dot product (the normal vector \((1,1,1,1)\) has nonzero norm) and dimension three. Its maximal totally isotropic dimension is at most one. The two coefficient vectors span a totally isotropic space by comparing coefficients of the norm, so the reduction is \(l(s,t)r\) with a nonzero binary linear form \(l\) and fixed nonzero isotropic sum-zero vector \(r\). Such \(r\) has exactly three equal nonzero coordinates and one zero: the norm implies its nonzero support size is three, and the sum condition forces their signs equal.

## 5. Unramified case: the residual slope pencil must be constant

Put \(\zeta=\sqrt\eta\); its residue \(i\) satisfies \(i^2=-1\) in \(\mathbb F_9\). Take the projection root \(z=\kappa+3^j\zeta\). The resulting \(b'=b-zw\) is coefficientwise integral and retains the same reduction, in particular its four outer entries are all 1. Its zero-plane direction \(u'=u-zJ\) is independent of \(P\) since the target is nonconstant. Gauge by \(P\), giving
\[
 S=u'-(u_1/P_1)P=R-3^j\zeta J,\quad
 R=U-\kappa J,\quad U=u-(u_1/P_1)P.
\]
Both \(R,J\) are rational 3-integral vectors. Their first coordinate is zero and their second coordinate is controlled by \(T(P,P,\cdot)=0\). Normalize \(S\) by a power \(3^h\) to make its outer part primitive in the unramified ring; its second coordinate is then divisible by 9. The cubic and quadratic moment conditions for this vector are \(F(S)=T(S,S,b'_0)=0\) (from the fixed-slope identity by coefficient comparison), also after scaling. Reducing the outer part of the normalized \(S\), Frobenius, the quadratic condition and Newton's cubic identity show that its elementary symmetric functions \(e_1,e_2,e_3\) are zero. The four outer residues must therefore be the roots of \(X^4+e_4\). They cannot all be zero, so they are four distinct nonzero roots: a scalar multiple of a permutation of \((1,-1,i,-i)\). In particular they are not a scalar multiple of a vector over \(\mathbb F_3\).

In the expression for \(S\), rational and \(\zeta\)-parts cannot cancel at their common leading valuation, because \(1,i\) are independent over \(\mathbb F_3\). Thus the two outer minimum valuations of \(R\) and \(3^jJ\) must coincide (if not, the primitive reduction is a scalar multiple of an \(\mathbb F_3\) vector). Write \(n=\min\nu(J_i)\) over the outer coordinates, necessarily finite by independence of \(A,J\) modulo \(P\); this gives the stated minimum \(j+n\) for \(R\). The normalized rational and imaginary residues share the opposite pairing of the four roots, and are independent. If the nonzero linear form \(l(s,t)\) has nonzero \(t\)-coefficient, then the outer reduction of \(J\) is a nonzero multiple of \(r\), with three equal nonzero entries and one zero. This cannot lie in an opposite-paired plane. Hence \(l(s,t)\) is a scalar multiple of \(s\), and \(n\ge1\).

Finally write the four roots, in the chosen pairing and order, as \((c,-c,ic,-ic)\), \(c=a+bi\in\mathbb F_9^\times\). The real and imaginary parts are \((a,-a,-b,b)\), \((b,-b,a,-a)\), with sign of the latter reversed for \(J\). Their dot product vanishes and their squared norms equal \(2(a^2+b^2)\ne0\) over \(\mathbb F_3\). They are independent since \(a^2+b^2\ne0\). This proves the final assertions.

## 6. A global determinant necessary condition (when the full span has dimension five)

If every coordinate of \(P\) is nonzero and \(V=W+\operatorname{span}(v,u)\) has dimension five, one also has
\[
 -\prod_{i=1}^6P_i\ \in (\mathbb Q^\times)^2.
\]
Indeed \(B_P(X,Y)=T(P,X,Y)\) is a nondegenerate diagonal form on \(\mathbb Q^6\) and \(V=P^\perp\). The quotient \(V/\mathbb Q P\) is a nondegenerate four-dimensional form; its determinant is minus the determinant of \(B_P\) up to a nonzero square, by removing a hyperbolic plane through \(P\). In the basis given by \(A,J,v-\kappa A,u-\kappa J\) modulo \(P\), the equations in Section 2 yield its Gram matrix
\[
 \begin{pmatrix}Q&K\\-K&-\delta Q\end{pmatrix},
 \qquad Q=\begin{pmatrix}q_{11}&q_{12}\\q_{12}&q_{22}\end{pmatrix},
 \quad K=\begin{pmatrix}0&c\\-c&0\end{pmatrix}.
\]
The mixed block is skew because \(T(P,w,b-\kappa w)=0\) identically. Its determinant is \((\delta\det Q+c^2)^2\); for invertible \(Q\) use the Schur complement and \(KQ^{-1}K=-c^2Q/\det Q\), then extend the polynomial identity to singular \(Q\). Nondegeneracy forces the determinant nonzero. This proves the condition, without assuming the two slopes of the projected line are rational.

## Evidence and remaining work

[SingularCubic100.lean](../sims/SingularCubic100.lean) checks seven exact identities: the two projection identities, completing the square, the zero-sum cubic elementary symmetric factorization, Newton's identity, and the two finite-field residue lemmas. Local Lean 4.36.0-rc2 run reports only standard axioms (propext, Classical.choice, Quot.sound). The intersection-theoretic, DVR, field-extension and valuation arguments are handwritten. This is not a full kernel-checked theorem or independently reviewed solution.

The only surviving singular-cubic case is an unramified nonsquare projection discriminant with the constant triple residual, paired next-level slope and intercept directions, and in the full-span nonzero-\(P\) case the square determinant condition. The residual is not asserted soluble or insoluble. The conic image alternatives (degree two and four) also remain open. No original problem count increment.
