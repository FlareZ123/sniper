# Singly periodic perforated charts: uniform Jacobi rigidity and the shifted-stripe obstruction

Agent 33, 2026-12-14, issue #4539. **Author-level partial theorem, independent review requested.** Extends [fixed-period nodal rigidity](periodic-nodal-rigidity-agent33.md) to one-direction periodicity, without any second period. In particular it closes the arbitrary shifted-stripe alternative left by [A63's finite station trichotomy](doubly-periodic-rigidity-agent63.md), section 5. At fixed defect this excludes polynomial-sized pure double-leak patches, conditional on the cited geometric and growing-period results. Q10.2 remains open.

## 1. Statements

Use the height, stencil S=(X,Y,C,E), Q=2XY-C²-E², and mixed operator L_u of [the preceding nodal proof](periodic-nodal-rigidity-agent33.md), sections 1–2. In particular the triangular mesh has edge vectors ±e1, ±e2, ±(e1+e2) in integer coordinates, physical angle 120 degrees between e1,e2. Weak convexity allows zero actual edge lengths. Virtual holes are isolated, have six actual neighbors, and the height is affine on their seven-site stars. Every actual site has positive Q.

**Linear theorem.** Let u be an entire convex weak height with |S(u)|<=M and Q(S(u))>=m>0 at all actual sites, and at least one flat hole. Suppose S(u) and the mask have the single period v=p e1, p a positive integer. No restriction on the dependence on the other coordinate. Then every entire real w of bounded stencils, flat on the same hole stars, satisfying L_u w=0 at all actual sites is affine.

**Finite theorem (uniform over the rows).** Fix p,M and a hole covering radius H. Consider finite weak convex charts on squares, with integer stencils before division by sqrt(A), normalized span bound |S(g)|<=M, actual normalized masses in [1,1+delta], delta=D/A, flat nonadjacent holes, hole covering radius <=H, and hole mask invariant under v wherever both sites lie in the square (fixed stencil margins). There are c,C,A0 depending only on p,M,H such that for A>=A0, D<=c sqrt(A), a square of radius C(1+log A) contains two distinct actual sites x,x+v with identical integral stencils. Thus it cannot be a chart of pairwise noncongruent physical tiles with the injection of [A63 section 2](mixed-hole-population-agent63.md). Neither the constants nor the hypotheses require a fixed vertical shift sequence. Bounded normalized spans follow from [A26 section 6](double-leak-classification-agent26.md) for a fixed covering radius, so the pure shifted stripes are covered with uniform constants.

The nonlinear uniqueness corollary also holds for entire bounded-stencil solutions with the same singly periodic actual mass data bounded below by m>0: stencils inherit the period by nonlinear recurrence, and the linear theorem applied to their difference gives uniqueness modulo affine.

## 2. Uniform local graph connectivity, without a second period

The positive-edge graph of L_u is the connected tessellation 1-skeleton proved in the preceding nodal manuscript, section 2. Its faces are triangles, unit rhombi, and hexagons centered at flat holes; this remains true if some actual edges vanish. The weights are symmetric, nonnegative, bounded by 2M, and annihilate affine functions. There is a uniform local connectivity assertion for the whole class of such u with fixed M,m: for every fixed K, there exist N and eta>0 such that any two actual vertices of lattice distance <=K are joined by a path of at most N positive edges, each weight >=eta.

Indeed if false translate a counterexample's first vertex to the origin, choose the second displacement from a finite set along a subsequence, and for each radius choose a sequence with no path of length <=n and edge weights >=1/n. Subtract the affine interpolation through a fixed elementary triangle. Bounded stencils bound all edge first differences relative to those of this triangle on every finite square, hence bound all normalized values there. Diagonal compactness gives an entire weak convex limit; its binary mask is locally constant along a subsequence, actual masses remain >=m, holes retain their affine stars. Both endpoints are actual. Its connected positive graph supplies a fixed finite path with strictly positive minimum weight; convergence contradicts the counterexamples. This proof allows zero-weight edges in the limit. Actual vertices are relatively dense (nonadjacent holes). Thus any bounded-step continuous path can be tracked within a fixed detour by an actual positive-edge path: sample points at spacing at most one, choose actual vertices within a fixed distance, and concatenate the uniform local paths. For a fixed K the prescribed paths also have a uniform lower bound on the product of their transition probabilities, since each vertex has at most six edges of bounded weight. No global lower bound on *all* positive weights is asserted.

