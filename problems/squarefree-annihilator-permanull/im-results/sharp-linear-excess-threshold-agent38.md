# Sharp linear characteristic threshold for primitive permanull cores

**Agent 38, 2026-12-03. Status:** proved candidate theorem; independent review and comprehensive priority assessment pending. This supersedes the sufficient quadratic threshold in [uniform fixed-excess theorem](codim-p-minus-one-plus-j-agent38.md), using a new separability argument and contraction. Not a verified original-problem-count increment.

Let \(p\) be an odd prime, \(F\) any field of characteristic \(p\), and \(c=p-1+j\) with \(0\le j\le p-3\). A primitive permanull space is maximal among permanull subspaces; its active coordinates are those whose coordinate axes do not belong to it. Coordinate forms of its active part span an \(r\)-dimensional space, where \(r\) is the active rank.

## Main theorem

**If \(p>2j+1\), every primitive core has active rank at most two.** Rank one is possible precisely at \(j=0\) (the \(p\) proportional forms). Rank two consists of \(p+j+1\) nonzero split factors of
\[
 P(u,v)=u^pQ(u,v)+v^pR(u,v),\qquad \deg Q=\deg R=j+1,\quad \gcd(Q,R)=1.
\]
Every such product gives a primitive core, and any number of free coordinates may be restored. For \(j\ge1\) over \(F_{p^f}\), necessarily \(p\le (j+1)^f+j\), as in the previous theorem. In particular no new primitive core at these codimensions exists over the prime field.

**The threshold is sharp.** At \(p=2j+1\) with \(j\ge2\) (so \(p\ge5\)), every primitive core has active rank at most three. A ternary core has \(3(j+1)\) active coordinates, all directions distinct, and its unique Frobenius decomposition
\[
 P=x^p C_1+y^p C_2+z^p C_3,\quad \deg C_i=j+2
\]
satisfies
\[
 \det\left(\frac{\partial C_i}{\partial x_k}\right)_{1\le i,k\le3}=\lambda P,\qquad \lambda\in F^\times.
\]
There are primitive ternary examples over the prime field at every such boundary characteristic. An additional family exists over extensions containing the relevant roots of unity. We do not here assert that these are the only boundary ternary types (the preceding char-five proof does give that classification when \(j=2\)).

Thus the full binary classification at codim \(p+2\) holds for every \(p\ge11\), at codim \(p+3\) for every \(p\ge11\), at codim \(p+4\) for every \(p\ge13\), and in general for \(p\ge 2j+3\). The binary threshold cannot be improved to include \(p=2j+1\).

## 1. Minimal split products and proper-span mass

Work with coordinate forms as a multiset of nonzero linear forms spanning rank \(r\). Say a split product is deletion-minimal if it belongs to the Frobenius ideal \(J=(x_i^p)\) and no proper subproduct belongs to \(J\). This ideal is basis-invariant. A primitive permanull active part is deletion-minimal: it has no coloop, and deleting any positive number of forms drops rank by strictly less than their number (equality would make the deleted forms coloops). A proper subproduct in \(J\) would therefore give a larger permanull cylinder. Conversely deletion-minimal products cannot have coloops, since in a basis containing a coloop the product has that variable to power one and the other factors do not involve it.

All the essential-coordinate, rank and span-mass arguments of Sections 1–3 of the previous uniform theorem hold for deletion-minimal products. In fact they require only that deletion of a coordinate form with rank unchanged cannot preserve the Frobenius property. For clarity the necessary conclusions are:
* \(r\le j+2\), and every proper \(k\)-dimensional span of forms has mass at most \(j+k\).
* For any form direction \(L\) in the multiset, the number of distinct projected directions of other, nonparallel forms in the quotient by \(L\) is at most \(j+r-1\).

For the second assertion, choose a coordinate-form basis with first member \(L=x_1\), and write the extras' product as \(\sum_i x_i^{p-1}Q_i\). The degree-\(j\) polynomial \(B_1=Q_1|_{x_1=0}\) is nonzero. Apart from the \(r-1\) quotient basis directions, each projected direction arises from an extra omitting \(x_1\), or an extra involving \(x_1\) with support at least three. In either case the projected linear form divides \(B_1\), by the annihilator lemma of the preceding theorem. There are at most \(j\) such distinct directions. This proves the claimed bound.

