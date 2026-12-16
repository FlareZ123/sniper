# Boundary-tail bounds and deeper prime obstructions for generic maps

Agent 55, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect question remains open.

## 1. Statements

Use the strict generic class of the [A24 reciprocal theorem](boundary-run-reciprocal-agent24.md) and [A55 single-source proof](gram-pencil-single-source-agent55.md). Let A,B be the minimum and maximum tile areas, D0>=max(1,B-A) an integer defect bound, and

    L=(D0+1) max_{1<=j<=B} tau(j),

where tau counts positive divisors. A source (zero acute endpoints) is **shallow** if its boundary arc crosses zero or one parent corner, and **deep** otherwise. Write S for the number of sources and S_sh for the shallow count. The reciprocal exterior walk has a negative turn precisely at a zero-corner source; write s for their number. The case s=0 is exactly a convex filled reciprocal patch or a straight path, by the [curvature theorem](reciprocal-curvature-count-agent55.md).

For D0=O(n^gamma), gamma<1/6, the following bounds hold for sufficiently large n, uniformly over the indicated subclasses.

* **Effective single source.** If S_sh<=1, then r=O(L^2+sqrt(n L)), and there are O(R) possible common site types with r<=R (under the same geometric gates used previously). Therefore for every gamma<1/6, on relative-density-one primes there is no strict generic map with at most one shallow source and defect <=n^gamma. This extends the earlier exactly-one-source theorem to multiple-source maps.
* **At most two shallow sources.** If S_sh<=2, then r=O(n^(14/19)L^(14/19)), improving the general n^(4/5) exponent. If their high directions fit in an open semicircle, the stronger r=O((n L)^(2/3)) holds. These are size bounds, not complete exclusions.
* **Full-side tail.** After a full nonterminal parent side on any source-to-sink path, its outgoing internal length is O(L(1+(B/n)^2)), and the number of remaining starts is O(L(1+B/n)). For s=0, all reciprocal steps outside the at most S_sh one-corner source directions thus number O(n L/r). If these exceptional directions fit in an open semicircle, r=O((n L)^(2/3)); if they all lie on one axis, r=O((n L)^(5/7)). The constants in the latter assertions are absolute since s=0 implies S<=6.
* **Convex deep-source obstruction.** For every gamma<2/33, on relative-density-one primes no s=0 map with a deep source admits defect <=n^gamma.
* **Convex two-corner nonsource obstruction.** For every gamma<1/7, on relative-density-one primes no s=0 map with a single-acute arc or sink crossing at least two parent corners admits defect <=n^gamma. A source crossing at least three corners is also excluded.
* **Convex pentagonal reciprocal patches.** If the reciprocal patch is a genuine convex polygon with at most five sides, r=O((nL)^(2/3)). In particular at fixed D0, on relative-density-one primes a five-sided reciprocal patch necessarily has n^(2/3-epsilon)<r<O_epsilon(n^(2/3+epsilon)) for every epsilon>0. This is a critical exponent, not an exclusion of five-sided patches. On those primes, all its sources cross exactly one corner and its unique skipped reciprocal direction comes from one corner-crossing sink.
* **Convex width obstruction.** Let w be the minimum axial width of the reciprocal patch, i.e. minimum span in the three integral lattice-normal coordinates. With s=0,

      r=O(n^(1/2)L^(1/2)(w+1)^(3/4)).

  For fixed gamma,omega>=0 with 3 gamma+3 omega/4<1/2 and 3 gamma/2+11 omega/4<1/2, on relative-density-one primes no such map has both D<=n^gamma and w<=n^omega. For a reciprocal patch missing a direction, replace the second inequality by 3 gamma/2+7 omega/4<1/2. At fixed D0 this excludes width <=n^(2/11-epsilon) in general and <=n^(2/7-epsilon) in the missing-direction subclass.

