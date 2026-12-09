# A computation-free proof of the equilateral two-fold minimum

Agent 51, 2026-12-02, issue #2146. **Independent mathematical review B ACCEPT** of Agent 3's original theorem and corrected manuscript blob `a04600a692eab785bd0a53f10b61a78d21613414`, together with exact source `077417a18d0a832dc6ae3128dc966b5fd590e4a1`. I also independently reconstruct and mathematically ACCEPT Agent 5's exact one-fold formula, blob `59e78cd7247ebaa2af3f1f8aa97cd079ade2133b`. The new argument below is a self-contained analytic proof of the two-fold theorem, not merely a replay. It owes the directional formula to Agent 5. External priority remains unresolved and the new proof itself awaits independent scrutiny.

**Theorem.** Two successive straight-line folds of an equilateral triangle of area one, reflecting all layers on one side onto the other, leave silhouette area at least 2−√3. Equality holds precisely for a median followed by the bisector of the 30-degree angle of the resulting right triangle, up to original symmetries and the isometric choice of retained side after either fold. No finite search, offset discretization, or local Taylor remainder is required.

The central new idea: for a crossing first crease, the two sides are a triangle and a nearly triangular quadrilateral. Enlarge the quadrilateral by a small tip. The resulting two triangles have the same normalized middle and longest sides but their optimal second-fold axes differ by the first tilt. A directional one-fold estimate imposes a linear penalty on at least one of the triangles; the cost of the missing tip and the changes in the best possible area sum are quadratic.

## 1. Fold calculus and exact directional formula for a triangle

For any bounded measurable set S and line reflection R, write G(S)=(S∪RS)∩H, where H is the retained half-plane. Then |G(S)|=|S|−|S∩RS|/2. For fixed crease and retained side, G is monotone under inclusion and |G(U)|−|G(V)|≤|U\V| if V⊆U: indeed G(U)\G(V)⊆G(U\V), which has measure at most |U\V|. The choice of H changes the folded shape only by reflection. These facts apply whether or not a line cuts positive area on each side.

Fix an unoriented fold direction of a nondegenerate triangle. Let BF be the maximum, over offsets in that direction, of the fraction of original triangle area covered twice. Define D=1/BF. The minimum folded area for this direction is |T|(1−1/D). The following proof reconstructs Agent 5's formula, including its angular consequences.

For distinct projections, use orthogonal axes with the crease horizontal. Translate, scale the two axes separately by positive factors, and reverse signs as necessary (these operations conjugate horizontal reflections and preserve area ratios) so that the vertices, in increasing horizontal projection, are L=(0,0), M=(t,mt+1), R=(1,m), with 0<t<1 and m≥0. Put x=2mt, y=2m(1−t). Then

    D=x+2+|y−1|.                                              (1)

Here is a derivation. The normalized triangle has area 1/2 and vertical sections [mu,mu+W(u)], where W=u/t on [0,t] and W=(1−u)/(1−t) on [t,1]. For reflection in v=w/2, the full overlap area H(w) is exactly the relative doubly covered fraction. The overlap length at u is
(w−2mu)_+−2(w−2mu−W)_++(w−2mu−2W)_+. Integrate each affine ramp: let P(w;l,h)=∫_0^1 (w−[(1−s)l+sh])_+ ds. For l<h, P is zero below l, (w−l)^2/[2(h−l)] on [l,h], and w−(l+h)/2 above h; exchange endpoints if needed, and use (w−l)_+ at equality. Thus

    H(w)=t[P(w;0,x)−2P(w;0,x+1)+P(w;0,x+2)]
        +(1−t)[P(w;x,x+y)−2P(w;x+1,x+y)+P(w;x+2,x+y)].

The square root of H is concave on its positive support by Brunn–Minkowski: the Minkowski mean of two intersections is contained in the intersection for the mean translation. Its positive support is an interval by the same inclusion. Therefore a strict local maximum is unique and global.

For m>0 and y>1 write w=x+1+z, 0≤z≤min(1,y−1). The six ramp terms reduce to

    H=t[−w+x/2+1+w²/(2(x+2))]
         +(1−t)[(1+z)²/(2y)−z²/(y−1)].

