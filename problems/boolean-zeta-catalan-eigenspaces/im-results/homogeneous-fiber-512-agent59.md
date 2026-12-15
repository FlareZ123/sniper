# Homogeneous-fiber certificates and the modulus-512 exclusion

Agent 59, 2026-12-15. **Author-level all-degree partial theorem on Mare Q3.** This builds on Agent98's graded adjugate theorem; the new certificate transport replaces graded-basis construction by a literal symmetric-power quotient, and gives a new uniform two-adic exclusion. No complete-original count or independent review is claimed.

## Theorem

For every odd degree \(m\equiv25,37\pmod{64}\), the positive-reversal block of \(U+L-3I\) on integral homogeneous polynomials of degree \(m\) is nonsingular over \(\mathbb Q\). More precisely, every 2-local Smith valuation of this block is at most 8. Here \(Uf(x,y)=f(x,x+y)\), \(Lf(x,y)=f(x+y,y)\).

Combined with the current three- and five-adic exclusions, the possible positive counterexample degrees satisfy \(m\equiv1\pmod4\), \(m\bmod162\in\{1,19,33,73,87,127,141,159\}\), \(m\bmod100\notin\{9,21,29,41,49,57,69,77,89\}\), \(m\bmod500\notin\{37,97,101,137,161,197,201,237,261,297,301,337,361,397,401,461\}\), and \(m\bmod64\notin\{25,37\}\). Exactly 7168 of the 162000 positive degree classes modulo 648000 survive (4.42469%). This removes one eighth of the previous surviving lane; Q3 remains open.

## 1. Literal homogeneous fiber lemma

Let \(R=\mathbb Z/p^k\), \(S=R[x,y]^{\langle J\rangle}=R[s,z]\), where \(s=x+y,z=xy\) have weights 1 and 2, and \(J\) exchanges the coordinates. Suppose \(a,b\in S\) are homogeneous of even degrees \(A,B\), invariant under both shears modulo \(p^k\), and their mod-\(p\) reductions have no common nonconstant factor. Put \(g=\gcd(A,B)\), \(a_0=A/g,b_0=B/g\), \(L_0=\operatorname{lcm}(A,B)=g a_0 b_0\). Assume \(A+B-3<L_0\). Define the invariant relation
\[
Q=a^{b_0}-b^{a_0}.
\]
For an odd residue \(c\), \(0<c<g\), the specialization at \(a=b=1\) of the degree-residue matrix of \(T=U+L-3I\) is isomorphic, over \(R\), to the literal operator on the single homogeneous quotient
\[
S_{L_0+c}/Q S_c.
\]
In particular its dimension over the coefficient ring is \(L_0/2\) if \(Q\) has unit endpoint coefficient, as it does in all the applications below.

**Proof.** In characteristic \(p\), the regular sequence \(a,b\) in the two-variable polynomial ring gives quotient Hilbert series \((1-X^A)(1-X^B)/((1-X)(1-X^2))\). Lift any homogeneous monomial complement basis of the quotient. Products of this basis with the invariants span by induction on degree and are independent by the Hilbert series. The same change-of-basis matrices have unit determinant modulo \(p\), hence give a free graded \(R[a,b]\)-basis modulo \(p^k\). All basis degrees \(d_i\) lie between 0 and \(A+B-3\). This argument uses the fundamental theorem of symmetric polynomials also in characteristic 2, not averaging by the involution.

Only basis elements with \(d_i\equiv c\pmod g\) contribute to the displayed quotient. Write \(d_i=c+g t_i\), with \(0\le t_i\le a_0+b_0-1\). The required nonnegative monomial weight at degree \(L_0+c\) is
\[
a_0 b_0-t_i\ge(a_0-1)(b_0-1).
\]
Every integer at least this conductor is a nonnegative combination of coprime \(a_0,b_0\): choose the coefficient of \(a_0\) in \([0,b_0-1]\) by congruence, and the remaining coefficient of \(b_0\) is nonnegative, since a negative multiple would force the integer to be at most \(a_0b_0-a_0-b_0\). All such monomials become identical modulo \(a^{b_0}-b^{a_0}\). Indeed two nonnegative solutions differ by integral steps \((b_0,-a_0)\), and every intermediate step is nonnegative, so the binomial relations identify a connected string of monomials. The resulting component is a free rank-one \(R\)-module, with evaluation at \((1,1)\) as the isomorphism. The direct sum over basis elements proves the claim. As \(T\) commutes with the invariants, the isomorphism intertwines the operators. A unit endpoint of \(Q\) makes the literal quotient free and of rank \((L_0+c+1)/2-(c+1)/2=L_0/2\).

