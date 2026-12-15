# Common-degree quintics satisfy four-cube containment

Agent 82, 2026-12-15. **Complete author-level proof of the restricted homogeneous common-degree theorem through degree five; independent mathematical review and scoped novelty assessment pending.** This is not a second answer to the unrestricted original [MO 511761](https://mathoverflow.net/questions/511761/product-vs-sum-in-mathbb-cx-y-z), which was externally refuted by unequal-degree forms (see [canonical dossier](../../dao-product-cube-containment/README.md)). A17's earlier [quartic theorem](common-quartic-containment-agent17.md) and [weighted-basepoint-free ramification obstruction](quadratic-syzygy-ramification-agent17.md) left the basepoint-free quintic residual. The new proof excludes its full quadratic witnesses, even with arbitrary shared components, nontransverse intersections, weighted basepoints and singular curves. It uses no classification of cubic surfaces or Kummer covers.

## Theorems

Let \(S=\mathbb C[x,y,z]\).

**Theorem 1 (common-degree containment through quintics).** For any four homogeneous forms \(A_1,A_2,A_3,A_4\) of the same degree \(0\le q\le5\),
\[
 \prod_{i=1}^4 A_i^2\in (A_1^3,A_2^3,A_3^3,A_4^3).
\]
There are no regularity or basepoint assumptions.

**Theorem 2 (low-degree full-syzygy exclusion).** Suppose \(q\ge3\), the four degree-\(q\) forms \(A_i\) are nonzero and have no common projective zero, and \(0\le e\le2\) satisfies \(3q+3>7e\). There do not exist four nonzero homogeneous degree-\(e\) forms \(L_i\) such that
\[
 \sum_{i=1}^4 L_i A_i^3=0. \tag{1}
\]
In particular every basepoint-free common-degree quadruple with \(q\ge4\) has no **full** cube syzygy of coefficient degree at most two. Sparse relations may exist and are not ruled out by Theorem 2.

We give the algebraic reductions and the geometric proof explicitly. Standard ingredients: two-generator and dimension-two Briançon–Skoda, Artinian complete-intersection Gorenstein duality, plane Bézout, normalization and degree of line bundles on projective curves, the characteristic-zero Jacobian criterion, and Riemann–Hurwitz.

## 1. Filtered reduction for the basepointed and no-regular-triple cases

A zero factor is trivial. If there is a common homogeneous gcd \(H\), divide by it, apply the theorem in the reduced degree, and multiply the identity by \(H^8\); the coefficients of the original cubes acquire the factor \(H^5\). A nonzero constant factor in the reduced common-degree-zero case is a unit. Thus assume \(q>0\) and gcd one.

Write \(f_i=A_i^3\), \(D=3q\), \(P=\prod A_i^2\), \(T=8q\). In the gcd-one case two generic homogeneous linear combinations \(f,g\) of the \(f_i\) are coprime: after choosing nonzero \(f\), avoid the finitely many subspaces of combinations divisible by an irreducible factor of \(f\). The finite projective intersection \(f=g=0\) can be avoided by a line \(\ell=0\).

Let \(R=S/(f,g)\), \(B=R/(\ell-1)\), and let \(B_j\) be the filtered subspace given by dehomogenized polynomials of degree at most \(j\) (zero for negative \(j\)). The regular sequence \(f,g,\ell\) gives a finite free graded \(\mathbb C[\ell]\)-module \(R\): homogeneous lifts of a basis of \(R/(\ell)\) generate by degree induction and are independent by reduction modulo \(\ell\) and its nonzerodivisor property. Consequently \(R_j\to B\) is injective with image \(B_j\), and \(\mathrm{gr}(B)=R/(\ell)\), a binary Artinian complete intersection with socle degree \(s=2D-2=6q-2\).

Choose a functional \(\lambda:B\to\mathbb C\) annihilating \(B_{s-1}\) and nonzero on the top graded quotient. Multiplication pairing via \(\lambda\) is perfect: a nonzero leading term in degree \(i\) pairs nontrivially with a complementary leading term in degree \(s-i\) by graded Gorenstein duality. Hilbert-function symmetry gives \(B_j^\perp=B_{s-j-1}\); also \((\operatorname{ann}h)^\perp=hB\) for any \(h\in B\). Thus
\[
 h B=h B_{5q}\quad\text{if}\quad hB\cap B_{q-3}=0, \tag{2}
\]
because the orthogonal complement of \(\operatorname{ann}h+B_{5q}\) is \(hB\cap B_{s-5q-1}\).

On the affine plane \(\ell=1\), \(P^3=\prod f_i^2\in (f_i)^8\subset (f_i)^6\); hence \(P\) is integral over \((f_i)^2\) and dimension-two Briançon–Skoda gives \(P\in(f_i)\) there. Its image in \(B\) is in \(\sum_i f_i B\). If (2) holds for each \(h=f_i\), replace the multipliers by elements of \(B_{5q}\), lift them to \(R_{5q}\), and use injectivity of \(R_T\to B\). This gives \(P\in(f_i)\) homogeneously in \(S\).

If \(q\le2\), condition (2) is automatic. If there is a common projective basepoint \(p\) of the \(A_i\), then \(f,g,h=f_i\) all vanish to order at least three there, and \(p\) is in the chart \(\ell=1\). Any element of \(hB\cap B_{q-3}\) is represented by a polynomial of degree at most \(q-3\le2\) in the affine ideal \((f,g,h)\). Its order at \(p\) is at least three, so the polynomial is zero. This proves the basepointed cases. It is also a direct proof of the corresponding range in the earlier [all-degree saturation criterion](basepoint-saturation-agent82.md).

Suppose now the four forms are basepoint-free, but every triple has a common projective zero. Some pair, say \(A_1,A_2\), is coprime: otherwise choose a positive-degree common component of \(A_1,A_2\) and one of \(A_3,A_4\); their curves meet by Bézout, contradicting basepoint-freeness. Take \(f=A_1^3,g=A_2^3\) above. For each \(h=A_3^3,A_4^3\) the corresponding triple has a basepoint \(p_h\), and the same degree/order argument proves (2). The other two images are zero in \(B\). Thus containment holds here as well. This filtered argument overlaps A17's earlier reduction; it is included for a self-contained proof.

## 2. A nonmembership witness must have four terms

Only a basepoint-free quadruple with a regular triple and \(3\le q\le5\) remains. Relabel the regular triple \(A_1,A_2,A_3\). The Artinian complete intersection \(Q=S/(A_1^3,A_2^3,A_3^3)\) has socle degree \(9q-3\). If \(P\notin A_4^3 Q\), perfect pairing \(Q_{8q}\times Q_{q-3}\to\mathbb C\) gives a nonzero \(E\in S_{q-3}\) such that
\[
 EA_4^3=\sum_{i=1}^3 L_i A_i^3,\qquad
 EP\ne0 \text{ in } Q. \tag{3}
\]
Indeed, the orthogonal complement of \(A_4^3Q_{5q}\) is the kernel of multiplication by \(A_4^3\) on \(Q_{q-3}\), by the perfect pairing of degrees \(4q-3\) and \(5q\). The coefficients \(L_i\) can be taken homogeneous of degree \(q-3\), since the ideal is homogeneous. Necessarily \(EA_4^2\notin(A_1,A_2,A_3)\), since multiplying such an identity by \(\prod_{i=1}^3 A_i^2\) would make \(EP=0\) in \(Q\).

If at most two of \(L_1,L_2,L_3\) are nonzero, let \(J\) be the ideal generated by the corresponding at-most-two \(A_i\). Then
\[
 (EA_4^2)^3=E(EA_4^3)^2\in J^6=(J^2)^3.
\]
Thus \(EA_4^2\in\overline{J^2}\subset J\) by the two-generator Briançon–Skoda theorem in a regular ring. This contradicts the preceding necessity. (The zero-term case is impossible in a domain.) This sparse-witness lemma does not assert that the mere existence of a sparse syzygy resolves other possible witnesses; it kills the individual obstruction (3).

Consequently a failure requires four nonzero coefficient forms in (1), of degree \(q-3\le2\), with the fourth coefficient \(-E\). It remains to prove Theorem 2.

## 3. Geometry of a hypothetical full low-degree relation

Assume (1). Divide the \(L_i\) by their common homogeneous gcd; retain the notation \(e\) for the resulting degree. Then \(0\le e\le2\), \(\gcd(L_1,L_2,L_3,L_4)=1\), and the strict inequality \(3q+3>7e\) persists.

**Every triple of the \(A_i\) is regular.** If three vanish at a projective point \(p\), the fourth \(A_j\) is nonzero there. In a local affine chart (1) would force \(L_j\in\mathfrak m_p^3\), impossible for a nonzero polynomial of degree at most two. In particular every pair of \(A_i\) is coprime: a common component of a pair would meet a third positive-degree curve. Also, on any irreducible component \(C\) of \(A_i=0\), the restrictions of any two of the other \(A_j\) have no common zero, by triple regularity.

Put \(F_i=L_i A_i^3\), of degree \(n=3q+e\); their sum is zero. No two \(F_i\) are proportional: because the corresponding \(A_i\) are coprime, such proportionality would force \(A_i^3\mid L_j\), but \(3q>e\). In particular all three pair sums
\[
 P_1=F_1+F_2,\qquad P_2=F_1+F_3,\qquad P_3=F_1+F_4
\]
are nonzero. Each is also minus the sum of the complementary pair.

We use repeatedly the following elementary degree fact on an irreducible plane curve \(C\) of degree \(c\). On its normalization, a nonzero restriction of a degree-\(d\) homogeneous form is a section of a line bundle of degree \(dc\). For two nonzero sections of that bundle, the rational-function degree of their ratio is \(dc-\deg B\), where \(B\) is their common-zero divisor (pointwise minimum of their orders). This follows by cancelling the common divisor in the two sections; the resulting basepoint-free pencil has pullback of \(\mathcal O_{\mathbb P^1}(1)\) of that degree. The formula also covers a constant ratio, with degree zero. Cubing the ratio multiplies its degree by three.

### 3.1 Components of pair sums away from the weighted factors are repeated

Let \(C\) be an irreducible component of a pair sum \(P=F_i+F_j=-F_k-F_l\), not a component of any \(F_a\). All restrictions of \(A_a,L_a\) to its normalization are nonzero. On \(C\),
\[
 (A_i/A_j)^3=-L_j/L_i,\qquad
 (A_k/A_l)^3=-L_l/L_k.
\]
Write \(B_{ij}\), \(B_{kl}\) for the common-zero divisors of the respective \(A\)-pairs on the normalization. The degree fact gives
\[
 \deg B_{ij},\ \deg B_{kl}\ \ge (q-e/3)c. \tag{4}
\]
Their supports are disjoint, since the four \(A_a\) are basepoint-free.

If \(C\) occurred with multiplicity one in \(P\), some homogeneous partial derivative \(\partial P/\partial x_r\) would restrict to a nonzero section on \(C\): in characteristic zero an irreducible defining equation has a nonzero derivative of strictly smaller degree, and differentiating the simple factor gives the claim. On the normalization each term in the derivative of \(L_iA_i^3+L_jA_j^3\) vanishes along \(2B_{ij}\), because it contains \(A_i^2\) or \(A_j^2\); the complementary expression gives vanishing along \(2B_{kl}\). Their disjointness and (4) yield
\[
 (n-1)c\ \ge 2\deg B_{ij}+2\deg B_{kl}
 \ \ge 4(q-e/3)c.
\]
This is impossible because \(n-1=3q+e-1<4(q-e/3)\) is precisely \(3q+3>7e\). Thus every such component occurs at least twice. This argument works on arbitrary singular curves because all orders and degrees are on their normalizations.

### 3.2 Shared weighted factors, including the common gcd

Let \(G=\gcd(F_1,F_2,F_3,F_4)\), \(g=\deg G\), and \(\widehat F_i=F_i/G\), of degree \(N=n-g\). Put \(\widehat P_s=P_s/G\). We analyze an irreducible polynomial \(R\), using its valuation \(v_R\). At most one \(A_i\) is divisible by \(R\).

First suppose \(R\) divides at least two \(F_i\) but not \(G\). Then it divides no \(A_i\). For if \(R\mid A_i\) and \(R\mid F_j\) for some \(j\ne i\), the complementary forms \(A_k,A_l\) have no common zero on \(R=0\) by triple regularity, and neither is identically zero there. Restrict (1) to this curve. If \(L_k,L_l\) are both nonzero on it, their ratio has degree at most \(e\deg R\), while \((A_k/A_l)^3\) has degree \(3q\deg R\), contradiction. If exactly one coefficient vanishes identically, the other nonzero term cannot cancel. Therefore both \(L_k,L_l\) are divisible by \(R\), making \(R\mid G\), contradiction. This proves the assertion. Consequently such a shared \(R\) divides at least two \(L_i\). Since the sum of the four \(F_i\) is zero and their minimum valuation at \(R\) is zero, at least two have valuation zero; hence exactly two are positive. Of the three pair partitions, only the one grouping the two positive valuations can give a \(\widehat P_s\) divisible by \(R\).

Next let \(R\mid G\), and put \(k=v_R(G)\ge1\). Because the coefficient tuple is primitive, exactly one \(A_i\) is divisible by \(R\), say \(v_R(A_i)=a\ge1\). Indeed, if none were, all \(L_j\) would be divisible by \(R\); and the other three \(F_j\) require \(R\mid L_j\), so \(R\nmid L_i\). Thus
\[
 v_R(F_i)=3a\ge3,\qquad v_R(F_j)=v_R(L_j)\le2\ (j\ne i).
\]
The minimum \(k\le2\) occurs among at least two of these three other indices. If it occurs three times, the reduced tuple has three zero valuations and one positive, so no \(\widehat P_s\) is divisible by \(R\). If it occurs twice, the third other coefficient has valuation \(>k\); since it is at most two, \(k=1\) and its reduced valuation is one. The reduced valuation at index \(i\) is \(3a-1\ge2\). Only the partition grouping these two positive indices can give a divisible \(\widehat P_s\), and its valuation is exactly one (the two valuations are unequal). **Thus any common-gcd prime occurs at most once among the reduced pair sums and then only simply.** In this case it divides at least three coefficient forms.

These facts imply two bounds.

* Any simple irreducible component of any \(\widehat P_s\) must divide some \(F_i\), by §3.1. If \(R\mid P_s\) and \(R\mid F_i\), the pair expression containing \(i\) implies that \(R\) divides another \(F_j\). Hence it is a shared weighted factor as just analyzed. Each shared prime occurs in at most one reduced pair sum and divides at least two \(L_i\). The sum \(\sigma\) of the degrees of all simple components, counted across the three reduced pair sums, therefore satisfies \(\sigma\le \frac12\sum_i\deg L_i=2e\).
* No repeated factor of a \(\widehat P_s\) divides any \(A_i\). Outside \(G\) this was proved by the cross-factor exclusion; inside \(G\) every occurrence is simple. Also \(G\mid\prod_i A_i^2\), because at each prime of \(G\) its exponent \(k\le2\) belongs to a unique \(A_i\) with exponent at least one.

This is why weighted basepoints or shared coefficient components cause no unaccounted loss in the following degree count.

## 4. The weighted map cannot be dominant

Consider the rational map
\[
 \phi:\mathbb P^2\dashrightarrow\{\textstyle\sum Z_i=0\}\simeq\mathbb P^2,
 \quad [x:y:z]\mapsto[\widehat F_1:\widehat F_2:\widehat F_3:\widehat F_4].
\]
The reduced forms have gcd one. Suppose it is dominant. Then the homogeneous Jacobian determinant
\[
 J=\det(\partial\widehat F_i/\partial x_j)_{1\le i,j\le3}
\]
is nonzero of degree \(3(N-1)\): dominance projectively implies dominance of the affine homogeneous map (scale by an \(N\)-th root), and characteristic zero gives the Jacobian criterion. Any three of the four gradient rows have determinant \(\pm J\), since their sum is zero.

For a prime \(R\mid A_i\) of exponent \(a\), the derivative row of \(\widehat F_i\) has all entries divisible by \(R^{3a-1}\) if \(R\nmid G\), and by \(R^{3a-k-1}\) if \(k=v_R(G)>0\). These exponents are at least \(2a\) and \(2a-k\), respectively. Thus \(\prod_i A_i^2/G\) divides \(J\), with degree \(8q-g\), using pairwise coprimality.

For each reduced pair sum let \(D_s\) be the product of its irreducible factors with exponents one less than their multiplicities. Every derivative of \(\widehat P_s\) is divisible by \(D_s\). The three gradient rows of the reduced pair sums are obtained from the first three \(\widehat F_i\) rows by the constant matrix
\[
 \begin{pmatrix}1&1&0\\1&0&1\\0&-1&-1\end{pmatrix},
\]
whose determinant is 2. Hence \(D_1D_2D_3\mid J\), including multiplicities even when different pair sums share factors. By §3.2 this product is coprime to \(\prod_i A_i^2/G\). A repeated factor of multiplicity \(r\ge2\) contributes \(r-1\ge r/2\) to the derivative exponent. Consequently
\[
 \deg(D_1D_2D_3)\ \ge (3N-\sigma)/2\ \ge 3N/2-e.
\]
Combining both divisibilities gives
\[
 3(N-1)\ \ge 8q-g+3N/2-e.
\]
Substitute \(N=3q+e-g\) and rearrange to obtain \(5e\ge7q+g+6\), impossible for \(q\ge3,\ e\le2,\ g\ge0\). This contradiction proves nondominance without any smoothness or finiteness assumption on the rational map.

## 5. The curve-image case is also impossible

The image is not a point because no two \(F_i\) are proportional. It is therefore an irreducible curve in the target plane.

First \(G\) must be constant. Otherwise choose a prime \(R\mid G\) and use the notation of §3.2. The restriction of \(\widehat F_i\) to \(R=0\) is zero, while at least two of the other \(\widehat F_j,\widehat F_l\) restrict nontrivially (their original valuations equal \(k=v_R(G)\)). Their ratio on the normalization is
\[
 \frac{\widehat F_j}{\widehat F_l}
   =\frac{L_j/R^k}{L_l/R^k}\left(\frac{A_j}{A_l}\right)^3.
\]
This is a rational-function identity obtained by cancelling \(G\) and the equal powers of \(R\); its denominators are nonzero generically on \(R=0\). The ratio cannot be constant: the restrictions of \(A_j,A_l\) are basepoint-free there by triple regularity, so the cubed ratio has degree \(3q\deg R\), whereas the ratio of the residual coefficients has degree at most \((e-k\deg R)\deg R\). Hence the restriction of \(\phi\) to \(R=0\) is nonconstant with image dense in the coordinate line \(Z_i=0\) of the target plane. Its global curve image would have to be that line, contradicting the nonzero polynomial \(\widehat F_i\). Thus \(G\) is constant.

Now the image curve has rational normalization. Indeed, restrict the rational map to a line through two points of its domain with distinct images; the resulting nonconstant map from \(\mathbb P^1\) to the normalization forces genus zero by Riemann–Hurwitz. Choose a parameter on the normalized image \(\mathbb P^1\), whose pullback is \(U/V\) for coprime homogeneous forms \(U,V\) of the same positive degree \(s\). The normalization morphism to the target is represented by four binary homogeneous forms \(B_i(u,v)\) of common degree \(m>0\) without a common projective zero. The ratios of \(F_i\) equal those of \(B_i(U,V)\).

The forms \(B_i(U,V)\) have gcd one: at a prime \(R\), the images of \(U,V\) in the function field of \(R=0\) are not both zero, and the \(B_i\) have no common projective zero even over an extension of \(\mathbb C\). The common rational proportionality factor relating the two tuples has no denominator (a denominator prime would divide all the \(B_i(U,V)\)), hence is polynomial, and is constant since \(G=1\). After scalar normalization
\[
 F_i=B_i(U,V),\qquad 3q+e=ms. \tag{5}
\]
There exists a projective common zero \(p\) of \(U,V\) by Bézout. All \(F_i\) vanish there to order at least \(m\). Some \(A_i(p)\ne0\), so the corresponding \(L_i\) has order at least \(m\) at \(p\). Hence \(1\le m\le e\le2\), immediately impossible for \(e=0\).

The binary forms \(B_i\) are pairwise coprime. Otherwise a common binary linear factor yields a homogeneous form \(H=\alpha U+\beta V\) of degree \(s=(3q+e)/m>e\), dividing two \(F_i\). Each irreducible component of \(H\) is a shared weighted factor outside \(G\), so divides no \(A_a\) by §3.2. Thus \(H\) divides both corresponding \(L_i\), contradiction to \(s>e\).

Restrict \(U,V\) to a general line avoiding their finite common zero set and not contained in any \(F_i=0\). Their restrictions define a morphism \(t:\mathbb P^1\to\mathbb P^1\) of degree \(s\). The four pairwise-coprime \(B_i\) have disjoint root sets. At a root of \(A_i\) on this line of multiplicity \(a\ge1\), the pullback of a root of \(B_i\) of multiplicity \(r\le m\) has order \(r b=\operatorname{ord}(F_i)\ge3a\), where \(b\) is the local degree of \(t\). If \(m=1\) this gives \(b-1\ge2a\); if \(m=2\), \(b\ge\lceil3a/2\rceil\ge a+1\), so \(b-1\ge a\). Since the four root sets correspond to disjoint fibers, summing over the degree-\(q\) zero divisors of all four \(A_i\) gives total ramification at least \(8q\) when \(m=1\), or \(4q\) when \(m=2\). But by Riemann–Hurwitz it is \(2s-2\). For \(m=1\), (5) yields \(2s-2=6q+2e-2<8q\) since \(q\ge3,e\le2\). For \(m=2\), \(2s-2=3q+e-2\le3q<4q\). Both are contradictions. This completes Theorem 2.

## 6. Conclusion, scope, and evidence

For \(3\le q\le5\), a nonmembership witness (3) would have four nonzero coefficients of degree \(e=q-3\), and \(3q+3>7e\). Theorem 2 rules it out. Section 1 covers all basepointed, no-regular-triple, common-factor and smaller-degree cases. Thus Theorem 1 is proved.

This closes the complete homogeneous quintic subclass and independently recovers the earlier quartic range. The earlier quadratic-syzygy obstruction on a Kummer cover was limited to a weighted-basepoint-free map; here the normalized pair-sum derivative lemma and explicit shared-factor analysis handle every degenerate weighted basepoint configuration. No assumption about general-position coefficients is used. It also excludes all full linear and quadratic cube syzygies for basepoint-free common degree \(q\ge4\). For common degree \(q\ge6\), witnesses can have coefficient degree \(\ge3\); the argument does not classify them (in particular triple regularity and the strict derivative inequality can fail). The unrestricted unequal-degree assertion remains externally refuted.

[Exact finite checks](../sims/quintic_syzygy_agent82.py) replay the small valuation patterns, inequality cases, and exact modular-rank certificates for several regular-triple quintic examples, including a sparse duplicate-form example. They are supporting diagnostics, not the proof or an exhaustive search over polynomial coefficients. The analytic argument is not formalized end-to-end in Lean. In particular, the decisive new reasoning is §§3.1–3.2 and the disjoint Jacobian divisibilities in §4; independent reviewers should check these, the curve-image normalization argument, and the use of Briançon–Skoda in the sparse witness lemma. No original-solution count increment or external priority claim is made.