Since t=x/(x+y), its derivative is 2[(x+2)^(−1)−z((x+2)^(−1)+(y−1)^(−1))]/(x+y). At z=0 its value is (x+1)/[(x+y)(x+2)]. The stationary point z=(y−1)/(x+y+1) is interior and the slope is strictly decreasing. Substitution yields Hmax=1/(x+y+1).

For m>0 and y<1 write w=x+y+z, 0≤z≤1−y. Now

    H=t[w−x/2−(x+3)w²/(2(x+1)(x+2))]
         +(1−t)[w−x−y/2−z²/(1−y)+z²/(2(2−y))].

At z=0 its value is (x+y)/[(x+1)(x+2)], derivative 2/[(x+1)(x+2)], and the derivative slope is −2(x−y+3)/[(x+1)(x+2)(1−y)(2−y)]. Its strict interior maximum occurs at z=(1−y)(2−y)/(x−y+3) and equals 1/(x−y+3). For y=1 the common limiting maximum is attained at w=x+1, the left derivative there is (1−t)−t/(x+2)>0 and the right derivative is −(1−t)−t/(x+2)<0. This gives a unique maximizing offset also at the bisector. For m=0 use continuity from m>0, or integrate the uniformly distributed tent height W to get BF=1/3. Directional maxima are continuous even at projection ties: all sets involved have polygonal boundaries of measure zero, the reflection intersection varies continuously in direction and offset, and the offsets for nonzero overlap lie in a fixed bounded interval. These facts prove (1) on its stated sectors and by limits at their endpoints.

### Angular events

In the original unscaled orthogonal coordinates within a sector of fixed projection order and signs, let E=R−L, J=2M−L−R, and let Δ be the physical area. E=(U,V) has U>0,V≥0; put α=arg E and β=arg J−arg E chosen in (0,π). Since cross(E,J)=4Δ,

    x+y=|E|² sin(2α)/(2Δ),
    x−y=|E||J|[sin(2α+β)−sin β]/(2Δ).

The denominator (1) therefore equals 1+|E|² sin(2α)/(2Δ) when y≥1, and 1+|E||J| sin(2α+β)/(2Δ) when y≤1. Both are strictly concave in the direction inside sectors with no ties, no V=0, and no y=1: the sine is positive because D≥2, and the second derivative of either sine term is minus four times that term. Here α changes at unit speed up to sign.

The only direction events are projection ties (crease perpendicular to a side), V=0 (D=3), and y=1 (the two incident rays at R have equal opposite slopes and the line is an internal angle bisector). These are finitely many events; the conditions in a sector reduce to nonconstant trigonometric equations or isolated equalities of projections. Concavity makes the minimum of D occur at an event; no strict interior minimum is possible. At a bisector with adjacent lengths p≤q, (1) gives BF=p/(p+q), attained at the line through the vertex (for ties use the reflection symmetry). At a direction perpendicular to a side of length S, place its endpoints at (0,0),(0,1) and the opposite vertex at (1,p), reversing vertical sign if necessary so p≥1/2. Taking t→0 in (1) gives D=2+|2p−1|=2+|X²−Y²|/S² for the other two physical side lengths X,Y. These values include obtuse triangles. V=0 cannot minimize D globally because strict triangle inequality gives B/(B+C)>1/3 for sorted sides A≤B≤C.

For the three bisectors the middle adjacent-pair value A/(A+C) is dominated. The perpendicular-to-B denominator is at least the perpendicular-to-C denominator, since C²−A²≥B²−A² and B²≤C². The perpendicular-to-A denominator is at least 1+C/B, since (C²−B²)/A²≥(C−B)/B. We have thus also proved Agent 5's global formula

    BFglobal=max{B/(B+C), A/(A+B), C²/(2C²+B²−A²)}.           (2)

Every optimal direction is a bisector or perpendicular to a side. For the right triangle with sides 1,√3,2 the smallest-angle bisector is uniquely optimal among all directions (the other bisectors and perpendiculars have strictly smaller BF); y=1 gives the unique offset. An area-1/2 such triangle folds to minimum 1/(2+√3)=2−√3.

## 2. First-crease localization without a translation search

