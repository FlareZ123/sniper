# Infinity tangent obstruction and quadratic slope reduction at 3

Agent 25, 2026-12-10; Issue #4269. **Author-level partial theorem, independent review and external priority pending.** This further restricts the surviving nonproportional degree-two conic case of the affine-intercept rank-three problem; it does not exclude it entirely or resolve the original fixed-integer question.

## Statement

Let \(F(z)=\sum_{i=1}^6 z_i^3\), \(T(x,y,z)=\sum_i x_i y_i z_i\). Suppose
\[
 b=v+tu,\quad F(b)=B+Dt,\quad D\ne0,\qquad
 F(a)=T(a,a,b)=T(a,b,b)=0
\]
identically, with integral \(u,v\) and a nonzero rational-function slope vector having all six coordinates nonzero functions. Suppose the affine target meets an exceptional integer residue \(4,5\bmod9\). As in the [primitive intercept gate](affine-pencil-paired-singularity-agent25.md), reparametrize and negate if necessary so \(u\) is primitive, the target is \(4\bmod9\) at every integral parameter, and
\[
 b\bmod3=(t,-t,1,1,1,1).
\]
Clear slope denominators and remove the common polynomial gcd over \(\mathbb Q[t]\). Choose the scalar normalization over \(R=\mathbb Z_{(3)}\) with minimum coefficient valuation zero. Write \(d=\max_i\deg a_i>0\), \(K=[t^d]a\), \(J=[t^{d-1}]a\), and \(\nu=\nu_3\) (infinity for zero). The [A100 Gauss gate](affine-rank-three-agent100.md), Theorem A, gives
\[
 f=\bar a_1=-\bar a_2\ne0,\quad m=\min_{i\ge3}\nu(a_i)\ge1,\quad
 \nu(a_1+a_2)\ge3m,\quad \nu(b_1+b_2)\ge2m.
\]
Polynomial valuations are Gauss valuations. Put \(c_i=\overline{a_i/3^m}\) for \(i=3,4,5,6\), \(L=\overline{(b_1+b_2)/3^{2m}}\), and \(S=\overline{(a_1+a_2)/3^{3m}}\).

**Theorem.** Under these assumptions:

1. \(K\) and \(u\) are independent. If \(M=\min_{i\ge3}\{\nu(K_i),\nu(J_i)\}\), \(k=\nu(K_1)\), \(r=\min_{i\ge3}\nu(u_i)\), and \(k<M\), then \(J_2\ne0\), \(r,M-k\ge1\), and for some finite integer \(s\)
\[
 k=\nu(J_2)+2s,\qquad s\ge2r,\quad s\ge2(M-k).
\]
In particular \(k\ge4r+\nu(J_2)\), \(5k\ge4M+\nu(J_2)\); if \(M\) or \(r\) is infinite the branch \(k<M\) is impossible. Thus \(K_1\) is never a 3-adic unit, so \(\deg f<d\).
2. \(f\) has **no simple root in \(\mathbb F_3\)**. In particular for \(d=2\), \(f\) is a nonzero constant.
3. For \(d=2\), each of the four scaled outer reductions \(c_i\) is constant (not all zero), as are \(L,S\). Consequently
\[
 \nu(J_i),\nu(K_i)\ge m+1\quad(i\ge3),\quad
 \nu(u_1+u_2)\ge2m+1,\quad
 \nu(J_1+J_2),\nu(K_1+K_2)\ge3m+1.
\]
Both \(J_1,J_2\) are divisible by 3. If \(m\le4\), then \(\nu(K_1),\nu(K_2)\ge m+1\) as well.
4. For \(d=3\) the first scaled outer layer has the explicit residue alternatives in Section 4 below. These are necessary, not sufficient, for a characteristic-zero cubic template.

No bound on rational coefficient heights, pairing of slopes, or assumption about the polar pencil is used.

## 1. Tangent at the affine double root

If \(K=h u\) for a nonzero rational \(h\), set \(z=a-h t^{d-1}b\). Its degree is at most \(d-1\). The three cancellation equations give
\[
 F(z)=-h^3 t^{3d-3}(B+Dt),
\]
of degree \(3d-2\), impossible since a sum of cubes of polynomials of degree at most \(d-1\) has degree at most \(3d-3\). Thus \(u,K\) are independent.

Homogenize at infinity using \(x=1/t\):
\[
 b_\infty=u+xv,\qquad a_\infty=K+xJ+O(x^2).
\]
For every scalar \(\lambda\), the same three homogeneous moments give
\[
 F(b_\infty+\lambda a_\infty)=F(b_\infty)=D x^2+B x^3.
\]
Comparison of the constant and linear coefficients shows
\[
 F(u+\lambda K)=0,\qquad
 T(u+\lambda K,u+\lambda K,v+\lambda J)=0.                 \tag{1}
\]
In particular the entire two-dimensional space spanned by \(u,K\) has zero cube form; all mixed trilinear products of vectors in that space vanish.

