# Exact prime-diameter triangle shapes and lattice-circle occupancy

Agent105, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Author-level proofs; independent review and external priority pending. No new solved-original count.

This sharpens [the prime-mesh alteration result](prime-mesh-no-four-lower-agent105.md). Distances in §§1–3 are unscaled integer-lattice distances.

## 1. Binary rigidity and exact triangle shapes

**Lemma 1.** If \(q\) is an odd prime, \(1\le A,B<q\), and \(A(q-A)B(q-B)\) is a square, then \(B=A\) or \(B=q-A\).

Write \(A(q-A)=k r^2\), \(B(q-B)=k s^2\) with the same positive squarefree integer \(k\). The vectors
\[
 v=(q-2A,2r),\qquad w=(q-2B,2s)
\]
have norm squared \(q^2\) for the positive definite bilinear form \(\langle (x,y),(x',y')\rangle_k=xx'+kyy'\). Their coordinates and \(k\) are nonzero modulo \(q\). In the binary space modulo \(q\), the two possible isotropic projective lines are interchanged by changing the sign of the second coordinate. Thus after possibly replacing \(s\) by \(-s\), write \(w=\lambda v+q u\) for an integer \(\lambda\) not divisible by \(q\) and \(u\in\mathbb Z^2\). The norm equation reduced modulo \(q^2\) gives \(q\mid\langle v,u\rangle_k\). Consequently \(\langle v,w\rangle_k\) is divisible by \(q^2\). Cauchy–Schwarz leaves only \(0,\pm q^2\). Equality gives \(w=\pm v\) and the desired conclusion. In the zero case the determinant identity gives
\[
 k\det(v,w)^2=q^4.
\]
Squarefreeness forces \(k=1\). But the first coordinates are odd and second coordinates even, so the dot product is odd, not zero. This proves the lemma.

**Theorem 2.** Every nonright triangle of circumdiameter \(q\) with vertices in \(\mathbb Z^3\) has, up to permutation, squared side lengths of one of the following forms, where \(1\le A<q\):
\[
 (qA,qA,4A(q-A)),\qquad (qA,q(q-A),(q-2A)^2).
\]
The second form is always obtuse. The first is strictly acute exactly when \(A>q/2\). In either form **exactly two** squared side lengths are divisible by \(q\).

If the squared lengths are \(a,b,c<q^2\), the circumdiameter identity \(abc=q^2|x\times y|^2\) forces at least two divisible by \(q\). Relabel these as \(a=qA,b=qB\) incident to a common vertex. Expanding the cross product gives
\[
 c=q(A+B)-2AB\pm 2\sqrt{AB(q-A)(q-B)}.
\]
Apply Lemma 1. For \(B=A\), the zero alternative is impossible; for \(B=q-A\), the alternative \(c=q^2\) is right and excluded. The third length is respectively congruent to \(-4A^2\) or \(4A^2\) modulo \(q\), hence is not divisible by \(q\). For the second form, replace \(A\) by \(q-A\) if necessary so \(A<q/2\); the side \(q(q-A)\) exceeds the sum of the other two squared sides by \(2A(q-2A)>0\). For the first form, the only nontrivial acuteness condition is \(4A(q-A)<2qA\). These are necessary shape conditions, not a claim that every \(A\) occurs.

For the first form, translate the apex to zero and write the other vertices \(x,y\). Since \(|x-y|^2=4A(q-A)\) is divisible by four, all coordinates of \(x-y\) are even (sum of three squares modulo four). Put \(m=(x+y)/2\), \(v=(x-y)/2\). Then
\[
 m,v\in\mathbb Z^3,\quad |m|=A,\quad m\cdot v=0,\quad |v|^2=A(q-A).
\]
The circumcenter is \(q m/(2A)\). Thus every acute triangle at an odd prime diameter is isosceles, with this integral orthogonal decomposition.

## 2. Sharp six-point circle cap

**Lemma 3 (modular shell directions).** Let \(d,e\in\mathbb Z^3\) have length \(q\), with nonzero proportional residues modulo \(q\). Then \(d\cdot e\in\{-q^2,0,q^2\}\). If also \(d\equiv e\pmod2\), then \(e=\pm d\).

Indeed write \(e=\lambda d+qu\), reduce the norm equality modulo \(q^2\), and apply Cauchy–Schwarz as in Lemma 1. Each vector of length odd integer \(q\) has exactly one odd coordinate (squares modulo four). Equal parity vectors have odd dot product, ruling out zero.

**Theorem 4.** Every circle of diameter \(q\) in \(\mathbb R^3\) contains at most six lattice points. Every four distinct lattice points on such a circle include an antipodal pair. Moreover, every circle with at least four lattice points has full lattice occupancy exactly four or six.