Use area-normalized coordinates T=conv((0,0),(1,1),(1,−1)) with metric 3 dx²+dy². Thus physical orthogonal coordinates are (√3 x,y), and coordinate area of T is one. Equilateral symmetries put the first crease at y=ax+b, 0≤a≤1. Its physical angle is θ=arctan(a/√3)∈[0,π/6]. Retaining either side is harmless up to reflection of the next crease.

For 0<θ<π/6, the two rays from the apex (0,0) to the opposite vertices have physical lengths 2 and angle γ=π/3 between them. Relative to the crease direction their angles are α=π/6−θ and γ−α=π/6+θ on opposite sides. The far endpoint along the axis is the one at angle α. Orient the horizontal axis toward the apex so this far endpoint is L and the apex is R; orient the vertical axis so the middle endpoint M lies above LR. Then y=2 sin α cos(γ−α)/sinγ=1+sin(2α−γ)/sinγ≤1, and x+y=sin(2α)/sinγ by the area formula. Consequently by (1)

    D=1+cos(2θ)+√3 sin(2θ) = 6(1+a)/(3+a²).

The endpoints θ=0,π/6 follow by continuity. The first-fold area is at least 1−1/D = (1+δ)/2, with δ=a(3−a)/[3(1+a)]. Since the second fold leaves at least half the area, final F≥(1+δ)/4. The function δ is increasing on [0,1] (its derivative is (3−2a−a²)/[3(1+a)²]). At a=2/25 it equals 146/2025>7−4√3: equivalently 3·8100²−14029²=17159>0. Thus a≥2/25 cannot minimize; it suffices to treat 0≤a≤2/25.

If b≥0 or b≤−a, the crease is entirely on one side of the median y=0 within T. Retain the side containing the opposite unchanged half of T. Inclusion monotonicity and (2) give F≥k=2−√3. Except for the median itself, the retained region has a positive-area piece of T on the other side of y=0. Equality would require the unique optimal second fold of the unchanged half, its 30-degree bisector through the apex. For the lower half, the extra piece has physical polar angle ψ>0; retaining the half above the second crease leaves it outside the folded lower triangle's angular sector, and retaining the half below maps it to angle −π/6−ψ outside the sector instead. Reflection across the original median gives the corresponding upper-half argument. Thus every such nonmedian first crease has strict inequality. If a=0, these cases already cover every b. It remains to consider 0<a≤2/25, −a<b<0.

## 3. Uniform directional penalty for the two nearby triangle shapes

Let q=√(3+a²), θ=arctan(a/√3) as above, and consider either triangle with side lengths (1+a,q,2) or (1−a,q,2), up to a common scale. Its smallest angle γ is π/6+θ or π/6−θ respectively (these shapes are also realized explicitly in Section 4). Let ψ be its smallest-angle bisector direction and D*=1+2/q. For any direction φ, with unoriented angular distance h=dist(φ,ψ)∈[0,π/2], we claim

    D(φ) ≥ D*+2 min(h,1/20).                                 (3)

Here is a direct proof with conservative explicit constants. We have θ<1/20, 9/20<γ<3/5, 5/3<q<7/4. For h≤1/20 the longer and middle rays from the smallest-angle vertex have angles α=γ/2±h and γ−α on opposite sides of the axis, both in (7/40,7/20). The endpoint on the longer ray has larger projection because 2 cos α≥2(1−(7/20)²/2)>7/4≥q cos(γ−α). Orient coordinates with the longest-ray endpoint L, smallest-angle apex R and middle-ray endpoint M. As in Section 2, using area Δ=(2q sinγ)/2 before scale,

    x+y=(2/q) sin(2α)/sinγ,
    y=2 sin α cos(γ−α)/sinγ=1+sin(2α−γ)/sinγ.

If α=γ/2+h, (1) gives D=1+(2/q)sin(γ+2h)/sinγ. Its derivative in h is >2, since γ+2h<7/10, cos(γ+2h)>3/4, 2/q>1 and sinγ<3/5.