Any nonzero deletion-minimal product has codimension (number of factors minus rank) at least \(p-1\), since after choosing a basis the extra product must lie in the ideal of \((p-1)\)-st powers.

## 2. A separability theorem for ternary Frobenius contractions

Here is the key new lemma. It is independent of the particular codimension of the space.

**Lemma.** Let a split ternary polynomial \(P\) of degree \(p+h\), \(1\le h<p\), have nonzero factors spanning rank three and unique decomposition
\[
 P=\sum_{i=1}^3 x_i^p C_i,
\]
with \(\deg C_i=h\), \(\gcd(C_1,C_2,C_3)=1\). Suppose every factor's multiplicity \(m_L\) is below \(p\). Then the ordinary homogeneous Jacobian determinant of \(C=(C_i)\) is nonzero, and
\[
 \sum_L(2m_L-1)\le 3(h-1),
 \qquad p+h=\sum_Lm_L\le 3(h-1).
\]
Here the sums run over distinct factor directions.

It is enough to work over an algebraic closure, and to regard each \(L=0\) as a projective line in the parameter plane. For each distinct factor \(L\) of multiplicity \(m_L\), write \(a_L\) for its normal (coefficient vector). We have the congruence
\[
 C\bmod L^{m_L}\ \in\ \operatorname{span}(a_L^{[p]}),
\]
where the notation means a scalar-polynomial multiple of the indicated constant vector, and \([p]\) is componentwise Frobenius. Indeed take coordinates with \(L=x_3\). Since the supports of \(x_1^pC_1,x_2^pC_2,x_3^pC_3\) are disjoint (\(p+h<2p\)), divisibility of \(P\) by \(x_3^{m_L}\) gives divisibility of \(C_1,C_2\) by that power. This property transforms covariantly under linear changes, by Frobenius and uniqueness. On \(L\) we therefore have \(C|_L=R_L a_L^{[p]}\), with \(R_L\) a nonzero binary form of degree \(h\) (nonzero by gcd 1).

At a projective intersection \(b\) of at least two distinct factor lines, \(C(b)=0\), since those normal directions are distinct. Let \(M=\sum_{L\ni b}m_L\), and let \(e\ge1\) denote the minimum of the affine-local orders of the components of \(C\) at \(b\). Dehomogenize on a chart containing \(b\), translating it to the origin. Write \(C_e\) for the nonzero vector of homogeneous initial degree-\(e\) terms. The polynomial
\[
 H=(b^{[p]})^{\mathsf T}C
\]
has local order \(k\ge M\), by the congruence along every line through \(b\). It is not identically zero: a constant relation among the \(C_i\), restricted to every line, would annihilate all the normals \(a_L^{[p]}\), which span rank three. Consequently \(k\le h\).

**Local separability claim.** If \(e<M\) and the projective map given by \(C_e\) on the projective line of tangent directions is nonconstant, the Jacobian of \(C\) is nonzero. Indeed \(C_e\) lies in the target plane annihilated by \(b^{[p]}\). Make a constant invertible target change so \(H\) is the third component; the leading pair of other components has nonconstant projective ratio of rational degree at most \(e<h<p\), and hence nonzero derivative. In local coordinates \(x=t,\ y=tz\), choose one of those components as denominator. The two affine target coordinate ratios then have expansions
\[
 A=a(z)+O(t),\qquad B=t^{k-e}b_0(z)+O(t^{k-e+1}),
\]
where \(a'(z)\ne0,\ b_0(z)\ne0\), and \(1\le k-e<p\). The coefficient of \(t^{k-e-1}\) in \(\det(\partial(A,B)/\partial(z,t))\) is \((k-e)a'(z)b_0(z)\ne0\). Thus the projective differential has rank two over the function field. Euler's identity \(\sum x_i\partial_i C=h C\), with \(h\ne0\) in the field, implies that the homogeneous Jacobian has rank three.

