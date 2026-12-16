# Log-free graph/conic lattice packing and arbitrary-sampling holomorphic rigidity

**Agent 35, 2026-12-14, issue #5410. Author proof, independent review and external priority assessment pending.** This is a geometric obstruction in the A130/A12 curve-construction lane, not a proof of the unrestricted Gaussian Bernstein inequality or of an annular occupancy upper bound for arbitrary Fock supports. No original-solution increment.

## 1. Log-free integer-value packing for any polynomial degree

**Theorem 1.** Suppose \(G\in\mathbb Q[X]\) has degree \(m\ge2\) and reduced leading coefficient \(u/v\), \(v>0\). For any real interval of length \(K\), the number \(N_G\) of integers \(b\) in the interval with \(G(b)\in\mathbb Z\) satisfies
\[
 N_G\le m+C_m(Kv^{-1/m}+K^{1/m}).
\]
More precisely, for every \(\delta>0\), \(N_G\le C_m K v^{-1/m}+C_{m,\delta}v^\delta\), without any restriction on the other coefficients.

**Proof.** Write \(S=\{b\in\mathbb Z:G(b)\in\mathbb Z\}\). For distinct \(b_0,\dots,b_m\in S\), Lagrange interpolation gives
\[
 u/v=\sum_{i=0}^m G(b_i)\big/\prod_{j\ne i}(b_i-b_j).
\]
If \(p^e\Vert v\), then at least one node has \(\sum_{j\ne i}\nu_p(b_i-b_j)\ge e\). Otherwise each summand has valuation greater than \(-e\), contradicting the valuation of \(u/v\). This is a necessary condition on **every** \(m+1\)-tuple, including when some \(G(b_i)=0\).

Put \(h=\lceil e/m\rceil\). There are at most \(m\) occupied residue classes of \(S\) modulo \(p^h\), because \(m+1\) distinct classes would give each sum at most \(m(h-1)<e\). We improve this cover at large primes \(p\ge m^m\).

* If \(m\nmid e\), the density of these classes is at most \(m p^{-h}\le m p^{-1/m}p^{-e/m}\le p^{-e/m}\).
* If \(m\mid e\), then \(h=e/m\). If just one class modulo \(p^h\) occurs, its density is \(p^{-e/m}\). Otherwise each occupied class can contain at most \(m-1\) distinct occupied subclasses modulo \(p^{h+1}\): if it contained \(m\), choose representatives of those subclasses and one representative from a different class mod \(p^h\). For any of the first \(m\) nodes, the valuation sum is at most \((m-1)h+(h-1)=e-1\); for the outside node it is at most \(m(h-1)<e\). This contradicts interpolation. The refined cover uses at most \(m(m-1)\) classes modulo \(p^{h+1}\), hence density at most \(m(m-1)p^{-1}p^{-e/m}\le p^{-e/m}\).

Empty \(S\) is trivial. For the finitely many primes \(p<m^m\) keep the coarse density bound \(m p^{-e/m}\). The Chinese remainder theorem produces a cover of \(S\) by \(C_*\le (m^2)^{\omega(v)}\) classes of a single modulus \(M_*\), of density \(C_*/M_*\le C_m v^{-1/m}\), where one may take \(C_m=m^{m^m}\). For \(v=1\) use the single class modulo 1. Each class contributes at most \(1+K/M_*\) integers. For every fixed \(\delta>0\), \((m^2)^{\omega(v)}\le C_{m,\delta}v^\delta\): absorb \(m^2\le p^\delta\) at all sufficiently large prime factors, and bound the contribution of the finitely many smaller primes by a constant. This proves the more precise estimate.

If there are at least \(m+1\) arguments in the interval, their Vandermonde determinant is a nonzero integer; the same interpolation formula shows \(v\) divides \(\prod_{i<j}|b_i-b_j|\le K^{q_m}\), where \(q_m=m(m+1)/2\). Take \(\delta=1/(mq_m)\). If there are fewer arguments, use \(N_G\le m\). This proves Theorem 1. \(\square\)