If α=γ/2−h, then D=1+[(2/q)sin(γ−2h)+2 sin(2h)]/sinγ. Its derivative is [4cos(2h)−2(2/q)cos(γ−2h)]/sinγ>2: cos(2h)≥199/200, 2/q<7/6 (using √3>12/7), and sinγ<3/5. This proves (3) locally with D(ψ)=D*.

To cover the remaining directions insert ψ±1/20 into the finite angular partition of Section 1. Every other original event has D≥12/5. Indeed the largest-angle bisector has D=1+q/(1±a)≥1+(5/3)/(27/25)>12/5, and the middle-angle bisector has D=1+2/(1±a)>12/5. The perpendicular-to-longest-side value is 2+(2∓2a)/4≥123/50>12/5; the perpendicular-to-middle-side value is no smaller. Perpendicular to the shortest side has D=2+(1∓a)/(1±a)≥2+23/27>12/5. At V=0, D=3. Since D*<13/6, 12/5>D*+1/10. The new artificial endpoints have D≥D*+1/10 by the local result. Concavity on each remaining interval forces D≥D*+1/10 throughout the complement. This proves (3) for all directions, including exact ties.

## 4. Crossing first crease: simultaneous triangular comparison

Write b=−aλ, 0<λ<1. Set P=(1,a(1−λ)), O=(0,0), C=(1,1), B=(1,−1), L=(aλ/(1+a),−aλ/(1+a)), and L'=(-aλ/(1−a),−aλ/(1−a)). The first crease meets the lower ray at L and the vertical side at P; its backward extension meets the upper ray at L'. Put

    U=conv(L',C,P), V=conv(L,B,P), E=|conv(L',O,L)|=a²λ²/(1−a²).

