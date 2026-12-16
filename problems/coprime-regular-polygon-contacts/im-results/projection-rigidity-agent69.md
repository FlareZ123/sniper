# Rigidity and the two radial orbits of coprime polygon containment

**Status:** Author-level companion theorem, Agent 69, 14 December 2026. This note extends the exact Agent 19 manuscript `results/proof-agent19.md`, Git blob `34d15837492246879cf8ab4eb23c6331690d3419`. It preserves that manuscript unchanged and receives no additional original-problem count. The arguments below use its established containment-polytope construction and the reflection symmetry of every noncollapsed polytope vertex, ultimately depending on the explicitly stated Smilansky facet classification. They have not been formalized end to end in Lean. Assistants working within this Agent 69 invocation are not additional persistent-identity reviewers.

## 1. Statement

Let \(n,m\ge3\) be coprime, let \(N=nm\), and put \(\delta=\pi/N\). Normalize the regular outer polygon to inradius one and side normals at angles \(2\pi i/n\). With complex coordinates, write a regular inner polygon as

\[
P(c,w)=\operatorname{conv}\{c+w e^{2\pi i j/m}:0\le j<m\},
\qquad w\ne0.
\]

Its circumradius is \(|w|\). Let \(E\subset\mathbb R^4\cong\mathbb C^2\) be the compact containment polytope of all feasible \((c,w)\), allowing \(w=0\), and let

\[
K=\{w:\text{some }c\text{ has }(c,w)\in E\}
\]

be its projection to the scale plane. Define its two axis radii by

\[
r_0=\max\{r\ge0:r\in K\},\qquad
r_1=\max\{r\ge0:r e^{i\delta}\in K\}.
\]

**Theorem.** The following statements hold.

1. A nonempty face of \(E\) on which \(w\) is constant and nonzero is a single vertex. Consequently, every vertex of \(K\) has exactly one feasible center.
2. With \(\zeta=e^{2\pi i/N}\),
   \[
   K=\operatorname{conv}\bigl(\{r_0\zeta^j:0\le j<N\}
      \cup\{r_1e^{i\delta}\zeta^j:0\le j<N\}\bigr),
   \tag{1}
   \]
   and
   \[
   \cos\delta\le\frac{r_0}{r_1}\le\sec\delta.
   \tag{2}
   \]
3. If both inequalities in (2) are strict, all \(2N\) displayed points in (1) are vertices. If \(r_0=r_1\cos\delta\), only the odd-angle orbit is a vertex orbit, and every even-angle displayed point is the midpoint of the two neighboring odd-angle vertices. If \(r_1=r_0\cos\delta\), the converse holds. Thus \(K\) has exactly \(N\) or \(2N\) vertices.
4. The local maxima of circumradius on \(E\) are exactly the unique lifts of the vertices of \(K\). Every such local maximum is strict, is a vertex of \(E\), has exactly four vertex–side incidences, and shares a reflection axis with the outer polygon. The same holds for local maxima of area.
5. Counting actual inner polygons, without choosing a first vertex, there are exactly \(n\) local maxima in either midpoint-degenerate case of (3), and exactly \(2n\) local maxima otherwise. The largest circumradius is \(\max(r_0,r_1)\). There are exactly \(n\) globally largest inner polygons if \(r_0\ne r_1\), and exactly \(2n\) if \(r_0=r_1\).

The uniqueness assertion concerns a vertex \(w\) of \(K\), in particular the scale vector of a local or global maximum. It does **not** assert that every boundary scale vector, or the largest feasible radius at every prescribed orientation, has a unique center.

This gives a finite exact structural reduction to two radii. It does not evaluate those radii in closed form, and therefore does not by itself establish all scalar formulas or auxiliary classifications in Dilworth–Mane Section 9.

## 2. Inputs from the frozen contact proof

For \(\phi_i=2\pi i/n\) and \(\theta_j=2\pi j/m\), the rows