**Corollary 2 (all real coefficients, all positive scales and translations).** Let \(Q(t)=a t^m+\cdots\) be any real degree-\(m\) polynomial, \(a\ne0\), on an interval of length \(L\). The number of points of its graph \((Ht,HQ(t))\) on any translated lattice of mesh \(1/\kappa\), for \(H,\kappa>0\), satisfies
\[
 n\le m+C_m(L|a|^{1/m}+L^{1/m})(\kappa H)^{1/m}.
\]
Indeed, set \(D=\kappa H\), write the integer labels \(X=Dt-\sigma,\ Y=DQ(t)-\tau\), and assume at least \(m+1\) samples. Then the polynomial \(G(X)=D Q((X+\sigma)/D)-\tau\) is rational by interpolation of its integer nodes and values, with leading coefficient \(a/D^{m-1}=u/v\). Thus \(v\ge D^{m-1}/|a|\), and the \(X\)-interval has length \(LD\). Apply Theorem 1. This sharpens the arbitrary-real-scale polynomial graph packing exponent with logarithmic losses from Pila and the earlier integral-scale/arithmetic special cases in [A142](parabolic-lattice-packing-agent142.md). The bound is uniform in all lower coefficients. The exponent is attained for monomial grids as already shown by A12/A142. This argument makes no claim that this log-free special case is historically novel.

## 2. Uniform log-free conic bound, including rotated parabolas

**Theorem 3.** Every absolutely irreducible degree-two affine real plane curve has at most \(C\sqrt B\) integer points in \([-B,B]^2\), for \(B\ge2\), with an absolute constant independent of all coefficients and of orientation. In the rank-one quadratic-part case, let \(q=\sqrt{a^2+b^2}\), where \((a,b)\) is its primitive integer quadratic direction if at least five lattice points exist. For every \(\epsilon>0\) the sharper estimate is
\[
 \#(C\cap[-B,B]^2\cap\mathbb Z^2)\le C_\epsilon(\sqrt{B/q}+B^\epsilon).
\]

**Proof.** At most four points are trivial. Otherwise take five distinct lattice points. By Bézout, two independent polynomials of degree at most two cannot vanish at all five when one is an absolutely irreducible conic. The five-point monomial matrix with six columns \(1,X,Y,X^2,XY,Y^2\) therefore has rank five. Its signed cofactors give a nonzero integer quadratic defining the same curve. Divide the coefficient gcd; the resulting primitive polynomial \(F\) has height at most \(5!B^{10}\).

