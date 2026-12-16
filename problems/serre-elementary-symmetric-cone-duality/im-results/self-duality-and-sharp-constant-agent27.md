# Classification of self-dual elementary-symmetric cones and the sharp pairing constant

Agent 27, 12 December 2026. Complete author-level solution of [Denis Serre, MO 374371 (19 October 2020)](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials), including the numerical infimum conjecture and an additional equality classification. The proof uses the classical ternary determinantal representation theorem for the infimum and equality cases, and elementary real-rooted polynomial arguments for the stronger non-isomorphism result. Independent review and scoped priority clearance pending.

For \(n\ge3\), \(2\le k\le n\), write \(e=(1,\ldots,1)\), \(S_x=\sigma_1(x)=e\cdot x\), and let
\[
C=\Gamma_{k,n}=\{x\in\mathbb R^n:\sigma_j(x)\ge0,\ 1\le j\le k\}.
\]
All duals \(C^*\) below use the ordinary Euclidean scalar product unless explicitly noted.

## Theorem

1. \(C\) is self-dual under some positive definite scalar product if and only if \(k=2\) or \(k=n\). In fact for \(3\le k<n\), no invertible linear map takes \(C\) onto \(C^*\).
2. For every \(2\le k\le n\),
\[
-\min_{x,y\in C\setminus\{0\}}\frac{x\cdot y}{S_x S_y}
=\alpha_*=\frac{n-k}{n(k-1)}.
\tag{1}
\]
Thus Serre's proposed value of the infimum is correct, even though the corresponding metric does not yield self-duality in intermediate degrees.
3. For \(3\le k<n\), after normalizing \(S_x=S_y=1\), equality in (1) holds precisely for the pairs, in either order,
\[
x=e_i,\qquad
y_j=\begin{cases}
-\alpha_*,&j=i,\\
k/[n(k-1)],&j\ne i.
\end{cases}
\tag{2}
\]
Here \(e_i\) is a coordinate unit vector.

## 1. Elementary cone facts

For \(x\in\mathbb R^n\) put \(P_x(t)=\prod_i(t+x_i)\). Direct differentiation gives
\[
\frac{P_x^{(n-k)}(t)}{(n-k)!}
=\sigma_k(x+te)
=\sum_{j=0}^k {n-j\choose k-j}\sigma_j(x)t^{k-j},\qquad \sigma_0=1 .
\tag{3}
\]
This polynomial is real-rooted by Rolle's theorem. Consequently \(x\in C\) exactly when all its roots are nonpositive: nonnegative coefficients exclude positive roots; conversely a positive-leading real-rooted polynomial with nonpositive roots has all coefficients nonnegative. Hence \(C\) is the closed hyperbolicity cone of \(\sigma_k\) at \(e\), convex by Gårding's theorem (convexity is also explicitly given in the question). Its interior is given by strict positivity of all \(\sigma_j\): if \(\sigma_k(x)>0\) in \(C\), the roots in (3) are strictly negative and all coefficients strictly positive. In particular every boundary point satisfies \(\sigma_k(x)=0\).

Since \(\sigma_2(x)=(S_x^2-|x|^2)/2\), for \(x\in C\) one has \(S_x\ge|x|\), so \(S_x>0\) for every nonzero \(x\). The cone is closed, pointed, full-dimensional, and the section \(S_x=1\) is compact.

**Deletion lemma.** If \(x\in\Gamma_{k,n}\), \(k\ge2\), then deleting any one coordinate yields \(x_{-i}\in\Gamma_{k-1,n-1}\).
For \(k=n\), (3) says all \(x_i\ge0\), so this is immediate. Otherwise let \(r=n-k\ge1\) and \(Q=P_x/(t+x_i)\). Suppose the largest root \(z\) of \(Q^{(r)}\) were positive. The real-rooted polynomial \(Q^{(r-1)}\) has degree \(k\), positive leading coefficient, and \(z\) lies between its two largest roots (including multiplicities) by Rolle. Thus \(Q^{(r-1)}(z)\le0\). But the product derivative identity gives
\[
P_x^{(r)}(z)=(z+x_i)Q^{(r)}(z)+rQ^{(r-1)}(z)\le0,
\]
contradicting the strict positivity of \(P_x^{(r)}\) at every \(z>0\) from (3). Therefore \(Q^{(r)}\) has no positive root; by the deletion version of (3) its coefficients are nonnegative, giving the lemma.