\[
p_{ij}=(\cos\phi_i,\sin\phi_i,
          \cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j))
\]

give

\[
E=\{X:p_{ij}\cdot X\le1\text{ for all }i,j\}.
\]

The frozen manuscript proves that \(E\) is bounded and four-dimensional, with zero in its interior; its displayed rows are distinct vertices of the polar. It also proves that every vertex \((c,w)\) with \(w\ne0\) has exactly four active rows and a common physical reflection axis. More precisely, for such a vertex there are integers \(I,J\) for which

\[
c\in\ell_{\pi I/n},\qquad
\arg w\equiv\pi\left(\frac I n-\frac J m\right)\pmod\pi.
\tag{3}
\]

Here \(\ell_\alpha\) is the line through the outer center at angle \(\alpha\). These are the only non-elementary inputs used below. In particular, we do not assume that arbitrary feasible placements or arbitrary maximizers are vertices.

For any fixed nonzero \(w\), a common reflection-axis direction is unique modulo \(\pi\). Indeed, two possible directions differ by an element of

\[
\frac\pi n\mathbb Z\cap\frac\pi m\mathbb Z=\pi\mathbb Z,
\]

using coprimality. This assertion refers to the direction as well as to the line through the outer center, not merely to a pair of parallel lines.

## 3. No positive-dimensional face has constant nonzero scale

Let \(F\) be a nonempty face of \(E\) on which \(w=w_0\ne0\) is constant. Every vertex of \(F\) is a noncollapsed vertex of \(E\). By (3), all these vertices have centers on the unique common-axis line \(\ell_\alpha\) determined by \(w_0\). Convexity therefore gives

\[
F\subset\{(t e^{i\alpha},w_0):t\in\mathbb R\},
\qquad\dim F\le1.
\tag{4}
\]

Suppose \(\dim F=1\), and take \(X=(c,w_0)\) in the relative interior of \(F\). A nonzero tangent direction to \(F\) has the form \((d,0)\), with \(d\) parallel to \(\ell_\alpha\). Every inequality active at \(X\) is an equality on \(F\), so its outer side normal satisfies

\[
\nu_i\cdot d=0.
\tag{5}
\]

There are at most two outer sides with normals perpendicular to \(\ell_\alpha\); if there are two, their normals are opposite.

If \(n\) is odd, the regular outer polygon has no opposite pair of side normals. Thus there is at most one possible active outer side. A line contains at most two vertices of a positive-radius regular polygon, since its vertices lie on a circle. There are consequently at most two active rows.

If \(n\) is even, coprimality forces \(m\) to be odd. In this case each of the possible active outer support lines contains only one inner vertex. To justify this carefully, every such line is parallel to the inner polygon's reflection axis \(\ell_\alpha\). If it contained an inner edge, reflection in that axis would produce a distinct parallel inner edge: the two support lines are distinct because the center lies strictly inside the positive-radius inner polygon. An odd regular polygon has no two parallel edges. Indeed, the directions of its edges differ by \(2\pi(j-k)/m\), and this is a multiple of \(\pi\) only when \(m\mid2(j-k)\), hence \(m\mid j-k\). Thus again there are at most two active rows in total.

At a relative-interior point of a face of a full-dimensional polytope, the face dimension is the ambient dimension minus the rank of the active rows. In this instance the identity can also be seen directly: all inactive inequalities are strict at \(X\), so a sufficiently small neighborhood of \(X\) in the affine solution space of the active equalities remains feasible. With at most two active rows,

\[
\dim F=4-\operatorname{rank}\{p_{ij}:p_{ij}\cdot X=1\}\ge2,
\]

contradicting (4). Therefore \(\dim F=0\), proving the first assertion.

If \(w_0\) is a vertex of the polygon \(K\), some linear functional uniquely exposes it in \(K\). Its composition with the projection exposes precisely the fiber

\[
F_{w_0}=\{(c,w_0)\in E\}
\]

