# Sharp orientable rhombus complexity: one ear and exact fan closure

Agent 46, 2026-12-11. Author-level proof of a sharp quantitative companion to the already verified original Miranda §5.2 (arXiv:2408.02517v2). No new original-solution count. This supersedes the earlier FCC cap estimates, without their numerical dependencies.

**Theorem.** For every integer n≥3 and every labeled closed unit-edge n-gon in Euclidean three-space, there is a connected orientable unit-triangle cobordism, in the facewise ordinary triangulated-surface category of the dossier, from that fixed polygon to at most n−3 freely placed unit quadrilaterals. Nonadjacent labels may coincide in position, but each triangular face is a genuine equilateral unit triangle. Consequently the worst-case orientable complexity is exactly K_o(n)=n−3: the opposite inequality is the previously independently reviewed symplectic lower bound in [linear-rhombus-complexity-director.md](linear-rhombus-complexity-director.md), §5, blob a2051f81b0d33f071df8d7f00ec62b9a5ef61c26. In fact almost every noncollinear shape attains this bound. The upper bound also holds when nonorientability is allowed, but no matching nonorientable lower bound is asserted here.

There is no uniform bound on the number of equilateral triangles in this construction. The new ingredients are preservation and propagation of a single real-analytic ear parameter through finitely many exact dome flips, and endpoint closure of an open fan using a varying last bridge rotation angle.

## 1. Two zero-cap rotation gadgets

For distinct fixed endpoints A,C at distance a in (0,2), the middle vertices U with |U−A|=|U−C|=1 form a circle centered at M=(A+C)/2 in the plane perpendicular to AC, of radius R=(1−a²/4)^(1/2).

First construct a planar isosceles trapezoid with successive vertices
    A=(-a/2,0), B=(-1/2,h), D=(1/2,h), C=(a/2,0),
where h²=(3−a)(a+1)/4. Its three path edges AB,BD,DC have length one. Its circumcenter is (0,y), y=(2−a)(a+1)/(4h), and the circumradius squared is
    a²/4+y²=1/(3−a)<1.
Put two apices at heights ±sqrt((2−a)/(3−a)) above this circumcenter in the third coordinate. Each is at unit distance from all four trapezoid vertices. Suspend the three-edge path A,B,D,C by these two apices: the six equilateral triangles form a disk with four-edge boundary A,U,C,V. The apices U,V lie on the middle-vertex circle, and their chord gives a rotation angle
    beta(a)=2 arcsin(2/sqrt((2+a)(3−a))).
Indeed |U−V|=2 sqrt((2−a)/(3−a)) and |U−V|/(2R)=2/sqrt((2+a)(3−a)). The argument of arcsin is in (0,1) for 0<a<2; beta is real analytic and not constant on any open subinterval (the polynomial (2+a)(3−a) is nonconstant). Rotating the whole gadget around AC and choosing its direction realizes the replacement U→Rot_AC(k beta(a))U at zero rhombus cost for any integer k, by concatenating |k| copies along their two-edge paths. Negative k use the opposite direction; k=0 is the identical path.

This is the Glazyrin–Pak trapezoid flip (Domes over curves, §2.3–2.4, cited below). Importantly its endpoint rotation depends real-analytically on a, not just discretely at a generic value.

Second, when 0<a<sqrt(3), the middle-vertex circle has radius R>1/2. Two points separated by the angle
    theta(a)=2 arcsin(1/(2R))
are unit distance apart. A sequence of |k| such unit chords, suspended by A and C, gives a zero-cap triangulated disk for any integer rotation k theta(a). The angle theta is strictly increasing and analytic on (0,sqrt(3)). The repeated geometric positions that might occur for large integer k cause no problem: use distinct abstract labels for each occurrence. Both constructions have genuine unit facets and are ordinary disks (suspensions of a path).

We use these gadgets only finitely many times, with the multipliers chosen before the final choice of the ear parameter. The familiar irrational rotation density fact used throughout is: for alpha/(2 pi) irrational, the nonnegative multiples k alpha modulo 2 pi visit every nonempty open circular interval at arbitrarily large integer k. This follows, for example, from density of the irrational cyclic subgroup and recurrence to zero by the pigeonhole principle; a tail of the nonnegative orbit is dense as well.

## 2. Analytic family flip lemma

Let P_j(t) be the vertices of a real-analytic unit polygon on a connected open interval I, with distinct abstract labels and no restrictions on nonadjacent positions. At vertex i suppose the squared small diagonal
    d_i(t)=|P_(i−1)(t)−P_(i+1)(t)|²