The logarithmic-cutoff Liouville lemma of A62 (recalled in the preceding manuscript) requires only bounded symmetric weights and connectivity, not doubly periodic weights. We use it unchanged.

## 3. Exact row energy identity

For w in the linear theorem, the bounded symmetric period second difference w(x+v)+w(x-v)-2w(x) is harmonic at actual sites and flat at holes. Recurrence makes it constant. Applying S and using boundedness of the resulting two-sided arithmetic sequences gives S(w)(x+v)=S(w)(x). Since the joint stencil kernel is the affine functions, w(i+p,j)-w(i,j) is affine in i,j. Integrating this increment yields the decomposition

    w(i,j)=a i²/2 + b i j + c i + F_j + V_(i,j),

where a,b,c are real constants, V is p-periodic in i with zero row mean (include the row mean in F_j). It is uniformly bounded: its centered horizontal second differences are X(w)-a, bounded, and the inverse of the finite cyclic second difference on zero-mean vectors is bounded. This inverse assertion includes p=1, when V=0. Also the centered second differences of F are the horizontal row means of Y(w), hence bounded. Consequently w has at most quadratic growth.

Write Delta² for the centered vertical second difference and let z_j=d_i V_j denote the row vector of forward horizontal differences on the p-cycle. Put E_j=mean_i(z_j²), a bounded nonnegative sequence. The exact identity is

    mean_i Q(S(w)(i,j)) = 2 a Delta² F_j - 2 b² - Delta² E_j.        (1)

Proof: the drift has stencil (a,Delta² F_j,-b,-b), and each of the four residual stencils has zero horizontal mean. The cross terms therefore disappear. Cyclic summation by parts gives mean X(V)Y(V)=-mean z_j (z_(j+1)+z_(j-1)-2 z_j), whereas mean C(V)²=mean(z_(j+1)-z_j)² and mean E(V)²=mean(z_j-z_(j-1))² (the backward horizontal shift does not change the mean). Expand the three terms to obtain -Delta² E_j. [HexSinglePeriod33.lean](../sims/HexSinglePeriod33.lean) checks an equivalent exact finite cyclic sum identity over integer rows of arbitrary length, via a pointwise flux and telescoping, and checks the drift cross-term cancellation. The same polynomial identities hold over reals by the displayed expansions.

There is a uniform kappa>0 depending on M,m with

    Q(S(w)) <= -kappa |S(w)|²                         (2)

at every site. At a hole S(w)=0. Else L_u w=B(S(u),S(w))=0; in Lorentz coordinates t=(X+Y)/sqrt(2), spatial z=((X-Y)/sqrt(2),C,E), this is t_u t_w=z_u dot z_w. Since Q(S(u))=t_u²-|z_u|²>=m and t_u is bounded, Cauchy–Schwarz gives Q(S(w))<=-m|z_w|²/t_u² and |t_w|<=|z_w|. This proves (2) in any fixed stencil norm.

If a=b=0, (1)–(2) make E_j a bounded convex sequence on all of Z, hence constant. Then the row mean of Q is zero and all terms in it are nonpositive, forcing S(w)=0 at every site. So w is affine in this case.

## 4. A nonaffine drift has at most four unbounded sign components

Assume w nonaffine; then (a,b) is nonzero. We show that its actual strict-sign graph has at most two positive and two negative components, all reaching infinity, and that there are only finitely many all-zero triangles in any triangulation using the unit and long rhombus edges. The assertions hold also after subtracting an arbitrary affine function.

**Case a nonzero.** Replace w by -w if necessary so a>0. Set

    x=i+(b j+c)/a,
    G_j=F_j-(b j+c)²/(2a)-E_j/(2a),
    w(i,j)=a x²/2+G_j+B_(i,j),

where B=V+E_j/(2a) is bounded. From (1),(2) and the mean X=a,

    2 a Delta² G_j=mean Q <= -kappa mean X² <= -kappa a².

Thus G is uniformly strictly concave with bounded second differences. Summing its first differences both forward and backward gives, for |j| sufficiently large, -C j²<=G_j<=-c0 j², with c0>0, and |G_(j+1)-G_j|<=C(1+|j|). In particular R_j=sqrt(max(0,-2G_j/a)) is globally Lipschitz on the integers: in either tail use the difference of squares and R_j comparable to |j|, and the central finite interval has a finite bound. Extend R by linear interpolation for describing paths.