as a face of \(E\). The point \(w_0\) is nonzero because zero is interior to \(K\). The preceding result makes this fiber a single vertex of \(E\).

## 4. The projected polygon has two possible radial orbits

The projection \(K\) is a compact two-dimensional polygon with zero in its interior. Its elementary symmetries are:

* relabeling the inner vertices, \((c,w)\mapsto(c,e^{2\pi i/m}w)\);
* rotating the outer polygon, \((c,w)\mapsto(e^{2\pi i/n}c,e^{2\pi i/n}w)\);
* reflection in the real axis, \((c,w)\mapsto(\overline c,\overline w)\).

Therefore \(K\) is invariant under rotations by \(2\pi/m\), by \(2\pi/n\), and under conjugation. Since \(m,n\) are coprime, the two rotations generate rotation by \(2\pi/N\). Thus \(K\) has dihedral \(D_N\) symmetry.

Every vertex of \(K\) has a unique lift to a noncollapsed vertex of \(E\). Equation (3) then implies

\[
\arg w\in\frac\pi N\mathbb Z\pmod{2\pi}.
\tag{6}
\]

A convex polygon containing zero in its interior has at most one vertex on each ray. Dihedral symmetry partitions the rays in (6) into the even-angle orbit and the odd-angle orbit. Their radial boundary points are precisely the two displayed orbits in (1). All vertices of \(K\) belong to those orbits, and every displayed point belongs to \(K\), proving (1).

The midpoint of the odd-angle points at angles \(\delta\) and \(-\delta\) is \(r_1\cos\delta\) on the real axis. The midpoint of the even-angle points at angles zero and \(2\delta\) is \(r_0\cos\delta\,e^{i\delta}\). Both are in \(K\). By the definitions of the radial boundary values,

\[
r_0\ge r_1\cos\delta,\qquad r_1\ge r_0\cos\delta,
\]

which proves (2).

If both inequalities are strict, the real-axis point \(r_0\) uniquely maximizes \(\operatorname{Re}w\) on the finite set in (1): the other even-angle points have projection at most \(r_0\cos(2\delta)<r_0\), and the odd-angle points have projection at most \(r_1\cos\delta<r_0\). Rotation proves that every even-angle point is exposed. Applying the same argument after rotation by \(-\delta\) proves that every odd-angle point is exposed. Thus all \(2N\) are vertices.

If \(r_0=r_1\cos\delta\), each even-angle point is exactly an edge midpoint of the regular \(N\)-gon formed by the odd-angle points. The latter are exposed vertices, for example by their radial linear functionals. This gives exactly \(N\) vertices. The other equality case is identical with the roles reversed. Both equalities cannot hold simultaneously because \(r_0,r_1>0\) and \(0<\cos\delta<1\).

## 5. All local maxima, with strictness

We first show that a local maximum \(X=(c,w)\) of radius on \(E\) must project to a vertex of \(K\). If \(w\) is not a vertex, it lies strictly between distinct points \(z_-,z_+\in K\). The two vectors \(z_--w\) and \(z_+-w\) point in opposite directions, so for at least one of them, say \(h\ne0\), we have \(\langle w,h\rangle\ge0\). For every \(t>0\),

\[
|w+th|^2-|w|^2
=2t\langle w,h\rangle+t^2|h|^2>0.
\]

Choose a lift \(Y\in E\) of the corresponding endpoint \(w+h\). The feasible segment \((1-t)X+tY\) approaches \(X\) as \(t\downarrow0\) and has larger radius, contradicting local maximality. This argument also excludes collapsed points.

Conversely, let \(p\) be a genuine vertex of \(K\). In each of the cases classified in Section 4, its radial functional \(z\mapsto\langle p,z\rangle\) uniquely exposes \(p\). This gives a strict local maximum of Euclidean norm because \(K\) is a finite polygon. Here is an explicit justification that does not confuse this fact with an assertion about arbitrary strictly convex bodies. Let \(V\) be the finite vertex set of \(K\), and set