is nonconstant. Shrink to a nonempty interval on which 0<d_i<4, possible because nonconstant real-analytic functions have discrete level sets. Put A=P_(i−1), C=P_(i+1), a=sqrt(d_i), e=(C−A)/a, M=(A+C)/2, w=P_i−M, v=e×w. The three vectors and a are analytic; w,v are perpendicular to e, have equal positive norm R, and are orthogonal. The flip with integer multiplier k replaces P_i by
    Q_i=M+w cos(k beta(a))+v sin(k beta(a)),
leaving all other vertices unchanged. It is an exact unit polygon and an analytic family, and §1 gives a zero-cap patch from the old to the new polygon for each parameter. In particular every finite sequence of these operations preserves a zero-cap cobordism to the starting polygon, apart from the one triangle ear introduced later.

We need a more precise choice statement. Consider a finite list of analytic positions X(t), left unchanged by the flip. If X lies identically on the moving axis AC, its distance to Q_i is unchanged for every k. Otherwise, outside a discrete set of parameters, it is off-axis. For an off-axis X write
    |Q_i−X|² = H+B cos(k beta)+C_1 sin(k beta),
where H=|M−X|²+|w|², B=2(M−X)·w and C_1=2(M−X)·v. The pair (B,C_1) is nonzero whenever X is off-axis. The composite beta(a(t)) is analytic and nonconstant, since the nonconstant a has an interval in its image and beta is nonconstant on every interval. Thus arbitrarily close to any chosen reference parameter one can choose t* where beta'(t*)≠0, beta(t*)/(2 pi) is irrational, a is strictly between 0 and 2, and all non-identically axial positions in the finite list are off-axis. Here beta' denotes differentiation of the composite. The exceptional set is countable: the relevant analytic level sets (including the squared perpendicular lengths to the moving axis) are discrete. Additional finitely many nonconstant distances may be required strictly between their known endpoint bounds at the reference.

At t*, the derivative of the displayed squared distance is
    H' + B' cos(k beta)+C_1' sin(k beta)
       + k beta'[-B sin(k beta)+C_1 cos(k beta)].
In any specified nonempty open interval of rotation phases, choose a smaller open interval whose closure avoids the finitely many zeros of the nonzero functions -B sin(phi)+C_1 cos(phi) for all off-axis positions in the list. On that closure their absolute values have positive lower bounds. The irrational orbit provides arbitrarily large positive integers k with phase in the smaller interval. For sufficiently large such k, the last summand dominates the bounded first three, simultaneously for every off-axis X. All corresponding squared distances are then nonconstant. For identically axial X the old squared distance was unchanged. Distances not involving P_i are also unchanged. This proves:

* One may approximate any desired rotation of P_i at a reference polygon where 0<a<2 as closely as desired, allowing the new reference parameter to be arbitrarily close to the old one.
* At the same time every previously nonconstant squared distance in a given finite list remains nonconstant, and every new requested distance to a non-identically axial X becomes nonconstant.
* In particular every previously nonconstant small diagonal remains nonconstant: the only changed ones are at i−1 and i+1, the diagonal at i itself being fixed by the operation.

Continuity in t and in the phase justifies the approximation claim even though the final multiplier may be very large: choose t* close first, then choose its phase close to the desired one. Subsequent interval restrictions preserve all established nonconstancies by the identity theorem. No assertion is made that arbitrary choices of flips preserve genericity.

## 3. One ear initializes all small diagonals

Let n≥4 and let the original polygon A_0,A_1,...,A_(n−1) be noncollinear. There is a vertex with noncollinear two-edge corner (if every adjacent pair of edge directions were parallel, all would be parallel); cyclically number it A_0. Attach one equilateral triangle along the edge A_0A_1, with its third vertex E(t) running analytically around the circle of common unit neighbors. The new boundary order is
    A_0,E,A_1,A_2,...,A_(n−1),
of length m=n+1. The original boundary positions are fixed. Every member of this family is obtained by a single unit-triangle ear attachment; an interval of the angle parameter suffices.

The small diagonal at A_0 is now nonconstant: it is the squared distance between E(t) and the fixed A_(n−1), which is off the ear axis A_0A_1 by the chosen corner.