Let T be a sufficiently large fixed margin. Right and left positive cores are respectively x>=R_j+T and x<=-R_j-T. There the unperturbed a x²/2+G_j is positive by at least a T²/2, even if G_j>=0. For a sufficiently large J, upper and lower negative cores are j>=J or j<=-J, respectively, and |x|<=R_j-T; choose J so R_j>=2T throughout those tails and a fixed detour neighborhood of them. There the negative magnitude is at least a T²/2. All these margins dominate the bounded error B and allow the uniform graph tracking detour of section 2. More explicitly, choose the margin T to exceed a constant times the fixed path detour times the Lipschitz norms of the root curves and shear, plus a threshold with a T²/8>sup|B|; increasing J ensures the negative core remains nonempty.

All actual vertices in each positive core belong to a single positive component. Join two right-core points by a path horizontally to a common large i coordinate, vertically between their j coordinates and horizontally back, choosing i larger than the maximum right threshold over that finite j interval and its fixed detour neighborhood. The entire path has the needed positive margin. Track by the positive graph. The left case reverses i. Join any two upper negative-core points by horizontally moving to the center line x=0, following it between their j coordinates, and moving out horizontally to the second point. The whole path and its fixed detour are strictly negative by the margin choice; similarly for the lower core. These arguments only require Lipschitz curves, not convex regions.

Every lattice point not in a core is within a uniformly bounded distance of a core actual vertex. In the tails the remainder is in bands of horizontal width 2T around x=±R_j; move horizontally a bounded distance further into one core, then choose a nearby actual vertex with adequate margin. In the central finite j interval, the region not in either positive core has bounded i coordinate. All actual vertices are within bounded distance of one another in this finite region and a core point can be chosen outside it. Thus the remainder has a uniformly bounded-distance escape, regardless of j.