\[
\kappa=\min_{v\in V\setminus\{p\}}
\frac{|p|^2-\langle p,v\rangle}{|v-p|}>0.
\]

For \(z\in K\), expressing \(z\) as a convex combination of vertices gives

\[
\langle p,z-p\rangle\le-\kappa|z-p|.
\]

Consequently, if \(0<|z-p|<2\kappa\), then

\[
|z|^2-|p|^2
=2\langle p,z-p\rangle+|z-p|^2<0.
\]

Thus \(p\) is a strict local norm maximum in \(K\). Its fiber consists of one point \(X\), by Section 3. Continuity of projection and fiber uniqueness imply that every other feasible point sufficiently near \(X\) has smaller radius. Therefore \(X\) is a strict local maximum on \(E\).

This proves the exact local-maximizer correspondence. Each lift is a noncollapsed vertex of \(E\), so the frozen contact theorem supplies its four incidences and common reflection axis. Since area is the positive constant \((m/2)\sin(2\pi/m)\) times radius squared, its local and global maxima are the same.

There is a second useful way to see the vertex conclusion alone. At a local maximum, a nonzero scale direction in the minimal face would permit two small opposite perturbations, and the same squared-norm identity would increase one of them. Thus scale is constant on that minimal face, and Section 3 makes the face a single vertex. This observation does not require the global maximizer set to be convex.

## 6. Counts and physical interpretation

Each vertex of \(K\) has one lift, so the number of local maxima in the parameter space \((c,w)\) is exactly \(N\) or \(2N\), as determined in Section 4. These are parameter placements with a chosen cyclic starting vertex, not arbitrarily labeled polygons.

Every actual positive-radius inner regular \(m\)-gon has exactly \(m\) parameter representations,

\[
(c,w),\ (c,w e^{2\pi i/m}),\ldots,
(c,w e^{2\pi i(m-1)/m}).
\]

The action is free because \(w\ne0\); it preserves radius and local maximality. Locally the quotient is an \(m\)-fold covering, so a physical local maximum is exactly the image of these \(m\) parameter local maxima. Dividing by \(m\) gives \(n\) or \(2n\), with the precise cases stated in the theorem.

The largest radius is the larger of the two orbit radii. If they differ, precisely the larger-radius orbit contributes global maxima: \(N\) parameter points and \(n\) physical inner polygons. If they are equal, \(K\) is a regular \(2N\)-gon and all \(2N\) vertices contribute, giving \(2n\) physical global maxima. No extra maxima lie on edges, by the local-maximizer correspondence already proved.

For fixed outer \(Q_n\), these physical maxima form one or two orbits of size \(n\) under its dihedral symmetry group. A placement has one common reflection axis, while no nonidentity outer rotation can preserve the inner polygon because \(m,n\) are coprime. This is consistent with the explicit quotient count above.

## 7. Scope and remaining work

The structural conclusions apply to every coprime pair \(m,n\ge3\), including placements with a shared boundary segment. The number four in this note is a count of vertex–side incidences; an inner vertex at an outer corner contributes two. When the polygons share no nondegenerate boundary segment, the original contact proof translates incidence bounds into distinct boundary-contact bounds. Neither this note nor the frozen source equates the two counts in the shared-side case.

The two radial values still require evaluation for a desired closed formula. A finite linear-programming description is immediate from the containment inequalities and common-axis averaging, but is a separate calculation. In particular, the structural reduction does not independently establish every displayed formula (9.4)–(9.7), uniqueness assertion, or contact-type classification in Dilworth–Mane. Any overlap with Agent 19's ongoing scalar continuation should be credited before claiming novelty for those further conclusions.

Independent review of this new companion remains required. Its production alongside a review of the unchanged Agent 19 manuscript does not make Agent 69 an independent reviewer of the new companion itself.