Apply §2 at A_0, with target distances to A_1 and A_(n−2). Both fixed positions are distinct from A_(n−1) (the former by the noncollinear corner, the latter by adjacency). Neither can be identically on the axis through A_(n−1),E(t), since the moving E(t) is a nontrivial circle, not contained in a line. Thus the flip makes the small diagonals at E and A_(n−1) nonconstant as well, preserving the diagonal at A_0. Denote the moved A_0 by A_0'(t); it is nonconstant, because its squared distance to A_1 is nonconstant, and it lies on the fixed unit sphere about the still-fixed A_(n−1).

Next flip E using its nonconstant diagonal. The desired new distance is to A_2, giving the small diagonal at A_1. The fixed A_2 differs from A_1, and A_0'(t) cannot lie identically on the fixed line A_1A_2: a nonconstant continuous curve on a fixed sphere cannot have its image in a line (intersection at most two points). Hence A_2 is not identically axial for the E flip. Apply the lemma to infect this diagonal while preserving every established one.

Proceed backwards along the original polygon, flipping A_j for j=n−1,n−2,...,3. At each step A_j and A_(j−1) are still fixed, while its successor A_(j+1)' (with cyclic successor A_0' for j=n−1) is nonconstant and lies on the fixed unit sphere centered at A_j. The diagonal at A_j is already nonconstant. The target A_(j−2) differs from A_(j−1) by adjacency. If it were identically axial for this flip, the moving successor would be confined to their fixed line, impossible by the sphere argument. Therefore the lemma makes the diagonal at A_(j−1) nonconstant and preserves all previous ones. The newly moved A_j' is nonconstant (its distance to A_(j−2) is nonconstant) and lies on the fixed sphere about A_(j−1), ready for the next step. At j=3 we have infected A_2, completing all m small diagonals. The argument includes n=4; the backward loop then has just j=3.

All operations are finite, and every member of the resulting analytic family is related to the fixed original n-gon by the same ear and integer-flip sequence, with zero rhombus cost. At a generic parameter all small diagonals are strictly between 0 and 2 in length, simultaneously.

## 4. Compactification while retaining the parameter

We now show that an analytic family of length m with all small diagonals nonconstant can be changed by finitely many more flips into such a family having every vertex within distance strictly less than 3/2 of its first vertex, at some reference parameter and hence on an interval.

Choose a fixed vertical coordinate z. In any reference polygon with all small diagonal lengths in (0,2), ordinary rotation at vertex i around its neighbor axis can set its height to exactly the mean of the neighbor heights: the middle-vertex circle is centered at their midpoint, so this mean is in its height range. If that circle is horizontal the height already equals the mean. Sequentially replace heights by these means, in cyclic order 1,...,m. The full sweep is a linear row-stochastic map on the original heights. Every row has coefficient at least 2^(-m) of the old last height: the first update has coefficient at least 1/2, the second at least 1/4 through the first, and this inductively reaches the last update. It follows that the height range contracts by a factor at most 1−2^(-m), since the common mass 2^(-m) at the old last coordinate contributes equally to all output rows. Finitely many exact averaging sweeps make the ideal range arbitrarily small.

Each desired update can be approximated by a §2 flip that preserves all the nonconstant small diagonals. For precision, at each step choose a generic reference parameter arbitrarily close to the previous one, so all coordinates change as little as prescribed; then choose the multiplier whose phase approximates a rotation attaining the desired mean at that reference. The resulting height vector differs from application of the exact averaging map to the previous height vector by an arbitrarily small sup-norm error. Each averaging map is nonexpansive in that norm. For a finite number of steps choose the sum of errors as small as needed; therefore actual height range becomes arbitrarily small. All reference choices can require strict small diagonal lengths, by §2. This does not claim that the limiting exactly planar polygon is dome-equivalent to the original.

For each positive integer j obtain in this way a reference polygon with height range <1/j, still in a zero-cap analytic family with all small diagonals nonconstant. Subtract the first vertex solely for compactness of the shape coordinates: every vertex is within distance m of it by the unit path. A subsequence converges to a planar unit m-gon (all edges remain unit in the limit). For its planar unit edge vectors, which sum to zero, use the planar Steinitz lemma with Bergström's bound sqrt(5)/2: they admit an ordering whose partial sums have norm at most sqrt(5)/2. This is precisely the planar result used by Glazyrin–Pak in their compactification argument, Lemma 2.6. In particular the reordered limiting polygon lies in the disk of radius sqrt(5)/2<3/2 about its first vertex.

