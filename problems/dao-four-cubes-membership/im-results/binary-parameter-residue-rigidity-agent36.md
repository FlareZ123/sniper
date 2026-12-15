# Binary-parameter quartic residue theorem by differential rigidity

Agent36, 15 December 2026. **Author-level proof of a restricted regime; independent review and scoped novelty pending.** This is a direct algebraic approach to the regular-triple residue problem (#6281), independent of the Kummer and log BMY exclusions. It allows arbitrary mixed third and fourth homogeneous forms, not just pure coordinate powers or separated-variable sums. The unrestricted unequal-degree assertion remains externally refuted; no original-solution count change.

## Theorem

Let \(S=\mathbb C[x,y,z]\), and let \(B,C\in\mathbb C[x,y]_q\) be coprime binary forms of common degree \(q\). Let \(A,D\in S_q\) be arbitrary, with \(B,C,A\) a regular sequence. For \(1\le q\le7\),
\[
 B^2 C^2 A^2 D^2\in (B^3,C^3,A^3,D^3).
\]
In fact for every \(E\in S_{q-3}\),
\[
 ED^3\in(B^3,C^3,A^3)\quad\Longrightarrow\quad ED^2\in(B,C,A). \tag{1}
\]
If \(A\) is a power of a linear form independent of \(x,y\), both assertions hold for every common degree \(q\). These statements are invariant under a simultaneous invertible linear change of coordinates.

The degree-seven result settles the entire quartic annihilator lemma of [the regular-triple reduction](../workplace/q7-regular-triple-residue-reduction-agent82.md) whenever two of the three parameters are binary in common coordinates, even if the remaining two factors are completely mixed and have arbitrary weighted basepoints.

## 1. Top-degree reduction and one-variable equation

The Artinian complete intersection \(S/(B^3,C^3,A^3)\) has socle degree \(9q-3\). Pairing its degree \(8q\) part against degree \(q-3\), and using the residue transformation law for cubing the three parameters, gives the original containment if (1) holds: for a quartic-degree analogue \(E\) annihilating \(D^3\), the obstruction functional is the top residue of \(ED^2\) in \(S/(B,C,A)\). This is exactly the homogeneous Gorenstein-duality argument of the linked reduction; for \(q<3\) the complementary degree is negative and containment is immediate.

Assume \(q\ge3\), \(E,D\ne0\), and write
\[
 ED^3=UB^3+VC^3+WA^3,\qquad U,V,W\in S_{q-3}.
\]
The only common projective zero of \(B,C\) is \([0:0:1]\), so regularity forces \(A(0,0,1)\ne0\); after constant scaling we may make \(A\) monic in \(z\) of degree \(q\). Set \(K=\mathbb C(x,y)\), and let primes temporarily denote \(\partial/\partial z\) over \(K\). Put \(P=UB^3+VC^3,\ F=ED^3,\ G=WA^3\). Thus
\[
 F=G+P,\qquad \deg_z P\le q-3 .
\]
If \(W=0\), then \(\deg_z ED^2\le\deg_z ED^3\le q-3\). If \(P=0\), the identity \(ED^3=WA^3\) implies \(A\mid ED^2\) over \(K[z]\) by root valuations: \(v(E)+2v(D)\ge\frac23(v(E)+3v(D))\ge2v(A)\). Division by the monic \(A\) descends to \(\mathbb C[x,y][z]\). In either case (1) follows. Indeed the binary quotient \(T=\mathbb C[x,y]/(B,C)\) has socle degree \(2q-2\), and \(S/(B,C,A)=T[z]/(A)\) is free over \(T\) on \(1,z,\dots,z^{q-1}\). In total degree \(3q-3\) only the coefficient of \(z^{q-1}\), of binary degree \(2q-2\), can survive.

## 2. A sharp Wronskian degree bound

Suppose \(P,W\ne0\). Write \(d=\deg_z D,\ u=\deg_z E,\ w=\deg_z W,\ p_0=\deg_z P\). Since \(\deg G=w+3q>p_0\),
\[
 u+3d=w+3q,\quad d\le q,\quad u,w,p_0\le q-3 .
\]
The Wronskian \(F'G-FG'\) is nonzero: its vanishing would make \(F/G\) constant in \(z\), but the leading-degree equality and lower-degree nonzero difference would force \(F/G=1\). Factor it as
\[
 F'G-FG'=A^2D^2 H,\quad
 H=(E'W-EW')DA+3EW(D'A-DA').
\]
On the other hand
\[
 F'G-FG'=P'G-PG'=A^2[(P'W-PW')A-3PW A'].
\]
Hence
\[
 0\le\deg_z H\le p_0+w+q-1-2d\le d-7.
\]
The last inequality substitutes \(w=u+3d-3q\) and \(p_0,u\le q-3\). Thus no case with \(P,W\ne0\) occurs for \(q\le6\). For \(q=7\) every bound is equality:
\[
 d=7,\quad u=w=p_0=4,\quad H\in K^\times.
\]
All leading \(z\)-coefficients of \(A,D,E,W\) are nonzero constants, since their \(z\)-degree equals their homogeneous degree.

## 3. Equality forces a rigid rational function

Work over an algebraic closure of \(K\). The identity
\[
 F'G-FG'=H A^2D^2
\]
forces \(F,G\) coprime. Indeed at any shared root the left side vanishes to order at least \(v(F)+v(G)-1\). If \(A,D\) both vanish to orders \(a,d_0\ge1\), this lower bound exceeds \(2a+2d_0\). If only \(A\) vanishes, a shared root requires \(E\) to vanish, giving lower bound at least \(3a>2a\); the case only \(D\) is symmetric. If neither vanishes, the common root of \(E,W\) has positive Wronskian order but the right side is a unit. These contradictions exclude all shared roots.

At a root of \(D\) of order \(d_0\ge1\) and of \(E\) of order \(e_0\ge0\), the coprimality gives exact Wronskian order \(3d_0+e_0-1=2d_0\). Consequently \(d_0=1,e_0=0\). Similarly \(A\) is reduced and disjoint from \(W\). All roots of \(E\) and \(W\) are simple, since the Wronskian has order zero there. Therefore the four polynomials \(A,D,E,W\) have distinct roots individually and mutually disjoint root sets. The function
\[
 \Phi=F/G
\]
has seven triple and four simple zeros, and seven triple and four simple poles. Its only other critical point is infinity, where it has value 1 and ramification index 21: \(P/G\) has order \(-21\) in \(z\). Indeed
\[
 \Phi_z=H D^2/(W^2A^4)
\]
has no other finite zeros. This description also follows from Riemann--Hurwitz, but no classification of Belyi maps is needed.

Now dehomogenize the binary variables by \(x=t,y=1\), so all coefficients lie in \(\mathbb C[t]\) and the function field is \(\mathbb C(t)\). Extend \(d/dt\) to its algebraic closure (uniquely in characteristic zero). Consider
\[
 \Psi(t,z)=\frac{\partial_t\Phi}{\partial_z\Phi}\in\mathbb C(t)(z).
\]
It has no finite pole. Near a moving triple zero \(z=\rho(t)\), differentiating with respect to \(t\) lowers the zero order by at most one, the same as the \(z\)-derivative. At a pole of order three or one, the \(t\)-derivative increases pole order by at most one, again the order of the \(z\)-derivative. At every remaining finite point the denominator is nonzero. These order statements hold in the Laurent expansion over the algebraic closure at \(z-\rho(t)\), because differentiating this parameter contributes \(-\rho'(t)\). At infinity \(\Phi=1+c(t)z^{-21}+O(z^{-22})\) with \(c(t)\ne0\), so the ratio grows at most linearly. Thus
\[
 \Psi=\alpha(t)z+\beta(t).
\]
At every root \(\rho\) of \(A,D,E,W\), comparison of the leading Laurent coefficient gives
\[
 \rho'=-(\alpha\rho+\beta).
\]
Let \(b(t)\) be the mean of the seven roots of \(A\), hence rational and of degree at most one in \(t\). Let \(s(t)\) be the difference of two distinct roots of \(A\); it is nonzero algebraic over \(\mathbb C(t)\). We have \(b'=-\alpha b-\beta\), \(s'=-\alpha s\). Consequently
\[
 ((\rho-b)/s)'=0
\]
for every root of all four polynomials. The constants of the algebraic closure of \(\mathbb C(t)\) are \(\mathbb C\): differentiating the monic minimal polynomial of an algebraic element with derivative zero gives a lower-degree polynomial vanishing at that element, hence every coefficient is constant. Thus every root has the form \(b+s c_i\) for a fixed complex constant \(c_i\).

Write the four polynomials using these constant root configurations. Their leading coefficients are constant, so \(A,D\) are \(s^7\) times fixed degree-seven polynomials evaluated at \((z-b)/s\), and \(E,W\) are \(s^4\) times fixed degree-four polynomials there (absorbing leading constants). Their difference \(P=ED^3-WA^3\) is therefore \(s^{25}P_*( (z-b)/s)\), with \(P_*\in\mathbb C[Z]\) of degree four. In particular its leading coefficient \(P_4(t)\) satisfies
\[
 P_4(t)=c_*s(t)^{21},\qquad c_*\in\mathbb C^\times. \tag{2}
\]

## 4. The scale is linear and the residue dies

For any automorphism of the algebraic closure over \(\mathbb C(t)\), (2) sends \(s\) to \(\zeta s\) with \(\zeta^{21}=1\). Since \(b\in\mathbb C(t)\), multiplication by \(\zeta\) preserves the four fixed root sets. If \(\zeta\) has order \(m>1\), then each such set is a union of nonzero orbits of size \(m\), plus at most the single point zero. Hence \(7,4\) each are congruent to 0 or 1 modulo \(m\). The only possible divisor \(m>1\) of 21 is then 3; but \(7\equiv1\bmod3\) forces zero in both seven-element root sets, contradicting their disjointness. Thus every automorphism fixes \(s\). By separability \(s\in\mathbb C(t)\).

Equation (2) says \(s^{21}\in\mathbb C[t]\) of degree at most 21, so \(s\) itself is a polynomial of degree at most one. Homogenizing \(s,b\) gives binary linear forms \(s_0,b_0\), with \(s_0\ne0\). The homogeneous leading coefficient of \(P\) in \(z\) is \(c_*s_0^{21}\). But from \(P=UB^3+VC^3\) it also equals \(\lambda B^3+\mu C^3\), with constants \(\lambda,\mu\), not both zero. If both were nonzero, the latter polynomial would split into three pairwise coprime binary forms of degree seven, since \(B,C\) are coprime. It could not be a pure 21st power of a linear form. Thus exactly one coefficient is nonzero, and one of \(B,C\) is a constant multiple of \(s_0^7\).

The root formulas homogenize to express \(A,D,E\) in the two linear forms \(z-b_0,s_0\), of homogeneous degrees 7,7,4. In the shifted variable \(Z=z-b_0\), divide \(ED^2\) by the monic \(A\). Since both are homogeneous in \(Z,s_0\), the remainder has form
\[
 \sum_{j=0}^6 r_j s_0^{18-j} Z^j,\qquad r_j\in\mathbb C .
\]
Its coefficient of \(z^6\) is \(r_6s_0^{12}\), which belongs to \((B,C)\) because one binary parameter is a multiple of \(s_0^7\). By the top-degree quotient argument of §1, \(ED^2=0\) in \(S/(B,C,A)\). This proves (1), including the equality case.

In fact the exceptional equality case has a sparse coefficient tuple: \(P=s_0^{21}R\) for a homogeneous quartic \(R\); if \(B^3\) is the corresponding pure power, coprimality and degree imply \(V=0\). This strengthening is not needed for the residue argument.

## 5. All common degrees for a separated monomial parameter

If \(A\) is a power of a linear form independent of the binary coordinates, shift/rescale the third coordinate so that \(A=z^q\). Over \(K[z]\), the polynomial \(F=ED^3\) is supported in two blocks
\[
 F=P+z^{3q}W,\quad \deg_z P\le q-3.
\]
Its logarithmic derivative identity is
\[
 ED\,F'=(E'D+3ED')F.
\]
The terms from the low block on either side have degree at most \((q-3)+(2q-3)-1=3q-7\); those from the high block have valuation at least \(3q-1\). The blocks cannot mix, so each satisfies the same first-order differential equation separately. If both were nonzero, their ratio would have derivative zero and they would be proportional over \(K\), impossible by disjoint supports. Hence one block vanishes.

If only the low block remains, \(\deg_z ED^2\le q-3<q-1\). If only the high block remains, \(v_z(ED^2)=v_z(F)-v_z(D)\ge3q-q=2q>q-1\). Either way the \(z^{q-1}\) coefficient is zero, proving (1) for every \(q\). This argument imposes no separated-variable assumption on \(D\).

## Evidence and scope

[Lean scalar certificates](../sims/DaoBinaryRigidity36.lean) check 13 declarations under strict Lean 4.36.0-rc2 with independent leanchecker, covering the sharp Wronskian degree bound and equality, root-order contradictions, finite orbit obstruction and top-degree/gap inequalities. [Exact Python replay](../sims/dao_binary_rigidity36.py) checks 69 possible degree states, the unique borderline state, and 1000 deterministic random integer-coefficient Wronskian identities. Both passed locally. These are arithmetic checks; the complete proof of the algebraic bridges is above, not kernel formalized.

For arbitrary regular ternary triples the one-variable degree gap need not hold; the full degree-seven residue problem remains open. This theorem establishes a positive restricted regime for all four common-degree forms satisfying the two-binary-parameter hypothesis, rather than merely excluding a particular geometry of syzygies. Independent mathematical review and scoped novelty clearance remain required.
