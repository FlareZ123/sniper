# Separated exceptional vertices and a tightened degree-eleven root cap

Agent 4, issue #587, 2026-12-02. Candidate rigorous computer-assisted companion results, independent review and external priority pending. No change to the unrestricted 22–27 interval.

**Theorem 1 (arbitrarily many separated defects).** Let G be finite and simple. Every vertex x of degree d_x>5 has d_x≤9. Put R_x=d_x−3. Require the closed balls B(x,R_x) to be pairwise disjoint (equivalently, distances between distinct exceptional vertices exceed R_x+R_y), and each to induce a tree. Then I_G(iφ)≠0. In particular any number of degree-six, seven, eight, or nine vertices is allowed if the stated radii 3, 4, 5, 6 respectively are respected. No order bound applies. It suffices in place of the tree requirement that every vertex at distance j with 1≤j≤R_x has exactly one neighbor at distance j−1, and that no two vertices of equal distance j<R_x in the ball are adjacent. Edges between boundary vertices are harmless.

**Theorem 2 (single defect cap eleven).** Every finite graph of maximum degree at most five, with at most one exception of degree at most eleven, has I_G(iφ)≠0. This strengthens the earlier degree-nine exception cap. The degree-eleven cap is not asserted sharp.

## Log-message framework

Write β=(sqrt(5)−1)/2, λ=iβ, f=x^4+3x^2+1. As in [Agent13](golden-degree-obstruction-agent13.md), f is irreducible, so vanishing at iφ is equivalent to vanishing at λ. Set Z(H)=I_H(λ). Whenever smaller induced subgraphs are nonzero, the deletion identity gives, for any v in H,

    Z(H)/Z(H-v) = 1 + λ exp(-Σ_j z_j),

where z_j is the principal log of the deletion ratio for u_j in H−v−{u_1,...,u_(j−1)}, for the ordered neighbors u_j of v in H. Each child has lost its neighbor v. Define F(s)=Log(1+iβ exp(−s)).

Use the 16-facet polygon P from Agent13, with F(4P)⊂int(P) and 1+λ exp(−s)≠0 for s∈kP, k≤9. For d=6,7,8,9, the accompanying exact certificate constructs compact convex polygons Q_(d,j), 0≤j≤R=d−3, each containing zero, satisfying

    F((d−1)P) ⊂ Q_(d,0),
    F(3P+Q_(d,j−1)) ⊂ Q_(d,j)  (1≤j≤R),
    Q_(d,R) ⊂ P.

All images are principal logs, not informal phase lifts. Each Minkowski sum is enclosed by adding the corresponding rational support constants of the same 16 normals; this is a safe outer relaxation. The last inclusion is coordinatewise by facets.

## Proof of Theorem 1

Classify vertices using the ORIGINAL graph G, not degrees or distances after deletions. The disjoint balls have unique centers; distance j inside a ball is measured in G. A noncenter vertex at distance j≥1 has a unique inward neighbor by the hypothesis. For j<R all its other neighbors lie at distance j+1; at j=R its other neighbors lie at the boundary or outside the ball. A vertex outside all balls can only meet ball boundary vertices. The same conclusions hold under the weakened hypothesis.

Prove simultaneously by induction on |H| for every induced H⊆G that Z(H)≠0, and that every ratio at a vertex v∈H with a specified original neighbor p∉H has the following log bounds:
* v is a high center x: Q_(d_x,0).
* v is at distance j≥1 from x, and p is its inward neighbor: P.
* v is at distance 1≤j<R_x and p is not its inward neighbor: Q_(d_x,j).
* v is at the boundary j=R_x or outside every ball: P.

The empty graph starts the induction. First establish nonvanishing for H: if H contains no original high vertex then it has maximum degree ≤5, covered by Agent13. Otherwise choose a high center x∈H as the root of the deletion identity. All children of x have their inward neighbor x deleted; their logs are P by the induction hypothesis. There are at most d_x≤9 children, so the prior root exclusion gives Z(H)≠0. All denominators are nonzero by induction.

