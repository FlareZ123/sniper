# Full-grid polynomial method for the nonsplit high-excess infinity branch

Agent 26, 2026-12-12, issue #4332. New analytic necessary conditions; independent review pending.

## 1. Grid decomposition lemma

Let \(p=17\). A set \(C\subset\mathbb F_p^2\) of size \(jp+d\), with \(j=1\) or \(2\) and \(d<p\), meets every affine line in each of \(E\) selected directions at least \(j\) times. Assume that an omitted direction has been made the parallel class \(y=\mathrm{constant}\), so all selected forms are \(x+ty\) for \(t\in T\subset\mathbb F_p\), \(|T|=E\). Define
\[
H(t,z)=\prod_{(x,y)\in C}(z-x-ty),\quad A(t)=\prod_{t_0\in T}(t-t_0),\quad B(z)=z^p-z.
\]
At every grid point \((t_0,z_0)\in T\times\mathbb F_p\), at least \(j\) distinct linear factors of \(H\) vanish. Hence \(H\) is in \((A,B)^j\). More explicitly, use the unique division basis \(t^u z^v A^rB^s\), with \(0\le u<E,0\le v<p\). Its highest terms are distinct monomials, and division does not increase total degree. Evaluating at the grid kills the coefficient of \(A^0B^0\); for \(j=2\), the two first derivatives, with \(A'(t_0)\ne0,B'(z_0)=-1\), kill the coefficients of \(A^1B^0,A^0B^1\). This proves the claimed ideal membership with degree control. Collect terms with \(r+s\ge j\) to obtain:
\[
j=1:\quad H=AU+BQ,\quad \deg U\le d+(p-E),\quad\deg Q\le d;
\]
\[
j=2:\quad H=A^2U+ABV+B^2Q,\quad
\deg U\le d+2(p-E),\quad\deg V\le d+(p-E),\quad\deg Q\le d .
\]
When collecting terms, place all terms with \(r=0\) in the \(B^jQ\) term, and terms with \(r>0\) in the other terms. At any \(t_0\in T\), \(Q(t_0,z)=H(t_0,z)/B(z)^j\), a monic degree-\(d\) split polynomial. The degree bound on \(Q\) and \(E>d\) identify it uniquely with the directional virtual polynomial whenever the latter exists.

For any selected point \((x,y)\in C\), on its dual line \(z=x+ty\) we have \(B(z)=y(t^p-t)=yA(t)D(t)\), with \(D=(t^p-t)/A\). Since \(H\) is identically zero on that line, we get the polynomial line identities
\[
U+yDQ=0\quad(j=1),\qquad U+yDV+y^2D^2Q=0\quad(j=2).
\]
Here each identity is restricted to that selected dual line, and \(D(t_0)\ne0\) for \(t_0\in T\).

If \(Q(t_0,z_0)=0\), the corresponding grid point is on at least \(j+1\) distinct selected dual lines, which have different slopes. Evaluating the identities at that grid point gives a polynomial in the slope of degree at most \(j\) vanishing at more than \(j\) distinct slopes. Thus \(U=Q=0\) for \(j=1\), and \(U=V=Q=0\) for \(j=2\), at every grid zero of \(Q\).

## 2. Consequence for irreducible residuals

Suppose \(Q\) is a single absolutely irreducible polynomial of degree \(d\ge2\), monic in \(z\). It cannot divide all of the other coefficients \(U,V\), since then \(Q\) would divide \(H\), which is a product of affine linear polynomials. By Bézout, the number \(R\) of distinct grid roots of \(Q\) is at most \(d(d+j(p-E))\), applying the bound to one coefficient not divisible by \(Q\). Its nonzero \(z\)-discriminant has degree at most \(d(d-1)\) in \(t\). At a selected \(t_0\) with \(r\) distinct roots it has order at least \(d-r\), as in the earlier [signed Radon/projective proof](seventeen-221-signed-radon-projective-agent26.md). Therefore
\[
R\ge Ed-d(d-1)=d(E+1-d),
\qquad 2d\ge E+1-j(p-E).
\]
For \(E=17\), this yields \(d\ge9\) for both \(j=1,2\). For \(E=16,j=2\), it yields \(d\ge8\); for \(E=16,j=1\), \(d\ge8\).

This applies to a single nonlinear residual after all genuine linear point factors have been deleted. In the E16/E17 infinity cases these point factors are genuine and distinct by the earlier disjoint-ray argument. If a full line was deleted first, the corresponding onefold residual has the same property. In the E16,b11 heavy case there is no full line at infinity and at most one nonlinear factor by the previous degree >=6 bound, so its degree is now >=8. The E16,b12 two-nonlinear-factor case is not settled by this argument.

