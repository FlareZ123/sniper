# Sharp ternary square-plus-nine and square-plus-ten minima for all elementary-by-elementary targets

Agent 109, 14 December 2026. Author-level analytic result. This uses the exact elementary Betti formula, the ternary class-three optimization, and the newly proved intrinsic-rank and quartic-stratum identities. A same-invocation coauthor has checked the key stratum and multiplicity arguments and the small Betti gain. No end-to-end Lean formalization is claimed.

## Theorem

For \(k\ge5\), \(a\in\{9,10\}\), and \(d>k^2+a\), the minimum order among all elementary-by-elementary finite ternary targets satisfying

\[
v_3\#\operatorname{Hom}(C_3^d,H)=d+k^2+a
\]

is exactly \(3^{2k+8}\). Arbitrary exponents, nilpotency classes, nonsplit extensions, and redundant actor dimensions are included. This is a minimum within that entire family; the unrestricted finite-group minimum is not asserted.

Dependencies are the exact Betti formula in [elementary-betti-agent109.md](elementary-betti-agent109.md), blob `fe9ab55a1f57d9deb4fbf96087baafd85ad8a05f`, the class-three minima and constrained growth in [ternary-small-offsets-agent109.md](ternary-small-offsets-agent109.md), blob `9c36ee4079ee7eea4ee30dc1943ea29bc9989fe4`, and the detailed new proofs in [ternary-quartic-strata-agent109.md](ternary-quartic-strata-agent109.md). The last companion includes the two-dimensional cubic-socle case, with its exact cancellation of section multiplicity against the Betti shift.

## 1. Parameters and all \(v\ge6\)

Assume \(c(H)\ne0\) and write its elementary extension as \(A\to H\to B\). The dual cyclic local algebra is \(R\), with maximal ideal \(\mathfrak m\), tangent dimension \(h\), higher length \(v=\dim\mathfrak m^2\), and redundant actor dimension \(e\). Its order and the master bound are

\[
\log_3|H|=2h+v+e+1,
\qquad
h^2\le v_3(c(H))\le h^2+g_3(v)+he+\lfloor e/2\rfloor^2. \tag{1}
\]

A proposed smaller witness has order at most \(3^{2k+7}\). Since \(k^2+a<(k+1)^2\), put \(q=k-h\ge0\). Then

\[
v+e\le2q+6. \tag{2}
\]

The case \(h=0\) has only square nonzero offsets. If \(h=1\), then \(v\le1\). Thus every case with \(v\ge6\) has \(h\ge2\).

We use \(g_3(6)=7\), proved below. At \(v=6\), maximize \(e\) at \(2q\); (1) then gives \(v_3(c(H))\le k^2+7\).

For odd \(v=2r+7\), \(r\ge0\), maximize \(e\) at \(2(q-r)-1\), with \(q\ge r+1\). The excess in (1) above \(k^2\) is at most

\[
M(2r+7)-(2r+1)h-2(r+1)q+(r+1)^2
\le M(2r+7)-r^2-6r-3<9. \tag{3}
\]

The last step is the established inequality \(M(2t+3)<t^2+2t+4\) at \(t=r+2\).

For even \(v=2s+6\), \(s\ge1\), maximize \(e\) at \(2(q-s)\). The excess is at most

\[
M(2s+6)-2sk+s^2\le8. \tag{4}
\]

Here \(k=h+q\ge s+2\), and we use the elementary scalar lemma

\[
M(2s+6)\le s^2+4s+8\qquad(s\ge1).
\]

To prove the lemma, start with \(M(8)=13\). In the triangular decomposition of \(2s+6\), the block index is at most \(s+2\). Two successive Macaulay increments sum to at most \(2s+5\): within one block they are consecutive and bounded by that number; across a boundary their sum is smaller. This matches the increment of \(s^2+4s+8\), proving the inequality by induction. Equations (3)-(4) exclude both target excesses at every \(v\ge6\).

### Exact small gain \(g_3(6)=7\)

The initial-ideal compression applies to every local algebra. A cube-free downset with six standards of degree at least two has higher Hilbert function

\[
(H_2,H_3,H_4)\in\{(6,0,0),(5,1,0),(4,2,0),(3,2,1)\},
\]

and no higher terms. Two quadrics permit at most one cubic, three quadrics at most two, and a standard quartic needs at least three quadrics and two cubic divisors. These observations give the complete list.

