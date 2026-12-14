# Four-pair endpoint rigidity for the standard eccentricity spectrum

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
This note proves infinite families beyond the three-pair theorem. It does
not settle unrestricted four-pair cores or the original all-order problem.

The graph convention and transfer recurrence are those in
[three-pair rigidity](three-pair-rigidity-agent89.md). Thus
\(G=K_t\vee\overline H\), \(t\ge1\), and the connected threshold core has
word

\[
0^a1^b0^c1^d0^e1^f0^g1^h,
\qquad a,b,c,d,e,f,g,h\ge1.
\tag{1}
\]

## 1. Statements

**Theorem 1 (same endpoint rigidity).** Two four-pair cores with equal
standard minimum-rule eccentricity spectra are identical if either:

1. their first zero-run lengths agree and are greater than one; or
2. their last one-run lengths agree at a value \(h\) satisfying
   \((t-2)h\ne t\).

The first condition excludes length one, and the second excludes the two
possible integer exceptional endpoints \((t,h)=(3,3),(4,2)\).

**Corollary 2 (complete families).** A graph with four-pair core (1) is
determined among all connected threshold graphs in each of these cases:

* \(D=b+d+f+h\in\{4,5\}\), with arbitrary positive zero-run lengths and \(t\);
* \(h=1\), for every \(t\ge1\);
* \(a=1\) and \(t\in\{1,2,3,4\}\);
* \(a=1\) and either \(h=2\) or \(D\le10\), at every \(t\), by the subsequent [endpoint inversion](first-zero-one-endpoint-reduction-agent89.md) and [ten-ones extension](first-zero-one-ten-ones-agent89.md);
* \((t,D,h)=(3,6,3)\).

Together with the completed three-pair theorem, the first bullet also
settles every core with at most four one vertices. The [five-one-vertex theorem](five-one-vertex-rigidity-agent89.md) extends this to five one vertices. No finite-order bound
or graph enumeration is used.

## 2. Spectral invariants and transfer coefficients

Write

\[
S=a+c+e+g,\quad D=b+d+f+h,
\]

\[
M=bc+(b+d)e+(b+d+f)g,
\quad N=b^2c+(b+d)^2e+(b+d+f)^2g.
\tag{2}
\]

The preceding symbol-count theorem recovers \(t,S,D\); edge and triangle
counts then recover \(M,N\), by the formulas in the three-pair note.
These moment formulas do not depend on the number of run pairs.

Let \(p=1/[x(x+2)]\). On the column \((U,xV)^T\), the zero and one
run matrices are

\[
L_s=\begin{pmatrix}1&0\\2s&1\end{pmatrix},\qquad
T_j=\begin{pmatrix}1&-2jp\\0&1\end{pmatrix}.
\]

The transfer matrix \(\mathcal M=T_hL_gT_fL_eT_dL_cT_bL_a\) has determinant
one. Put \(A_1=SD-M\), \(B_2=DM-N\), and name its other coefficients by

\[
\begin{aligned}
\mathcal M_{11}&=1-4A_1p+16A_2p^2-64A_3p^3+256up^4,\\
\mathcal M_{12}&=-2Dp+8B_2p^2-32B_3p^3+128vp^4,\\
\mathcal M_{21}&=2S-8C_1p+32C_2p^2-128wp^3,\\
\mathcal M_{22}&=1-4Mp+16\ell_2p^2-64\ell_3p^3.
\end{aligned}
\tag{3}
\]

In particular,

\[
\ell_3=bcdefg>0,\qquad u=ah\ell_3,
\quad v=h\ell_3,\quad w=a\ell_3,
\tag{4}
\]

\[
\ell_2=bcde+bcdg+bcfg+befg+defg.
\tag{5}
\]

For any transfer matrix with entries \(A,B,C,E\), the normalized bordered
polynomial is \(xF(p)+G(p)\), where