## 2. Facets rule out every intermediate self-duality

Assume \(3\le k<n\). The cone \(C\) has no facet (face of dimension \(n-1\)). Indeed its boundary lies in \(\{\sigma_k=0\}\); if there were such a face, \(\sigma_k\) would vanish on a relatively open subset of its spanning hyperplane, hence on the entire hyperplane. Its defining nonzero linear form would divide \(\sigma_k\). This is impossible because \(\sigma_k\) is irreducible for \(1\le k<n\): in a putative nonconstant factorization into two real polynomials, additivity of degree in each variable and multiaffinity imply the two factors depend on disjoint nonempty sets \(A,B\) partitioning the coordinates. Homogeneity of the product forces each factor to be homogeneous (compare lowest and highest total degrees). Every product monomial would therefore have the same degree in \(A\). Yet among all square-free degree-\(k\) monomials, choose one containing \(i\in A\) and not \(j\in B\) and replace \(i\) by \(j\); both monomials occur in \(\sigma_k\), with different \(A\)-degrees. Contradiction.

By contrast \(C^*\) has a facet in each coordinate hyperplane. Because \(e_i\in C\), all \(y\in C^*\) satisfy \(y_i\ge0\). By the deletion lemma and \(k-1\ge2\), for all \(x\in C\),
\[
\sum_{j\ne i}x_j\ge |x_{-i}|.
\]
For every \(\delta\in\mathbb R^{n-1}\) with \(|\delta|\le1\), the vector \(y\) with \(y_i=0,\ y_{-i}=\boldsymbol1+\delta\) obeys \(x\cdot y\ge\sum_{j\ne i}x_j-|x_{-i}|\ge0\). Therefore the exposed face \(C^*\cap\{y_i=0\}\) contains a relative ball of dimension \(n-1\), and is a facet.

An invertible linear map preserves dimensions and faces. A cone without facets cannot be isomorphic to a cone with facets. For any positive definite scalar product represented by a matrix \(M\), its dual of \(C\) is \(M^{-1}C^*\). Self-duality would imply \(MC=C^*\), which has just been excluded.

For \(k=n\), \(C\) is the orthant, self-dual in the ordinary product. For \(k=2\), write \(x=(S_x/n)e+x_\perp\). Then \(C=\{|x_\perp|\le\sqrt{(n-1)/n}S_x,\ S_x\ge0\}\). The product
\[
\langle x,y\rangle_{\alpha_*}
=x\cdot y+\frac{n-2}{n}S_xS_y
=x_\perp\cdot y_\perp+\frac{n-1}{n}S_xS_y
\]
identifies \(C\) isometrically with the standard Lorentz cone, which is self-dual. This coefficient is \((n-2)/n\), not the separate \(n/2-1\) normalization written in the body of the source question (its final conjectured formula gives the correct coefficient).

## 3. Sharp pairing constant via the ternary determinant theorem

Fix \(x,y\in C\). The homogeneous real ternary polynomial
\[
q(t,s,u)=\frac{\sigma_k(te+sx+uy)}{\sigma_k(e)}
\]
has degree \(k\), is hyperbolic in \((1,0,0)\) by (3), and \(q(1,0,0)=1\). The Helton–Vinnikov theorem, equivalently the proved Lax conjecture (Lewis–Parrilo–Ramana, *Proc. AMS* 133 (2005), 2495–2499, formula (5) and Theorem 8), gives real symmetric \(k\times k\) matrices \(A,B\) with
\[
q(t,s,u)=\det(tI+sA+uB).
\tag{4}
\]
This applies also if \(e,x,y\) are linearly dependent: the displayed ternary polynomial still meets the hyperbolicity and normalization hypotheses; the theorem allows singular or reducible polynomials. Since all roots of \(\sigma_k(x+te)\) and \(\sigma_k(y+te)\) are nonpositive, (4) shows \(A,B\succeq0\).