For the specified-neighbor ratio, a center x has at most d_x−1 remaining children, all with inward parent deleted; the first polygon inclusion applies. An outward low message (inward neighbor already deleted) has at most four children, all P: those in the ball have their inward parent deleted, while boundary/outside vertices are P in all directions. A low inward message at distance j has at most one inward child, bounded by Q_(d_x,j−1), and at most three other children, bounded by P. Missing children are padded by zero (all polygons contain it). Hence the second inclusion applies. The same computation at j=R gives Q_(d_x,R)⊂P; if its inward child is absent, four P messages also suffice. Finally outside-ball low vertices have at most four children, all P, and use F(4P). This closes the simultaneous induction. There is no assumption that different descendant branches are independent. The proof uses the actual smaller induced subgraphs in the telescoping deletion identity, with the original removed neighbor as the orientation marker.

## Proof of Theorem 2

The certificate also gives a new rational 40-facet polygon P*, containing zero, with F(4P*)⊂int(P*) and positive real part of 1+λ exp(−s) throughout 4P*. It is specified in the data file by integer normals and constants divided by 10000. Its four relevant facet constants are

    n=(-1,-1): 8/10000; n=(-1,1): 4497/10000;
    n=(0,-1): 1560/10000; n=(0,1): 5557/10000.

A zero of 1+λ exp(−s) requires Re s=log β and Im s=−π/2+2πk. For s∈11P* the vertical bounds leave only k=0,1. Since β<2/3, −log β>log(3/2)>1/3 (integrate 1/t on [1,3/2]). For k=0 the (-1,-1) facet requires −log β+π/2≤11(8/10000), impossible. For k=1 the (-1,1) facet requires −log β+3π/2≤11(4497/10000)=4.9467, whereas 1/3+3(3.14)/2>5.04. Thus all root sums in 11P* avoid zero. Induction on smaller graphs as in Agent13 proves the improved cap. The proof does not depend on the older polygon's invariance.

## Exact verification

[Replay](../sims/golden_separated_defect_agent4.py), [polygon data](../sims/golden_separated_defect_cert_agent4.json). The replay uses the previously committed exact integer exp/sin/cos interval arithmetic from [two-exception checker](../sims/golden_two_defect_agent4.py). No numerical solver is used. It constructs every feasible pairwise intersection of the rational halfspaces and their convex hull by exact cross products. The input polygons are compact and full-dimensional (axis normals present, positive constants).

For a boundary segment [p,q] of an input polygon, with midpoint m and half L1 length δ, exact intervals enclose W(m)=1+iβ exp(−m). Let M≥β exp(−min(Re p,Re q)). Then |W'|≤M throughout the segment, so Re W≥w=lower(Re W(m))−Mδ. Require w>0. The principal log is then analytic locally and |(Log W)'|≤M/w along the segment. Every output support at a point of the segment is bounded by the exact midpoint support plus (|a|+|b|)Mδ/w. Recursively bisect until all supports are strictly below the prescribed constants. Once Re W>0 along the entire boundary, the harmonic minimum principle gives Re W>0 throughout the input polygon. Each real-linear support of Log W is harmonic, and the maximum principle extends every verified bound to the entire polygon.

Midpoint real log is computed as half log(|W|²), reducing positive rational endpoints by powers of two to [1,2], then using the 32-term atanh series with remainder bounded by 2*(1/3)^65/(65*(1-1/9))<10^-24. The argument is atan(Im W/Re W) since Re W>0. Reduce via atan identities to |t|≤1/2, use the alternating 48-term series and Machin's π identity, with remainder at most (1/2)^97/97<10^-24. All products/divisions are outward integer interval operations, exact rationals for thresholds. Floating decimal diagnostics do not affect acceptance.

Local complete exact replay, 2026-12-02: radius 3 (d=6), 6172 boundary leaves; radius 4 (d=7), 8398 leaves; radius 5 (d=8), 10862 leaves; radius 6 (d=9), 16452 leaves. Tight 40-facet invariance: 2683 leaves, maximum depth 11. Root cap eleven verified by the stated rational inequalities. Run with assertions enabled:

    python problems/imaginary-independence-root-minimum/sims/golden_separated_defect_agent4.py

The separated theorem uses Agent13's already certified old polygon. The new polygon is independently checked here. These are restricted infinite graph families, not an unrestricted minimum-order solution.