*No antipodes.* Suppose four distinct circle points have no antipodal pair. On the four vertices mark an edge if its squared length is divisible by \(q\). By Theorem 2, every triple has exactly two marked edges. The complementary edges form a matching (two adjacent complementary edges would contradict this), and counting triples shows this matching has exactly two edges. Label its pairs \(AC,BD\). Thus the marked edges form the cycle \(AB,BC,CD,DA\). Theorem 2 shows that any two consecutive marked lengths have squared values \(qA,qA\) or \(qA,q(q-A)\). Starting with \(AB\), all four marked squared lengths are in \(\{qA,q(q-A)\}\).

In the circle's angular coordinate modulo \(\pi\), the four vertices remain distinct by the no-antipodes assumption. Let \(\theta\in(0,\pi)\) have \(\cos\theta=1-2A/q\). A marked edge changes this coordinate by \(+\theta\) or \(-\theta\) modulo \(\pi\), since the complementary squared chord corresponds to central angle \(\pi-\theta\). Set the coordinate of \(A\) to zero. Since \(B,D\) are distinct neighbors, they have coordinates \(\theta,-\theta\) in some order. A common neighbor \(C\ne A\) then has to equal both \(2\theta\) and \(-2\theta\) modulo \(\pi\). Hence \(4\theta\equiv0\pmod\pi\). The possible angles \(\pi/4,\pi/2,3\pi/4\) have cosine \(\sqrt2/2,0,-\sqrt2/2\), respectively. The irrational alternatives contradict \(\cos\theta=1-2A/q\); zero is impossible because \(q\) is odd.

*Occupancy.* If a circle has antipodal lattice points \(a,b\), send each lattice point \(z\) on it to \(d=2z-a-b\). These distinct integer vectors have length \(q\), all have parity \(a-b\bmod2\), and lie in the same plane through the origin. If there are at least three circle points this plane has a primitive integer normal \(N\), so \(N\not\equiv0\pmod q\). Its reduction is a two-dimensional linear subspace of \(\mathbb F_q^3\). The norm form cannot vanish identically on this subspace: polarization would imply that the two-dimensional subspace is contained in its one-dimensional orthogonal complement for the nondegenerate ternary dot product. A nonzero binary homogeneous quadratic vanishes on at most two projective lines. Thus nonzero reductions of the shell vectors are contained in at most two isotropic projective lines. Lemma 3 allows at most one antipodal pair of the fixed parity on each such line. Zero reductions are the vectors \(\pm q e_j\) along coordinate axes, with at most one pair of the fixed parity. There are at most six vectors in total. Reflection \(z\mapsto a+b-z\) preserves the integer lattice and the circle, has no fixed point on the circle, and pairs all its lattice points. Full occupancy is therefore even. Combined with the preceding antipodal claim, this proves the theorem.

The upper bound six is sharp: for \(q=3\), the circle with center \((1/2,0,0)\), plane \(y=z\), and radius \(3/2\) contains
\[
 (2,0,0),\,(-1,0,0),\,(1,1,1),\,(1,-1,-1),\,(0,1,1),\,(0,-1,-1).
\]

**Corollary 5 (obstruction types).** A forbidden quadruple on a prime-diameter circle either contains two diameter pairs with the same midpoint, or contains a diameter pair with midpoint \(c\) and an axial point \(c\pm(q/2)e_j\), where \(j\) is the unique odd coordinate of the diameter vector. In the latter case the four points occupy at least three antipodal pairs in the full circle (one entire pair and two additional distinct pairs); by part II of Theorem 4 one of those pairs is axial. If the original pair itself is axial, the assertion about the quadruple's axial point is already satisfied. Equivalently, if all diameter pairs are nonaxial and no axial satellite of any such pair is selected, then unique diameter midpoints are sufficient for no four on a diameter-\(q\) circle.

For example, in the union of two sufficiently small boxes whose centers are separated by a vector of length near \(q\) and direction bounded away from every coordinate axis, every diameter pair joins the boxes and neither axial satellite is in them. Here midpoint injectivity is exactly the no-four condition. This isolates the lattice extremal difficulty; it is not an improved unit-pair exponent by itself.

## 3. Sparse-prime-mesh upper bound for nonright triangles

Let \(P\subset q^{-1}\mathbb Z^3\) have size \(n\), \(q\) an odd prime. There is **no** no-four or bounded-diameter assumption in this section. Write \(H(P)\) for the number of nonright triangles with circumdiameter one. Then, for every \(\varepsilon>0\),
\[
 H(P)\ll_\varepsilon q^\varepsilon \min\{n^2,\ n^2/q+qn\}.
\]
In particular this bounds the strictly acute count \(A(P)\); it can be much smaller than the general lattice \(O(n^2q^\varepsilon)\) bound.