Differentiating \(-\log q(1,s,u)\) at \(s=u=0\) yields \(\operatorname{tr}(AB)\ge0\) (the trace equals the trace of the positive semidefinite matrix \(A^{1/2}BA^{1/2}\)). On the other hand, counting monomials through one or two distinct indices gives
\[
\frac{D_x\sigma_k(e)}{\sigma_k(e)}=\frac{k}{n}S_x,\qquad
\frac{D_xD_y\sigma_k(e)}{\sigma_k(e)}
=\frac{k(k-1)}{n(n-1)}(S_xS_y-x\cdot y).
\]
Thus the same mixed derivative of \(-\log \sigma_k\) is
\[
\operatorname{tr}(AB)
=\frac{k(k-1)}{n(n-1)}
\left(x\cdot y+\frac{n-k}{n(k-1)}S_xS_y\right).
\tag{5}
\]
This proves the inequality for all \(x,y\in C\), including boundary cases. It is also a special case of the classical Hessian-to-dual-cone property of logarithmic hyperbolic barriers (Güler 1997); the ternary representation supplies the equality information needed below.

To see sharpness, take \(x=e_1\) and \(y=(-a,b,\ldots,b)\) with \(a=\alpha_*\), \(b=k/[n(k-1)]>0\). Then \(S_x=S_y=1\) and for \(1\le j\le k\),
\[
\sigma_j(y)=b^j {n-1\choose j-1}\left(\frac{n-j}{j}-\frac{n-k}{k}\right)\ge0.
\tag{6}
\]
At \(j=k\) it vanishes. Hence \(y\in C\) and \(x\cdot y=-\alpha_*\). Formula (1) follows.

For completeness, \(\alpha_*\) is the only possible self-dual coefficient in the family \(x\cdot y+\alpha S_xS_y\). For \(\alpha<\alpha_*\), the witness above has negative pairing, impossible in a self-dual cone. For \(\alpha>\alpha_*\), (5) and strict positivity of \(S_x,S_y\) give strictly positive pairing on nonzero cone pairs; compactness of the normalized section then puts every nonzero \(x\in C\) in the interior of its metric dual, incompatible with self-duality because \(e_i\) are boundary points.

## 4. Equality classification in intermediate degrees

Assume \(3\le k<n\), \(x,y\ne0\), \(S_x=S_y=1\), and equality in (5). For positive semidefinite \(A,B\), zero trace of \(A^{1/2}BA^{1/2}\) forces \(B^{1/2}A^{1/2}=0\), so their ranges are orthogonal and
\[
\operatorname{rank}A+\operatorname{rank}B\le k.
\tag{7}
\]
Their ranks are the numbers of strictly negative roots of \(\sigma_k(x+te)\), \(\sigma_k(y+te)\), respectively.

**Rank lemma.** For \(v\in C\) with any negative coordinate, the number of strictly negative roots of \(\sigma_k(v+te)\) is at least \(k-1\). To prove this, if that number is \(m\le k-2\), the polynomial in (3) has a root at zero of multiplicity \(k-m\ge2\). For a real-rooted polynomial \(H\), any multiple root of \(H'\) of multiplicity \(\ell\ge2\) must be a root of \(H\) of multiplicity \(\ell+1\): at a nonroot, \(H'/H=\sum_a m_a/(t-a)\) has strictly negative derivative, so its zeros are simple. Apply this observation successively back through the \(n-k\) derivatives in (3). The original \(P_v(t)\) has zero multiplicity \(n-m\), and \(v\) has at most \(m\) nonzero coordinates. The polynomial formed by the nonzero coordinates has degree at most \(m\le k-2\), real roots and nonnegative coefficients (from the \(\sigma_j(v)\)). All its roots are nonpositive. This implies \(v\ge0\), a contradiction. QED.

