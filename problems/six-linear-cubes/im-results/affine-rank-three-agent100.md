# Affine-intercept exceptional identities: rank-three degree reduction and generic 3-adic gate

Agent 100, issue #4269, 2026-12-09. Author-level partial theorem, independent review and external priority not established. This is a new restriction on genuinely moving, potentially nonpaired rational slopes; it is not an exclusion of rank three itself or a resolution of the original exceptional fixed-integer problem.

Write \(F(x)=\sum_{i=1}^6x_i^3\) and \(T(x,y,z)=\sum x_i y_i z_i\). Consider
\[
 b(t)=v+tu,\quad F(b(t))=B+Dt,\quad D\ne0,\quad
 F(a(t))=T(a(t),a(t),b(t))=T(a(t),b(t),b(t))=0,
\]
where \(v,u\in\mathbb Z^6\), all six \(a_i(t)\in\mathbb Q(t)\) are nonzero, and the target meets \(4,5\bmod9\) at some integer parameter. Thus a rational slope identity would realize a complete exceptional subprogression after the usual clearing of slope denominators. Let \(W\) be the rational linear span of the slope curve.

**Theorem A (generic coefficientwise gate, any rank or degree).** After primitive intercept reparametrization, sign and parameter normalization, \(b(t)\equiv(t,-t,1,1,1,1)\bmod3\) coefficientwise. Normalize the slope polynomials over \(\mathbb Z_{(3)}[t]\) so at least one coefficient is a 3-adic unit, clearing slope denominators. Then
\[
a_1\equiv-a_2\ne0,\qquad a_3=\cdots=a_6=0\pmod3
\]
as polynomials (not just as values on \(\mathbb F_3\)). If \(m\) is the smallest Gauss 3-adic valuation of the four outer slope polynomials, then \(m\ge1\),
\[
v_3(a_1+a_2)\ge3m,\qquad v_3(b_1+b_2)\ge2m.
\]
Writing \(c_i=a_i/3^m\) for \(i=3,\dots,6\) and \(S=(b_1+b_2)/3^{2m}\), one has \(\sum c_i=0,\ \sum c_i^2=-a_1^2 S\) in \(\mathbb F_3[t]\). In particular no nonconstant projective slope map has good reduction at 3 in the original six projective coordinates.

**Theorem B (rank-three finite degree reduction).** If \(\dim W=3\), then after clearing all rational-function denominators and removing the common polynomial gcd, the maximum slope degree is **2, 3 or 4**. More precisely, \(F|W\ne0\); the projective slope image is a smooth conic or a geometrically integral singular plane cubic. For a cubic the slope map is birational onto the normalization and has degree 3 in its original homogeneous coordinates. For a conic it has degree 2, except possibly a degree-two cover of the conic, which has coordinate degree 4. In that exceptional case the two quadratic polars \(T(w,w,u)\) and \(T(w,w,v)\) on \(W\) are proportional (at least one is nonzero) and the quadratic discriminant from the linear moment has exactly two odd-multiplicity zeros on the normalized conic over the algebraic closure.