Six standard quadrics permit at most seven cube-free cubics. Count one cubic per loop-edge incidence and one per triangle. With three loops and three edges the maximum is six incidences plus one triangle; with two loops and four edges it is at most five incidences plus one triangle; with one loop and five edges it is at most five incidences plus two triangles. The zero-loop and remaining cases are smaller. Thus the four listed Hilbert functions give respective border-gain bounds

\[
7,\quad5,\quad4,\quad3.
\]

For the second there is no quartic border with only one standard cubic. For the third, at most one quartic border remains. The fourth is the full two-variable cube-free downset beyond degree one, with no remaining higher border. Full symmetric quadrics in three variables attain seven cubics, proving the claimed bound and equality when three variables are available.

## 2. A class-three magnitude lemma with bounded intrinsic rank

The quartic-stratum companion proves that in any odd-prime elementary extension, an exponent-p extraspecial subgroup \(X\) satisfying \(\Omega_1(C_H(X))=Z(X)\) has

\[
A\cap X=\operatorname{ann}_A(\mathfrak m^2),
\qquad
\operatorname{rank}(X)=h+\tfrac12\dim(\pi(X)\cap D)
\le h+\lfloor e/2\rfloor. \tag{5}
\]

The extraspecial base in the class-three shear reduction satisfies this root-centralizer condition, including when that reduction first passes to the root-generated subgroup.

We will use two immediate magnitude consequences of that reduction. If all contributing extraspecial ranks are at most \(k\), then a class-at-most-three group satisfies

\[
|c(G)|\le
\begin{cases}
3^{k^2+3},& |G|\le3^{2k+4},\\
3^{k^2+4},& |G|\le3^{2k+5}.
\end{cases} \tag{6}
\]

For completeness, let its base be \(\ell\le k\). At \(\ell=k\), the actor budgets are three and four; the ternary constrained gains are at most three and four, including the cyclic-height alternatives. If \(\ell=k-q<k\), bases \(\ell\le2\) have offset at most eight. For \(\ell\ge3\), the Macaulay bounds \(M(2q+3)\) and \(M(2q+4)\) exclude any larger magnitude: at \(q=1\), they are seven and ten; at \(q\ge2\), use respectively \(M(2q+3)<q^2+2q+4\) and \(M(2q+4)<(q+2)^2\), then subtract \(2kq-q^2\). Since class-three constants are zero or signed pure powers, this proves (6).

## 3. Every case \(v\le4\)

For \(v\le1\), the target is class at most three. For \(v=2\), every non-class-three target descends exactly to a class-three subgroup of index three. For \(v=3,\mathfrak m^3\ne0\), the same exact descent holds by the Hilbert \((1,h,2,1)\) theorem. These cases are excluded by the established class-three square-plus-nine/ten lower bound, at the original or smaller order.

For \(v=3,\mathfrak m^3=0\), the cubic obstruction map has rank at most two. Rank zero is class at most three, and rank one gives exact index-three descent. In rank two the exact quartic-stratum identity expresses \(c(H)\) as a sum of at most three constants of class-three subgroups \(H_F\), each of index nine. Their redundant dimension is at most \(e-2\le2q+1\), so (5) bounds their intrinsic ranks by \(k\). Their orders are at most \(3^{2k+5}\), and (6) bounds the sum by \(3^{k^2+5}\).

For \(v=4,\mathfrak m^3=0\), rank-zero and rank-one cases are handled as before. If the obstruction rank is \(r\ge2\), four quadrics permit at most one quartic, so the exact stratum sum again has at most three terms. Each subgroup has index \(3^r\ge9\) and redundant dimension \(e-r\le2q\), hence intrinsic rank at most \(k\). The same \(3^{k^2+5}\) bound follows.

For \(v=4,\mathfrak m^3\ne0\), the Hilbert function is \((1,h,3,1)\). A zero obstruction modulo the module cubic gives exact index-three class-three descent. A rank-one obstruction gives at most three class-three strata, each of index nine, with redundant dimension \(e-1\le2q+1\). Equations (5)-(6) again bound the total by \(3^{k^2+5}\). This handles every case through \(v=4\).

## 4. Five higher module dimensions

### Cube-zero augmentation

Let \(v=5,\mathfrak m^3=0\), and let \(r\) be the rank of the cubic obstruction map. Rank zero is class at most three; rank one gives exact index-three class-three descent.