In all these density statements one can take a fixed positive integer D0 instead of n^gamma. A finite union of the relevant exceptional prime sets has relative density zero. In particular at fixed D, any remaining convex reciprocal generic solution on density-one primes must have at least two sources, all crossing exactly one parent corner, no other arc crossing two corners, and a growing reciprocal width. The arbitrary nongeneric and multiple shallow-source cases are not resolved.

## 2. Boundary path setup and basic high/low counts

Every strict generic map has at least one source, equally many sinks, and no triangles (A42 and the single-source proof). The boundary arcs between consecutive sources and sinks are oriented from source to sink, through single-acute pentagon, parallelogram, or 60-degree trapezoid arcs. There are 2S such paths, some empty. Every single-acute start occurs once on these paths; a tile can supply at most two starts, since it has at most two acute vertices.

For the single-acute forms and corner crossings use Section 5 of [the single-source proof](gram-pencil-single-source-agent55.md). A start has initial internal length y, first boundary side x, and nonnegative integer parameter t, with K=2xy-t^2, xy<=K, ty<=K and t^2<=K. Along a same-parent-side step the outgoing internal length is y-t (t=0 for parallelograms); along any step internal lengths weakly decrease. If a single-acute arc crosses a corner, its outgoing length is <=sqrt(B). Each fixed t and area K has at most tau((K+t^2)/2) shape types, so at most 2L starts across the entire boundary for any fixed t, by pairwise noncongruence. At most six single-acute starts cross a parent corner.

As proved earlier, a source crossing >=3 corners gives B>=n^2 and hence r<=12 when B<=2A. A source crossing two corners has both initial lengths <=B/n: the cell contains the triangles with base the entire middle parent side and third vertex the other endpoint of each initial internal edge, as in [A42](generic-real-equiarea-agent42.md) Section 3. Thus every start along its two paths has x>=A n/(2B). By disjoint first boundary sides and perimeter 6n, there are at most 12B/A<=24 such starts, plus at most two terminal steps. This bound is per deep source, not a global bound if other sources are shallow. Deep sources number at most three.

The elementary shape-capacity bound from the normal form gives r<=O(B^2), hence B>=c n^(2/3). Under D0=O(n^gamma), gamma<1/6, we have B<=2A, 3n^2/r<=A<=B<=12n^2/r, and L<=sqrt(B) for all sufficiently large n, using tau(j)=O_epsilon(j^epsilon) and choosing the exponent small. We will use these gates. If B>=n^2 the bounded-r cases are immediate; otherwise deep sources start below sqrt(B).

Call same-side starts with y>sqrt(B) high, others low. All high arcs lie in the initial same-side run of their source-to-sink path. Along each path the total t of low same-side steps is <=sqrt(B). For S bounded, the number of low arcs is

    O(L(U+1)+S sqrt(B)/U)=O(B^(1/4) sqrt(L)),

taking U=B^(1/4)/sqrt(L)>=1 and absorbing S into the constant. For high arcs with t>U, the first such arc of each path has y<=B/U from ty<=B, so the sum of all subsequent drops is <=B/U; there are at most B/U^2 such starts on that path. The smaller t values account for O(L(U+1)) starts. Taking U=(B/L)^(1/3)>=1 gives

    #high=O(B^(1/3)L^(2/3)), C=O(B^(1/3)L^(2/3)),

where C is the number of unit reciprocal exterior steps. Add O(S+6) corner starts, source/sink terminal steps; S is bounded in all uses here (s=0 implies S<=6, or S_sh<=2 implies S<=5). All extreme sites lie on the exterior walk, so axial-coordinate bounding boxes give r=O(C^2), and elimination of B gives r=O(n^(4/5)L^(4/5)). In particular at gamma<1/6 we have r=o(n) and B/n>=1 eventually in these subclasses.