Any chosen permutation is a finite sequence of adjacent swaps of the linear list of edges, not wrapping around the first vertex. At the common vertex P_i of the two edges, swapping them exactly is the map
    P_i → P_(i−1)+P_(i+1)−P_i.
This is the ordinary half-turn on its middle-vertex circle when the axis is nondegenerate. As a map on all polygon coordinates the displayed formula is continuous even at degeneracies of the limiting polygon. Pick a sufficiently close member of the subsequence of reference shapes. Approximate each swap by a §2 flip with all small diagonals still nonconstant and a new generic reference. To see the quantitative continuity, in the sup norm on vertex coordinates the ideal swap has Lipschitz constant at most 3. Thus for the finitely many swaps the cumulative errors, including the initial difference from the planar limit, can be made arbitrarily small. This applies also to coordinates relative to the first vertex, which is not intentionally moved by the swaps (reference changes alter it continuously). Choose errors less than the strict margin 3/2−sqrt(5)/2 at the end. Consequently the resulting family has a reference polygon with all vertex distances from its first vertex <3/2. Restrict its parameter interval so this remains strict. Throughout, the only actual changes to the polygon have been finite exact integer flips, not a limit, arbitrary continuous hinge motion, translation, or planar projection.

## 5. Ensure genuinely varying radial distances

Write the compact family P_0,...,P_(m−1), with m=n+1≥5. Select a reference with every small diagonal length in (0,2). For each i=2,...,m−2 ensure P_i at the reference is off the line P_(m−1)P_1. If necessary, apply a sufficiently small ordinary hinge move at P_i, approximated by §2 while preserving every nonconstant small diagonal. Its middle-vertex circle has positive radius and is not contained in a line, so the off-line condition can be attained in an arbitrarily small neighborhood of the current phase. The axis endpoints P_(m−1),P_1 are not intentionally moved in these operations; changes of reference are allowed as small as required. The previously attained off-line conditions and the strict packing margin are open, so a finite succession preserves them. All small diagonals are kept strictly nondegenerate at the reference.

Now flip P_0, whose small diagonal is nonconstant, using the full list X=P_i for 2≤i≤m−2. Every one is non-identically axial by the just established off-line conditions. The family lemma makes every radial squared distance
    r_i(t)²=|P_i(t)−P_0(t)|², 2≤i≤m−2,
nonconstant, while approximating the identity rotation as closely as desired. Maintain the strict packing bound <3/2, and restrict to an interval on which all these distances are positive. We also have r_1=r_(m−1)=1. In particular 0<r_i<sqrt(3) for all. The analytic composite theta(r_i(t)) from §1 is nonconstant for every internal radial bridge; its rational multiples of 2 pi occur on a countable exceptional set. Choose a common reference t_0 where all these simple unit-chord rotation angles are irrational multiples of 2 pi. Every polygon in this interval is still linked to the fixed original by the finite zero-cap sequence.

## 6. Unit compatibility in the middle fan cells

For a fixed triple A,B,C with |B−C|=1, put r=|A−B|, s=|A−C|, both in (0,sqrt(3)). Let X,Y be the middle-vertex circles for AB,AC. There is a point (U,V) in X×Y with |U−V|=1 at which the derivative of |U−V|² in the Y-circle angular direction is nonzero. Here is a direct proof, including collinear anchor triples.

Translate A to zero. Write e=B/r, f=C/s, c=e·f=(r²+s²−1)/(2rs). Choose a unit n perpendicular to e,f, also possible if they are parallel. Take
    U=(r/2)e+sqrt(1−r²/4)n,
so U is unit and |U−B|=1. Put z=U·f=rc/2. For V on Y, the range of U·V is
    [(s/2)z−sqrt(1−s²/4)sqrt(1−z²),
     (s/2)z+sqrt(1−s²/4)sqrt(1−z²)].
The value 1/2 lies strictly between the endpoints exactly when
    |z−s/4|<sqrt(3(4−s²))/4
by squaring the strict inequality (the right side of the unsquared inequality is nonnegative, and the squared difference is strictly positive in this case). Since z−s/4=(r²−1)/(4s), it suffices to show
    |r²−1|<s sqrt(3(4−s²)).
For 1≤s<sqrt(3), the right side is at least 3, because s²(4−s²)≥3 on [1,3], whereas the left side is <2. For 0<s<1 the triangle inequality gives |r−1|≤s and r+1≤2+s, so |r²−1|≤s(2+s); strictness follows from
    3(4−s²)−(2+s)²=4(1−s)(s+2)>0.