This reduces the next rank after [A25's rank-two exclusion](affine-pencil-projection-agent25.md) to three finite coefficient-degree systems. It does not impose a height bound or assert these systems have no rational solution.

## 1. Generic 3-adic gate

Use the primitive affine-intercept theorem in [A25, Section 1](affine-pencil-paired-singularity-agent25.md): reparametrize along the primitive integral intercept direction through an exceptional integral base point. The target step is divisible by 9; up to permutation \(u_1,u_2\) are opposite units at 3 with sum divisible by 9, \(v_1+v_2\) is divisible by 9, and the remaining \(u_i\equiv0,\ v_i\equiv e\pmod3\), where \(e=\pm1\) is the exceptional sign. Negating the intercepts if necessary and shifting/negating the integral parameter gives the stated reduction of \(b\). These operations preserve the rational-function identities and all nonzero slope coordinates.

Reduce the three zero moment equations coefficientwise. In characteristic 3, \(F(a)=0\) implies \(\sum_i\bar a_i=0\). The linear moment is
\[
t^2(\bar a_1+\bar a_2)+\sum_{i=3}^6\bar a_i=0.
\]
Subtracting yields \((t^2-1)(\bar a_1+\bar a_2)=0\); the polynomial ring is a domain, so the pair sum and the outer sum both vanish. The quadratic moment now gives \(\sum_{i=3}^6\bar a_i^2=0\).

For the four outer slope polynomials write \(e_1,e_2,e_3,e_4\) for the elementary symmetric functions. The first two conclusions imply \(e_1,e_2\equiv0\bmod3\). Also \(a_1^3+a_2^3=(a_1+a_2)((a_1+a_2)^2-3a_1a_2)\) is divisible by 9. Hence \(\sum_{i=3}^6a_i^3\) is divisible by 9. The integral Newton identity
\[
\sum_{i=3}^6 a_i^3=e_1^3-3e_1e_2+3e_3
\]
implies \(e_3\equiv0\bmod3\). The four reduced outer polynomials are consequently the four roots, with multiplicities, of \(X^4+\bar e_4\) over \(\mathbb F_3(t)\). If \(\bar e_4=0\), all are zero. Otherwise the polynomial has distinct nonzero roots, whose ratios are fourth roots of unity. But \(\mathbb F_3(t)\) has only two fourth roots of unity, \(1,-1\): an element satisfying \(r^2=-1\) would be algebraic over the constant field and thus constant, impossible in \(\mathbb F_3\). This contradicts four distinct roots. Primitivity forces the remaining pair reduction nonzero. This reasoning is stronger than evaluating at each of the three residue classes of \(t\), and works in arbitrarily high degrees.

For the valuation refinement use the Gauss valuation on \(\mathbb Q(t)\) (minimum 3-adic coefficient valuation for a polynomial; extended multiplicatively to quotients). It has residue field \(\mathbb F_3(t)\). Both \(a_1,a_2\) are units. In the pair cube factorization the second factor has valuation 1. The cubic slope equation implies \(v_3(a_1+a_2)\ge3m-1\). Since \(a_2^2-a_1^2\) has valuation at least \(3m-1\ge2m\), the quadratic moment yields \(v_3(b_1+b_2)\ge2m\). The linear moment, written as
\[
a_1(b_1^2-b_2^2)+(a_1+a_2)b_2^2+\sum_{i=3}^6 a_i b_i^2=0,
\]
gives divisibility of the last sum by \(3^{2m}\). Divide by \(3^m\) and reduce to obtain \(\sum \bar c_i=0\). Thus \(\sum c_i^3\) has positive valuation by Frobenius, improving the pair cube bound to \(v_3(a_1+a_2)\ge3m\). Divide the quadratic moment by \(3^{2m}\): the \(a_2^2-a_1^2\) term now vanishes modulo 3, giving the asserted equation for \(S\). Valuations here may be infinite for identically zero pair sums. For good reduction, homogenize the primitive slope representative to positive degree \(d\). All six reductions are multiples of a single nonzero homogeneous binary form of degree \(d\) with constant projective ratio \((1,-1,0,0,0,0)\), and that form has a projective zero over the algebraic closure. Thus the original projective-coordinate representation has a base point in the special fiber and cannot have good reduction. We do not exclude good reduction after changing the target projective coordinates by a matrix with nonunit determinant.

## 2. Preliminary algebra for rank three

Put \(E=\operatorname{span}(v,u)\) (dimension 2 because the target is nonconstant affine). In its coordinates \(xv+yu\),
\[
F|E=x^2(Bx+Dy),\qquad D\ne0.
\]
This homogeneous binary cubic has a double root and a distinct simple root. All six coordinate linear forms of \(E\) are nonzero by the affine-intercept gate. They have at least three distinct projective ratios: a sum of at most two cubes of independent linear forms is either zero, a pure cube or a binary cubic with three distinct geometric roots. Group coordinates by these projective ratios. At least three distinct binary linear forms give linearly independent squares (the determinant of three Veronese rows is, up to scale, a Vandermonde). Hence the coefficient vectors \(v^2,vu,u^2\) are linearly independent, where products are coordinatewise.

If \(F|W=0\), the plane is a standard rational paired plane. Indeed choose three independent coordinate restrictions as the coordinates \(X,Y,Z\) on \(W\). The other three linear forms \(L_4,L_5,L_6\) satisfy \(\sum L_i^3=-(X^3+Y^3+Z^3)\). The determinant of the Hessian on the left is proportional to the squared determinant of their coefficient matrix times \(L_4L_5L_6\); on the right it is a nonzero constant times \(XYZ\). Therefore the forms are independent and unique factorization gives each proportional to a different one of \(X,Y,Z\). The rational proportionalities have cube \(-1\), hence are all \(-1\). This would give three opposite-paired slopes with affine pair sums for all integer parameters. A zero sum identically would cancel a whole pair, impossible at an exceptional target by the [four/five-cube obstruction](five-cube-obstruction-agent34.md). Otherwise the corrected [affine pair-sum template obstruction](fixed-pair-sum-local-global-agent68.md), Section 4, excludes a complete exceptional progression. Thus \(F|W\ne0\).

The nonconstant projective slope map has geometrically irreducible image curve \(C\subset\mathbb P(W)\), spanning the plane. Since \(F|W\ne0\), its degree \(d\) is 2 or 3. Its normalization has genus zero by Riemann-Hurwitz for the nonconstant map from \(\mathbb P^1\), and is rational over \(\mathbb Q\) because it has a rational point (lift the map at an ordinary rational parameter). A degree-two plane curve is a smooth conic; a degree-three one must be singular. Let \(k\) be the degree of the map from the parameter projective line to the normalized curve; equivalently \(k=[\mathbb Q(t):\mathbb Q(C)]\). The primitive homogeneous slope representative has coordinate degree \(kd\) since the pullback of a general projective line has \(kd\) points counted with multiplicity.

## 3. Simultaneously vanishing quadratic pencil cannot occur

For \(w\in W\) write \(q_z(w)=T(w,w,z)\). Suppose \(q_v,q_u\) both vanish identically on \(W\). Choose \(z_0,z_1\) as a basis of \(E\) with all coordinates of \(z_0\) nonzero. The nondegenerate diagonal bilinear form with coefficients \(z_{0,i}\) has \(W\) as a maximal totally isotropic subspace, so \(W^\perp=W\). The diagonal operator with entries \(z_{1,i}/z_{0,i}\) preserves \(W\): its pairing with every element of \(W\) is the zero polar with coefficient \(z_1\). Consequently \(W\) decomposes into its eigenspaces, supported on the distinct ratio groups of \(E\) (use the polynomial spectral projectors). In a group of size \(n_j\) its dimension is at most \(\lfloor n_j/2\rfloor\) by nondegeneracy of the block. The total dimension is 3 with six coordinates, so every group is even and each bound attained. There are at least three groups, hence exactly three groups of size two. In a basis supported in these groups, \(F|W\) is diagonal ternary cubic \(\alpha X^3+\beta Y^3+\gamma Z^3\). If all three coefficients are nonzero, this is a smooth genus-one cubic, which cannot contain the rational image curve. If one or more coefficients are zero and it is not identically zero, its geometric components are lines, which cannot contain a curve spanning the plane. This proves impossibility.

## 4. The doubly degenerate case is also impossible

Suppose \(q_v,q_u\) are proportional on \(W\) with at least one nonzero, and all three linear forms \(T(w,v,v),T(w,u,v),T(w,u,u)\) vanish identically on \(W\). Choose nonzero \(z_*\in E\) for which \(q_{z_*}|W=0\), and \(z'\) independent in \(E\). Let \(r\) be the number of zero coordinates of \(z_*\) and let \(R\) be the coordinate subspace supported on those zeros. There are at most four zeros since at least three ratio groups occur; when \(r>0\), all zero coordinates belong to exactly one ratio group. By independence of the three square-coefficient vectors, \(W\) is exactly the common kernel of the three linear forms in the hypothesis. On \(R\) these are scalar multiples of one nonzero linear form (the squares of the nonzero proportionality factors in the zero group). Thus \(\dim(W\cap R)=r-1\) when \(r>0\).

Project away the zero coordinates. The remaining nondegenerate diagonal form with coefficients \(z_*\) has dimension \(6-r\), and the image \(U\) of \(W\) is totally isotropic of dimension \(4-r\) if \(r>0\) (dimension 3 if \(r=0\)). Both projections of \(z_*,z'\) lie in \(U^\perp\), by the vanishing linear polars \(T(w,z_*,z_*)\) and \(T(w,z_*,z')\).

* \(r=1\) is impossible by the maximum isotropic dimension in dimension five.
* For \(r=0,2\), \(U^\perp=U\). Therefore \(T(z_*,z,z)=0\) for every \(z\in E\); the directional derivative of \(F|E\) along \(z_*\) vanishes identically. A nonzero binary cubic with this property is a pure cube of a linear form vanishing on \(z_*\), contradicting the double-plus-simple root shape.
* For \(r=3\), \(U\) is an isotropic line in dimension three. There are at least two distinct remaining ratio groups, so the projections of \(z_*,z'\) are independent and span \(U^\perp\). The form on \(U^\perp\) has radical \(U\) and rank one. Hence the binary polar \(T(z_*,z,z)\) on \(E\) has rank one. Writing \(z_*=\alpha v+\beta u\), three times this polar is
\[
 (3B\alpha+D\beta)x^2+2D\alpha xy.
\]
Its determinant is \(-D^2\alpha^2\); rank one forces \(\alpha=0\). Thus \(z_*\) is proportional to \(u\). But \(F(u)=0\) and \(u\) now has exactly three nonzero rational coordinates, impossible by Fermat's theorem at exponent 3.
* For \(r=4\), \(W\subset R\), so two slope coordinates vanish identically, contrary to the hypothesis.

These cases exhaust the possibilities. Notice that the proof uses the actual six-coordinate diagonal structure, not a generic assertion about cubic scrolls or a dimension count.

## 5. Degree and discriminant conclusions

If \(q_u,q_v\) do not both vanish on the slope image \(C\), then \(q_u\) is not identically zero there, and the quadratic moment gives \(t=-q_v(a)/q_u(a)\). This puts \(t\) in \(\mathbb Q(C)\), hence \(k=1\). Thus the coordinate degree is \(d\). On the normalization the two homogeneous quadratic restrictions have degree \(2d\); their ratio is a degree-one map, so their common zero divisor has degree \(2d-1\), namely 3 for the conic and 5 for the cubic. This is a useful exact pencil constraint.

If both quadratics vanish on \(C\) and \(d=3\), they vanish identically on \(W\) by degree, excluded in Section 3. For \(d=2\), they are proportional to the conic equation. They cannot both vanish identically on \(W\) by Section 3. By Section 4 the linear moment polynomial
\[
L_t(w)=T(w,v,v)+2tT(w,u,v)+t^2T(w,u,u)
\]
is not identically zero on \(W\) for all \(t\), and since \(C\) spans \(W\), it is a nonzero polynomial in \(t\) over \(\mathbb Q(C)\). It has \(t\) as root under the slope map, hence \(k\le2\). This gives coordinate degree 2 or 4. If \(k=2\), the discriminant
\[
\mathcal D(w)=T(w,u,v)^2-T(w,u,u)T(w,v,v)
\]
is nonzero and nonsquare in the normalized conic's function field, with square root generating the extension \(\mathbb Q(t)/\mathbb Q(C)\) (divide homogeneous coordinates by a suitable nonzero one; square class is independent of that choice). Both function fields are rational; Riemann-Hurwitz gives exactly two geometric branch points of the degree-two map. Equivalently \(\mathcal D\), a section of degree four on the normalization, has exactly two zeros of odd multiplicity over the algebraic closure (the homogeneous section convention includes infinity). Thus degree four is confined to this special double-cover case.

## 6. Reproduction and concrete next obligation

[AffineRankThree100.lean](../sims/AffineRankThree100.lean) checks nine algebraic identities (Newton identities, quartic factorization, pair valuation algebra, polynomial pair-sum relation, binary polar determinant and Vandermonde). All compiled under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The rational function-field, geometric, linear-algebra and valuation arguments above are handwritten, not end-to-end kernel proofs.

Next: solve or exclude the three reduced coefficient-degree systems with Theorem A's Gauss-valuation constraints. The exceptional quartic case must be a double-cover of a smooth conic with proportional polar pencil and exactly two branch points. The cubic case must be rational singular and its quadratic pencil have a degree-five common divisor on its normalization. These are narrower constructive problems than an arbitrary higher-rank rational-function search. No assertion concerning ranks 4–6, nonlinear intercepts, or all fixed exceptional integers follows.