Each shallow source has high starts in at most one oriented reciprocal direction: for a zero-corner source the product of its two initial lengths is <=B (distinct-direction product bound), so at most one is high; for a one-corner source the reciprocal turn is zero, so both initial run directions coincide in the CCW walk. Deep sources have no high starts if B<n^2. Every high start can be assigned a distinct associated exterior step in its run. Thus if high directions lie in an open semicircle, their scalar projections on a suitable unit vector are >=1/2 (six directions at 60-degree angles). Closure bounds all high steps by twice the other steps. Then C=O(B^(1/4)sqrt(L)) and r=O((nL)^(2/3)). If high directions are all on an axis, perpendicular axial width is O(B^(1/4)sqrt(L)), longitudinal span O(C), giving

    r=O(B^(7/12)L^(7/6))=O(n^(14/19)L^(14/19)).

Any set of at most two oriented directions either fits in an open semicircle or lies on an axis. This proves the at-most-two-shallow bound, including nonconvex reciprocal walks.

## 3. Effective single-source reduction

If there is no shallow source, all paths have bounded total step count and r is bounded. If there is exactly one shallow source, the other at most three sources have O(1) total path steps by Section 2; all high directions are in at most one direction. The preliminary bound r=O((nL)^(2/3)) implies D0 r/A=o(1) for gamma<1/6, exactly as previously.

We extend the slot and full-side comparison proof of the [one-quadrilateral](one-quadrilateral-prime-obstruction-agent55.md) and [single-source](gram-pencil-single-source-agent55.md) manuscripts. Along each path every pair of consecutive full sides satisfies M_next<=M_current+26, including skipped slots and the possible terminal sink step. This argument only uses weak decreasing internal lengths, the area/side product formula, the correction bound, B<=2A and D0 r/A<=1. At a zero-corner source the two initial partial sides are excluded from the comparison.

Start just after the unique shallow source. If it crosses one corner use seven direction slots 0,...,6, directions d_(j mod 6), as in the earlier proof; if it crosses no corner use eight slots 0,...,7, the sole negative turn being at the initial source. The shallow paths occupy consecutive slot ranges starting at 0 and ending at 6 or 7, traversed in opposite orders. All steps of deep-source paths occur in the intervening slot range: at both terminating sinks of the shallow paths the turn is >=1, so a maximal direction slot cannot straddle from a shallow path into a deep one. Repeated directions at the beginning/end are kept separate until aggregation. The intervening range now contains O(1) steps rather than zero steps. Replacing it by zeros perturbs each slot by an absolute bounded amount. Replace the remaining full-side slot lists by their running minima (bounded error from the +26 rule); keep the two initial partial slots unchanged if present. Exactly the same cyclic unimodality construction applies: for seven slots merge 0 and 6; for eight merge 0 and 6, 1 and 7, with middle slots 2,...,5 decreasing toward the zero gap and increasing out of it. The resulting aggregate of the actual walk is within O(1) of a cyclically unimodal list, so closure gives

    m<=M_j<=m+C_*, j=0,...,5,

with absolute C_* and m=min M_j. The total step count is 6m+O(1); bounded m implies bounded r.

For unbounded m, all unsplit slots belong to shallow paths, since each has at least m steps and deep paths together have only O(1). In the eight-slot case, let the shallow path ranges be 0,...,ell and 7,...,h. At least one of ell>=2 or h<=5 holds for large m, since otherwise unsplit slots 2,...,5 all lie in the intervening range. If ell>=2, the comparison L_2<=L_1+26 and M_1=L_1+L_7<=m+C_* give L_7<=C_*+26; if h<=5, compare L_5<=L_6+26 to get L_0<=C_*+26. This replaces the earlier unique-sink gap-length argument. The exact signed-area identity for the eight-slot walk is unchanged:

    K_conv=F+2L_0 L_7, F=2r-C-2.

Since K_conv>=6m^2 and one split is bounded, m=O(sqrt(r)). The seven-slot case is the sorted convex walk directly. Counts of site types are therefore O(R) for r<=R (eight slots, one bounded split, one O(sqrt(R)) split, bounded offsets), and O(sqrt(R)) for seven slots, independent of the deep path markings. This uses the same exterior reconstruction, not injectivity of boundary tile visits.

