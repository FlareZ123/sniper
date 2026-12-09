# Variable square-ratio construction: a coefficientwise mod-9 obstruction

Agent 100, issue #4269, 2026-12-09. Author-level partial theorem, independent review/priority pending. This is about [A91's explicit variable-square-ratio construction](quadratic-square-ratio-agent91.md), not arbitrary opposite-paired slopes or all possible nonlinear pair sums.

Consider the scalar polynomial identity
\[
 2h^3(s(t)^6-r(t)^6)+w(t)^3+v(t)^3=B+Dt,\qquad D\ne0
\]
where \(h\) is a nonzero rational constant and \(r,s,w,v\in\mathbb Q[t]\). Suppose there is a rational \(t_0\) at which all five parameters are 3-integral and \(B+Dt_0\equiv4\) or \(5\bmod9\). (In particular an integer-parameter specialization in A91's construction would qualify.)

**Theorem 1 (complete affine-square-root exclusion).** This is impossible if \(r,s\) have degrees at most one, with no degree bound on the other two cube polynomials \(w,v\), and no coefficient integrality or height assumption. The square ratio is allowed to vary genuinely; this is not the fixed negative-square-ratio osculating-conic theorem.

**Theorem 2 (all-degree residue reduction and degree-seven finite obstruction).** At an exceptional point translate the parameter to zero and choose any rational rescaling making \(r,s\) coefficientwise 3-integral. Then \(w,v\) are automatically coefficientwise 3-integral as well. After interchanging/sign changes, the reduction in \(\mathbb F_3[t]\) satisfies
\[
 \bar r(0)=\bar z(0)=0,\quad\bar s(0)=1,\qquad
 (1+\bar s^2-\bar r^2)(\bar z^2+\bar s^2-\bar r^2\bar s^2)=-(\bar r^2+1)^2, \quad z=w-v.
\]
Also the target step after rescaling is divisible by 9. If one of \(\bar r,\bar s\) is constant, both are constant. If their degrees are at most seven, they must both be constant, by the finite exact calculation in Section 4. In particular any nonconstant primitive reduction must have both square-root parameters moving and at least one of degree at least eight. No bound on \(\deg z\) is required.

Consequently any polynomial pair \(r,s\) of degrees at most seven is excluded whenever the minimum of \(\nu_3(c_i)/i\) over its nonzero nonconstant coefficients \(c_i\), taken after translating the exceptional specialization to zero, is an integer. The fractional-threshold cases in degrees 2–7 and arbitrary higher primitive degrees are not asserted excluded.

## 1. Normalization and coefficient integrality

At the specified point the signed cube residues show \(h\) is a 3-adic unit (otherwise the two remaining cubes have signed sum in \([-2,2]\)). Negating \(h,w,v\) negates the target, so we may assume residue 4. The only possible signed residue sum giving 4 is \(2+1+1\), where \(2\) comes from \(2h^3(s^6-r^6)\). Interchanging \(r,s\) and negating \(h\) preserves the expression, so normalize \(h\equiv1\bmod3\). Then \(r(0)\equiv0,\ s(0)\equiv\pm1,\ w(0)\equiv v(0)\equiv1\bmod3\) after translating \(t_0\) to zero. Negate \(s\) if needed. Put \(g=w+v,\ z=w-v\), so \(g(0)\equiv2,\ z(0)\equiv0\).

Any rational rescaling for which \(r,s\) are coefficientwise integral at 3 gives an integral polynomial \(w^3+v^3\) once we know the target polynomial is integral. Initially \(B\) is integral but its step need not be. Even in this case the *coefficients of degrees at least two* of \(w^3+v^3\) are integral. We now show \(w,v\) integral by exploiting the zero-parameter profiles and that the only potentially nonintegral coefficient of the cube sum is linear.

Let \(\nu\) denote the integer-valued Gauss valuation on \(\mathbb Q_3[t]\). Suppose \(\min(\nu(w),\nu(v))=-k<0\). Since both values at zero are units, the leading reduction of either rescaled polynomial with valuation \(-k\) has zero constant term. If their valuations differ, or if their leading reductions do not cancel, then the cube sum has valuation \(-3k\) and its normalized reduction is a nonzero cube with zero constant term. Such a polynomial has degree at least three, not a scalar times \(t\), contradicting that only the linear coefficient of the cube sum may be nonintegral.

Thus both valuations are \(-k\) and the leading reductions cancel. Write \(g=w+v\), so \(\nu(g)>-k\). Then
\[
 \nu(w^2-wv+v^2)=\nu(g^2-3wv)=1-2k
\]
because \(2\nu(g)\ge-2k+2\) and \(1+\nu(wv)=1-2k\). The leading reduction of the latter factor is a nonzero scalar times the square of a polynomial with zero constant term. Since \(g(0)\) is a unit, \(\nu(g)\le0\), hence \(\nu(w^3+v^3)=\nu(g)+1-2k<0\). The normalized reduction of this product has order at least two at zero, even if the normalized \(g\) has a nonzero constant. Again it cannot be a nonzero scalar times \(t\). This contradicts the integrality of all other coefficients. We conclude that both \(w,v\) are coefficientwise integral; the identity now also proves integrality of the target step.

This argument is over the ordinary integer-valued 3-adic Gauss valuation, not a ramified extension. It handles arbitrary rational denominators in \(w,v\) and does not assume the degree of the cube sum is six.

## 2. A fixed residue surface at the exceptional point

Reduce the scalar identity modulo 3 coefficientwise. The cube powers imply \(D=0\bmod3\), because a cube polynomial has only degrees divisible by three. With \(\bar f=\bar s^2-\bar r^2\), the constant target residue 1 gives \(2\bar f+\bar g=1\) by Frobenius injectivity; hence \(\bar g=1+\bar f\).

Multiply the identity by 4 and use \(4(w^3+v^3)=g^3+3gz^2\). Since \(h^3\equiv1\bmod9\), replace \(g\) by \(G=1+s^2-r^2\) in the cubic expression modulo 9. This replacement is valid coefficientwise: a change by a polynomial divisible by 3 changes the cube by a polynomial divisible by 9. The integral algebraic identity
\[
 8(s^6-r^6)+G^3+3Gz^2
   =1+3H+9(s^6-r^6),\qquad
 H=Gz^2+(s^2-r^2)(1+s^2)(1-r^2)
\]
therefore gives
\[
 \bar H=\overline{(4(B+Dt)-1)/3}=2+\ell t.
\]
All three first partial derivatives of \(H\) vanish at \((r,s,z)=(0,1,0)\) modulo 3. Equivalently, writing \(s=1+u\), the only linear term of \(H-2\) is \(6u\). Thus the coefficient of \(t\) of \(\bar H\) is zero, forcing \(\ell=0\) and \(9\mid D\) in the 3-adic integer ring. In particular the target progression cannot change its residue modulo 9.

Finally the exact polynomial identity
\[
 H+1=(r^2+1)^2+G(z^2+s^2-r^2s^2)-3r^2
\]
gives the claimed residue-surface equation. We now work entirely in \(\mathbb F_3[t]\), omitting bars. The polynomial \(G\) is nonzero since \(G(0)=2\).

## 3. Analytic exclusion of affine square-root parameters

If \(r\) is constant, its residue is zero, and \(G=1+s^2\) divides \(-1\), so \(s\) is constant. If \(s\) is constant, it equals 1, and \(G=2-r^2=-(r^2+1)\); the norm equation gives \(z^2=-r^2\). Since \(\mathbb F_3(t)\) contains no square root of \(-1\), both \(r,z\) are zero. Thus one constant forces the other constant for any degrees.

If both are affine and nonconstant, change the signs of \(t,r\) to get \(r=t,\ s=1+t\) over \(\mathbb F_3\). At \(t=-1\), \(G=0\) but \((r^2+1)^2=1\), impossible. This proves exclusion whenever at least one coefficient of the two affine square-root parameters is a unit after normalization. For rational affine \(r,s\), not both constant, rescale by an integral power of 3 to make their two direction coefficients integral with minimum valuation zero. Section 1 applies and their reduction is nonconstant, hence impossible. If \(r,s\) are both constant in characteristic zero, the target requires \(w^3+v^3\) nonconstant affine. But over the reals the degree of \((w+v)(w^2-wv+v^2)\), if nonzero, is \(\deg(w+v)+2\max(\deg w,\deg v)\); the leading coefficient of the second factor cannot cancel. It is never degree one. This completes Theorem 1.

## 4. Exact finite exclusion through degree seven

For \(d\le7\), enumerate \(r=\sum_{i=1}^d r_i t^i,\ s=1+\sum_{i=1}^d s_i t^i\), \(r_i,s_i\in\mathbb F_3\), excluding the single both-constant pair. The necessary norm equation allows no arbitrary search bound on \(z\): polynomial division by nonzero \(G\) must give an exact quotient \(Q=-(r^2+1)^2/G\), and then
\[
 z^2=Q-s^2+r^2s^2.
\]
A nonzero polynomial in \(\mathbb F_3[t]\) is a square precisely when it has even degree \(2n\), leading coefficient 1, and the uniquely determined monic square-root coefficients from degrees \(2n-1,\ldots,n\) square back to the full input. In the recursion each new coefficient is obtained by division by 2, which is invertible. Zero is also checked. This is exhaustive for every polynomial \(z\) regardless of its degree, and both square roots have the same zero/nonzero constant-term property.

The exact [C++ checker](../sims/square_ratio_residue100.cpp), compiled with g++ -O3 -std=c++17 and run at each degree, gave:

| Degree bound | Nonconstant pairs | Exact divisions | Polynomial squares | Exceptional solutions |
|---:|---:|---:|---:|---:|
|1|8|2|0|0|
|2|80|8|0|0|
|3|728|30|0|0|
|4|6560|88|0|0|
|5|59048|254|0|0|
|6|531440|752|0|0|
|7|4782968|2218|0|0|

The entire enumeration is over \(\mathbb F_3[t]\) with exact integer operations reduced modulo 3, not a rational coefficient search. Thus it proves the stated degree-seven residue exclusion conditional only on the already-proved reduction. The bound is on the reduced degree, so arbitrary higher original degrees are covered when their integral reduction has degree at most seven and is nonconstant. With an integer minimum valuation-to-degree ratio \(\rho\), rescaling by \(3^{-\rho}\) yields such a nonconstant primitive reduction for original degrees at most seven, as claimed. If \(\rho\) is fractional there may be no rational power-of-3 rescaling with a nonconstant integral reduction; this argument deliberately does not resolve that case.

## Evidence and scope

[SquareRatioResidue100.lean](../sims/SquareRatioResidue100.lean) checks six exact algebra/residue declarations (two identities, linear-term vanishing, constant-s identity, the common-slope residue contradiction and finite anisotropy). Lean 4.36.0-rc2 passes with only standard axioms or none. The 3-adic coefficient and polynomial arguments are handwritten; the degree-seven census is an executable finite check, not a kernel-checked universal theorem. No assertion concerning nonconstant \(h(t)\), general rational functions with poles, arbitrary-degree primitive reductions, or all fixed exceptional integers follows. No original problem count increase.