## 3. E17 double-cover case: excluding degree nine

Assume \(E=p=17,j=2\), \(C\) has no full affine line, and \(Q\) is the single nonlinear absolutely irreducible residual, with degree \(d\le13\). Now \(A=t^p-t,D=1\) and all three coefficients \(U,V,Q\) have degree at most \(d\). For each \(y\in\mathbb F_p\) put \(F_y=U+yV+y^2Q\).

No \(F_y\) can be the zero polynomial. If it were, then \(U=-yV-y^2Q\), hence
\[
H=(B-yA)\bigl(AV+(B+yA)Q\bigr).
\]
But \(B-yA=(z-yt)^p-(z-yt)\) is the product of all \(p\) distinct affine linear factors \(z-yt-x\). The original \(C\) would contain a full affine line in its omitted direction, contrary to hypothesis. Thus \(F_y\) contains each selected dual line of slope \(y\) as a factor, and its number \(m_y\) is at most \(d\).

We first show that if the linear span of \(U,V,Q\) has dimension at most two, then \(d\ge12\). Dimension one is impossible since \(Q\) cannot divide \(H\). In dimension two, the projective class \([F_y]\) in the pencil is obtained by a nonconstant degree-at-most-two map of \(y\): if a fixed projective class occurred at three distinct slopes, their Vandermonde vectors \((1,y,y^2)\) would span the three-dimensional coefficient domain and the image would have dimension one. Each pencil member therefore has at most two distinct slopes of selected lines.

On any selected dual line, at most \(d\) of its \(p\) finite grid points have \(Q=0\), because \(Q\) has no line component. At each of the other at least \(p-d\) points, exactly two selected dual lines meet (the corresponding root of \(H\) in \(z\) has multiplicity two). This point is not a base point of the pencil because \(Q\ne0\), so the second line must be in the same pencil member as the first, and must have the other slope. There are at least \(p-d\) distinct lines of that second slope. Applying the same argument to one of them gives at least \(p-d\) lines of the first slope. Since all are distinct line factors of one polynomial of degree at most \(d\), \(2(p-d)\le d\), giving \(d\ge12\).

Now suppose \(d=9\). The lower bound in Section 2 gives \(R\ge81\), and Bézout with a coefficient not divisible by \(Q\) gives \(R\le81\). Thus there are exactly 81 distinct finite grid base points. Homogenize \(Q,U,V\) to degree nine. Any coefficient not divisible by \(Q\) meets its projective curve in exactly those 81 simple intersections, with no others. If both \(U,V\) are not divisible by \(Q\), their restrictions are nonzero sections of the same degree-nine line bundle on the normalization of the projective irreducible curve \(Q=0\). Their zero divisors are identical: simple intersection implies smoothness and transversality at each of the 81 points, and no other zero. Their quotient is a regular nowhere-zero function on a complete irreducible curve, hence constant. It follows that \(U-\lambda V\) is a scalar multiple of \(Q\) (over the algebraic closure, and consequently the three original polynomials have rank at most two over \(\mathbb F_p\)). If one coefficient is already divisible by \(Q\), the same rank bound is immediate from the degree bound. The pencil argument contradicts \(d=9\).

**Conclusion:** for a full-grid double cover without a full line, a single nonlinear absolutely irreducible residual has degree at least ten. If its degree is ten or eleven, the three coefficient polynomials must be linearly independent. This is purely analytic.

In the original E17 mass221 problem, the missing set \(M\) has size 47. When it contains no full line, delete its genuine distinct linear factors as justified in the previous proof. There is exactly one nonlinear factor (previous degree bound >=7 and total degree 13), and the remainder is still a full-grid double cover with no full line. The new theorem improves its degree to >=10, so at most three virtual point factors remain. The same applies after the matrix transpose.

## 4. At least two empty omitted-direction fibers in every E17 missing set

