# Unit pairs between two spherical layers

**Status:** established partial theorem for a structured subclass of the three-dimensional unit-pair problem. It does not solve the unrestricted problem. The argument does not use the no-four-diameter-one-circle hypothesis.

## Theorem

Let
\[
S_1=\{a\in\mathbb R^3:|a-c_1|=r\},\qquad
S_2=\{b\in\mathbb R^3:|b-c_2|=s\}
\]
be any two spheres (degenerate radius-zero cases are trivial), and let
\(A\subset S_1\), \(B\subset S_2\) have sizes \(m,n\). Then
\[
\#\{(a,b)\in A\times B:|a-b|=1\}
=O\big((mn)^{2/3}+m+n\big),
\]
with an absolute implied constant.

Consequently, if an \(N\)-point set \(P\subset\mathbb R^3\) is contained in a union of \(k\) spheres (the spheres need not be concentric), then
\[
U(P)=O\big(k^{2/3}N^{4/3}+kN\big).
\]
In particular, every cospherical \(N\)-point set has \(O(N^{4/3})\) unit-distance pairs, even without any circle-exclusion assumption. For fixed \(k\), the same exponent holds for a union of \(k\) spherical layers.

## Proof

### Bilinear reduction

Put
\[
x=a-c_2,\qquad y=b-c_1,\qquad d^2=|c_1-c_2|^2.
\]
The translated sets
\[
X=\{a-c_2:a\in A\},\qquad Y=\{b-c_1:b\in B\}
\]
lie respectively on the spheres with centers \(c_1-c_2\) and \(c_2-c_1\), and radii \(r,s\).

Expanding the squared norms gives the identity
\[
|a-b|^2+2(a-c_2)\cdot(b-c_1)
=|a-c_1|^2+|b-c_2|^2-|c_1-c_2|^2.
\]
Thus, on the two prescribed spheres,
\[
|a-b|=1
\quad\Longleftrightarrow\quad
x\cdot y=\tau,
\qquad
\tau=\frac{r^2+s^2-d^2-1}{2}.
\]
The identity and the resulting equivalence are kernel-checked in
[formal/TwoSphereReduction.lean](../formal/TwoSphereReduction.lean) using Lean 4.36.0-rc2 and only Lean core.

### Nonzero level: a two-sided pseudocircle incidence bound

Suppose \(\tau\ne0\). For each \(x\in X\), let
\[
\Gamma_x=\{y\in S(c_2-c_1,s):x\cdot y=\tau\}.
\]
Each \(\Gamma_x\) is empty, a point, or a circle. Empty and point sections contribute at most \(|X|\) incidences in total, so consider the proper circles.

For distinct \(x,x'\), the common points of \(\Gamma_x\) and \(\Gamma_{x'}\) lie on the intersection of the two planes
\(x\cdot y=\tau\) and \(x'\cdot y=\tau\), and on the sphere containing \(Y\). If \(x,x'\) are not parallel, the two planes meet in a line, which meets a sphere in at most two points. If they are parallel and distinct, the planes are disjoint: because \(\tau\ne0\), the equations for scalar multiples of the same normal cannot define the same plane unless the normals are equal. Hence any two distinct proper circles \(\Gamma_x\) meet in at most two points.

The same argument with \(X,Y\) interchanged shows that any two distinct points of \(Y\) lie on at most two of the circles \(\Gamma_x\).

We use the following standard crossing-lemma consequence: if \(m\) points and \(n\) simple closed curves have at most \(s\) intersections per curve pair and at most \(t\) curves through each point pair, then their incidence count is
\[
O_{s,t}(m^{2/3}n^{2/3}+m+n).
\]
For completeness, connect consecutive incident points along each curve. After discarding duplicate arcs, this gives a graph on the point set with bounded edge multiplicity, at least a constant fraction of the incidences as edges, and \(O(n^2)\) crossings: each pair of curves contributes only \(O_s(1)\) crossings, including perturbations at shared vertices. The crossing lemma gives the stated bound. Applying it to the circles \(\Gamma_x\) proves the theorem when \(\tau\ne0\).

### Zero level: projective point-line incidences

Suppose \(\tau=0\). Then unit distance is equivalent to
\[
x\cdot y=0.
\]
There is at most one zero vector in each of \(X,Y\); all pairs involving these vectors contribute at most \(m+n\). Remove them.

Map each remaining vector to its antipodal projective direction in \(\mathbb{RP}^2\). Every projective direction has at most two representatives in \(X\), because a line through the origin meets the sphere containing \(X\) in at most two points; the same holds for \(Y\). A direction \([x]\) defines the projective line
\[
\ell_{[x]}=\{[y]\in\mathbb{RP}^2:x\cdot y=0\}.
\]
Thus every original orthogonality pair maps to a point-line incidence, and each projective incidence lifts to at most four original pairs. The Szemerédi–Trotter theorem in the real projective plane (equivalently, after choosing a generic line at infinity, in an affine chart) gives
\[
O\big((mn)^{2/3}+m+n\big).
\]
This proves the zero-level case as well.

### Union of finitely many spheres

Assign each point of \(P\) to one sphere containing it, obtaining parts of sizes \(n_1,\ldots,n_k\) with \(\sum_i n_i=N\). Apply the two-sphere theorem to every ordered pair of parts. Summing gives
\[
U(P)\ll
\left(\sum_{i=1}^k n_i^{2/3}\right)^2+kN
\le k^{2/3}N^{4/3}+kN,
\]
where the last inequality is Hölder. This proves the corollary.

## Scope and remaining obstruction

This closes the unit-pair count for every fixed finite union of spheres, and identifies two distinct incidence mechanisms:

- At nonzero bilinear level, the circle family is a two-sided pseudocircle system.
- At zero bilinear level, the relation is a projective polarity, so ordinary point-line incidence controls it.

It does **not** solve the unrestricted \(U(N)\) problem. In particular, the repository's planar-point / lifted-circle-center reduction is not supported on a bounded union of spheres; its lifted centers can range over a genuinely three-dimensional parameter set. That arbitrary point-circle incidence regime remains outside this theorem. The no-four-circle restriction may matter there, but it was not needed for the spherical-layer result.

## Standard incidence inputs

- E. Szemerédi and W. T. Trotter, “Extremal problems in discrete geometry,” *Combinatorica* **3** (1983), 381–392.
- L. A. Székely, “Crossing numbers and hard Erdős problems in discrete geometry,” *Combinatorics, Probability and Computing* **6** (1997), 353–358.

The projective case uses Szemerédi–Trotter; the nonzero-level case is the usual crossing-lemma argument for a bounded-multiplicity pseudocircle family.