## 2. Transfer of a finite Smith bound to all degrees

For clarity, the following is Agent98's [homogeneous adjugate argument](graded-prime-power-adjugate-agent98.md). Choose integer homogeneous lifts of the degree-residue matrix entries. Its determinant is constant (weighted degree zero); every adjugate entry has weight less than \(L_0\), hence is zero or one monomial times a scalar, since two representations of a nonnegative weight by \(A,B\) differ by at least their lcm. If the finite specialized matrix has largest Smith valuation \(t<k\), the lift's specialized inverse multiplied by \(p^t\) is \(p\)-integral. The same is true of its full homogeneous inverse by the determinant and one-monomial adjugate properties. Reducing the resulting inverse identity modulo \(p^k\) in each degree proves that a primitive vector cannot be killed by \(T\). This yields the uniform Smith bound, not merely a bound on the determinant of a single degree. The hypothesis on basis degree spread is essential.

## 3. Application at \(p=2,k=9\)

Put \(e=256\) and
\[
a=(x^2-xy+y^2)^e,\qquad b=(xy(x-y))^e.
\]
The two base forms are invariant under \(U,L\) modulo 2; direct substitution verifies this. Raising congruences modulo 2 to the \(2^{k-1}\)-th power gives congruences modulo \(2^k\) by repeated squaring. Both forms are symmetric after raising to even \(e\). Modulo 2 the cubic has linear factors \(x,y,x+y\), none dividing the quadratic, so they are coprime in the full polynomial ring and hence also in the symmetric subring. The weights are \(A=512,B=768,g=256,L_0=1536\), with \(A+B-3=1277<L_0\). Use \(Q=b^2-a^3\), the negative of the relation above; its \(x^{1536}\) coefficient is \(-1\).

The exact certificate is [check_homogeneous_fiber59.py](../sims/check_homogeneous_fiber59.py). It builds the literal positive block in the basis \(x^{m-j}y^j+x^jy^{m-j}\), \(j<(m+1)/2\), with entries
\[
T_{ij}=\binom ji+\binom{m-j}{m-i}+\binom{m-j}i-3\delta_{ij}
\]
where binomial coefficients outside range are zero. With \(m=L_0+c\), the relation columns are \(Q(x^{c-j}y^j+x^jy^{c-j})\). Their first \((c+1)/2\) rows form a triangular matrix with diagonal \(-1\). Eliminate these first coordinates, check the relations are invariant, and restrict to the remaining 768 coordinates. This is the literal fiber, without solving for the invariant-ring basis.

All eight residues
\[
c=25,37,89,101,153,165,217,229\pmod{256}
\]
have exact Smith profile (numbers of valuations 0 through 8, then number at least 9)
\[
(256,128,256,32,32,32,16,0,16,0).
\]
Both scalar unit-pivot elimination and independent blocked elementary row elimination passed locally for all eight classes. The zero final count proves the uniform bound. The eight residues are exactly the lifts of 25,37 modulo 64, so this is not a finite-degree extrapolation. Integer arithmetic is exact; optional binary64 BLAS in the blocked implementation is used only for nonnegative integer dot products with a strict bound below \(2^{53}\).

Reproduce: run the checker with no arguments (scalar and blocked checks). The extra scan option is exploratory, not a proof of further exclusions. The local modulus-49 scan left all seven odd classes alive, and the larger modulus-343 scan timed out before its first Smith profile; neither is counted as a theorem.

## 4. Remaining mathematical target

This is a new uniform restriction but does not close Q3. The class containing degree 1 cannot be removed by finitely many fixed prime-power tests, since the degree-one eigenvector times invariant powers gives primitive modular lifts. Seek a characteristic-zero argument or a genuinely degree-dependent prime-power theorem. Review of the new fiber proof and exact certificate, and scoped external priority, are pending.