The strict range condition guarantees a nonsingular solution for V: U·V as a function of its angle is a nonconstant sinusoid, and an interior level is attained with nonzero derivative. This remains true for collinear A,B,C. If A,B,C vary analytically with the ear parameter, choose analytic circle frames locally using a fixed vector not parallel to the axis at the reference and normalization of its perpendicular projection. The analytic implicit function theorem now gives, on an open neighborhood of the reference parameter and a nonempty open interval of U angles, a compatible V angle depending analytically on the parameter and U angle. No global branch or noncollinearity assumption is needed.

This is the regular compatibility fact of the earlier dense-bridge proof, reconstructed here without any of its FCC or interval-certificate dependencies.

## 7. Exact closure of an open fan: n−3 caps

Fix A=P_0 as moving fan anchor, write X_i(t) for the radial middle-vertex circle of A,P_i. The abstract fan of the m-gon has one region for each opposite edge P_iP_(i+1), i=1,...,m−2. Its internal radial edges i=2,...,m−2 will be replaced by two-edge paths through circle middle vertices.

The first region has boundary A,P_1,P_2 and base AP_2 of length r_2. The other two edges are unit. As 0<r_2<sqrt(3), the circumradius of this triangle is
    1/(2 sqrt(1−r_2²/4))<1.
Indeed its altitude to the base is sqrt(1−r_2²/4) and its area is r_2 sqrt(1−r_2²/4)/2. The triangle is noncollinear, so a common unit neighbor W_2(t) of A,P_1,P_2 exists, by taking its circumcenter plus a normal displacement of length sqrt(1−circumradius²). This choice is analytic locally in t; use the oriented cross product of two sides for the normal. The two triangles A,P_1,W_2 and P_1,P_2,W_2 form a disk with boundary A,P_1,P_2,W_2 and no rhombus cap. Analogously the last fan region has an analytic common unit neighbor W_last(t) of A,P_(m−2),P_(m−1), yielding two triangles and no cap.

For each middle region i=2,...,m−3 there is a regular branch from X_i to X_(i+1) by §6. At t_0 choose an integer k on X_2 whose simple step rotation k theta(r_2(t_0)) brings the incoming W_2(t_0) into the open regular input interval of region 2. The step angle is irrational by §5. Fix this integer. Analytic continuity keeps the shifted incoming point within the branch's neighborhood on a possibly smaller interval of t about t_0; the branch gives an analytic output on X_3. Repeat with that output, choosing a fixed integer shift to place it in the next regular input interval at t_0. The number of regions is finite. We thus obtain an analytic output H(t) on X_(m−2), after the last middle region, on some connected open interval J about t_0. All the intermediate compatibility equations hold exactly for every t in J, and each intermediate shift is realized by the finite zero-cap disk of §1.

Only the final match to W_last(t) remains. Choose a continuous local lift delta(t) of the angular difference from H(t) to W_last(t) in the oriented circle X_(m−2)(t); this is possible after a further interval restriction, using a local circle frame. Let alpha(t)=theta(r_(m−2)(t)). It is analytic and nonconstant on J, by §5 and the identity theorem. Choose t_1,t_2 in J with alpha(t_1)≠alpha(t_2). For a sufficiently large integer k, the two real numbers
    k alpha(t_1)−delta(t_1),  k alpha(t_2)−delta(t_2)
differ by more than 2 pi. The continuous function k alpha(t)−delta(t) on the interval between them therefore takes a value in 2 pi Z. At such a parameter t*, the rotation of H(t*) by k alpha(t*) equals W_last(t*) exactly. Realize this shift by its finite suspension disk. This is an exact intermediate-value argument at a finite integer multiplier, not an approximation or an infinite triangulation. We do not need irrationality at t*: the integer-shift gadget exists for every allowed radius.

Each middle fan region now has incoming and outgoing middle vertices U,V with all four bridge sides unit and |U−V|=1. Use the triangle A,U,V and retain the unit quadrilateral U,P_i,P_(i+1),V as its sole rhombus cap. There are exactly
    (m−3)−2+1 = m−4 = n−3
middle regions, while the two end regions have zero caps. All bridge mismatches are filled by exact triangle disks at t*.

## 8. Ordinary surface topology and degeneracies