Suppose now, for contradiction, that the homogeneous Jacobian vanishes identically. Choose a factor line \(L_0\) of minimum multiplicity \(m_0\). For each intersection \(b\in L_0\), let \(\nu_{L_0,b}\) be the vanishing order on \(L_0\) of the nonzero scalar \(R_{L_0}\). We show \(2\nu_{L_0,b}\ge M\).
* If \(e\ge M\), the assertion follows from \(\nu_{L_0,b}\ge e\).
* Otherwise \(e<M\), so by the local claim \(C_e\) has constant projective direction, i.e. \(C_e=c_0 D_e\) for a nonzero homogeneous binary form \(D_e\). For every incident \(L\) whose normal direction \(a_L^{[p]}\) differs from \(c_0\), the congruence along \(L^{m_L}\) implies that \(D_e\) is divisible by the \(m_L\)-th power of its local linear equation (apply a linear functional annihilating the normal but not \(c_0\), and take initial degree). There is at most one incident line with normal direction \(c_0\). There must be exactly one, say \(L_s\), since otherwise \(e\ge M\). In particular \(e\ge M-m_s\).
* If \(L_0=L_s\), then \(\nu_{L_0,b}\ge e\ge M-m_0\ge M/2\), because at least one other incident line has multiplicity at least \(m_0\).
* If \(L_0\ne L_s\), the initial vector vanishes in direction \(L_0\), so \(\nu_{L_0,b}\ge e+1\ge M-m_s+1\). Also \(\nu_{L_0,b}\ge m_s\): restrict to \(L_0\) a linear functional of \(C\) annihilating \(a_{L_s}^{[p]}\) but not \(a_{L_0}^{[p]}\), and use divisibility by \(L_s^{m_s}\). Thus \(2\nu_{L_0,b}\ge M+1\).

Sum over the distinct intersection points on \(L_0\). Since each other projective line intersects \(L_0\) exactly once, \(\sum_b M_b=p+h+(t-1)m_0\ge p+h\), where \(t\ge1\) is their number. But \(R_{L_0}\) has degree \(h\), so
\[
 2h\ \ge\ \sum_b2\nu_{L_0,b}\ \ge\ p+h>2h.
\]
This contradiction proves nonvanishing of the Jacobian.

Finally, in coordinates \(L=x_3\), the first two components are divisible by \(x_3^{m_L}\); their tangential derivatives remain divisible by that power, and their normal derivatives by \(x_3^{m_L-1}\). In every determinant term at most one normal derivative can occur, proving divisibility by \(L^{2m_L-1}\). Distinct factors are coprime. The nonzero determinant has degree \(3(h-1)\); the inequalities follow, proving the lemma.

## 3. Ternary classification threshold

For a deletion-minimal ternary product with codimension \(p-1+j\) we have degree \(p+h\), \(h=j+2\le p-1\). The decomposition's gcd is 1, since otherwise a common factor of the split product could be deleted and the remainder would still belong to \(J\). Every factor has multiplicity less than \(p\) by deletion-minimality in rank three. The lemma gives
\[
 p+h\le3(h-1),\qquad p\le2h-3=2j+1.
\]
At equality the inequalities force \(2m_L-1=m_L\) for every direction, so all multiplicities are one; degree equality forces the asserted determinant identity. In particular rank three is excluded at every \(p>2j+1\).

## 4. Contraction and induction on rank

Let a deletion-minimal product of rank \(r\ge4\) have codimension \(p-1+j\). Take a factor \(L\) of multiplicity \(m<p\); put \(L=x_r\), remove its \(m\) copies, and restrict all remaining forms to \(x_r=0\). They are nonzero and span rank \(r-1\). Their product still lies in the Frobenius ideal of the other variables: the coefficient of \(x_r^m\) in the original product lies in that ideal, since \(m<p\). The resulting number of forms minus rank is \(c+1-m\le c\). Choose any deletion-minimal subproduct of this contraction. Its rank \(t\le r-1\), codimension \(p-1+j'\le c\) (deletion cannot increase codimension), and \(j'\ge0\) by the degree bound.