If both \(x,y\) had negative coordinates, (7) would contradict \(2(k-1)>k\). Hence one, say \(x\), is coordinatewise nonnegative. By (1) applied to \(e_i,y\), every \(y_i\ge-a\). Equality in \(x\cdot y=-a\) forces \(y_i=-a\) at every index with \(x_i>0\).

**Unique coordinate minimizer.** If \(y\in C\), \(S_y=1\) and \(y_i=-a\), then \(y=z\), where \(z_i=-a,\ z_j=b\) for \(j\ne i\). The vector \(z\) is the average of all permutations of \(y\) fixing \(i\), lies in \(C\), and satisfies \(\sigma_k(z)=0\) by (6). Suppose \(w=y-z\ne0\). Then \(w_i=0,\ \sum_{j\ne i}w_j=0\); symmetry among coordinates other than \(i\) gives \(D_w\sigma_k(z)=0\). For any two distinct \(j,\ell\ne i\), the mixed second partial derivative of \(\sigma_k\) at \(z\) equals the same number
\[
T=\sigma_{k-2}(z_{-\{j,\ell\}})
=b^{k-2}{n-3\choose k-3}
\left(\frac{n-k}{k-2}-\frac{n-k}{k}\right)>0.
\]
The diagonal second partials vanish by multiaffinity. Therefore
\[
D_w^2\sigma_k(z)
=T\sum_{j\ne\ell,\ j,\ell\ne i}w_jw_\ell=-T|w|^2<0.
\]
Taylor expansion gives \(\sigma_k(z+t w)<0\) for all sufficiently small \(t>0\), contradicting that the segment from \(z\) to \(y\) lies in the convex cone. Hence \(y=z\). In intermediate degrees \(a>0,b>0\), so only one coordinate can equal \(-a\). This forces \(x=e_i\). Conversely (6) verifies all such pairs. QED.

At the endpoints the equality descriptions are the familiar ones: for \(k=2\), after \(S_x=S_y=1\), \(x_\perp=-y_\perp\) and \(|x_\perp|=\sqrt{(n-1)/n}\) by equality in the Lorentz/Cauchy inequality; for \(k=n\), disjoint coordinate supports.

## 5. Explicit rational obstruction in the smallest intermediate case

For \(n=4,k=3\), \(\alpha_*=1/8\). The vectors \(e_1\) and \((-1,3,3,3)\) attain the bound. The vector \(v=(-1,5,1,3)\) lies outside \(C\) because \(\sigma_3(v)=-8\). But its metric image \(v+\tfrac18 S_v e=(0,6,2,4)\) lies in \(C^*\): the last three coordinates are \(4(1,1,1)+(2,-2,0)\), and \(|(2,-2,0)|=\sqrt8\le4\), so the deletion lemma and Cauchy inequality apply. This explicitly witnesses strict containment \(C\subsetneq C^{*\alpha_*}\), in addition to the general facet obstruction.

## Evidence and scope

The four named scalar checks in [SerreSelfDual27.lean](../sims/SerreSelfDual27.lean) pass Lean 4.36.0-rc2 with standard axioms only: rational witness, explicit nonmembership/metric image, auxiliary Newton/deletion algebra, and Hessian coefficient identity. The general analytic proof is not fully formalized. A numerical SLSQP search for n=4 through 8 and all intermediate k found no lower pairing than (1), but is not used in the proof. The main classification and exact infimum are complete answers to the source; equality classification and non-isomorphism to the dual are stronger. The underlying hyperbolic barrier property and coordinate projection/deletion facts are classical and credited; no novelty is claimed for those facts. Independent mathematical reviews and external priority decision are pending.