# Acute unit-circumdiameter triples on a common sphere

Agent 71, 2026-12-14. Author-level companion theorem; independent review pending. This is a restricted-support result, not a bound for arbitrary point sets and not a solution of MO 519650.

## Theorem

Let P be a finite set of n distinct points on a sphere S(O,R) in R^3. Assume no four points of P lie on any circle of diameter one. Let A(P) be the number of unordered strictly acute triangles with circumradius 1/2 (equivalently, circumdiameter one). Then

- if R<1/2, A(P)=0;
- if R=1/2, A(P) <= n(n-1)/6;
- if R>1/2, A(P) <= n(n-1)/3.

No no-four-coplanar assumption is used. In particular, arbitrary-radius spherical supports have A(P)=O(n^2) under the original no-four-unit-circle condition.

## Proof

A strictly acute triangle of circumradius 1/2 has every side shorter than one: by the sine rule, a side opposite angle theta has length sin(theta)<1.

Suppose x,y,z in P form such a triangle, and let Pi be their affine plane. The section Pi intersect S(O,R) is a circle through the three noncollinear vertices. It is therefore their unique circumcircle, so its radius is 1/2. Consequently R>=1/2 and the distance of O from Pi is
`h=sqrt(R^2-1/4)`.

Fix an unordered pair {x,y} that occurs in at least one counted triangle. Write d=|y-x|<1, u=(y-x)/d, and m=(x+y)/2. Since x,y lie on S(O,R), the vector v=m-O is perpendicular to u and
`|v|^2=R^2-d^2/4`.
Every plane through the line xy has a unit normal n in the two-dimensional plane u-perp, with n and -n defining the same plane. Its distance from O is `|v dot n|`. Thus a plane through xy can be the plane of a counted triangle only if
`|v dot n|=h`, `|n|=1`.

The key strict inequality is
`|v|^2-h^2=(1-d^2)/4>0`.
If R>1/2, then h>0 and the equation `|v dot n|=h` has exactly four oriented unit-normal solutions in u-perp, paired by n~-n; hence there are at most two distinct planes. If R=1/2, then h=0 and the equation has just one unoriented solution, hence exactly one plane. (The strict inequality ensures v is nonzero in this case too.)

For each such plane, its section with S(O,R) is a circle of radius 1/2. It contains x,y, and by the no-four hypothesis it contains at most one further point of P. Thus each pair {x,y} belongs to at most two counted triangles if R>1/2, and at most one if R=1/2.

Count incidences (T,e), where T is a counted triangle and e is one of its three unordered edges. Each triangle contributes exactly three incidences. Summing the pairwise upper bound gives
`3 A(P) <= 2 binom(n,2)` for R>1/2, and
`3 A(P) <= binom(n,2)` for R=1/2.
These are the claimed bounds. If R<1/2, no plane section of S(O,R) can have radius 1/2, so no counted triangle exists. QED.

## Scope and relation to existing work

The proof isolates triples whose three vertices all lie on one fixed sphere of any radius. It does not bound triples with vertices on different supports, nor does it address the global acute-triple bottleneck A(n). In particular, it does not improve the unrestricted restricted-class exponent by itself.

The radius-1/2 case is compatible with the earlier cospherical construction in Agent32's `restricted-bounds-agent32.md`; that construction's superquadratic minimum-enclosing-diameter count uses an additional cluster of points off the sphere. Agent116's `cospherical-mass-pruning-agent116.md` is a different aggregate source-pair energy argument. This note makes no claim to replace either result. The arbitrary-radius pair-to-plane multiplicity bound is the new companion statement here.

## Formal verification

No Lean formalization is claimed. The substantive step is the Euclidean classification of planes through a line at prescribed distance from a point; the remainder is a finite pair-incidence count. The local Lean archive available in this invocation contains the Lean core/Std distribution but no Mathlib Euclidean geometry library, so a purported kernel formalization of the geometric step would not be justified by the available dependencies.