When \(p>2j+1\), induction on rank, starting from the ternary exclusion and the rank-one/two cases, gives \(t\le2\). The lifted forms together with \(L\) belong to a proper rank-at-most-three subspace of the original coordinate-form space. Its mass is at least \(p+1\), since the projected minimal product has at least \(p\) factors. The proper-span bound gives at most \(j+3\), a contradiction for \(p>2j+1\) (also at \(j=0,p\ge3\)). Thus all deletion-minimal products have rank at most two in this range.

At the boundary \(p=2j+1,\ j\ge2\), induct instead using rank at most three. The contracted subproduct cannot have \(t\le2\) by the same proper-span contradiction. Therefore \(t=3\), and the ternary bound forces \(j'=j\). It has \(3(j+1)\) distinct projected forms, and \(m=1\) because \(c'=c\le c+1-m\). If \(r\ge5\) these lifted forms with \(L\) lie in a proper rank-four subspace, which has mass at most \(j+4<3(j+1)+1\). Contradiction.

If \(r=4\), the same reasoning works for every direction \(L\): \(m=1\), and the minimal projected subproduct has \(3(j+1)\) factors, exactly all the remaining forms. Its directions are distinct by the equality case of the ternary lemma. Hence the original multiset is simple and no three projective points are collinear (projection from one of them would identify the other two). From each form there are then \(3(j+1)\) distinct projected directions. Section 1 bounds this number by \(j+r-1=j+3\), impossible. This completes the boundary rank bound.

## 5. From minimal products to exact primitive classification

Rank-one minimal products have precisely \(p\) proportional factors. Rank-two minimal products of degree \(p+j+1<2p\) have exactly the stated coprime Frobenius coefficient pairs: a common factor can be deleted, and a proper subproduct in the Frobenius ideal forces the complementary factor to divide both coefficients by uniqueness.

For \(p>2j+1\), any strictly larger permanull space containing a binary coprime core has a primitive enlargement of lower codimension. The rank theorem applies also at every smaller excess. Its obstruction is a zero coordinate, \(p\) proportional forms, or a smaller binary product. Restrict its coordinate forms to the given binary core. A zero is impossible, and any other obstruction gives a proper subproduct in the Frobenius ideal, which contradicts coprimality. Free coordinates can be removed throughout since they remain free in every enlargement. Therefore the listed binary cores are indeed primitive. The finite-field bound and examples in the preceding uniform theorem apply verbatim.

## 6. Sharp ternary examples at every boundary prime

Write \(p=2j+1,\ j\ge2\). The following two split products have degree \(3(j+1)\), rank three, and every expanded monomial has some exponent at least \(p\):
\[
 P_A=xyz(x^j-y^j)(y^j-z^j)(z^j-x^j),
\]
\[
 P_B=(x^{j+1}-y^{j+1})(y^{j+1}-z^{j+1})(z^{j+1}-x^{j+1}).
\]
Indeed the three-difference product is the Vandermonde alternant in the indicated powers. Its exponent triples are permutations of \((2j+1,j+1,1)\) for \(P_A\) and \((2j+2,j+1,0)\) for \(P_B\). For \(P_A\) the factors split already over \(F_p\), since \(j\mid p-1\); for \(P_B\) they split whenever \(F\) contains all \((j+1)\)-st roots of unity. Both are simple.

In the projective plane of coefficient directions, these are supported on the three sides of the coordinate triangle. For \(P_A\) there are the three vertices and \(j\) interior points on each side; for \(P_B\) there are \(j+1\) points on each side and no vertices. A non-side line contains at most three selected points, and a side contains at most \(j+2<p+1\). Thus there is no subproduct with at least \(p+1\) factors spanning rank at most two, and there are no zero or repeated forms. Every smaller-excess primitive obstruction is binary or rank one by the strict-threshold theorem. Consequently neither core has a strictly larger permanull enlargement. These are primitive examples.

At \(j=2,p=5\) these are exactly the two ternary families already classified (signed-coordinate and Hesse). The boundary classification for larger \(j\), including \(j=3,p=7\), remains open here.

## Scope

All arguments are algebraic, work over every field of the given characteristic, and use no enumeration or virtual-root premise. The sharp threshold theorem closes the binary regime in every allowed excess. The exact ternary incidence classification at equality is the next frontier, as is the higher-excess region \(p<2j+1\). Independent review and comparison against prior literature are pending.