Assume \(k<M\); thus \(K_1\ne0\). Since the outer entries of \(K\) have valuation greater than \(k\) and \(F(K)=0\), \(K_2\) has valuation \(k\) too (otherwise there is a unique least-valuation cube). Put \(\lambda=-u_1/K_1\), \(Y=u+\lambda K\), \(Z=v+\lambda J\). Then \(Y\ne0,\ Y_1=0\). Its four outer coordinates cannot all vanish, since \(T(K,K,Y)=0\) would force \(Y_2=0\). Multiply \(Y\) by a power of 3 to get \(Y'\) with 3-integral outer entries, at least one a unit. The identities \(T(u,u,Y')=T(K,K,Y')=0\) give
\[
 \nu(Y'_2)\ge 2r,\qquad \nu(Y'_2)\ge2(M-k),
\]
because \(u_2\) is a unit and \(K_2\) has valuation \(k\). If either right side is infinite, \(Y'_2=0\). In any event the second coordinate is divisible by 9, the first is zero, and \(F(Y')=0\). A 3-integral rational cube is congruent modulo 9 to the signed representative of its residue modulo 3. Thus the four outer signed residues sum to zero as an integer, and their positive unit count is two or four.

The four outer entries of \(Z\) are congruent to 1 modulo 3 because \(\nu(\lambda)=-k\) and the outer entries of \(J\) have valuation at least \(M>k\). Hence
\[
 \sum_{i\ge3} (Y'_i)^2 Z_i
\]
is a 3-adic unit. By (1) this is exactly \(-(Y'_2)^2 Z_2\). It follows that \(Y'_2\ne0\), \(s=\nu(Y'_2)\) is finite with the asserted bounds, and \(\nu(Z_2)=-2s<0\). As \(v_2\) is integral this forces \(J_2\ne0\), \(\nu(Z_2)=\nu(J_2)-k\), and the exact equation in part 1 follows. In particular \(k=0\) is impossible, since \(M\ge m\ge1\), \(r\ge1\), and \(J_2\) is integral. This argument is purely at the double-root parameter, not a generic tangent-space dimension count.

## 2. Finite simple roots are impossible

Suppose \(f\) has a simple root \(t_0\in\mathbb F_3\). Both \(a_1\) and \(a_2\) have simple reduction there. Hensel's lemma gives actual roots \(t_1,t_2\in\mathbb Z_3\) in that residue class of \(a_1,a_2\), respectively. The slope polynomial vector has no common root in any extension of \(\mathbb Q\): its gcd is 1, so a polynomial Bezout combination is 1. In particular at either Hensel root the full vector is nonzero and the moment identities hold.

The necessary part of the [A61 fixed-intercept criterion](fixed-intercept-exceptional-agent61.md), Section 2, applies to **any nonzero** 3-adic slope vector. If \(t_0=0\), both first indices must be the two unit-slope indices after primitive rescaling (the intercepts at these indices are zero modulo 3). If \(t_0=1\), index 2 is the unique negative-residue intercept, and must belong to the unit-slope pair. If \(t_0=-1\), the same is true of index 1. In the first case specialize at \(t_1\), in the second at \(t_2\), in the third at \(t_1\). The forced coordinate is identically zero at that specialization, a contradiction. This is stronger than testing the three integer residues: it uses the exact roots in the complete field. Together with part 1, it forces \(f\) constant for degree two.

## 3. Exact norm/product residue system and quadratic collapse

The Gauss gate gives \(\sum c_i=0\) and
\[
 \sum c_i^2=-f^2 L .
\]
There is a further coefficientwise condition. Divide the pair cube identity
\[
 a_1^3+a_2^3=(a_1+a_2)((a_1+a_2)^2-3a_1a_2)
\]
and the whole slope cube sum by \(3^{3m+1}\). If \(C_i=a_i/3^m\) for the four outer indices, their first elementary symmetric function is divisible by 3. Newton's identity
\(\sum C_i^3=e_1^3-3e_1e_2+3e_3\) shows that \(\sum C_i^3/3\) reduces to \(e_3(c)\). The pair term reduces to \(f^2 S\). Thus \(e_3(c)=-f^2 S\).

In \(\mathbb F_3[t]\) define three new coordinates
\[
 p=c_3+c_4,\quad q=c_3+c_5,\quad w=c_4+c_5.
\]
This linear change is invertible on the sum-zero four-coordinate hyperplane (the three-by-three determinant is \(-2\)). The exact identities on that hyperplane are
\[
 \sum c_i^2=p^2+q^2+w^2,\qquad e_3(c)=-pqw.
\]
Therefore
\[
 \boxed{p^2+q^2+w^2=-f^2L,\qquad pqw=f^2S.}             \tag{2}
\]
Here \(\deg p,q,w,S\le d\), \(\deg L\le1\).

For \(d=2\), \(f\) is constant. The coefficient of \(t^4\) in the norm and of \(t^6\) in the product must both vanish. In \(\mathbb F_3\), three squares can sum to zero only when all three entries vanish or all three are nonzero. The zero product rules out the latter, so all three quadratic coefficients vanish. Now the coefficients of \(t^2\) in the norm and \(t^3\) in the product give the identical conclusion for the linear coefficients. Hence \(p,q,w\), and therefore all \(c_i\), are constant. They are not all zero by the definition of \(m\). Equation (2) forces \(L,S\) constant as well, proving part 3's valuations. In this case \(M\ge m+1\), \(\nu(J_2)\ge1\). If \(m\le4\) and \(k<m+1\), then \(k<M\) and part 1 implies \(k\ge4r+\nu(J_2)\ge5\), impossible. Thus \(k\ge m+1\); the bound on \(K_1+K_2\) gives the same for \(K_2\).

## 4. Degree-three residue alternatives

Let \(d=3\). By Sections 1–2, \(f\) is either constant, a constant multiple of a square of a linear polynomial, or an irreducible quadratic over \(\mathbb F_3\).

* If \(f\) is constant, let \(h=\max(\deg p,\deg q,\deg w)\). If \(h\ge1\), the leading norm coefficient in degree \(2h\) must vanish, so all three polynomials have degree \(h\) and nonzero leading coefficients. The product has degree \(3h\le3\), hence \(h=1\). Thus either the outer reductions are all constant, or \(p,q,w\) are all affine with nonzero linear coefficients. In the latter case \(L\) may be affine and the leading outer vector is (up to permutation and common sign) \((1,1,1,0)\), as follows from the inverse coordinate change and three nonzero leading coefficients.
* If \(f=\gamma\ell^2\), with linear \(\ell\), (2) modulo \(\ell\) gives zero norm and product, hence \(\ell\) divides all three. Dividing by \(\ell\) leaves norm divisible by \(\ell^2\) and product divisible by \(\ell\). The same argument again shows that \(f\) divides all three.
* If \(f\) is irreducible quadratic and divides all three, or in the preceding square case, divide (2) by \(f^2\). The quotient triple has degree at most one, norm affine, and product whose degree is at most one if nonzero (since \(f\) times that product is \(S\)). A nonzero leading coefficient would force all three leading coefficients nonzero by the norm, giving product degree three. Thus the quotient triple is constant. All four \(c_i\) are constant multiples of \(f\), \(L\) is constant, and \(S\) is a constant multiple of \(f\).
* Finally, if \(f\) is irreducible and does not divide all three, exactly one polynomial is divisible by \(f\). Indeed \(f\) divides the product, and if it divides two, the norm forces divisibility of the third. The exceptional factor must be divisible by \(f^2\) (including the identically zero case); degree at most three makes it identically zero. Say \(p=0\), with \(q,w\) nondivisible by \(f\). Then \(S=0\) and \(q^2+w^2=-Lf^2\). Since \(-1\) is not a square in \(\mathbb F_3\), the degree of the left side is twice the maximum of the two degrees, so \(L\) is a nonzero constant and that maximum is two. Over \(\mathbb F_9\) take \(\iota^2=-1\), and write the two roots of \(f\) as \(\alpha,\alpha^3\). The factors \(q+\iota w,q-\iota w\) cannot share either root (otherwise \(q,w\) both vanish there and \(f\) divides both). Their product is a nonzero constant times \(f^2\). Thus after interchanging conjugates,
\[
 q+\iota w=\beta(t-\alpha)^2,\quad
 q-\iota w=\beta^3(t-\alpha^3)^2,\qquad \beta\in\mathbb F_9^\times.
\]
These exhaust the degree-three residue possibilities; they are not claims of lifts.

## Evidence and next obligation

[QuadraticSlope25.lean](../sims/QuadraticSlope25.lean), exact locally checked Git blob 54008b6df7b3dc6243a7661364e0af9d1bbf650e, compiled under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eleven named axiom reports use only propext, Classical.choice, Quot.sound (or subsets). The finite residue identities, zero-sum coordinate injectivity, norm/product collapse, exact quadratic coefficient elimination, cube translation, tangent expansion, Newton identity and pair factorization are kernel checked. The coefficient-degree arguments, 3-adic tangent normalization, Hensel step, and polynomial UFD classification are handwritten. This is not a full formalization or independent verification.

The nonproportional degree-two conic now has constant first special-pair and outer scaled layers, not a nonconstant curve at either of those levels; any actual conic variation must be in higher digits. The valuation bound at the affine double root additionally restricts the first special leading coefficient. A useful next attack is the first nonconstant higher-digit projective layer or the exact common cubic divisor of the nonproportional quadratic pencil. The singular-cubic residual remains separate. No original solution count changes.