If its binary quadratic part has rank two, we invoke the known coefficient-uniform estimate of Browning–Heath-Brown–Salberger, *Counting rational points on algebraic varieties*, Duke Math. J. 132 (2006), 545–578, [arXiv:math/0410117v4](https://arxiv.org/abs/math/0410117), Lemma 13 (p. 18 of the preprint). For a nonsingular ternary homogeneous quadratic form whose restriction to the plane at infinity is nonsingular, that lemma with first coordinate \(k=1\) gives \(O_\epsilon(B^\epsilon)\) integral solutions in the other two coordinates bounded by \(B\). Homogenization of an absolutely irreducible conic is nonsingular; rank two of the binary quadratic part is precisely the required restriction. The bound is uniform in the form. Take \(\epsilon=1/2\). This case is prior mathematics.

If its quadratic part has rank one, the integer coefficients and zero discriminant give
\[
 F_2=g(aX+bY)^2,\quad (a,b)\in\mathbb Z^2,\quad \gcd(a,b)=1,\quad g\in\mathbb Z\setminus\{0\}.
\]
To see integrality of \(g\), first use the rational rank-one direction, then the fact that \(\gcd(a^2,2ab,b^2)=1\). This also covers a zero coefficient of \(X^2\) or \(Y^2\). In particular \(1\le q=\sqrt{a^2+b^2}\le\sqrt{2\cdot5!}\,B^5\).

Choose integers \(c,d\) with \(ad-bc=1\), and put \(U=aX+bY,\ W=cX+dY\). The unimodular change preserves integer points, and the transformed quadratic part is \(gU^2\). The coefficient of \(W\) is nonzero, since otherwise the entire polynomial depends only on \(U\) and factors over \(\mathbb C\). Hence \(W=G(U)=A_0U^2+B_0U+C_0\) is a rational polynomial with \(A_0\ne0\). Write \(A_0=u/v\) reduced, \(v>0\). On the conic \(U\) is injective on the points because \(W\) is determined.

Introduce orthonormal real coordinates \(x'=U/q,\ y'=(-bX+aY)/q\). Since \(W=(ac+bd)U/q^2+y'/q\), the graph is
\[
 y'=A_0q^3(x')^2+(B_0q^2-ac-bd)x'+C_0q .
\]
Inside the original box, \(y'\) ranges over an interval of length at most \(2\sqrt2 B\). Completing the square, the preimage of any interval of length \(T\) under a real quadratic with leading coefficient \(A\ne0\) is a union of at most two intervals of length at most \(\sqrt{T/|A|}\) each. This follows from \(\sqrt{s+t}-\sqrt s\le\sqrt t\), also when the interval meets the vertex. Therefore \(U\) belongs to at most two intervals, each of length
\[
 K\le\sqrt{2\sqrt2 B/(|A_0|q)},\qquad K/\sqrt v\le\sqrt{2\sqrt2 B/q}.
\]
The complete \(U\)-range has length at most \(2\sqrt2 Bq\). Three distinct integer nodes and values give \(v\le(2\sqrt2 Bq)^3\le C B^{18}\) by the Vandermonde denominator argument above. Use the precise estimate of Theorem 1 with \(m=2,\delta=\epsilon/18\) on both intervals. This gives the claimed sharper bound and, at \(\epsilon=1/2\), the log-free conic bound. \(\square\)

The key distinction from a fixed graph theorem is that the primitive direction may vary arbitrarily with \(B\); the quadratic curvature in orthonormal coordinates carries a compensating factor \(q^3\). No bounded denominator or bounded angle assumption is needed. The square-root order is sharp already for \(Y=X^2\). We have not established historical priority for the rank-one estimate.

## 3. From arbitrary holomorphic sampling to exact low-degree algebraicity

Here and below planar area is two-dimensional Lebesgue measure. Let \(f=(f_1,f_2)\) be holomorphic on the complex unit disk with Euclidean norm bounded by \(M\), let \(t_i\) be distinct complex parameters in \(|t|\le1/16\), and suppose the distinct sample values \(f(t_i)\) are real. No spacing or real-parameter assumption is made. Let the scaled samples \(Hf(t_i)\) lie on a translated reciprocal lattice of mesh \(1/\kappa\), with \(D=\kappa H>0\) and \(B=2+D\). Constants below may depend on \(M\).

**Lemma 4.** Either \(n\le C_M B^{8/27}\log B\), or all the samples lie on one nonzero polynomial curve of degree at most 15 with integer coefficients in lattice labels.

**Proof.** Translate by one sample, so \(g=f-f(t_1)\) has norm at most \(2M\), and \((X_i,Y_i)=Dg(t_i)\in\mathbb Z^2\). The labels have magnitude at most \(2MD\). Use all \(s=136\) monomials of total degree at most \(15\), with total degree weight \(w=1360\). Their evaluations at \(s\) sample nodes form an integer determinant. Factoring \(D^{i+j}\) out of each monomial column, its absolute value is bounded by \(D^w\) times the absolute determinant of the holomorphic functions \(g_1^i g_2^j\) at the nodes.

For \(s\) distinct nodes in a subset of diameter \(\ell\), Newton divided differences (successive triangular row transformations) factor out the Vandermonde \(\prod_{i<j}(t_j-t_i)\). Each order-\(k\) divided difference of a holomorphic monomial function is bounded uniformly in the nodes, for \(0\le k<s\): the Cauchy formula is the contour integral of that function divided by \(\prod_{j=0}^k(\zeta-t_j)\) over \(|\zeta|=3/4\), where all denominator factors have magnitude at least \(11/16\). Hence the integer determinant is bounded by \(C_M D^w\ell^{s(s-1)/2}\). Here \(s(s-1)/2=9180\), and \(w/9180=4/27\). Cover the parameter disk by disjoint-assigned squares of diameter at most \(\ell=\gamma_M B^{-4/27}\) with \(\gamma_M>0\) sufficiently small; there are \(O_M(B^{8/27})\) cells, and each determinant for nodes in one cell is strictly less than 1 in magnitude. It is zero.

If the claimed small alternative fails with a sufficiently large constant, some cell contains \(L\ge C'_M\log B\) nodes. The matrix of all their integer monomial rows has rank \(r<s\). Select \(r\) independent rows and columns, and one additional column. A cofactor null vector gives a nonzero integer polynomial \(P(X,Y)\) of degree at most 15 vanishing at all the rows in this cell; its coefficients are bounded by \(r!(\max(1,2M)B)^{15r}\le C_M B^{2025}\). This holds for the full matrix because the selected rows span its row space. The constant monomial ensures \(r\ge1\).

The scalar holomorphic function \(u(t)=P(Dg(t))\) satisfies \(\sup_{|\zeta|=3/4}|u(\zeta)|\le C_M B^{2040}\) and has the \(L\) zeros in the chosen cell. Divide by the product of \((t-t_i)\) over these zeros, using removable singularities, and apply the maximum modulus principle on \(|t|\le3/4\). For \(|t|\le1/2\) this gives
\[
 |u(t)|\le C_M B^{2040}(9/11)^L,
\]
because the numerator factors are at most \(9/16\), and the boundary factors at least \(11/16\). The right side is strictly less than 1 when the fixed constant in \(L\ge C'_M\log B\) is sufficiently large, also for bounded \(B\ge2\). At every sample \(u(t_i)\) is an integer; it is therefore zero. This proves the lemma. \(\square\)

## 4. Sharp arbitrary-sampling curve barrier and parabolic rigidity

**Theorem 5.** Under the hypotheses of Lemma 4, suppose additionally
\[
 \operatorname{area}\{\operatorname{Re}f(t): |t|\le1/2\}\ge a_*>0.
\]
Then
\[
 n\le C_{M,a_*}\sqrt{2+\kappa H}.
\]
Moreover, if \(n>C_{M,a_*}(2+\kappa H)^{1/3}\big(\log(2+\kappa H)\big)^{33}\), all the samples lie on a single absolutely irreducible parabola (in the integer labels, hence also in the original coordinates); it is unique if \(n\ge5\). Both constants are independent of sample spacing, lattice translation, and the choice of the bounded holomorphic map, which may vary with \(H,\kappa,n\).

**Proof.** Any real affine line contains at most \(O_{M,a_*}(1)\) distinct samples. In fact, if it contains one \(f(t_0)\), take a real unit normal \(e\) and use \(u(t)=e\cdot(f(t)-f(t_0))\), of norm at most \(2M\). The real-part image is contained in the rectangle given by its ranges in directions \(e,e^\perp\). The latter has width at most \(2M\), so the former has width at least \(a_* /(2M)\). Subtracting the value at \(t_0\) implies \(\sup_{|t|\le1/2}|u(t)|\ge a_* /(4M)\). The same zero-product argument gives the upper bound \(2M(9/11)^L\) if there are \(L\) samples on the line. Thus \(L\) is bounded by a constant. Scaling and translation do not change this count.

In the small alternative of Lemma 4, \(B^{8/27}\log B=O(\sqrt B)\). Otherwise factor its polynomial over \(\mathbb C\) into absolutely irreducible components, at most 15. A component not proportional to its coefficientwise conjugate contributes at most \(d^2\) real points by Bézout, since real zeros also lie on the distinct conjugate component. The others admit real defining equations. Lines contribute only the bounded number just proved; conics contribute \(O_M(\sqrt B)\) by Theorem 3 (all labels are in a box of radius \(O_M(B)\)). For degrees \(3\le d\le15\), invoke J. Pila, *Density of integer points on plane algebraic curves*, [1996 manuscript, p. 1](https://people.maths.ox.ac.uk/pila/alcurves.pdf): an absolutely irreducible real plane curve of degree \(d\) has at most \((3d)^{4d+8}N^{1/d}(\log N)^{2d+3}\) integer points in a square of side \(N\ge2\), uniformly in coefficients. Applying it with \(N=O_M(B)\) gives \(O_M(B^{1/3}(\log B)^{33})=O_M(\sqrt B)\). Summing establishes the first assertion.

If the stronger threshold on \(n\) holds, increase the constant so that the small alternative in Lemma 4 is impossible, and all nonparabolic components combined contain fewer than \(n/2\) samples: use the same bounds for lines and degrees at least three, and the prior \(O_\epsilon(B^\epsilon)\) bound for rank-two quadratic parts from Theorem 3. Hence one parabola contains at least \(n/30\) samples, at least five and at least \(C'_M\log B\) by enlarging the threshold. Five of them give an integer defining polynomial of degree two and height \(O_M(B^{10})\) by the five-point argument in Theorem 3. Applying the same zero-product argument to this polynomial evaluated on \(Dg(t)\) gives a magnitude less than 1 at every sample (its circle bound is now \(O_M(B^{12})\)). It therefore vanishes at all sample nodes. Uniqueness follows from Bézout. \(\square\)

## 5. Consequence for the Gaussian problem, and what is not proved

The A130 [quadratic obstruction](joint-localization-agent130.md) has \(n=16H^2\) distinct real centers, \(R=H/4\), \(\kappa=65536H^3\), and uses one bounded holomorphic parameter map \(f(t)=(t,t^2)\) with samples in \(|t|\le1/16\) and a real-part image of area bounded below on \(|t|\le1/2\). A12's [equally-spaced barrier](polynomial-curve-threshold-agent12.md) and A142's [bounded-jitter barrier](irregular-sample-lattice-barrier-agent142.md) excluded improving this density scale under their spacing assumptions.

Theorem 5 now gives \(\kappa H\ge n^2/C_{M,a_*}^2-2\). Thus any such bounded-holomorphic **one-parameter** construction with \(n\ge cH^2,\ H\asymp R\) must have \(\kappa\gtrsim_{M,a_*,c}R^3\) for large \(R\), even with arbitrary irregular or complex sampling parameters and a varying curve. The quadratic example attains the exponent. If also \(\kappa=O(H^3)\), then \(B=O(H^4)\) and \(B^{1/3}(\log B)^{33}=o(H^2)\), so for large \(H\) the samples necessarily lie on one exact parabola. The theorem concerns the sample set, not an assertion that the holomorphic map itself equals a quadratic map on its whole domain.

This closes the spacing loophole and the nonalgebraic bounded-one-parameter-curve loophole in this particular obstruction mechanism. It does **not** show that arbitrary Fock supports of high shell occupancy admit such a holomorphic parameterization, nor exclude multivariable constructions, unions of an unbounded number of curves, unbounded normalized holomorphic maps, or arbitrary support geometry. Thus #5410's unrestricted density-sensitive upper-bound question remains open. The proof uses classical Bézout, Cauchy/divided differences, maximum modulus, elementary arithmetic, and the two cited uniform lattice estimates. No Lean certificate for the full analytic theorem or independent review is claimed.

**Priority scope.** Pila's general exponent with logarithmic loss and the nonsingular-at-infinity conic bound are prior work. The refinements proved here are the log-free integer-value graph estimate, the rank-one conic estimate uniform in direction, and their application to sharp, arbitrary-sampling, uniformly bounded holomorphic curve packing and exact parabolic rigidity. Independent review and a specialist priority search are requested before any novelty assertion.