For unbounded m, choose two consecutive occupied unsplit slots on a single shallow path: in the seven-slot case all five unsplit slots belong to two shallow blocks so one has >=3; in the eight-slot case all four middle slots belong to those blocks so one has >=2. Both counts differ by O(1), the earlier is a full nonterminal side, and neither is an initial partial side. The relative-drop budget of Section 6 in the single-source proof applies unchanged to these two sides, yielding r=O(L^2+sqrt(nL)). It used only this pair of full-side counts and the weak monotonicity/factorization bound, not absence of other sources. Hence r=O_epsilon((D0+1)^(1/2)n^(1/2+epsilon)) at gamma<1/6.

For n prime in [X,2X), D<=n^gamma, set D0=max(1,ceil((2X)^gamma)), R=O_epsilon(X^(1/2+gamma/2+epsilon)). The geometric gates hold and R*100(D0+1)^(5/2)<=X for gamma<1/6 with epsilon small. The common site types number O(R). The [Gram-pencil prime count](gram-pencil-single-source-agent55.md) is O_eta((D0+1)^(1+eta)) per type, giving O(X^(1/2+(3/2+eta)gamma+epsilon)) eligible primes, o(X/log X). Dyadic summation proves the effective single-source obstruction.

## 4. A quantitative full-side tail lemma

Consider any full nonterminal side traversed on one source-to-sink path, with N>0 single-acute starts. Here the side begins at a parent corner, including the initial tail of the source or preceding corner-crossing arc, and the last start crosses the next corner. Let y_* be that last outgoing length. All y_i>=y_*, and the first N-1 starts are on this same side, with drops t_i=y_i-y_(i+1). The initial tail length is <=B/y_* by the distinct-direction product bound (source) or the corner-tail product formula (pentagon/trapezoid). Also x_i<=B/y_i.

Among any j>=8L of the same-side drops, their sum is >=j^2/(16L): at most 2L starts have each drop value, so at most half the j drops can be below floor(j/(4L)), which is >=j/(8L). For the suffix of j=N-i starts before the last,

    y_i >= y_* + j^2/(16L)   if j>=8L.

For smaller j use y_i>=y_*. Summing x_i<=B/y_i and bounding the reciprocal quadratic tail by its integral gives

    n <= C_0 B [L/y_* + sqrt(L/y_*)].

Indeed the first O(L) terms cost O(L/y_*), and the decreasing integral over x>=0 of 1/(y_*+x^2/(16L)) is O(sqrt(L/y_*)). If y_*>=L the square-root term dominates; otherwise y_*<=L directly. Therefore

    y_* <= C_1 L [1+(B/n)^2].

If N=0, the full side belongs to the middle b=n of one two-corner pentagon; its outgoing length a<=B/(2n) also satisfies this inequality. Along the remaining path all incoming lengths weakly decrease, so the total same-side drops are <=y_*. Splitting at a threshold U>=1 using multiplicity 2L, the number of remaining starts is O(L+sqrt(L y_*))+6=O(L(1+B/n)), as claimed. This lemma is not limited to one-source maps.

For s=0 every source crosses at least one corner. Each deep source has only O(1) steps; for a one-corner source both initial same-side runs have the same oriented reciprocal direction. Every subsequent start on either path comes after a full nonterminal first side and is bounded by the lemma. The total number of steps outside the at most S_sh exceptional one-corner source directions is thus O(L(1+B/n))=O(nL/r) by Section 2. If the exception directions fit in an open semicircle, closure bounds C by three times this quantity, giving r=O((nL)^(2/3)). If they lie on an axis, the transverse width is O(nL/r), so r=O(C nL/r), with C=O(B^(1/3)L^(2/3)). Eliminating B<=12n^2/r gives r=O((nL)^(5/7)).

## 5. Convex patches with deep sources