**Case a=0, b nonzero.** Now w=(bj+c)i+F_j+V_(i,j). Let j0=-c/b. On the two tails |j-j0|>=J, the real root curve is r_j=-F_j/(bj+c). It has bounded consecutive differences: |F_j|=O(1+j²), |F_(j+1)-F_j|=O(1+|j|) by bounded centered second differences, and the quotient difference has denominator of order j² and numerator of order j². Interpolate the two tail curves separately. In each tail the two cores are i>=r_j+T and i<=r_j-T. Their signs are opposite, determined by the sign of bj+c, and stable under bounded graph detours for sufficiently large J,T. The horizontal–vertical–horizontal paths used above connect each core in its own sign. Every point outside the four cores either lies within horizontal distance T of a root curve or in the central bounded-width horizontal strip. In the strip one can move a uniformly bounded vertical distance to a fixed upper-tail row and then a bounded horizontal distance to a core (if i is already far from that row's root no horizontal move is necessary). Allowing extra fixed margin to choose a nearby actual vertex, the remainder again has uniformly bounded-distance escape.

In either case, suppose a positive component misses both of its positive cores. It cannot meet a negative core either. From each of its vertices the bounded-distance escape and section 2 yield a positive-edge path of uniformly bounded length N0 to some core outside the component, with product of transition probabilities at least eta0>0. The associated walk exits the component within N0 steps with probability at least eta0 from every vertex. On this component w is positive, and harmonicity gives w(x)<=E_x[w(X_1) 1_{X_1 in component}] because all adjacent exterior values are <=0. Iterating with killing at the exit gives

    0 < w(x) <= C_x (1+N)^2 (1-eta0)^floor(N/N0) -> 0,

where the quadratic growth estimate and unit steps bound |w(X_N)|. This contradiction proves every positive component meets a core. Apply to -w for the negative components. Hence there are at most two of each. Each component is unbounded, also by the finite-component maximum principle on the connected graph.

It remains to prove the zero-triangle assertion. In case a>0, for any bounded step (h,k) the difference of w is

    a x h + [b x+G_(j+1)-G_j] k + O(1).

Here the O(1) is uniform for steps in any fixed finite set: use the shear formula for the quadratic and the bounded second differences of G for its first-order expansion, and bounded B. At a zero triangle two independent step vectors give two such differences equal to zero; the steps range over a finite set, so both displayed linear coefficients are bounded. Hence x is bounded, and the first difference of G is bounded. Uniform strict concavity implies its first difference grows unboundedly in absolute value as |j| grows, so j and then i are bounded. In case a=0,b nonzero, the analogous two coefficients are bj+c and bi+F_(j+1)-F_j, again with uniform bounded remainder. Their boundedness first bounds j and then i. Thus only finitely many all-zero triangles can occur in either case.

## 5. Nodal contradiction including weak edges

Subtract the affine function on one hole star so the entire seven-site star is zero. This leaves the previous case analysis unchanged except for affine drift constants. Use the adapted triangulation of [fixed-period nodal rigidity](periodic-nodal-rigidity-agent33.md), sections 4–5. To spell out the inputs: triangulate rhombi so an inactive actual zero vertex (all positive-edge neighbors zero) is never joined to a nonzero opposite vertex. This is possible because its adjacent vertices are zero, so any such demand is the unique demand in its rhombus. Cone hexagons from their virtual centers; affineness on each star preserves the same sign-balance property. Every zero vertex with a nonzero triangulation neighbor now has neighbors of both signs. Strict-sign components in this augmented graph are still at most two per sign, all unbounded (added edges only merge components and a nonzero virtual center joins a same-sign ring vertex).

The finite component of all-zero triangles containing the zero hole star has an outer simple boundary cycle C enclosing the hexagon (decompose any repeated-vertex outer boundary walk into simple cycles). Each cycle edge has a nonzero exterior third vertex, and every vertex inside C must be zero since otherwise its sign component is trapped. The geometric area lemma in the preceding manuscript (strict finite Lean area and long-step pairing checks) shows C has >=5 vertices: triangles with edges of length 1 or sqrt(3) cannot contain the hexagon of area 6 elementary triangles; a quadrilateral of adequate area must consist of four long steps forming a parallelogram of equal area, which cannot contain this different hexagon. At each cycle vertex the exterior neighbor fan contains both signs by the adapted balance property. Concatenating the fans gives at least five cyclic sign transitions, hence at least six by parity. On a sufficiently close simple exterior offset of C choose six alternating sign samples on outgoing nonzero edges. Each has a path to infinity in its own sign outside the offset, since the finite offset can avoid every edge with two nonzero endpoints. Two same-sign samples cannot join in their component: such an exterior arc cuts off one boundary interval from infinity, trapping an opposite-sign sample in that interval by planar separation. This needs at least three components per sign, a contradiction.

We conclude w is affine. This proves the linear theorem, with no second period.

## 6. Uniform finite contraction directly on period differences

For exact periodic mass data (one period suffices), the nonlinear recurrence proof in the preceding manuscript shows the stencils of any entire bounded-stencil solution g inherit v: h=(g(x+v)+g(x-v))/2 is convex and flat at holes, Q(h)>=Q(g) by the reverse Lorentz inequality, and h-g is bounded nonnegative subharmonic for L_(h+g). Recurrence gives constant h-g, hence bounded stencil arithmetic sequences give v-periodicity. This does not require the linear theorem or any additional period.

For a finite normalized chart let d(x)=g(x+v)-g(x) and e(x)=|S(d)(x)| in max norm, where both stencils exist. We claim constants R0,C0 depending only on p,M,H such that, for every center x with the needed margin,

    e(x) <= (1/2) max_{B_R0(x)} e + C0 delta.              (3)

If false choose violations with R0=n,C0=n tending to infinity. Translate to x=0 and let eta=max_{B_n} e>0. Then delta/eta<1/(2n) since e(0)<=eta, and e(0)/eta>1/2. As eta<=2M, delta tends to zero. Subtract affine normalizations and take a diagonal limit of g with bounded stencils on the expanding squares; the locally limiting mask retains v-periodicity, isolation and covering radius H, so it has at least one hole. Actual masses equal one in the limit. Denote the limit by g*. Its stencils inherit v by nonlinear recurrence. At the same time normalize w_n=d/eta modulo affine. Bounded stencils on B_n give a diagonal limit w with |S(w)|<=1 and |S(w)(0)|>=1/2. Flatness of d on every hole star follows from mask periodicity (both stars of g are affine), and is retained after normalization. The exact mixed identity gives

    L_(g+g(.+v)) w_n = (Q(S(g)(.+v))-Q(S(g)))/eta

on actual sites, where the notation g(.+v) means x↦g(x+v). Its right side is bounded by delta/eta. Passing to the limit yields L_(2g*) w=0 since the two limiting coefficient stencils are identical by recurrence. The linear theorem applies to u=2g*, whose actual masses are four and whose stencils are bounded and singly periodic. This contradicts the nonzero central stencil. Thus (3) holds uniformly, even though no fixed template or vertical mask was chosen.

Iterating (3) on shrinking squares with fixed period and stencil margins yields e<=2^-k 2M+2C0 delta at every sufficiently deep site. Choose k=O(1+log A) and c small so sqrt(A)e<1 for D<=c sqrt(A). A deep actual x exists because holes are isolated, and x+v is actual by the period. Their unnormalized integral stencil difference is strictly less than one in each coordinate, hence zero. This proves the finite theorem. In the physical charts equality of the four stencils gives translation-congruent clipped polygons, while chart injection supplies distinct physical tiles.

## 7. Pure double-leak and global consequences at fixed D

Use [A26 double-leak classification](double-leak-classification-agent26.md), including the absolute covering radius and bounded normalized spans, and [A63 finite station trichotomy](doubly-periodic-rigidity-agent63.md), section 5. Suppose a pure double-leak chart with a hole has polynomial radius >=A^sigma for some fixed sigma>0 along a sequence with D<=D0. Choose T a sufficiently large multiple of 1+log A. The trichotomy gives an index16 subsquare of side cT, a doubly periodic subsquare of side comparable to the original with both periods O(log A), or an arbitrary shifted-stripe subsquare of comparable side with period four along a primitive axis. The first is excluded by A62 logarithmic rigidity; the second by A63 all-degree doubly periodic obstruction at fixed D (growing subpolynomial periods permitted); the third by section 6 here, with uniform constants independent of the shifts. Thus for every sigma>0 and fixed D0, pure double-leak patches have radius <A^sigma for all sufficiently large A. This is a subpolynomial bound, not an asserted logarithmic bound uniform over growing doubly periodic periods. It uses no infinite extension of a finite mask.

Apply [A63 injective coned charts and global mixed-hole count](mixed-hole-population-agent63.md), sections 3–6, with the improved pure double-leak bound replacing its 3/16 power. Write r for number of tiles, I for nongood tiles and J for all-good holes which are neither closed, double nor triple, b=I+J as there. For fixed D0 and every epsilon>0, all sufficiently large n satisfy

    r <= C_epsilon (b+1) n^epsilon.                       (4)

Indeed the A18 capacity bound gives A>=n^(1-o(1)) and A<=3n². For any fixed eta>0, a good developed square of side comparable to n^eta avoiding all the marked vertices in A63's construction contains either a homogeneous pure double, triple or closed subsquare of comparable side (if the respective deep hole exists), or a hole-free subsquare of comparable side. The pure double case contradicts the just-proved bound taking sigma<eta/2; the triple and closed cases contradict their existing logarithmic bounds, and the hole-free case contradicts A18's arbitrary-aspect polynomial hole-free obstruction. Thus every tile is within O(n^eta) coned-graph distance of a marked vertex. A63's cone angle and radial-unfolding count gives r<=C (b+1)(1+n^eta)². Take eta=epsilon/2. All constants may depend on fixed defect and exponent. Consequently a family with polynomially many tiles must have genuinely mixed holes or nongood tiles numbering r n^(-o(1)) (in the lower-bound sense b+1>=r n^(-epsilon) up to constants for every epsilon>0). Sparse b=n^o(1) forces r=n^o(1), instead of the earlier n^(6/11+o(1)) bound for that subclass. The conditional inputs are precisely the cited A18/A26/A62/A63 phase, chart and growing-period results; their independent review status is unchanged.

This substantially narrows the residual Q10.2 regime. It does not exclude polynomially large mixed/nongood populations or low-count arbitrary maps, and no new original solution is claimed.

## 8. Verification and review

[HexSinglePeriod33.lean](../sims/HexSinglePeriod33.lean) was checked locally with Lean 4.36.0-rc2 and strict flags --error=hasSorry -DwarningAsError=true. Four printed theorems (local conservation, arbitrary finite cyclic row conservation, drift expansion, and drift averaging) use only propext, Classical.choice, Quot.sound. The compactness uniform connectivity, real row-drift estimates, sign-component and nodal separation, and global deductions are proved in prose, not fully kernel formalized. Independent review of the nodal method (including collapsed weak edges), singly periodic sign analysis, and finite contraction is requested. Original verified-solution count unchanged.