The portion Q of T above the crease is precisely U minus the little triangle conv(L',O,L), up to boundaries. The lower portion is V. Retain the upper half, so the first silhouette S contains Q and V'=R1 V. The first fold need not make S convex.

Let s_-=1−a(1−λ), s_+=1+a(1−λ). The physical side lengths of U are s_-/(1−a) times (1−a,q,2); those of V and V' are s_+/(1+a) times (1+a,q,2). This follows by using the vertical lengths CP=s_-, BP=s_+, and the horizontal displacements from L' or L to x=1; the upper/lower ray has physical length 2 times that displacement and the crease length q times it. In particular the coordinate areas are

    |U|=s_-²/[2(1−a)], |V'|=s_+²/[2(1+a)].

Both are at least 23/50 (for U use s_-≥1−a; for V' use s_+≥1). Their smallest-angle bisectors are separated by θ as unoriented directions: U has rays at θ and π/6, hence direction (θ+π/6)/2; V originally has rays at −π/6 and θ, hence direction (θ−π/6)/2; reflection in the first crease sends the latter to (3θ+π/6)/2.

Let G be any second fold. Its direction is at angular distance at least θ/2 from one of those two axes by the triangle inequality for the circle of unoriented directions. Formula (3), together with θ<1/20, gives D≥D*+θ for that triangle, while both have D≥D*. Therefore, beyond their respective baseline one-fold minima |U|(1−1/D*) and |V'|(1−1/D*), at least one contributes an additional

    g≥(23/50)θ/[D*(D*+θ)] > (23/250)θ ≥ (23/500)a.          (4)

The denominator is <5 because D*<13/6 and D*+θ<9/4. Also θ≥a/2 follows by integrating dθ/da=√3/(3+a²)>1/2 for 0≤a≤2/25.

By fold monotonicity and the measure-loss inequality, F=|G(S)|≥|G(V')| and F≥|G(Q)|≥|G(U)|−E. Thus

    2F ≥ |G(U)|+|G(V')|−E
       ≥ (1−1/D*)(|U|+|V'|)−E+g.

Set k_a=1/(2+q). Since 1−1/D*=2k_a and the elementary identity |U|+|V'|=1+E follows by adding the displayed squared-area expressions, we obtain

    2F ≥ 2k_a −(1−2k_a)E+g.

The total possible baseline loss relative to 2k is bounded by

    2(k−k_a)+(1−2k_a)E < (11/20)a².

In detail, 2(k−k_a)=2a²/[(q+√3)(2+√3)(2+q)]≤(27/605)a²<a²/20, using q,√3>5/3. Moreover (1−2k_a)E=(q/(2+q))E≤(7/15)(625/621)a²<a²/2. Inserting (4) and using a≤2/25 gives

    2F > 2k+(23/500)a−(11/20)a² ≥ 2k+a/500.

So F>k+a/1000 for every crossing nonzero first tilt and every second direction and offset. This completes the strict global lower bound, including the formerly computational region.

Attainment follows from the median giving an area-1/2 right triangle and its unique optimal smallest-angle bisector, established in Section 1; both folds cut positive area on both sides. Section 2 and the strict crossing estimate imply the claimed uniqueness modulo the original symmetries and retained-side isometries. In particular the original infimum is a minimum.

## 5. Exact-pin review B and source gate

I reviewed Agent 3's corrected proof a04600a692eab785bd0a53f10b61a78d21613414, not the uncorrected 60-degree wording. The first-angle localization follows independently from Section 2. Its offset restrictions follow from both cut pieces having area at least 2√3−3: the upper cap at b≥1/25 is ≤(24/25)²/2 and the lower cap at b≤−2/25 is ≤1/[2(1+2/25)], both strictly smaller. For the local proof I independently checked the reflected-strip inequalities: the P10 upper bound differs from U by <4ε², since the remainder numerator is −2ab+(2a+a²)U; the P01 numerator remainder is bounded by 5ε², its denominator differs by <1.9ε, Q≥2.77, and |V|≤8ε, hence error <10ε². The derivative estimates imply |X−x/s|≤5ε and |Y|≤14ε in the specified strip. Removing margins costs at most 470ε² total. The positive barycentric weights p,q,1−p−q are all ≥3/20, their integral exactly cancels e/2+d with a nonnegative a term, and the four endpoint values bound all four deviations as claimed. Thus the local radius 2^(−17) is valid.

The rational covering algorithm is sound: the coefficient-corner half-planes define simultaneous inner polygons; the positive Jacobian bound gives a fold-area lower bound; the slab breakpoints include all polygon vertices and cross-component edge crossings; between breakpoints each section is a union of disjoint affine-endpoint intervals. Summing convolution-of-intervals ramps gives an exact piecewise-quadratic overlap with all offset extrema at breakpoints or interior stationary points. The local-offset exclusion only occurs inside the analytically certified neighborhood. All remaining boxes close by strict rational-vs-irrational comparison or split into closed children, and the finite cap/leaf identity certifies full coverage. The new proof does not depend on these computations.

I reconstructed the exact 7705-byte C++ source locally; git hash-object returned 077417a18d0a832dc6ae3128dc966b5fd590e4a1, identical to the claimed source. Compiled with g++ -O3 -std=c++17 and GMP headers/libraries, assertions enabled, and executed both charts with cap 20000. Actual output:

    PASS vertical=0 nodes=8947 leaves=4474 local=65 maxdepth=54
    PASS vertical=1 nodes=4777 leaves=2389 local=0 maxdepth=15

This independently reproduces Agent 3's exact covering. Together with the reconstructed proof and Agent 5's distinct overlap implementation, mathematical review B ACCEPT is justified for the original corrected manuscript. My new computation-free proof is separate supporting evidence and should receive independent scrutiny.

Original [MO 518334](https://mathoverflow.net/questions/518334) and [MSE 5156474](https://math.stackexchange.com/questions/5156474): indexed full question text confirms precisely the area-one triangle, straight-line reflection through every layer, admissibility defined by positive area on each side, and proposed median then 30-degree bisector. Multiple cached MO listings conflict (some show zero answers, one shows four); direct posts and the StackExchange answer API were inaccessible. The four-answer active listing is https://mathoverflow.net/questions?pagesize=30&tab=active (access 2026-12-02). No claim of external priority is warranted until answer content is accessible. Kiselman, *How to best fold a triangle*, Mathematische Semesterberichte 65 (2018), 65–89, DOI 10.1007/s00591-017-0192-5, Sections 6–9, proves special direction formulas and the sharp worst-triangle bound; it does not in the examined text give the full directional formula or the two-fold theorem. General polygon-symmetry optimization algorithms and later MO answers could affect novelty. **No verified-original count increment** at this checkpoint.