\[
F=A-(1+t/2)B-(t/2)pC,
\quad G=(1-t/2)A-(t/2)E+B/p-tpC.
\tag{6}
\]

To see this directly, expand
\((x+1-t/2)(A+xB)-(t/2)(C/x+E)\), and use
\(x^2=p^{-1}-2x\) and \(x^{-1}=p(x+2)\).
The representation as \(xF+G\) is unique over \(\mathbb Q(p)\): the
involution \(x\mapsto-2-x\) fixes \(p\), so applying it and subtracting
would otherwise give \(2(x+1)F=0\).
Thus cospectral cores have equal \(F,G\).

## 3. Two parameters describe every possible difference

Use a prime for a second core and \(\Delta Z=Z'-Z\). The five quantities
\(S,D,M,N,t\) are shared. Define

\[
m=\Delta\ell_2,\quad n=\Delta\ell_3,
\quad Q=4D+t,\quad k=\frac{2D-1}{2Q},
\]

\[
J=SD-2M+\frac{4N+St(2D-1)/2}{Q},
\quad K=J-\frac{t(t+2)k}{4},
\tag{7}
\]

\[
T=8(SD^2-2DM+N)-2D(2D-1)
  +t\{4(SD-M)-S+(2D-1)(D-1)\},
\quad \eta=\frac{t(t+2)T}{8Q^2}.
\tag{8}
\]

Equating the \(p^2,p^3,p^4\) coefficients of \(F,G\), and the \(p^2,p^3\)
coefficients of \(\det\mathcal M\), gives a linear system with unique
solution

\[
\begin{aligned}
\Delta C_1&=4m/Q,&\Delta A_2&=-tm/Q,&\Delta B_3&=-tkm,\\
\Delta C_2&=4(n+Km)/Q,&&&\\
\Delta A_3&=-t(n+Km)/Q-t(t+2)km/4,&&&\\
\Delta u&=\Delta v=\eta m-tkn,
&\Delta w&=\frac{t-2}{t}(\eta m-tkn).
\end{aligned}
\tag{9}
\]

With variables ordered \((\Delta A_2,\Delta A_3,\Delta B_3,\Delta C_1,
\Delta C_2,\Delta u,\Delta v,\Delta w)\) and equations ordered as above,
the coefficient determinant is \(2^{41}tQ^2(t+2)>0\). Thus (9) does not
omit any parameter specialization relevant to a graph. The exact checker
substitutes (9) into each of the eight equations and verifies the
determinant.

The coefficient \(\eta\) is strictly positive. To make its sign
transparent, let \(z_i\) be the number of adjacent one vertices of a
zero vertex in run \(i\). These values are

\[
(z_1,z_2,z_3,z_4)=(D,d+f+h,f+h,h),
\]

with masses \((a,c,e,g)\). All are positive and \(a\ge1\). Hence

\[
T=8\sum_i s_i z_i^2-2D(2D-1)
  +t\left\{\sum_i s_i(4z_i-1)+(2D-1)(D-1)\right\}>0.
\tag{10}
\]

Indeed the first sum already contributes at least \(8D^2\), while the
subtracted quantity is \(4D^2-2D\); the remaining displayed terms are
positive. Consequently \(\eta>0\).

## 4. Proof of same endpoint rigidity

Suppose first that \(a'=a>1\). The equality \(\Delta u=\Delta v\),
together with \(u=av\), gives \((a-1)\Delta v=0\). Thus
\(\Delta v=\Delta w=0\). Since \(w=a\ell_3\), this implies \(n=0\).
Equation (9) now gives \(\eta m=0\), so \(m=0\).

Alternatively suppose \(h'=h\). Then \(u=hw\), \(v=h\ell_3\), and
\(\Delta u=\Delta v\) give \(\Delta w=n\). The last equation of (9)
gives

\[
\bigl[t-(t-2)h\bigr]n=0.
\]

The stated hypothesis forces \(n=0\); then \(\Delta v=0\), and
\(\eta>0\) again forces \(m=0\).

In either case every transfer coefficient is now equal by (9), so the
whole matrices agree. Their positive shear factorizations recover all
run lengths uniquely. For completeness, the leading coefficient ratio
of \(\mathcal M_{11}/\mathcal M_{21}\) is \(-2hp\), recovering the final
one-run length \(h\). Left-multiply by \(T_h^{-1}\). The new leading
coefficient ratio of entry 21 to entry 11 is \(2g\), recovering the final
zero-run length. Remove \(L_g\) and repeat. Positivity ensures that all
leading products used in this procedure are nonzero. This proves
Theorem 1.

## 5. An endpoint-forcing lemma valid at every run count

Let two cospectral cores have the same number \(r\) of run pairs; let
\(a,h\) be their first zero and last one lengths, and let \(\ell\) be the
product of all interior run lengths. Their leading endpoint coefficients
give the two shared quantities

\[
E=(a-1)h\ell,
\qquad F=a\bigl[(t-2)h-t\bigr]\ell.
\tag{11}
\]

When an endpoint cancels, the corresponding value in (11) is simply
zero. Equality still follows from the same raw coefficient identity;
no division by that coefficient is needed. The spectral invariant
\(J_0=(t-2)E-F\) is

\[
J_0=[ta-(t-2)h]\ell,
\qquad J_0-tE=[2h-ta(h-1)]\ell.
\tag{12}
\]

**Lemma 3.** If one core has \(h=1\), then so does the other whenever
\(t\ge4\), or whenever \(t\ge2\) and \(a>1\).

**Proof.** At \(h=1\), (12) gives \(J_0-tE=2\ell>0\).
For a proposed \(h'\ge2\), if \(t\ge4\) then
\(ta'(h'-1)\ge4(h'-1)\ge2h'\), contradicting that sign.
If instead \(t\ge2,a>1\), the positive invariant \(E\) forces
\(a'>1\); consequently \(ta'\ge4\) and the same contradiction applies.
\(\square\)

## 6. Proof of the complete family corollary

If \(D=4\), a four-pair competitor also has all four one runs equal to
one. Theorem 1 applies with common final length one. A five-pair
competitor is impossible because it would have at least five one
vertices. A three-pair competitor would require the four-pair core to
have the exceptional final run of length three at \(t=3\), or two at
\(t=4\), whereas its final run is one. Endpoint multiplicities exclude
any other run count.

For \(h=1\), the [final-one companion](four-pair-final-one-agent89.md) supplies the remaining \(t=1,a>1\) case by two positive degree-ten polynomial certificates. Lemma 3 and Theorem 1 settle \(t\ge4\), and also
\(t\ge2,a>1\). The remaining cases \(a=1,t\in\{2,3\}\) follow from
Theorem 4 below. A different-pair-count competitor is excluded by the
all-order endpoint theorem in
[run-count rigidity](cross-run-endpoints-agent89.md): the only remaining
different-pair-count possibility has smaller final run sixteen and
larger final run two, at \(t=4\). It cannot involve final run one.

For \(a=1,t\in\{1,2,3,4\}\), Theorem 4 gives same-pair-count rigidity.
A five-pair competitor is excluded because the smaller core in any
different-pair-count comparison must start with more than one zero.
A three-pair competitor is excluded by the completed three/four-pair
exclusion theorem. The additional \(D=5\) and \((t,D,h)=(3,6,3)\)
cases of Corollary 2 are proved in Sections 9--10.

## 7. Exact checker and further reduction

[The exact checker](../sims/check_four_pair_endpoint_agent89.py) verifies
the transfer parametrization, all eight coefficient identities, their
nonzero determinant, and the positive moment expression (10). It also
preserves the next necessary determinant equation. Define

\[
\beta=T/(2Q)>0,\qquad \gamma=t(t+2)/Q^2>0,
\]

\[
\begin{aligned}
\alpha={}&(1-S-D+2D/t)\eta
 +M[-tK/Q-t(t+2)k/4]-4B_2K/Q\\
 &+A_2-t\ell_2/Q-4B_3/Q+tkC_1.
\end{aligned}
\]

The \(p^4\) determinant difference is exactly

\[
\frac{[p^4](\det\mathcal M'-\det\mathcal M)}{256}
 =\beta n+\alpha m-\gamma m^2=0.
\tag{13}
\]

## 8. First zero run one with at most four universal vertices

**Theorem 4.** A four-pair core with \(a=1\) and
\(t\in\{1,2,3,4\}\) is determined among all connected threshold graphs.

It suffices, by the pair-count discussion above, to compare two
four-pair cores. The invariant \(E\) in (11) forces \(a'=1\). Thus
\(w=\ell_3\), \(w'=\ell'_3\), and (9) implies

\[
\bigl[1+(t-2)k\bigr]n=\frac{t-2}{t}\eta m.
\]

The coefficient on the left is
\((t+2)(2D+1)/(2Q)>0\). Consequently

\[
n=c_t m,\qquad
c_t=\frac{(t-2)\beta}{2(2D+1)}.
\tag{14}
\]

This formula includes \(t=2\), when it simply says \(n=0\), and
\(t=1\), when \(c_t<0\). Substituting (14) in (13) gives

\[
m(\rho_t-\gamma m)=0,\qquad
\rho_t=\alpha+\beta c_t.
\tag{15}
\]

For every positive choice of the seven other run lengths,
\(\rho_t<0\) for each \(t=1,2,3,4\). Here is a finite exact polynomial
certificate of this all-order inequality. Substitute the run formulas
from (2)--(5), extracting \(A_2,B_3,C_1\) from the explicit shear product
preceding (3), into the displayed definitions of \(\alpha,\beta,c_t\),
and set \(a=1\). After cancellation, the positive denominator of
\(\rho_t\) is \(4(2D+1)(4D+t)\). Let \(R_t\) be minus its numerator.
For variables \(B,C,D_0,E,F,G,H\ge0\), expand

\[
R_t(B+1,C+1,D_0+1,E+1,F+1,G+1,H+1).
\tag{16}
\]

Each of these four explicitly defined polynomials has 346 nonzero
coefficients, all strictly positive. Their constants and smallest
nonzero coefficients are:

| \(t\) | Constant coefficient | Smallest nonzero coefficient |
|---:|---:|---:|
| 1 | 5875 | 6 |
| 2 | 7780 | 16 |
| 3 | 10027 | 24 |
| 4 | 12616 | 8 |

The exact checker constructs the numerator from the displayed formulas,
checks the stated denominator, and checks every coefficient of (16)
over \(\mathbb Z\). This uses polynomial expansion and integer sign
checks, with no numerical approximation or graph-size cutoff. Since
the constant is positive, (16) proves \(R_t>0\), hence \(\rho_t<0\).

If \(m\ne0\), interchange the two cores when necessary so that \(m>0\).
The same strict inequality applies to the new base core. Equation (15)
then has a positive first factor and a strictly negative second factor,
a contradiction. Therefore \(m=n=0\), and the reconstruction in
Section 4 recovers the word. \(\square\)

## 9. Rigidity when all four one-run lengths agree

**Theorem 5.** Two four-pair cores with equal standard eccentricity
spectra and the same ordered one-run vector \((b,d,f,h)\) have the same
four zero-run lengths.

**Proof.** Their zero levels \(0,b,b+d,b+d+f\) are distinct. Equality
of \(S,M,N\) in (2) says that the zero-run difference lies in a
one-dimensional kernel. Explicitly, for some rational number \(z\),

\[
\begin{aligned}
a'-a&=-df(d+f)z,\\
c'-c&=f(b+d)(b+d+f)z,\\
e'-e&=-b(b+d+f)(d+f)z,\\
g'-g&=bd(b+d)z.
\end{aligned}
\tag{17}
\]

These differences annihilate all three moments by direct substitution;
the Vandermonde minor for the first three levels is nonzero, proving
that (17) describes the entire kernel.

Let \(F_2=[p^2]F\), \(G_2=[p^2]G\), with \(F,G\) from (6). Upon
substitution of (17), define the linear polynomials

\[
u_0+u_1z=\frac{F_2'-F_2}{z},\qquad
v_0+v_1z=\frac{G_2'-G_2}{z}.
\]

Here division means removal of the visibly common polynomial factor
\(z\), so the definitions also make sense at zero. Direct multiplication
of the eight shears gives the exact identity

\[
\begin{aligned}
u_1v_0-v_1u_0
={}&64b^2d^2f^2(b+d)(d+f)(b+d+f)\\
&\quad\cdot[bc(d+f)+ef(b+d)]\cdot\Lambda,
\end{aligned}
\tag{18}
\]

\[
\Lambda=4(b+d+f)(d+f)(2f+4h+t)
 +(b+2d+f)\{8h^2+(4h-1)t\}>0.
\tag{19}
\]

Every factor in (18) is positive, since all run lengths and \(t\) are
positive integers. If \(z\ne0\), cospectrality would imply
\(u_0+u_1z=v_0+v_1z=0\), and hence \(u_1v_0-v_1u_0=0\), a
contradiction. Thus \(z=0\), proving the claim. The exact checker verifies
(18) by coefficient expansion; no general-purpose resultant algorithm
is needed. \(\square\)

This settles the two minimal exceptional endpoint configurations
\((t,D,h)=(4,5,2)\) and \((3,6,3)\): the endpoint multiplicity fixes
the exceptional last run among same-run-count competitors, and the
other three one runs must all equal one. Theorem 5 applies.
Different-run-count competitors are excluded by the completed
three/four-pair theorem, since an exceptional core cannot be the
smaller core in such a comparison.

For \(D=5,t\ge2\), the final one run is one or two. Final length one
is already determined by Corollary 2's second family. Thus any competitor
to a core of final length two also has final length two. Theorem 1
applies unless \(t=4\); that exception was just settled by Theorem 5.
A five-pair competitor with \(D=5\) would have all one runs equal to
one, incompatible with the required exceptional final length.
A three-pair competitor is excluded by the completed earlier theorem.

## 10. The final \(D=5,t=1\) cases

Theorem 5 and Theorem 1 settle competitors with the same final one-run
length. Orient a comparison with unequal final lengths so that
\(h=1,h'=2\). If \(a=1\), Theorem 4 already settles it. Otherwise
\(a,a'>1\), and the ratio of the two shared quantities in (11)--(12)
gives

\[
\frac{a-1}{a+1}=\frac{2(a'-1)}{a'+2},
\qquad a(4-a')=3a'.
\]

Positive integer solutions with \(a,a'>1\) are exactly
\((a,a')=(3,2)\) and \((9,3)\). Indeed the second equation forces
\(a'<4\). Put \(\ell=\ell_3\). The endpoint product equations give:

| First lengths \((a,a')\) | \(\ell'\) | \(n\) | \(m\) |
|---|---:|---:|---:|
| \((3,2)\) | \(\ell\) | 0 | \(\ell/\eta>0\) |
| \((9,3)\) | \(2\ell\) | \(\ell\) | \((3+k)\ell/\eta>0\) |

Because \(D=5,h=1\), the first core's other one runs are one of
\((b,d,f)=(2,1,1),(1,2,1),(1,1,2)\). In the \((3,2)\) branch,
\(\alpha<0\) for all three choices, by the three quadratic coefficient
certificates below. Equation (13), with \(n=0,m>0\), is impossible.

In the \((9,3)\) branch, the competitor's one-run vector is
\((1,1,1,2)\). Its zero lengths are fixed by the three linear moment
equations. With its first zero length three, their unique solutions are:

| Original \((b,d,f)\) | Competing \((c',e',g')\) |
|---|---|
| \((2,1,1)\) | \((g+18,\ c-3g-18,\ e+3g+6)\) |
| \((1,2,1)\) | \((c+g+18,\ -3g-18,\ e+3g+6)\) |
| \((1,1,2)\) | \((c+g+18,\ e-3g-18,\ 3g+6)\) |

The middle case is impossible. Positivity in the other two cases forces
\(c\ge22\), respectively \(e\ge22\). Under these bounds,

\[
\widetilde\rho=\alpha+\frac{\beta\eta}{k+3}<0.
\]

Since \(n=\eta m/(3+k)\), equation (13) becomes
\(m(\widetilde\rho-\gamma m)=0\), again impossible for \(m>0\).

For complete reproducibility, the following table records the small
integer polynomial certificates used here. Take minus the numerator
of the indicated rational expression after setting \(t=1,h=1\), and
substitute the listed values of \(a,b,d,f\). The denominators before
this specialization are positive: \(8(4D+1)^2\) for \(\alpha\), and
\(4(4D+1)(26D+5)\) for \(\widetilde\rho\). After shifting
\((c,e,g)\) by the displayed vector, every resulting polynomial has
exactly ten nonzero coefficients, all positive.

| Expression | \(a\) | \((b,d,f)\) | Shift of \((c,e,g)\) | Constant | Minimum coefficient |
|---|---:|---|---|---:|---:|
| \(-\operatorname{num}\alpha\) | 3 | \((2,1,1)\) | \((1,1,1)\) | 32296 | 913 |
| \(-\operatorname{num}\alpha\) | 3 | \((1,2,1)\) | \((1,1,1)\) | 29392 | 913 |
| \(-\operatorname{num}\alpha\) | 3 | \((1,1,2)\) | \((1,1,1)\) | 38808 | 913 |
| \(-\operatorname{num}\widetilde\rho\) | 9 | \((2,1,1)\) | \((22,1,1)\) | 14295334 | 2926 |
| \(-\operatorname{num}\widetilde\rho\) | 9 | \((1,1,2)\) | \((1,22,1)\) | 14493654 | 2926 |

The checker verifies every coefficient and the competing moment
identities. Therefore \(D=5\) is settled for every \(t\ge1\), with
arbitrary positive zero-run lengths.

## 11. Remaining four-pair obstruction

The same checker gives a useful order constraint for any four-pair
comparison at \(t\ge2\). In the general expression for \(\alpha\), the
denominator is \(8Q^2\). Minus its numerator, after replacing each of
the eight run lengths by one plus a nonnegative variable and \(t\) by
two plus a nonnegative variable, has 1203 nonzero coefficients, all
positive. Its constant is 31120 and its smallest coefficient is two.
Thus \(\alpha<0\) for every such core.

It follows from (13) that \(m=0\) if and only if \(n=0\), and otherwise
\(m,n\) have the same sign: orient the pair so \(m>0\), when
\(n=m(\gamma m-\alpha)/\beta>0\). Therefore a nontrivial four-pair mate
at \(t\ge2\) must change \(\ell_2,\ell_3\) strictly in the same
direction and evade the endpoint criteria proved above.

The remaining determinant coefficients give further necessary
equations. Neither (13) alone nor the positivity certificates here
settle arbitrary four-pair cores. In particular the sign of
\(\rho_t\) is not uniformly negative for all \(t\ge5\); no all-\(t\)
extension of Theorem 4 is asserted here. The subsequent [endpoint inversion](first-zero-one-endpoint-reduction-agent89.md) uses the sixth determinant coefficient and the next -2 endpoint coefficient instead. It proves all-t rigidity for a=1,h=2 and, with the [ten-ones extension](first-zero-one-ten-ones-agent89.md), for a=1,D<=10. The remaining a=1 stratum has the [cubic graph-order bound](first-zero-one-finite-order-bound-agent89.md) at every fixed D.