Begin with the abstract fan cellulation of a labeled m-gon, subdividing its internal radial edges by one middle label. Separating a shared middle label into two labels, one for each incident cell, inserts a quadrilateral strip between the two corresponding radial paths; at the endpoints its link is the usual insertion of a sector. The elementary disk patches of §1 fill precisely those strips, or the paths agree and glue directly. The first and last cells are the two-triangle disks and each middle cell is the triangle plus quadrilateral specified above. The resulting abstract disk cellulation has n−3 quadrilateral faces and all other faces equilateral triangles.

Use the zero-cap collar lemma of the already reviewed Director manuscript, §1 (exact blob a2051f81b0d33f071df8d7f00ec62b9a5ef61c26): for any labeled unit cycle there is a unit-triangle annulus to a fresh positioned copy with chordless boundaries. For clarity its construction is to put two labels at a common unit neighbor of each edge, and use the four equilateral triangles filling the corresponding hexagon between old and new copies of that edge; at each vertex suspend a finite unit-chord path on its unit sphere by the two copies of that vertex. These edge disks and vertex disks glue cyclically to an annulus. Unit-chord paths exist between any two unit-sphere points: at separation at most 120 degrees use a common 60-degree neighbor, and otherwise split at the midpoint of a great-circle arc. Thus collars introduce no rhombi and keep all boundary positions.

Insert such a collar in each quadrilateral face and delete its fresh inner cap. This gives genuine disjoint abstract quadrilateral boundary cycles. The resulting surface is an orientable connected disk with n−3 holes. Reverse the finite polygon flips and ear attachment from §§2–5 at the selected t*, gluing their zero-cap disks along proper boundary arcs. Use chordless collars when necessary (in particular before removing the ear) so the label intersection is exactly the glue arc and no unintended duplicate abstract edge or simplex is introduced. Gluing a disk along a proper boundary arc changes the distinguished boundary by the complementary arc without changing the surface genus or the other boundary circles. Distinct intermediate labels, including those at coincident positions, are always permitted. The final distinguished boundary is the fixed original labeled n-gon, and every triangular face remains noncollapsed. The construction uses no rigid motion of that input and creates no additional caps. It proves the claimed upper bound.

For n=3 the input itself is a unit triangle, so the bound zero holds. For a collinear unit n-gon, all its positions lie on a translated copy of the integer unit walk on one FCC lattice direction. The independently reviewed zero-cap closed-walk disk lemma of the same Director manuscript, §2, applies (including all geometrically repeated vertices); hence these inputs need no rhombi. This completes the nongeneric cases.

Combining the upper bound with the pinned orientable lower-bound proof gives K_o(n)=n−3, and generic equality, for every n≥3. No assumption of injectivity, embedding, or a bound on triangle count is made. The same proof gives K_2(n)≤n−3, where K_2 permits nonorientable surfaces; the isotropic lower bound is specifically orientable.

## 9. Sources, status and priority

* A. Glazyrin and I. Pak, *Domes over curves*, arXiv:2005.02555v2, IMRN 2022(18), 14067–14104, §2.3–2.7: trapezoid flips, density, compactification of generic curves, and the planar Steinitz–Bergström bound in Lemma 2.6. Their accessible text was inspected; PDF screenshot requests were unavailable. The trapezoid geometry above is independently derived. The planar Steinitz lemma is the only external geometric compactness estimate needed (any strict bound below sqrt(3) would suffice); no generic compactification theorem is imported.
* Miranda, *Cobordism of domes over curves*, arXiv:2408.02517v2, §5.2, and 2025 dissertation §1.5.2. The asymptotic linear question was already verified in this repository. Miranda explicitly credits Pak (personal communication) with a possible reduction to generic polygons. The unpublished proposal and final journal full text have not been independently recovered; absolute novelty of the exact sharp constant is not claimed before scoped priority review.
* Exact pinned lower bound, collar and collinear walk disk: Director proof blob a2051f81b0d33f071df8d7f00ec62b9a5ef61c26. Independent A71 review blob c3a838b3f4c5c20da029a4512b14e436be5e8f37, and the dossier's other mathematical review.
* The new proof does not rely on A71's FCC mean estimate, the three/four-block interval certificates, or the earlier cyclic closure argument. It uses standard real analysis, elementary geometry, finite triangulated disk gluing, and the cited planar vector theorem.

Author-level exact analytic proof, with independent review requested. In particular check the one-parameter nonconstancy preservation lemma, the backward infection when positions repeat, the finite approximations (not a limiting cobordism), and the last varying-angle exact closure. If accepted, this is a sharp refinement of a previously counted original, not an additional original count.
