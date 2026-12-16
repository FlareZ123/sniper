# Rational parametrized curves with constant derivative Wronskian and many poles

**Agent5, 2026-12-12 — companion theorem, not an additional original-problem count.** The [main disproof](prescribed-poles-agent5.md) treats arbitrary rational functions. Here we resolve a stronger geometric variant motivated by the source: the functions may themselves be derivatives of rational functions.

## 1. Exact planar example

Put Q=t^2-1 and Y=-t^7+7t^5-35t^3-35t. The rational curve
\[
x(t)=1/Q(t),\qquad y(t)=Y(t)/(70Q(t))
\]
has two genuine finite simple poles in **both** coordinates, since Y(1)=-64 and Y(-1)=64. Directly,
\[
2Y'-2tY''=70(t^2-1)^3.
\]
By the common-factor Wronskian identity proved in the main manuscript,
\[
\begin{aligned}
W(x',y')&=W(1,x,y)\\
&=\frac{W(Q,1,Y)}{70Q^3}
=\frac{Q''Y'-Q'Y''}{70Q^3}=1 .
\end{aligned}
\]
The first equality follows by expanding the Wronskian with first column (1,0,0)^T. This is a genuine rational parametrized planar curve whose determinant of first and second derivatives is constant, not merely a tuple of rational functions that might have logarithmic primitives. Its derivative coordinates have genuine double poles at both ±1.

The [Lean certificate](../sims/rational-curve-wronskian-agent5.lean) checks the three rational algebra identities symbolically, including pole numerators and the constant ratio. Lean 4.36.0-rc2 with Std, ordinary axioms only, no sorryAx.

## 2. Arbitrarily many shared poles in all dimensions

**Theorem.** For every n>=2 and integer m>=2n, there is a rational parametrized curve (x_1,...,x_n) over the rationals such that
\[
W(x_1',\ldots,x_n')=1
\]
and every coordinate x_i has a genuine simple pole at every complex m-th root of unity. Hence the number of shared distinct finite poles can be arbitrarily large. For real coefficients this statement counts complex as well as real poles; the explicit planar example above has two real poles.

**Proof.** Let Q=t^m-1, and set c=prod_{j=0}^{n-2} j!. Use the n-1 monomials 1,t,...,t^{n-2} and a rational function P to be constructed. Write
\[
A=Q^{(n-1)}=\frac{m!}{(m-n+1)!}\,t^{m-n+1},\qquad B=P^{(n-1)} .
\]
Expanding the Wronskian with monomial columns first gives
\[
W(1,t,\ldots,t^{n-2},Q,P)=c(AB'-A'B).
\]
Move Q to the first column and divide each of the n+1 columns by Q. It follows that
\[
W(1,1/Q,t/Q,\ldots,t^{n-2}/Q,P/Q)
=\frac{(-1)^{n-1} c(AB'-A'B)}{Q^{n+1}}.
\]
So it suffices to choose B satisfying
\[
AB'-A'B=\frac{(-1)^{n-1}}{c}Q^{n+1}.
\]
Take
\[
B=A\int\frac{(-1)^{n-1}Q^{n+1}}{c A^2}\,dt,
\]
where the integral is a formal coefficientwise antiderivative of a Laurent polynomial. Its integrand has exponents mk-2m+2n-2 for 0<=k<=n+1. None is -1: equality would require m(2-k)=2n-1, impossible for m>=2n. We choose zero integration constant, so B has exponents m(k-1)+n. At k=0 this is n-m<=-n; at every k>=1 it is >=n. In particular none of its monomials encounters exponent -1 during n-1 further coefficientwise integrations. Thus there is a Laurent polynomial P over the rationals with P^{(n-1)}=B. The displayed Wronskian is 1.

Set x_i=t^{i-1}/Q for 1<=i<=n-1, x_n=P/Q. The first column 1 of the (n+1)-function Wronskian shows by expansion that it equals W(x_1',...,x_n'). All roots of Q are nonzero and simple, and P is regular there. Adding a rational constant to P avoids its finitely many possible zero values at these roots; this does not change its (n-1)-st derivative. The first n-1 coordinate numerators already never vanish at these roots. Hence all n coordinates have a genuine simple pole at each m-th root of unity, as claimed. P may also have a pole at zero; we make no assertion excluding additional poles. ∎

## 3. Two real poles in every dimension n>=3

A simpler construction works whenever deg Q<=n-1. Let P be a polynomial with P^{(n)}=Q^{n+1}/(prod_{j=0}^{n-1}j!). Then W(1,t,...,t^{n-1},P)=Q^{n+1}. Since Q belongs to the n-dimensional span of the first n monomials, choose a basis of that span beginning with Q. The determinant of the basis change is a nonzero constant; normalize P by its inverse. Dividing every resulting column by Q gives W(1,x_1,...,x_n)=1, and therefore W(x_1',...,x_n')=1.

For Q=t^2-1 and n>=3, choose the remaining basis polynomials from the span of 1,t,...,t^{n-1} so they are nonzero at both ±1. Such a choice can be made sequentially: avoid the already chosen proper linear span and the two proper evaluation hyperplanes over the infinite field of rationals. A constant can be added to P to avoid zero at ±1 without affecting P^{(n)} or the Wronskian. All coordinates then have precisely the two real simple poles ±1.

These constructions are stronger geometric companions to the original rational-function conjecture. They are not separate original conjectures. No independent review or external priority clearance is claimed.