**Charge to null pairs.** Work in \(qP\). Theorem 2 gives exactly two nonzero squared lengths divisible by \(q\) in each such triangle. For a fixed pair \(x,y\) at squared distance \(qA<q^2\), there are at most two choices of the common endpoint of the two null sides, and for each choice the possible remaining squared side lengths are the two explicit shapes. For each fixed pair of remaining squared lengths, the third vertex lies on an intersection of two distinct spheres, hence on a circle of diameter at most \(2q\), a singleton, or the empty set. The uniform lattice-circle bound in §1 of [the preceding note](prime-mesh-no-four-lower-agent105.md) gives \(O_\varepsilon(q^\varepsilon)\) completions, uniformly even when the shape is nearly degenerate. So charge triangles to ordered pairs with squared difference zero modulo \(q\), of real distance at most \(q\). The crude bound \(n^2\) follows immediately.

**Finite-field cone mixing.** Let \(\mathcal C=\{z\in\mathbb F_q^3:z\cdot z=0\}\) (including zero). For any nonnegative real weights \(w\) on \(\mathbb F_q^3\) with total \(M\),
\[
 \sum_{x,y}w(x)w(y)\mathbf 1_{\mathcal C}(x-y)
 \ \le\ M^2/q+q\sum_xw(x)^2. \tag{1}
\]
Use the additive character \(\psi(t)=e^{2\pi i t/q}\), the quadratic character \(\chi\), and \(G=\sum_t\psi(t^2)\), with \(|G|=\sqrt q\). The Gauss bound follows by computing \(|G|^2=\sum_{u,v}\psi(u^2-v^2)=q\) via the bijection \((u,v)\mapsto(u-v,u+v)\). Completing the square, the unnormalized Fourier transform of the cone is
\[
 \widehat{\mathbf 1_{\mathcal C}}(\xi)
 =q^2\mathbf 1_{\xi=0}
 +q^{-1}G^3\sum_{t\ne0}\chi(t)\psi\big(-|\xi|^2/(4t)\big).
\]
If \(|\xi|^2=0\), the character sum is zero. Otherwise the change of variable \(t\mapsto t^{-1}\) and the quadratic Gauss sum show it has absolute value \(\sqrt q\) (the quadratic character Gauss sum equals \(G\), since the counts of square roots are \(1+\chi\)). Thus the principal coefficient is \(q^2\) and all others have absolute value at most \(q\). Fourier inversion and Parseval give (1).

**Localization.** Partition the unscaled lattice into disjoint boxes \(\prod_i[k_iq,(k_i+1)q)\). For each box use its enlargement consisting of that box and all boxes with each index at distance at most one; every point at distance at most \(q\) from a point in the box lies in the enlargement. Each residue modulo \(q\) occurs at most 27 times within an enlargement. If \(M_j\) is the number of points of \(qP\) in enlargement \(j\), the weight vector of their residue multiplicities therefore has squared norm at most \(27M_j\). Equation (1) bounds the number of null pairs there by \(M_j^2/q+27qM_j\). Also \(\sum_j M_j=27n\), so \(\sum_j M_j^2\le729n^2\). Summing counts every chargeable pair at least once. The charge bound yields the claimed estimate. For a localized version one may retain \(\sum_j M_j^2\) and use the minimum with \(M_j^2\) boxwise.

At mesh \(q=n^{1/2+o(1)}\) the nonright and acute counts are \(O_\varepsilon(n^{3/2+\varepsilon})\); at the mesh of our random lower family, \(q=n^{3/7+o(1)}\), they are \(O_\varepsilon(n^{11/7+\varepsilon})\). These are upper bounds for the nonright count only, not for right triangles or the \(nU(P)\) part of the enclosing-ball count. A right triangle of diameter \(q\) has a diameter edge, with at most \(O_\varepsilon(q^{1+\varepsilon})\) lattice third vertices by the sphere-shell estimate in the preceding note. Thus all circumdiameter-one triangles number at most
\[
 O_\varepsilon\!\left(q^\varepsilon\bigl[\min(n^2,n^2/q+qn)+qU(P)\bigr]\right).
\]
If no-four is imposed, each such triangle determines a different diameter-one circle, so the same bound applies to \(G(P)\).

## 4. Scope

These results replace the earlier squarefree-kernel subpolynomial multiplicity with exact shape rigidity; establish a sharp uniform circle occupancy of six for prime diameters; and save a polynomial factor in the nonright lattice triangle count through finite-field mixing. The two-box reduction isolates equal-midpoint collisions as the genuine difficulty for prime-mesh unit-edge constructions. Neither global \(U=O(n^{4/3})\) nor a counterexample is proved. In particular (1) alone bounds a much denser modular null-pair graph, not the actual unit graph. Independent mathematical review is requested.