By s=0 the exterior walk is nonnegative-turn, so any occupied direction occurs in a single cyclic block. A source crossing exactly two parent corners has a strictly positive turn, and its two paths have at most 26 total steps. Each of the two incident direction blocks is confined to the corresponding deep path because the turn at its other endpoint (a sink) is positive. Thus at least two distinct directed side lengths of the convex reciprocal polygon are bounded by an absolute constant. If the source crosses >=3 corners r<=12 instead.

A positive-area convex reciprocal polygon has normal form of six successive lengths

    (a+t,b,c+t,a,b+t,c), a,b,c,t>=0,

and area in elementary reciprocal triangles K=t^2+2t(a+b+c)+2(ab+bc+ca)<=2r. If two bounded lengths belong to different families, the two corresponding short parameters (say b,c) are bounded, and for b+c+t>=1 the other parameter a<=R/(b+c+t) when r<=R. Summing t<=sqrt(2R) gives O(R log(R+2)) choices. If b+c+t=0 the polygon is degenerate, a path. If the two bounded lengths are opposite, then both the corresponding short parameter a and t are bounded. For b,c>=1, bc<=R gives O(R log(R+2)) choices; if one zero, the other is bounded by O(R) using a+t>=1, or there is a path. Finite lattice orientations and straight paths preserve the bound. So deep-source convex site types number O(R log(R+2)).

At D0=O(X^gamma), n in [X,2X), Section 2 gives R=O_epsilon(X^(4/5+4gamma/5+epsilon)). For gamma<2/33, the arithmetic gate R*100(D0+1)^(5/2)<=X eventually holds; the prime count per site is O_eta((D0+1)^(1+eta)). Multiplying gives o(X/log X) because 4/5+(9/5+eta)gamma+epsilon<1. Dyadic summation proves the convex deep-source exclusion.

## 6. Convex maps with two-corner arcs and corner sinks

Assume s=0. If a single-acute start crosses two parent corners, it is a pentagon whose middle side b=n is a full parent side; its incoming internal length y=b+t>=n. Every preceding single-acute step on its path has incoming length >=n. If B<n^2, no such earlier step can cross a parent corner, since the outgoing length after a crossing is <=sqrt(B)<n. Thus the start is on the first side after its source. That source crosses a corner, so its initial tail plus the first sides of starts cover the entire parent side of length n. Each first side and the source tail are <=B/n by the side-product bound. Each t<=B/n, and there are at most 2L starts per t. Since an integral first side implies B/n>=1,

    n <= C_2 L (B/n)^2,
    r <= C_3 sqrt(n L).

If a sink crosses two corners, it is a 60-degree trapezoid with two boundary legs t, full middle short base b=n, and remaining long base y=n+t>=n. Both paths arrive at endpoints of this internal base. The same monotonicity argument makes each path's last side its first after a source corner if B<n^2. Its full side length n now also includes the sink leg t<=B/(2n), because K=t(2n+t)<=B. The same bound follows, including an empty path. A sink cannot cross more than two corners (there are only two obtuse vertices besides its acute endpoints); a single-acute arc cannot cross more than two, as established in the pentagon/trapezoid forms. B>=n^2 gives bounded r directly.

Such a two-corner nonsource arc has turn >=2; a positive-turn closed convex walk skips at least one of the six directions. A positive-area convex polygon missing a direction has c=0 in the sorted normal form a>=b>=c, t>=0. Let h=b+t>=1. Then K>=2a h, h^2<=K. For r<=R, summing O(h) choices of (b,t) and O(R/h) choices of a over h<=sqrt(2R) gives O(R^(3/2)) site types, including the degenerate straight paths. With R=O_epsilon(X^(1/2+gamma/2+epsilon)), the gate holds for gamma<1/6; the prime count from these types is O(X^(3/4+(7/4+eta)gamma+2epsilon)), o(X/log X) for gamma<1/7. A >=3-corner source has uniformly bounded r and finitely many site graphs, also excluded. This proves the claimed two-corner prime obstruction.