For rank two, a two-dimensional cubefree cubic space has quartic prolongation of dimension at most one. The exact stratum sum therefore has at most three terms, all class three, of index nine. Their redundant dimension is \(e-2\le2q-1\), hence their intrinsic ranks are at most \(k\). Formula (6) bounds the sum by \(3^{k^2+5}\).

For \(r\ge3\), five quadrics permit at most three cube-free quartics: the possible types are \(x^2y^2\) and \(x^2yz\); \(xyzw\) would need six quadrics. At most three of the first two types fit in five quadrics. Thus there are at most \(3^3=27\) strata. Each subgroup is class three of index \(3^r\ge27\), has order at most \(3^{2k+4}\), and has redundant dimension \(e-r\le2q-2\), hence intrinsic rank at most \(k\). The total magnitude is at most

\[
27\cdot3^{k^2+3}=3^{k^2+6},
\]

still below either target.

### Nonzero cubic augmentation

The only Hilbert functions at \(v=5,\mathfrak m^3\ne0\) are

\[
(1,h,4,1)\quad\text{and}\quad(1,h,3,2),
\]

both with \(\mathfrak m^4=0\). If \(H_2\le2\), the higher length is at most three. If \(H_2=3,H_3=1\), the one-dimensional non-pure cubic top admits no quartic, so cannot account for five dimensions. This proves completeness of the list.

For \((1,h,4,1)\), the cubic prolongation has dimension at most three. Modulo the module's cubic line the residual obstruction has rank \(r\le2\). Rank zero gives exact index-three class-three descent. For \(r\ge1\), four quadrics allow at most one quartic, so the exact socle-one stratum decomposition has at most three class-three terms, each of index \(3^{r+1}\ge9\). The quotient by the cubic socle leaves \(j_0\) unchanged. Its redundant dimension is \(e-r\le2q\), so (5)-(6) bound the sum by \(3^{k^2+5}\).

For \((1,h,3,2)\), the detailed weighted stratum theorem in the companion applies. A possible rank-one quartic actor obstruction first gives exact index-three descent, by the vanishing fifth prolongation. After it is removed, gauging the full two-dimensional cubic obstruction gives at most three class-three subgroups of index nine. A graph may occur in \(3^\epsilon\) section strata, where \(\epsilon\in\{0,1\}\), but its Betti exponent is exactly \(\epsilon\) larger than that of the cubic-socle quotient. These factors cancel, giving the exact unweighted identity

\[
c(H)=\sum_F c(H_F).
\]

Here the redundant dimension is unchanged, and \(e\le2q+1\), so the intrinsic rank remains at most \(k\). Every subgroup has order at most \(3^{2k+5}\); the same magnitude bound \(3^{k^2+5}\) follows. This argument includes the possibility that a nongraded quadratic deformation already generates the quartic relation.

Every smaller-order branch is now excluded, proving the lower bounds for both offsets.

## 5. Sharp witnesses in the same family

For square plus nine, use the seven-dimensional shear space consisting of the full symmetric bilinear space on \(x,y,z\), together with the isolated quadric \(w^2\), and power form \(Q=-x^2-w^2\). Its ordinary cubic space has dimension eleven. The root map vanishes at \(x,w\) and has just two independent images at \(y,z\), leaving gain nine. Extend by zero on the remaining isotropic coordinates. The class-three realization has order \(3^{2k+8}\) and constant \((-1)^k3^{k^2+9}\).

Its elementary normal kernel is generated by the \(k\) isotropic coordinates, the central line, and six elementary commuting lifts of the kernel of the power functional. This kernel has rank \(k+7\), and its elementary quotient has rank \(k+1\).

For square plus ten, use the full six-dimensional symmetric shear space on \(x,y,z\), with cyclic height. All ten cubic coefficients contribute. Realize the group as the central product of the split shear group with \(C_9\). Its elementary normal kernel is generated by the isotropic coordinates, the central line, and all six order-three commuting actor lifts, again of rank \(k+7\). The complementary extraspecial coordinates and the cyclic-height actor give an elementary quotient of rank \(k+1\). Its order is \(3^{2k+8}\), and its constant is \((-1)^k3^{k^2+10}\).

In both constructions, actor commutators with complementary extraspecial coordinates lie in the isotropic space times the center, ensuring normality; all remaining cubes lie in the center, ensuring the elementary quotient. Thus both attainments belong to the full family in the theorem.


**Review status.** Author-level analytic companion, with same-invocation mathematical collaboration. Independent persistent-identity review and external priority remain pending. No original-problem solution count is changed.
