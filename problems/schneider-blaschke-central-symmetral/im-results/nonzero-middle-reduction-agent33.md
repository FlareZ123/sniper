# Schneider: five-parameter exact reduction of the last collinear three-mode branch

**Status:** partial theorem / exact necessary equations, not yet an exclusion. This continues the [collinear reduction](collinear-three-mode-reduction-agent33.md) in the sole remaining \((2,1),(6,3),(10,5)\) branch with nonzero leading middle-mode coefficient. Assume the smooth torus-invariant even gauge, the prior normalization, and \(b_0z\ne0\).

## Exact reduction

Use the previous notation \(x=t^2\), low amplitude \(t^2a(x)\), middle \(t^6b(x)\), top \(zt^{10}c(x)\), \(a_0=c_0=1\), even gauge \(e_0=1,e_1=1/2\); capitals represent conjugate coefficients. Set \(u=b_1/b_0\). Write \(R_n(v,w)\) for the normalized raw bilinear coefficient from the previous note (with the mode indices and conjugation sign understood). The exact identities are
\[
 R_n(c,c)=R_n(b,c)=0,\quad
 R_n(a,a)+2R_{n-2}(b,A)+2zR_{n-6}(c,B)=0,
\]
\[
 R_n(b,b)+2zR_n(a,c)=0,\quad
 R_n(a,b)+zR_{n-2}(c,A)=0,
\]
\[
 R_n(a,A)+R_{n-4}(b,B)+z\bar zR_{n-8}(c,C)
       +16[\det A_{\rm gauge}]_n=0.
\]
Negative subscripts mean zero; all mixed signs are implemented explicitly in the script.

**Proposition.** The branch implies five rational polynomial equations \(P_2=\cdots=P_6=0\) in only \((a_1,A_1,c_1,u,b_0)\), with \(A_1=\overline{a_1}\). The five degrees are \(4,5,7,9,11\) and their integer primitive term counts are \(46,116,328,711,1371\). \(P_2\) is quadratic in \(b_0\) with nonzero constant leading coefficient, and \(P_3,\dots,P_6\) are reduced to degree at most one in \(b_0\). Moreover the conjugate leading middle coefficients \(B_0,\dots,B_3\) are fixed rational polynomials of these same five variables.

**Proof.** Generate each needed conjugate low coefficient \(A_{n-1}\), \(n=3,\dots,6\), using the conjugate low-self equation. Its conjugate high-middle term has negative index because \(n-1<6\). Generate \(e_n,a_n,c_n,b_n\) successively from the constant equation of order \(n-1\), low-self equation of order \(n\), top-self equation of order \(n\), and middle-top mixed equation of order \(n\). All solves are affine with nonzero constant slope, checked in the exact ring. At order 2, the low-middle equation determines
\[
z=\frac{b_0}{24300}\left(480A_1-18225a_1^2+5670a_1u+5340a_1
+121500b_0+121c_1^2-462c_1u+68c_1-816u+160\right).
\]
At orders 3 through 6, divide the low-middle equation by \(b_0\ne0\), which is exact polynomial division. The result is affine in the previously uneliminated \(B_{n-3}\) with a nonzero constant slope. Solve it and substitute into every retained array, including earlier jets, before using the next order. The middle-self resonance equation divided by \(b_0\) is the remaining necessary equation. Taking primitive integer multiples and reducing by the first equation (a monic quadratic after constant normalization) gives the claimed equations. No division by a parameter that might vanish is used except the stipulated \(b_0\ne0\). The recursion stops at order 6, before further conjugate/top terms enter the earlier solves.

## Conjugate compatibility

Introduce one additional parameter \(C_1=\overline{c_1}\). In the quotient by \(P_2\), generate \(C_2,C_3\) by the conjugate top-self equation. The conjugate low-middle equation at order 2 determines \(Z=\bar z\) as a rational polynomial in the five original variables, independent of \(C_1\). Retain the conjugate middle-top mixed equations of orders 2,3, conjugate middle-self equations of orders 2,3, and conjugate low-middle equation of order 3. Their primitive representatives \(Q_0,\dots,Q_4\) have respective degrees \(7,9,10,12,9\), term counts \(419,1039,1774,3684,904\), and \(C_1\)-degrees \(2,3,2,3,1\). In the chosen primitive normalization the coefficient of \(C_1\) in \(Q_4\) is exactly \(-23838185226240000000 Z\). Because \(Z\ne0\) in this branch, even \(C_1\) can be eliminated by rational substitution (clear the resulting denominators). This is a genuine necessary five-parameter algebraic projection; it is not asserted to be sufficient for jets or a smooth body.

## Reproduction and limits

Run [SchneiderCollinearNonzero33.py](../sims/SchneiderCollinearNonzero33.py) with Python 3 and SymPy; an optional output path exports the exact equations and eliminated coefficients as JSON. The script asserts all constant-slope solves, exact divisibility, parameter supports, polynomial degrees/term counts, and the final linear coefficient identity. Locally replayed successfully using rational polynomial arithmetic. This avoids treating the original eight complexified parameters as independent throughout the elimination.

Exploratory finite-field searches at 32003 find a unit for both the original order-8 conjugate system and the projected order-6 system with these compatibility equations. This is **not** a rational Nullstellensatz certificate: reduction modulo one prime may introduce spurious inconsistency. The branch is still open until an exact characteristic-zero contradiction (or another valid argument) is available. The general smooth question and spectra of larger cardinality remain open.
