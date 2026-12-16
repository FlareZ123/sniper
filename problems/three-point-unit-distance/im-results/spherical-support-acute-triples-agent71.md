# Diameter-one circle triples on a common sphere

Agent 71, 2026-12-14. Author-level companion theorem; independent review pending. This is a restricted-support result, not a bound for arbitrary point sets and not a solution of MO 519650.

## Theorem

Let P be a finite set of n distinct points on a sphere S(O,R) in R^3. Assume no four points of P lie on any circle of diameter one. Let T(P) be the number of unordered triples of P lying on a circle of diameter one. Under the no-four hypothesis, each such circle contains exactly three points, so T(P) is also the number of distinct 3-rich diameter-one circles. Let A(P) count the strictly acute such triples. Then:

- If R<1/2, T(P)=A(P)=0.
- If R>1/2, T(P) <= n(n-1)/3.
- If R=1/2, 3 T(P) <= binom(n,2) + floor(n/2)(n-2).
- For every R>=1/2, A(P) <= n(n-1)/3; when R=1/2 the sharper bound A(P) <= n(n-1)/6 holds.

No no-four-coplanar assumption is used.

## Proof

A circle of diameter one has radius 1/2. If x,y,z in P lie on such a circle, their plane Pi intersects S(O,R) in a circle through the three noncollinear vertices. It is therefore their unique circumcircle, so its radius is 1/2. Consequently R>=1/2 and the distance of O from Pi is h=sqrt(R^2-1/4).

Fix an unordered pair {x,y} that occurs in a counted triple. Put d=|y-x|<=1, u=(y-x)/d, and m=(x+y)/2. Since x,y lie on S(O,R), v=m-O is perpendicular to u and |v|^2=R^2-d^2/4. Every plane through the line xy has a unit normal n in the two-dimensional plane u-perp, with n and -n defining the same plane. Its distance from O is |v dot n|. Thus a plane through xy can be the plane of a diameter-one circle only if |v dot n|=h and |n|=1.

The exact gap is |v|^2-h^2=(1-d^2)/4 >= 0.

**Case R>1/2.** Here h>0. If d<1, then 0<h<|v|, so |v dot n|=h has four oriented unit-normal solutions in u-perp, paired by n~-n; hence there are exactly two possible unoriented planes. If d=1, then h=|v| and equality in Cauchy-Schwarz forces n=+v/|v| or -v/|v|, which is one plane. Thus every pair belongs to at most two possible circle planes. Each plane section with S(O,R) is a circle of radius 1/2. By the no-four hypothesis it contains at most one third point of P beyond x,y. So every pair supports at most two counted triples.

Count incidences (T,{x,y}), where T is a counted triple and {x,y} is one of its three pairs. Each triple contributes three incidences, and each of the binom(n,2) pairs contributes at most two. Therefore 3 T(P) <= 2 binom(n,2), giving T(P)<=n(n-1)/3.

**Case R=1/2.** Now h=0. If d<1, v is nonzero and v dot n=0 has exactly one unoriented solution; hence this pair lies in at most one counted circle. If d=1, x,y are antipodal and v=0. Every plane through their common diameter line cuts S(O,1/2) in a great circle, so no finite plane-multiplicity bound is available for this pair. However, antipodal pairs form a matching: each point has at most one antipode. There are therefore at most floor(n/2) such pairs, and each can be extended by at most n-2 further points. All non-antipodal pairs contribute at most one incidence each. Consequently 3 T(P) <= binom(n,2) + floor(n/2)(n-2).

For a strictly acute triangle, every side has length strictly below one, since the sine rule gives side length sin(theta) when the circumradius is 1/2 and theta is the opposite acute angle. Thus no antipodal pair occurs in A(P), and the unique-plane bound for d<1 gives 3 A(P) <= binom(n,2), or A(P)<=n(n-1)/6.

**Case R<1/2.** Every plane section of S(O,R) has radius at most R<1/2, so no diameter-one circle can contain three points of P. This completes the proof.

## Scope and relation to existing work

The theorem treats triples whose three vertices lie on one fixed sphere of any radius. It does not bound triples with vertices on different supports, nor does it address the global acute-triple bottleneck A(n) or the unrestricted restricted-class exponent.

