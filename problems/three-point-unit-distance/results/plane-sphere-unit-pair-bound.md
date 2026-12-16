# Unit pairs between planes and spheres

**Status:** established partial theorem for planar/spherical support surfaces. It is independent of the no-four-diameter-one-circle hypothesis and does not solve the unrestricted problem.

## Theorem

Let \(\Sigma_1,\Sigma_2\) each be either a plane or a sphere in \(\mathbb R^3\), and let \(A\subset\Sigma_1\), \(B\subset\Sigma_2\) have sizes \(m,n\). Then
\[
\#\{(a,b)\in A\times B:|a-b|=1\}
=O((mn)^{2/3}+m+n).
\]
Consequently, if \(P\) is contained in a union of \(k\) planes and spheres, then
\[
U(P)=O(k^{2/3}|P|^{4/3}+k|P|).
\]
The sphere-sphere case is proved in [the companion result](two-sphere-unit-pair-bound.md). This note supplies the plane-sphere and plane-plane cases.

## Incidence lemma

We use the crossing-lemma consequence proved in the companion note: for \(m\) points and \(n\) simple closed curves, if two curves meet in at most a fixed number of points and two points lie on at most a fixed number of curves, then the incidence count is \(O(m^{2/3}n^{2/3}+m+n)\). Degenerate point/empty sections contribute only a linear term.

## Plane-sphere case

Let \(\Pi\) be a plane and \(S(c,R)\) a sphere. Rigidly move \(\Pi\) to \(z=0\), and write \(c=(c_x,c_y,h)\).

### Sphere center outside the plane

Assume \(h\ne0\). For each \(a\in A\subset\Pi\), consider
\[
\Gamma_a=S(c,R)\cap S(a,1).
\]
Each proper \(\Gamma_a\) is a circle. Two distinct such circles cannot coincide: coincidence would mean that the common circle of the unit spheres centered at \(a,a'\) lies on \(S(c,R)\), forcing \(c,a,a'\) to be collinear. But \(a,a'\in\Pi\) and \(c\notin\Pi\). Thus two circles meet in at most two points.

Conversely, two distinct points \(b,b'\in S(c,R)\) can lie on at most two of the circles \(\Gamma_a\). Otherwise the intersection circle of \(S(b,1)\) and \(S(b',1)\) would lie in \(\Pi\), forcing \(b,b'\) to be reflections across \(\Pi\). A sphere whose center is outside \(\Pi\) contains no distinct reflected pair across \(\Pi\): in coordinates, the two sphere equations for \((u,v,w)\) and \((u,v,-w)\) imply \(4hw=0\), hence \(w=0\) and the points coincide.

The two-sided pseudocircle incidence lemma therefore gives the required bound.

### Sphere center in the plane

Assume \(h=0\), and translate so \(c=0\). Write
\[
a=(x,y,0),\qquad b=(u,v,w),\qquad u^2+v^2+w^2=R^2.
\]
Then
\[
|a-b|=1
\quad\Longleftrightarrow\quad
2xu+2yv=x^2+y^2+R^2-1.
\]
This is incidence between the projected point \((u,v)\) and the line
\[
\ell_a:\quad 2x u+2y v=x^2+y^2+R^2-1.
\]
Projection \(b\mapsto(u,v)\) is at most two-to-one. The map \(a\mapsto\ell_a\) is also at most two-to-one away from \(a=0\): if \(a'=t a\ne0\) determines the same line, coefficient comparison gives
\[
(t-1)\big(t|a|^2-(R^2-1)\big)=0,
\]
so there is at most one second preimage. If \(R=1\), the single point \(a=0\) is at unit distance from every point of the sphere and contributes at most \(n\); if \(R\ne1\), it contributes no edges. The Szemerédi–Trotter theorem now gives the claimed bound, with at most a factor-four loss from the two projections.

The algebraic projection identity is kernel-checked in [PlanarSurfaceReduction.lean](../formal/PlanarSurfaceReduction.lean).

## Plane-plane case

Let \(\Pi_1,\Pi_2\) be two planes.

### Nonperpendicular planes

For \(a\in A\subset\Pi_1\), set \(\Gamma_a=\Pi_2\cap S(a,1)\). If two distinct \(a,a'\) gave the same proper circle, its plane would be the perpendicular bisector plane of \(aa'\), so \(a-a'\) would be normal to \(\Pi_2\). But \(a-a'\in\Pi_1\), and the normal to \(\Pi_2\) lies in \(\Pi_1\) exactly when the planes are perpendicular. Thus distinct circles meet in at most two points.

The dual condition is identical: two points \(b,b'\in\Pi_2\) can have more than two common neighbors in \(\Pi_1\) only if \(b-b'\) is normal to \(\Pi_1\), again forcing perpendicular planes. The crossing-lemma incidence bound applies.

### Perpendicular planes

After a rigid motion, take
\[
\Pi_1=\{(x,0,z)\},\qquad \Pi_2=\{(u,v,0)\}.
\]
The unit-distance equation is
\[
(x-u)^2+z^2+v^2=1
\quad\Longleftrightarrow\quad
x^2+z^2=2ux+1-u^2-v^2.
\]
Map \(a=(x,0,z)\) to the point \((x,x^2+z^2)\) in an auxiliary plane, and map \(b=(u,v,0)\) to the line
\[
Y=2uX+1-u^2-v^2.
\]
The first map is at most two-to-one (the two choices \(z,-z\)); the second is at most two-to-one (the two choices \(v,-v\)). Thus the original cross-unit pairs are bounded by four times a point-line incidence count. Szemerédi–Trotter gives \(O((mn)^{2/3}+m+n)\).

## Finite unions

For a set contained in \(k\) planes and spheres, assign every point to one supporting surface and apply the pairwise theorem to every ordered pair of parts. If the part sizes are \(n_i\), then
\[
U(P)\ll
\left(\sum_i n_i^{2/3}\right)^2+k|P|
\le k^{2/3}|P|^{4/3}+k|P|.
\]
This completes the proof.

## Scope

The result handles any fixed finite union of planar and spherical layers. It does not cover the unrestricted three-dimensional point-circle lift: in that reduction the lifted circle-parameter points are not constrained to a plane or sphere, and can range over a genuinely three-dimensional set. That is the remaining incidence obstruction; the no-four-circle condition is not used by the theorem here.