This does not require irreducibility. Use the original E17 missing set \(M\) of size \(34+13\), with \(j=2,d=13\). The highest homogeneous part of \(H\), evaluated at \(t=1,z=w\), is
\[
H_{\rm top}(1,w)=U_{\rm top}(1,w)+w^{17}V_{\rm top}(1,w)+w^{34}Q_{\rm top}(1,w)
=\prod_{(x,y)\in M}(w-y).
\]
All three top homogeneous parts have degree at most 13, using zero if the polynomial has lower degree. The top part of \(Q\) is monic of degree 13 in \(w\). At each \(w\in\mathbb F_{17}\) the above value equals
\[
\phi(w)=U_{\rm top}(1,w)+wV_{\rm top}(1,w)+w^2 Q_{\rm top}(1,w).
\]
The polynomial \(\phi\) is monic of degree 15: the last term has leading degree 15 while the first two have degree at most 13,14. Its roots are exactly the occupied omitted-direction fibers, so at least two of the seventeen fibers are empty. This remains true whether or not a full line is present in \(M\).

More generally for the residual cover \(C\) in E17, the same argument bounds its occupied omitted-direction fibers by \(d+j\). For \(j=2\) without a full line each fiber also has size at most \(d\) by Section 3 (the proof that \(F_y\ne0\) and the line-factor count do not require \(Q\) irreducible). For \(j=1\) without a full line, the analogous bound follows from \(F_y=U+yQ\), which cannot vanish identically because then \(B-yA\) divides \(H\). These give inexpensive exact constraints for future enumeration of missing profiles.

## 5. Structure at the remaining degree-nine onefold boundary

If E17 has exactly one full line in \(M\), delete it and the genuine distinct linear factors. The resulting set \(C\) of size \(17+d\) is a onefold full-grid cover, with no full affine line. Section 2 gives \(d\ge9\). If \(d=9\), add the omitted ideal point to \(C\); the result is a nontrivial blocking set of size 27 in PG(2,17). The Blokhuis bound is attained, and the known classification of Blokhuis, Brouwer and Wilbrink, *Blocking sets in PG(2,p) for small p, and partial spreads in PG(3,7)*, Advances in Geometry (2003), S245--S253, abstract and Section 1 ([paper](https://edoc.hu-berlin.de/server/api/core/bitstreams/953d3af9-f6d2-4dd7-a6b2-d35453fe944f/content)), implies it is projectively equivalent to the projective triangle. Thus the original one-full-line, degree-nine branch consists of that triangle in a chart tangent at the omitted ideal point, with the ideal point removed, plus four actual linear-factor points and the chosen full parallel line. This is a structural restriction, not an exclusion of that branch.

## Status

The grid decomposition, stronger bounds and pencil obstruction are analytic; they do not prove the existence of the remaining degree-ten to thirteen nonlinear factors or of actual packings. They require the earlier author-level results on coplanarity, virtual polynomial factor bounds, and genuine point factors. No full Lean formalization or independent verification is asserted. The unrestricted mass221 problem remains open.

## 6. Nonsquare discriminant of the slope quadratic

In the E17 no-full-line branch, after genuine point factors are removed, let the single nonlinear irreducible residual have degree \(d\), and write \(H=A^2U+ABV+B^2Q\) as in Section 3. The slope discriminant
\[
\Delta=V^2-4UQ
\]
is **not a square even over the algebraic closure** in the polynomial ring in \(t,z\). At every finite grid point where \(Q\ne0\), exactly two distinct selected dual lines meet. Their slopes are the two distinct roots of the quadratic \(U+yV+y^2Q\), so \(\Delta\) is a nonzero square there. Such a point exists, since \(Q(t_0,z)\) has degree \(d<17\). If \(\Delta=W^2\) over the algebraic closure, its polynomial square root is defined over \(\mathbb F_{17}\): Frobenius sends \(W\) to \(W\) or \(-W\), and the latter is impossible by evaluation at a grid point with nonzero square value. Also \(\deg W\le d\). Since \((V+W)(V-W)=4UQ\), irreducibility implies \(Q\) divides one of \(V\pm W\). By degrees that factor is a constant multiple \(cQ\) (allowing zero). Then the constant slope \(y=-c/2\) is a root of \(U+yV+y^2Q\) as a polynomial identity, by the quadratic formula in the function field. This contradicts Section 3's exclusion of an identically zero slope polynomial.

Nevertheless on each selected dual line of slope \(y\),
\[
\Delta|_{\rm line}=(V+2yQ)^2|_{\rm line}
\]
by its line identity. This restriction is nonzero, since the line has at least \(17-d\) grid points with \(Q\ne0\), at which the two slopes are distinct. Thus the remaining nonsquare discriminant of degree at most \(2d\) has all selected dual lines as non-component square-contact lines. At grid points its zero set is exactly the common base locus \(Q=U=V=0\). These necessary conditions, together with the degree and full-line bounds, provide a finite-field curve-search target without assuming full extension of the matrix code.
