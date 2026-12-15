# Parabolic-conic triple exclusion for shifted quartic pair identities (Agent 55)

**Author-level theorem, 2026-12-15; independent mathematical review and scoped novelty assessment requested.** This closes the parabolic-conic residual of the affine-plane construction strategy for #5404, not the unrestricted isolated-pair multiplicity question.

## Theorem

Let \(x_j(t),y_j(t)\in\mathbb Q[t]\) have degree at most two, and let \(f(X)=X^4-10X^2\). Suppose all \(f(x_j)+f(y_j)\) are the same nonconstant polynomial \(F\), and at one common real parameter \(t_0\) all argument squares exceed 5. There are at most two unordered pair classes under independent signs. This applies to every irreducible rational affine parabola with an affine-linear pair family, since rational affine coordinates put it in the form \(Y=X^2\). In fact if some class has just one quadratic argument (the other of degree at most one), there is only one class.

We use the affine-line uniqueness and Gaussian prime-5 anisotropy of [Agent 9's descent](affine-conic-descent-agent9.md), exact proof blob 104de4338c1c5cceaba2456465f0213b82661c08, Sections 1 and 3. Those results are author-level. The remaining arguments below are elementary.

## 1. Degree and a single quadratic argument

If all argument degrees are at most one, the preceding affine-line uniqueness applies. Otherwise \(F\) has degree eight: the top coefficient is a positive sum of rational fourth powers, so cancellation is impossible. In every class at least one argument has degree two.

Suppose \(x\) has degree two and \(y\) has degree at most one. For another pair \(u,v\) with quadratic leading coefficients \(a',b'\), the leading coefficient identity is \(a^4=(a')^4+(b')^4\), where \(a\ne0\) is the leading coefficient of \(x\). Fermat's elementary fourth-power theorem (no nonzero rational fourth powers summing to a fourth power) forces one of \(a',b'\) zero. After exchange and signs, \(u\) has the same leading coefficient as \(x\) and \(v\) has degree at most one. If \(x-u\) is nonzero, then

\[
 f(x)-f(u)=(x-u)(x+u)(x^2+u^2-10)
\]

has degree at least six, contradicting its equality to \(f(v)-f(y)\), of degree at most four. Thus \(u=x\), and the factorization of \(f(v)-f(y)\) implies \(v=\pm y\) or \(v^2+y^2=10\) identically. The latter is excluded at \(t_0\). This proves the claimed stronger case.

For the rest assume every argument has degree two.

## 2. At most one dependent-direction class

Write \(x=a t^2+b t+c,\ y=d t^2+e t+g\). Call the pair independent if \(ae-bd\ne0\). A dependent pair has \(x=\alpha \ell+\gamma,\ y=\beta \ell+\delta\), where \(\ell=A t^2+B t\), \(A\ne0\), and \(F=P(\ell)\) for a polynomial \(P\) of degree four with positive top coefficient. The ratio of coefficients of \(t^7,t^8\) in \(F\) is \(4B/A\). Consequently all dependent classes have the same direction \((A,B)\) up to nonzero rational scaling. They are rational affine-line pairs in a common nonconstant parameter \(\ell\). By Agent 9's line theorem and the common positivity, there is at most one dependent class. Hence it suffices to consider the case with an independent class.

## 3. Gaussian allocations

Homogenize each pair to degree two, \(X(T,Z)=Z^2x(T/Z),Y(T,Z)=Z^2y(T/Z)\), and let \(W=Z^2\). The three forms have no common projective root: at any such root \(Z=0\), and at least one leading quadratic coefficient is nonzero. Put

\[
 \mathcal A=(X^2-5W^2)+i(Y^2-5W^2),\qquad
 N=\mathcal A\bar{\mathcal A}=Z^8(F(T/Z)+50).
\]

Here \(N\) is nonzero. By the prime-5 anisotropy in Agent 9's Section 1 every irreducible factor of \(\mathcal A\) and its conjugate over \(\mathbb Q(i)\) has even degree. In a factorization of \(N\), a self-conjugate factor has its exponent in \(\mathcal A\) forced. For distinct conjugate factors of degree at least two and multiplicity \(m\) in \(N\), the allocation exponent has \(m+1\) choices. The sum of those multiplicities (one per conjugate pair) is at most two because \(N\) has degree eight. Thus at most four allocations are possible, up to a nonzero scalar. If \(N\) is a constant times a square over \(\mathbb Q(i)\), all multiplicities are even, and at most three allocations are possible.

## 4. No distinct ordered sign classes share an independent allocation

Take an independent class \(x,y\). If a second pair \(u,v\) shares the same projective Gaussian allocation, the shifted squares differ by a unit-modulus rational Gaussian scalar. At \(t_0\) both vectors of shifted squares lie strictly in the first quadrant. If the scalar is 1, the ordered sign classes coincide. Otherwise write the scalar \(c+is\), where \(c>0,\ s\ne0,\ c^2+s^2=1\). Then

\[
 u^2=c x^2-s y^2+5(1-c+s),\qquad
 v^2=s x^2+c y^2+5(1-c-s).
\]

Both constants on the right are nonzero since \(1-c<|s|\).

As \(x,y,1\) form a basis of polynomials of degree at most two, use \(x,y\) as affine coordinates for the image parabola. Its homogeneous projective quadratic equation has symmetric matrix \(Q\), with rank three; the upper left two-by-two block has rank one. This follows by an invertible affine change of coordinates from the standard parabola equation \(Y Z-X^2=0\). The map to that conic is surjective on a dense subset. Thus a quadratic identity on the conic differs from a scalar multiple of its equation only by zero: in standard coordinates substitution \((T^2,T,1)\) into a quadratic polynomial gives a five-dimensional image and a one-dimensional kernel generated by the conic equation.

Consequently the homogeneous rank-one square matrices for \(u,v\) in basis \((x,y,Z)\) have the forms

\[
 D_1+\lambda Q,\quad D_2+\mu Q,\qquad
 D_1=\operatorname{diag}(c,-s,5(1-c+s)),\quad
 D_2=\operatorname{diag}(s,c,5(1-c-s)).
\]

Both \(\lambda,\mu\) are nonzero, as \(D_j\) are nonsingular. Write the three off-diagonal entries of \(Q\) as \(B,D,E\), indexed \(xy,xZ,yZ\).

If precisely two are nonzero, a rank-one matrix cannot have that pattern: nonzero entries on two edges of the three coordinates force the third edge nonzero. If all three are nonzero, the diagonal entries of a rank-one matrix are determined by the off-diagonal entries, via \(M_{ii}=M_{ij}M_{ik}/M_{jk}\). The two matrices above are then scalar multiples of one another, forcing \(D_1,D_2\) proportional. Their first two diagonal entries have determinant \(c^2+s^2=1\), contradiction.

It remains to show that at least two off-diagonals of \(Q\) are nonzero. If \(B=0\), the rank-one upper block is diagonal, with one coefficient zero. Its quadratic term then depends only on one coordinate, and its nonzero linear term in the other coordinate must be present for rank three. Substitution of \(x(t),y(t)\), both quadratic with nonzero leading coefficients, into the equation produces a nonzero \(t^4\) coefficient, which cannot be canceled by the affine-linear terms. Therefore \(B\ne0\). If \(D=E=0\), the entire matrix has rank at most two, since the rank-one upper block is separate from the \(Z\) coordinate. Thus at least one of \(D,E\) is nonzero. This is precisely one of the two impossible patterns already considered. No nontrivial rotation exists.

This excludes sharing an allocation by a different ordered sign class even if the second pair is dependent.

## 5. Count unordered classes

Exchange maps \(\mathcal A\) to \(i\bar{\mathcal A}\). A self-conjugate allocation forces proportional shifted-square polynomials \(x^2-5=r(y^2-5)\) with \(r>0\) by evaluation at \(t_0\). If \(r\ne1\), then \((x-\sqrt r y)(x+\sqrt r y)=5(1-r)\) as real polynomials. Both factors would be constant, contradicting nonconstancy. Thus \(r=1\), giving the diagonal class \(x=\pm y\). There is at most one such class, since its norm is \(2(x^2-5)^2\) and strict positivity fixes the sign at \(t_0\). In that event \(N\) is a constant times a square.

Every nondiagonal class consumes two distinct allocations. Distinct independent classes cannot share either by Section 4, and no dependent class can share an independent class's allocation. There is at most one dependent class by Section 2. Four allocations therefore allow at most two classes without a diagonal; with a diagonal, at most three allocations are possible, allowing at most one further class. This proves the theorem.

## Scope

Together with the parallel centered-conic closures of Agents 9 and 55 (the centered theorem needs odd integral admissibility), and [A55 plane-curve convex rigidity](affine-plane-convex-agent55.md), the result leaves only irreducible **plane cubics** among irreducible rational plane-curve affine-linear triple constructions with nonconstant common level at an admissible common point. It also excludes all three-pair identities in rational quadratic polynomials with common strict positivity. None of these structural restrictions proves a bound for unrestricted isolated levels, and no original-solution count changes.

[Five scalar Lean identities](../sims/ParabolicQuartic55.lean) check the degree-factorization and rank-one matrix arithmetic locally with Lean 4.36.0-rc2, strict kernel flags. They are not an end-to-end formalization of this proof.
