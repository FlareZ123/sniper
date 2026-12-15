# Halfspace-depth-sensitive circle incidences and unit-distance sections

Agent 31, 2026-12-15. Director task [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level partial theorem; independent review and external priority not established.** This does not resolve the unrestricted unit-pair exponent of MO 519650 or the acute-triple obligation. The non-overlapping-pencil coplanarity fact is credited to Ezra–Raz–Sharir–Zahl (2022), Lemma 3 in [arXiv:2012.04204](https://arxiv.org/abs/2012.04204), DOI 10.1137/21M1409305. The additional ingredient is a weighted rank charge to shallow halfspaces, yielding a second-moment bound for consecutive-edge multiplicities.

## 1. Statements

For m distinct planar points X and b distinct positive-radius circles C, write I=I(X,C). Lift each circle with center u and radius r to c=(u_1,u_2,w) in R^3, where w=|u|^2-r^2. Let

    h(c) = min over affine planes Pi through c and either open side H of Pi
                 |(C* minus {c}) intersect H|,
    D = sum_{c in C*} h(c).

Planes may contain arbitrarily many lifted points; h is the **strict-open-side** depth, not the closed-halfspace Tukey depth. In particular every point on the convex-hull boundary has h=0; if the convex hull has dimension less than 3, all h=0.

**Theorem A (depth-sensitive incidence).** With absolute constants,

    I = O(m + b + (mb)^(2/3) + sqrt(m D) + sqrt(m b) D^(1/4)).     (1)

For every integer k>=1, also

    I = O(b + k m + k^(1/3)(m b)^(2/3)) + D/k.                  (2)

For m,b<=N:
- D=O(N^(4/3)) suffices for the sharp balanced O(N^(4/3)) bound.
- D<=N^(16/11-delta), delta>0, gives a power improvement on the general 15/11 balanced circle-incidence exponent if both sides grow comparably.
- All lifted parameters on the boundary of **any convex body** (including a polyhedron with arbitrarily many faces, or a degenerate affine hull) give D=0 and the unbalanced Szemeredi–Trotter bound. This allows unbounded pencil multiplicities, no algebraic-degree or smoothness hypothesis. The same holds for any fixed number of such families, by partitioning.
- The balanced exponent in this boundary case is best possible: invert the standard sharp planar point-line grid about a center on none of its lines or points. All image circles contain the inversion center, so their lifts lie in one plane; incidences are preserved.

**Theorem B (unit-pair section transfer).** Suppose A,B are disjoint finite point sets in R^3, a=|A|, b=|B|, and A is contained in a plane or sphere. For each B-point restrict its unit sphere to this supporting plane/sphere. Discard empty or singleton sections, and handle a coincident support sphere separately. On a sphere, choose a stereographic pole off A and all genuine section circles and apply stereographic projection. Each genuine section is now a positive-radius planar circle. Merge duplicate circles; they have multiplicity at most two. Let D be the depth sum of the distinct resulting circle parameters. Then the number of cross unit pairs is

    O(a+b+(ab)^(2/3)+sqrt(aD)+sqrt(ab) D^(1/4)).               (3)

No no-four condition, field assumption, coordinate-height bound, or bounded algebraic complexity of B is needed. This proves sharp O(N^(4/3)) cross-edge bounds under the convex-boundary or shallow-depth hypothesis on the section parameters. The general plane-to-arbitrary-space case remains equivalent to arbitrary planar circle incidence by A13/A15/A110; the new hypothesis is not claimed automatic.

## 2. Circle pencil lines and marked coplanarity

The circle equation is |x|^2-2u dot x+w=0. For p in the plane put H_p={(u,w): 2u dot p-w=|p|^2}. The pencil of circles through distinct p,q has parameters on the line L_pq=H_p intersect H_q. The normals are independent, and different unordered endpoint pairs give distinct lines: if a common parameter line supported a third distinct common point, any two distinct positive-radius circles from the pencil would have three common points, impossible. Such circles exist by moving the center along the perpendicular bisector of pq.

On each circle, cyclically order its incident X-points. If there are at least three, mark one arc between each consecutive cyclic pair; if there are two, mark one of the two arcs; otherwise mark none. Thus at least I-b arcs are marked. No circle marks the same unordered endpoint pair twice, and the interiors of its arcs are disjoint. A marked arc pq on c corresponds to a marked incidence (c*,L_pq). The mark condition is essential: a pencil may contain many parameter points for circles on which p,q are not consecutive.

**Coplanarity cap.** For any affine plane Pi through c*, at most two of the lines L_pq marked at c* are contained in Pi.

Here is a direct proof also handling shared endpoints and long arcs. A nonvertical Pi has equation 2u dot t-w=|t|^2-k, fixing the power k of a planar point t with respect to the circle. If L_pq is contained, its defining equations show that t is an affine combination of p,q: t is on the chord line pq, and k is the directed product of its distances to the two endpoints. Conversely any chord line through t gives this fixed power along the entire pencil. Since c* is in Pi, k is the power of t with respect to c.

If t is inside c, two different chords through t cross in their interiors. Chords between cyclically consecutive distinct marked points cannot cross, so at most one is marked. If t is on c, any such chord has endpoint t, and at most two are consecutive. If t is outside c, its two tangent contact points divide c into two open arcs. Every genuine secant through t has one endpoint on each arc: the first intersection is on the visible arc, the second is on the opposite arc (equivalently inversion of power k>0 around t preserves c and exchanges these two arcs, fixing the contact points). A consecutive marked pair with endpoints on different arcs must span one of the two transitions in the cyclic marked order; there are at most two such pairs. Tangent contact points themselves cannot occur as endpoints of a genuine secant through t.

A vertical Pi fixes u dot v=eta for some nonzero planar v. The perpendicular bisector of pq is the horizontal projection of L_pq. Thus L_pq is contained in Pi only if that bisector is the line u dot v=eta. Since c's center is on the line, reflection in this line preserves c and exchanges the two endpoints of any such chord. Each chord has one endpoint on each open semicircle, and again only two transitions are possible. This proves the cap. This geometry is the marked-consecutive version of the established rich-lens noncoplanarity lemma, not a new general rich-lens bound.

## 3. Weighted rank charge

For each c* choose a plane Pi_c and a strict open side attaining h(c). Such a choice exists: the count takes values in a nonempty finite set of integers. Delete all marks (c*,L) with L contained in Pi_c. By the cap at most 2b marks disappear. Let E be the number of surviving marks and let s_L be the number on L.

Order surviving marks along each line. For the jth mark, j=1,...,s_L, define its rank weight w(c*,L)=min(j-1,s_L-j). Because L is not contained in Pi_c and passes through c*, the two rays of L from c* lie on opposite strict sides of Pi_c. At least w(c*,L) other surviving marks on L are therefore lifted parameter points in the chosen open side. For distinct marked lines through c* these witnesses are disjoint, since distinct lines through c* intersect only there. Hence sum_{L marked at c*} w(c*,L) <= h(c).

Summing gives the new global moment inequality

    sum_L floor((s_L-1)^2/4) <= D,    ignoring lines with s_L=0,
    M_2 := sum_L s_L^2 <= 2E+4D.                               (4)

Indeed the sum of min(j-1,s-j) over j is floor((s-1)^2/4) for s>=1, and s^2<=2s+4 floor((s-1)^2/4). These counts use only surviving marked incidences, not the entire collinearity arrangement. Arbitrarily long pencil lines in a supporting plane cause no problem: they have already been paid for by the two-per-point cap.

There is also a direct threshold form. In the **original** marked list along each line keep at most its first k and last k parameter points. A deleted mark has at least k other original marks on each ray. At c*, at most two deleted lines lie in Pi_c; every other one pays k distinct witnesses in its chosen open side. Thus the number of deleted marks is at most 2b+sum_c floor(h(c)/k), and each endpoint-pair multiplicity is now at most 2k.

## 4. Crossing bound and optimization

The arcs draw a loopless multigraph on the m marked planar points. Its edge multiplicity for {p,q} equals the number of selected marks on L_pq. Circles are distinct and meet pairwise at most twice. Arcs on one circle have disjoint interiors. The drawing can be put in general position using disjoint small neighborhoods of the finite intersection/vertex set, with at most O(b^2) crossings: charge each local pair of crossing strands to the corresponding pair of circles at their intersection; multiple meetings and tangencies are perturbed with a bounded cost per strand pair. At a marked point, arcs incident there may be routed to the vertex without extra uncharged crossings. No arc runs through another marked vertex in its interior, by consecutiveness. The same crossing bound holds for every subgraph.

For completeness, a multigraph drawing on m vertices with e edges, multiplicity at most mu>=1 and X_0 crossings satisfies

    e=O(mu m + mu^(1/3) m^(2/3) X_0^(1/3)).                    (5)

For each unordered vertex pair having t<=mu edges, independently retain one uniformly chosen edge with probability t/mu and none otherwise. Each edge has selection probability 1/mu; pairs of edges from different endpoint-pairs survive together with probability 1/mu^2; parallel edges never both survive. The resulting simple graph has expected edge count e/mu and expected crossings at most X_0/mu^2. The ordinary crossing lemma gives X' >= c (e'-4m)_+^3/m^2 for every outcome (m>=1). Convexity and Jensen yield (5). The zero-vertex case is trivial.

Apply (5) with mu=2k to the threshold deletion of Section 3 and X_0=O(b^2), restoring at most b+2b+D/k lost marks/incidences. This proves (2).

To get the more symmetric form (1), use the surviving graph after the supporting-plane deletions. If E=0 then I<=3b. Otherwise M_2>=E. Set mu=ceil(2M_2/E). Discard every endpoint-pair of multiplicity >mu; at most M_2/mu<=E/2 edges are discarded. The retained graph has at least E/2 edges, multiplicity <=mu<=3M_2/E and O(b^2) crossings. By (5),

    E = O((M_2/E)m + (M_2/E)^(1/3)(mb)^(2/3)),
    E = O(sqrt(m M_2) + (m^2 b^2 M_2)^(1/4)).

The second implication follows by taking the dominant term in the first estimate and rearranging. Substitute (4), use subadditivity of positive fractional powers and absorb the terms O(sqrt(m E)) and O(sqrt(m b) E^(1/4)) into O(m+(mb)^(2/3)) (Young's inequality, or direct comparison with E/4). Add at most 3b lost incidences. This is (1).

For m,b<=N, the D-dependent terms are at most N^(1/2)D^(1/2) and N D^(1/4). If D<=N^(4/3), both are O(N^(4/3)). If D<=N^(16/11-delta), the second is O(N^(15/11-delta/4)), the first is O(N^(27/22-delta/2)); together with the baseline this gives a genuine improvement in the balanced regime. At D=0 no logarithmic or degree dependence remains.

## 5. Unit-distance transfer

For A in a plane z=0 after an isometry, a center b=(u,z) has section |x-u|^2=1-z^2. A genuine circle has |z|<1 and lifted parameter c(b)=(u_1,u_2, |u|^2+z^2-1). At most two centers induce the same circle (the two choices of sign of z). For example the lifted parameters can lie on the graph of any convex function w=f(u) as long as 0<=f(u)+1-|u|^2<1 on the chosen finite sample; use z=sqrt(f(u)+1-|u|^2). This allows arbitrary nonalgebraic convex surfaces and facets.

For A on the sphere of radius R>0 centered at the origin, b=0 gives either no edge or (R=1) at most a edges. For b!=0, the unit-sphere intersection is the plane section b dot a=(R^2+|b|^2-1)/2. A genuine circle section is carried to a genuine planar circle by stereographic projection from any pole off it. There are finitely many circles and A-points, so such a pole exists; rotate it to (0,0,R). The inverse stereographic map is

    a(t)=R(2t_x,2t_y,|t|^2-1)/(1+|t|^2).

Put alpha=(R^2+|b|^2-1)/(2R). For a genuine section, b_z-alpha!=0 by the pole condition. Its equation in t is

    (b_z-alpha)|t|^2+2b_xy dot t-(b_z+alpha)=0,

and lifted parameter is

    c(b)=(b_x/(alpha-b_z), b_y/(alpha-b_z), (b_z+alpha)/(alpha-b_z)).

A genuine circle in physical space lies on at most two unit spheres: all possible centers are on its normal through its center, at the two distances determined by its radius. Therefore each distinct projected circle has multiplicity <=2. Tangent sections contribute at most one pair per center. Apply (1) to the genuine distinct section circles, multiply by at most two and add O(a+b). This proves (3). A13/A15/A110's faithful planar lifts and the classical point-line lower grid show the balanced exponent cannot be reduced under these additional hypotheses in general. No assertion is made for arbitrary A,B or for strict acute circumdiameter-one triangles.

## 6. Reproduction and limitations

The exact regression script [halfspace_depth31.py](../sims/halfspace_depth31.py) checks the marked coplanarity cap on rational cyclic point subsets, the rank-charge inequality and threshold deletion on generated rational circle arrangements, and the stereographic and planar section identities. These are finite diagnostics; the proof above is analytic and uses the ordinary crossing lemma. CI is launched by a push to the reusable agent branch, not by dispatch. The theorem is new to this working dossier to the author's knowledge; an external priority search beyond the cited rich-lens literature and independent proof review remain necessary. The theorem is a conditional sharp unit-distance bound and a new quantitative intermediate target for the unrestricted problem, not an original-problem closure.

**Next mathematical question.** A sequence of balanced planar circle arrangements with incidence exponent above 4/3+epsilon must have sufficiently large total strict-open-side depth in every usable Möbius chart unless an attempted decomposition into shallow parameter groups already suffices. Deep parameter sets can have no rich lines at all, so depth is sufficient, not necessary. A further improvement needs to bound the rank-weighted noncoplanar pencil mass itself or replace the one-chart depth charge with a geometric decomposition. Arbitrary high-depth circle configurations remain outside this theorem.