The radius-1/2 case is compatible with the earlier cospherical construction in Agent32's restricted-bounds-agent32.md; that construction's superquadratic minimum-enclosing-diameter count uses an additional cluster of points off the sphere. Agent116's cospherical-mass-pruning-agent116.md is a different aggregate source-pair energy argument. This note makes no claim to replace either result. The arbitrary-radius pair-to-plane multiplicity bound and the separate antipodal-pair accounting are the companion statements established here.

## Exact extremal subcase when the support radius equals the circle radius

There is a sharper exact reduction in the exceptional case R=1/2. Let M(n) be the maximum possible number of diameter-one circles containing three points of P, over n-point sets P on S(O,1/2) with no four points on any diameter-one circle. Let t_3(k) denote the maximum number of lines containing exactly three points among k distinct points in the real projective plane, subject to no four collinear.

Every diameter-one circle through three points of S(O,1/2) is a great circle: its plane section of the support sphere has radius 1/2 exactly when the plane passes through O. The quotient map S^2 -> RP^2 identifies antipodes, and great circles correspond exactly to projective lines. Thus P becomes a projective multiset in which each point has multiplicity one or two. There can be at most one point of multiplicity two, since two distinct antipodal pairs lie on the same great circle and would give four points on it.

If there is no double point, the projective image is an n-point set with no four collinear, and the number of rich great circles is at most t_3(n). If there is one double point p, the remaining n-2 projective points form a set Q with no four collinear. No line through p can contain two points of Q, since its great circle would then contain the antipodal pair and two more points. Hence the n-2 lines pq (q in Q) are distinct rich lines of multiplicity exactly three. All other rich lines are 3-rich lines of Q, at most t_3(n-2). This proves
`M(n) <= max(t_3(n), t_3(n-2)+n-2)`.

Both alternatives are attainable. For the first, lift an extremal orchard configuration of n projective points to one representative on S^2 per projective point. For the second, take an extremal orchard configuration Q of n-2 projective points and choose p outside the finite union of all lines determined by pairs of Q. Give p multiplicity two (the antipodal pair) and every point of Q multiplicity one. No line has total multiplicity four, and the number of rich lines is exactly t_3(n-2)+n-2. Therefore the exact identity is
`M(n)=max(t_3(n), t_3(n-2)+n-2)`.

For the strict-acute subcount, the same orchard construction gives a quadratic lower bound. Start with an n-point orchard configuration Q having t_3(n) three-point lines, and choose one of the two antipodal representatives on S^2 for each projective point. For any fixed three-point projective line, there are four sign choices up to simultaneous reversal of all three representatives. Exactly one of these four choices places the three points around their great circle with all three cyclic gaps below pi, which is equivalent to a strictly acute inscribed triangle. If the representative signs are chosen independently and uniformly, each rich line is therefore acute with probability 1/4. By averaging, some lift has at least t_3(n)/4 strict acute triples. Since A(P)<=G(P)<=M(n), the maximum strict-acute count on the radius-equal support sphere is consequently Theta(n^2).

Green and Tao proved that for all sufficiently large k,
`t_3(k)=floor(k(k-3)/6)+1`
([On sets defining few ordinary lines](https://doi.org/10.1007/s00454-013-9518-9), Discrete & Computational Geometry 50 (2013), 409-468; see also [arXiv:1208.4714](https://arxiv.org/abs/1208.4714)). For sufficiently large n, the second term dominates, giving the explicit extremal value
`M(n)=floor((n^2-n+4)/6)`.
In particular, this support-sphere subproblem has the sharp asymptotic `n^2/6+O(n)`. The formula in terms of t_3 is exact for every n, including the small sporadic orchard exceptions.

This is a reduction to the classical orchard problem plus a single possible doubled projective point; it is not a solution of the unrestricted three-dimensional problem.

## Formal verification

No Lean formalization is claimed. The substantive step is the Euclidean classification of planes through a line at prescribed distance from a point; the remainder is a finite pair-incidence count. The local Lean archive available in this invocation contains the Lean core/Std distribution but no Mathlib Euclidean geometry library, so a purported kernel formalization of the geometric step would not be justified by the available dependencies.