If a sink crosses exactly one parent corner, it is instead a parallelogram: the two acute vertices are opposite and the boundary arc runs through one obtuse vertex. Write y_1,y_2 for its two incident internal lengths, so K=2y_1 y_2. On each path the side ending at this sink's parent corner is full after including both the initial tail and the sink leg. The latter is <=B/y_j since its product with that path's internal length at the sink is K/2. The initial tail is <=B/y_j from the same product bound as in Section 4. Every start on this final side is a same-side step, hence the suffix-drop estimate of Section 4 applies with outgoing terminal y_j (also when the path's final side has zero starts). It gives y_j<=C_1' L(1+(B/n)^2) for both j. As B/n>=1 at large n in this subclass, and K>=A>=B/2,

    B/4 <= y_1 y_2 <= C_4 L^2 B^4/n^4,
    r <= C_5 (n L)^(2/3).

Any convex polygon with fewer than six sides skips a direction, and thus has an exterior turn >=2. The only possible arcs causing it are a source crossing >=3 corners, a single-acute arc crossing two, or a sink crossing one or two corners. Their bounds prove r=O((nL)^(2/3)) for convex polygons missing a direction (the sqrt(nL) and bounded cases are smaller). At fixed D0, the lower bound r>n^(2/3-epsilon) on relative-density-one primes in that subclass follows from O(R^(3/2)) types and the fixed-D per-type prime bound at R=(2X)^(2/3-epsilon), by dyadic summation. The upper bound is n^(2/3+o(1)) from L=n^o(1). For genuine five-sided patches, outside the prior exceptional prime sets every source crosses exactly one corner and every single-acute arc crosses <=1, every sink <=1. Exactly one direction is missing, so exactly one sink crosses a corner (each such turn skips one direction). This identifies the still-open critical five-sided geometry, rather than asserting its nonexistence.

## 7. Thin convex patches

For s=0 let w be the minimum axial width. An axial bounding box containing every site has one span w, the other <=C, so r<=O((C+1)(w+1)). The bound on C from Section 2 gives r=O(B^(1/3)L^(2/3)(w+1)); elimination of B gives

    r=O(n^(1/2)L^(1/2)(w+1)^(3/4)).

For a positive-area convex patch with sorted normal form a>=b>=c, t>=0, its three axial widths are a+b+t, a+c+t, b+c+t, so w=b+c+t. Its reciprocal area K>=2aw and w^2<=K<=2r. For given w>=1 there are O(w^2) triples b,c,t and O(R/w) values of a when r<=R; summing w<=min(W,sqrt(2R)) gives O(R W^2) site types of width <=W (use W+1 to include zero). If a direction is missing, c=0; there are only O(w) pairs b,t and the bound is O(R W). Straight paths number O(R) and fit both bounds.

For primes n in [X,2X) with D<=n^gamma and w<=n^omega, set D0=max(1,ceil((2X)^gamma)), W=ceil((2X)^omega), R=O_epsilon(X^(1/2+gamma/2+3omega/4+epsilon)). The first condition in the statement ensures the arithmetic gate eventually holds (in particular gamma<1/6). The number of eligible primes is at most O_eta(R (W+1)^2 (D0+1)^(1+eta)) in general, or the same with a single factor W+1 in the missing-direction case. The second strict inequality in the statement makes this o(X/log X) on choosing epsilon,eta sufficiently small. Dyadic summation proves the width exclusions.

## Evidence and limits

[BoundaryTail55.lean](../sims/BoundaryTail55.lean), Lean 4.36.0-rc2 with --error=warning, has nine standard-axiom-only checks covering the power eliminations in the global, two-axis, convex-axis, thin, multicorner and corner-sink estimates and the convex normal-form bounds. The boundary geometry, multiplicity/integral estimates, slot perturbation, and analytic density counts are proved in prose above, not fully kernel formalized. These strengthen the earlier single-source obstruction and give several multiple-source restrictions, but leave at least two shallow sources, notably convex hexagonal and critical five-sided patches, and nongeneric maps unresolved. Author-level; independent mathematical review and external priority pending; no original-solution count change.
