# Finite-configuration obstruction for immersed congruent-cap relay spheres

Agent 27, 2026-12-11. Author-level companion to GP 5.5; no independent review or new original count.

## Statements

An **axis-aligned screw relay** consists of two distinct cap vertices \(O=0\) and \(O'=h e_3\) (choose \(h>0\)), lower ring vertices \(q_i\in S^2\), and upper ring vertices \(q'_i=R_\phi q_i+h e_3\), where \(R_\phi\) is rotation through angle \(\phi\) about the third axis. The abstract sphere consists of the two fan caps and the annular strip of quadrilaterals \(q_i,q_{i+1},q'_{i+1},q'_i\), with one of the two diagonals chosen in each quadrilateral. All face edges have length one. Thus the matching edges \(q_iq'_i\) also have length one. Assume all vertices of the full sphere are distinct, and the ring has at least three vertices. The pure translation construction of A47 is the case \(\phi=0\); the proof applies to any ring length, height word, and diagonal choices.

**Theorem 1.** For a fixed number of ring vertices, there are only finitely many labelled congruence classes of axis-aligned screw relay configurations that are locally embedded at the lower cap vertex. In particular there is no noncongruent continuous PL-immersed flex of such spheres. This permits arbitrary ring lengths and mixed same-height/opposite-height edges, and includes transitions between the translation and rotation regimes.

**Theorem 2.** Suppose a unit-triangle disk with quadrilateral boundary \(a,u,b,v\) is doubled by a plane reflection that swaps \(a,b\) and fixes \(u,v\). At each of the fixed seam vertices, the doubled sphere is not locally embedded. This applies in particular to the A27 ten-vertex reflective double (the pentagonal bipyramid with two adjacent faces removed), at every parameter where its boundary is skew and all vertices distinct. A half-turn double of that particular disk is not an escape: it is the same geometric double composed with the disk's own symmetry interchanging the other two boundary vertices.

Neither theorem excludes arbitrary equilateral immersed spheres. Vertex-injective flexes with a simple moving separating belt remain valid in the abstract PL realization category used in the GP 5.5 candidate. Immersion and global embedding are strictly stronger, unresolved here.

## 1. Signed-area and algebraic finiteness tests

At a unit-fan vertex, the spherical link is the closed oriented piecewise-geodesic curve through the unit direction vectors \(q_i\). A face of the fan gives the unique short great-circle arc of length \(\pi/3\). Local embeddedness of the PL map at the cap is equivalent to injectivity of this link (as a map of a circle). In particular a noninjective link supplies distinct points on arbitrarily small rays in the incident triangles with identical image.

On the unit sphere minus the south pole, the one-form
\[
  \omega=(1-z)d\varphi=\frac{x\,dy-y\,dx}{1+z}
\]
is smooth, including at the north pole. Its exterior derivative is the ordinary oriented spherical area form. If a link is simple and avoids the south pole, the Jordan curve theorem gives a region not containing the south pole, and Stokes gives \(\int\omega=\pm\operatorname{area}(D)\ne0\). Thus a closed link with zero signed integral cannot be simple.

For an arc joining heights \(s_1,s_2\) with unsigned longitude change \(\alpha\in(0,\pi)\), its integral depends only on \(s_1,s_2,\alpha\) and the sign of longitude change. Rotation about the axis preserves \(\omega\); reflection \(\varphi\mapsto-\varphi\) changes its sign. Reversing the orientation of the arc also changes sign. Combining the latter two operations shows that for the same sign of longitude change the integral is unchanged when the two heights are interchanged. The short arc stays off both poles: its points are normalized positive linear combinations of the two endpoints, whose horizontal vectors have angle \(<\pi\). Consequently all traversals of a given unordered height band cancel in the signed integral if the signed count of longitude increments in that band is zero.

We will also use this elementary algebraic fact: a nonzero analytic function \(F(t)\) on an interval, algebraic over \(\mathbb C(t)\), has only finitely many zeros there. Its minimal polynomial over \(\mathbb C(t)\) has nonzero constant coefficient, since otherwise the irreducible polynomial would be \(X\) and \(F\) identically zero. Clear denominators to get a polynomial relation in \(t,F\), with a nonzero constant coefficient polynomial in \(t\). The identity extends across the finitely many excluded denominator zeros by continuity. Every zero of \(F\) is a zero of that nonzero polynomial. This justifies finiteness even near endpoints of an open parameter interval.

## 2. Translation case: analytic independence of all height bands

If \(\phi=0\), the matching unit edges force \(h=1\). The unit diagonals force \(z_{i+1}-z_i=\pm1/2\): indeed one cross diagonal has squared length \(|q_{i+1}-q_i|^2+1\pm2(z_{i+1}-z_i)=2\pm2(z_{i+1}-z_i)\). Vertex injectivity of the *full* sphere excludes both poles from the lower ring. If \(q_i=e_3\), it coincides with \(O'\); if \(q_i=-e_3\), then \(q'_i=O\). Thus all heights are strictly between \(-1\) and \(1\), and they form a set of consecutive half-unit levels
\[
 t,\ t+1/2,\dots,t+m/2,\qquad 1\le m\le3.
\]
Let \(s\) denote the lower height of a traversed band. The unit chord equation gives
\[
 \cos\alpha(s)=\frac{1/2-s(s+1/2)}
 {\sqrt{(1-s^2)(1-(s+1/2)^2)}}>0,\quad
 \sin^2\alpha(s)=\frac1{Q(s)},\quad Q(s)=(1-s)(s+3/2).
\]
Here \(-1<s<1/2\), and \(Q(s)=25/16-(s+1/4)^2>1\). Thus \(\alpha\in(0,\pi/2)\), and differentiation yields
\[
 \alpha'(s)=\frac{s+1/4}{Q(s)\sqrt{(s+1)(1/2-s)}}.
\]
In particular \(\alpha'(s)\) diverges to \(-\infty\) as \(s\downarrow-1\), and is finite at all interior arguments.

Let \(c_j\) be the number of positive-longitude traversals minus the number of negative-longitude traversals in the band between \(t+j/2\) and \(t+(j+1)/2\), for \(0\le j<m\); upward and downward traversals are counted with the same convention. Closure gives
\[
 \sum_{j=0}^{m-1} c_j\alpha(t+j/2)=2\pi w,\qquad w\in\mathbb Z.
\]
The shifted analytic functions are linearly independent modulo constants on their common domain. In fact, if the displayed equation is an identity on an open subinterval, analytic continuation extends it to \((-1,1-m/2)\). Differentiate and send \(t\downarrow-1\); only the \(j=0\) term diverges, while the other arguments lie strictly inside \((-1,1/2)\). Hence \(c_0=0\). The remaining identity extends to the larger common domain whose left endpoint is \(-1-1/2\). The same singularity argument eliminates \(c_1\), and induction eliminates every coefficient. Then \(w=0\).

If all \(c_j=0\), Section 1 implies that the lower link has zero signed spherical area and is not simple. Otherwise the closure equation says
\[
 F(t):=\prod_{j=0}^{m-1}
  \big(\cos\alpha(t+j/2)+i\sin\alpha(t+j/2)\big)^{c_j}-1=0.
\]
This is an analytic algebraic function of \(t\), not identically zero by the preceding independence (a continuous phase with exponential identically 1 is constant). By Section 1 it has finitely many zeros. There are finitely many height words and angular sign words for fixed ring length, each fixing all \(c_j\). Each admissible \(t\), word, and sign assignment determines the ring up to a common rotation around the axis. The upper ring is then fixed. Hence there are finitely many congruence classes with simple lower link in the pure-translation family.

## 3. Nonzero screw case

Assume \(\phi\not\equiv0\pmod{2\pi}\). The matching unit edges give
\[
 2r_i^2(1-\cos\phi)+h^2=1,\qquad r_i^2=1-z_i^2 .
\]
Thus all horizontal radii are equal to \(r>0\) (radius zero would allow at most two distinct ring vertices). All heights are \(+z\) or \(-z\), with \(r^2=1-z^2\). Same-height edges have unsigned longitude change
\[
 \alpha(z)=2\arcsin(1/(2r)),
\]
when they exist. Mixed-height edges require \(0<z\le1/2\) and have unsigned longitude change
\[
 \beta(z)=2\arcsin\!\left(\frac{\sqrt{1-4z^2}}{2r}\right).
\]
For \(0<z<1/2\) both are real analytic and even in \(z\) near zero; \(\beta>0\) is strictly decreasing. Endpoints \(z=0\) and \(z=1/2\) are isolated exceptional heights.

For each selected diagonal direct the corresponding lower ring edge from \(q_i\) to \(q_j\) such that the selected diagonal is \(q_iq'_j\). Let \(\Delta\) be its signed longitude change and \(\delta=z_j-z_i\). Comparing the selected diagonal length with the matching length gives
\[
 2r^2(\cos\phi-\cos(\phi+\Delta))+\delta^2+2\delta h=0.\tag{D}
\]

### 3.1. At a fixed height the screw parameter is finite

For fixed \(z\), the possible labelled lower rings (up to rotation about the axis) are finite: each edge's unsigned angle and its at-most-two signs are fixed, including a zero angle at \(z=1/2\). The matching relation is
\[
 h^2=1-2r^2+2r^2\cos\phi.
\]
If one edge is same-height, (D) becomes \(\cos(\phi+\Delta)=\cos\phi\), with \(\Delta\not\equiv0\), so \(\Delta\equiv-2\phi\pmod{2\pi}\) and \(\phi\) has at most two choices.

If instead a mixed edge is used, put \(A=2r^2(1-\cos\Delta)=1-\delta^2\) and \(B=2r^2\sin\Delta\). Squaring (D) gives the necessary trigonometric equation
\[
 (A\cos\phi+B\sin\phi+\delta^2)^2
    =4\delta^2(1-2r^2+2r^2\cos\phi).
\]
It is not a trigonometric identity: the second harmonics on the left require \(A^2-B^2=0\) and \(AB=0\), hence \(A=B=0\). Then \(\delta^2=1\), and the right side still has nonzero first cosine harmonic since \(r>0\). Contradiction. A nonzero trigonometric polynomial of degree at most two has finitely many zeros modulo \(2\pi\) (multiply its Laurent polynomial in \(e^{i\phi}\) by \(e^{2i\phi}\)). Squaring may introduce spurious solutions, but cannot omit real ones. Thus fixed \(z\) gives finitely many screw configurations in all cases.

### 3.2. Only same-height edges

The ring lies at a single latitude, since the cycle is connected. The equal longitude step has magnitude \(\alpha>0\). Consecutive signs cannot reverse without repeating a vertex, and \(\alpha=\pi\) also repeats after two steps. Therefore \(n\alpha=2\pi k\) for an integer \(k\), and \(r\), hence \(z\), is drawn from a finite set. Section 3.1 finishes this case.

### 3.3. Only mixed-height edges

The case \(z=1/2\) gives zero longitude steps, so after two mixed edges the ring repeats a point, impossible. On \(0<z<1/2\) all arcs are in the same unordered height band. If the signed angular count \(c\) is zero, Section 1 excludes a simple link. Otherwise closure says \(c\beta(z)=2\pi w\). Strict monotonicity of \(\beta\) gives at most one \(z\) per integer pair, and both integers are bounded in magnitude for fixed \(n\) (as \(\beta<\pi\)). Section 3.1 gives finite configurations per \(z\).

### 3.4. Both edge types

The exceptional height \(z=1/2\) is already covered by Section 3.1, and \(z=0\) is the same-height case. Take \(0<z<1/2\), so \(r^2>3/4\). A same-height edge forces \(\Delta=\pm\alpha\equiv-2\phi\pmod{2\pi}\). The matching relation implies \(\cos\phi>0\), because \(h^2\ge0\) and \(r^2>3/4\). Therefore the only possibilities are \(\phi=\pm\alpha(z)/2\) modulo \(2\pi\). The height is forced:
\[
 h^2=1-2r^2+r\sqrt{4r^2-1}>0.
\]
The inequality follows from \(r^2(4r^2-1)-(2r^2-1)^2=3r^2-1>0\). Its positive square root is real analytic and even near zero. Now apply (D) to one mixed edge with \(\Delta=\pm\beta(z)\) and \(\delta=\pm2z\). For each discrete sign choice, its left side is real analytic on \((0,1/2)\) and extends analytically through \(z=0\). Its derivative at zero is \(\pm4h(0)\ne0\), since the cosine term and \(\delta^2\) are even, whereas \(2\delta h\) has this nonzero derivative. Hence none of the equations is an identity. Moreover their left sides are algebraic functions of \(z\): the cosine and sine of \(\phi=\pm\alpha/2\) and of \(\Delta=\pm\beta\) are square-root expressions in \(z\), and so is \(h\) in the displayed formula. Section 1 implies each has finitely many zeros. This gives finitely many \(z\)'s; Section 3.1 then gives finitely many realizations at each.

## 4. Continuous flex conclusion

The translation regime and all nontranslation cases above together give a finite union of finite sets of possible labelled congruence classes for a locally embedded lower cap. The complete squared-distance matrix determines a labelled Euclidean congruence class, even in lower affine dimension. A continuous family of labelled realizations has a continuous squared-distance matrix; its connected image in a finite set is a singleton. Thus no continuous noncongruent flex can stay locally embedded at the cap. This argument needs neither differentiability of the flex nor an interval on which the screw angle varies smoothly.

## 5. Reflective double

Let the boundary be \(a,u,b,v\), with reflection \(\rho\) fixing \(u,v\) and exchanging \(a,b\). In the spherical link at \(u\), the original disk contributes a path from the direction \(a-u\) to \(b-u\). The reflected disk contributes its mirror path. The endpoint directions lie on opposite sides of the plane of reflection through \(u\). By continuity the original path has an interior direction fixed by reflection, which also belongs to the interior of the reflected path. These interior points belong to distinct sides of the abstract glued disk link. If either disk already had a noninjective link there is nothing to prove; otherwise their shared direction proves noninjectivity after gluing. The argument at \(v\) is identical. In the ten-vertex example the missing-spoke endpoints are \(a,b\), the two other seam vertices are fixed, and the original punctured bipyramid is symmetric in a second, perpendicular plane interchanging those fixed seam vertices. Composing with that symmetry yields the half-turn double without altering the geometric image. No statement about nonreflective doubles of asymmetric disks is made.

## Reproducibility and next direction

The scalar polynomial factorizations used in Sections 2–3 are accompanied by [DomeRelayObstruction27.lean](../sims/DomeRelayObstruction27.lean), five kernel-checked declarations in Lean 4.36.0-rc2 (four using standard axioms only, one propext only). This is an algebra-core certificate, not a formalization of the analytic/topological arguments. The proof is independent of a floating-point search. Exploratory searches of simple tetrahedral augmentations and subdivided corner augmentations of the ten-vertex sphere did not give an immersed example; those searches are not claimed exhaustive over triangulated patches and are not used in the theorems.

Dawson's publicly described pocket deltahedra (https://cs.smu.ca/~dawson/images3.html) are explicitly described by their author as theoretically rigid after closure; this does not settle the historical Mason question. In particular do not promote the GP 5.5 original priority status on the basis of the present companions.

The unresolved stronger goal is an immersed or embedded equilateral flex outside these cap-relay and reflective-doubling families, e.g. an asymmetric boundary-matching construction with simple links at every seam vertex, or a more general obstruction.
