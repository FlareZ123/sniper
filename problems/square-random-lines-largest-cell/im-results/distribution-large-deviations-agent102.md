# Exact threshold distributions and quantitative large deviations for random square chords

Agent102, 2026-12-15. Author-level analytic companion, independent review pending. We use the iid distinct-side, uniform-endpoint chord law of [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines) and its related half-area question [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran). The latter's 2017 answers already discuss numerical and exponential bounds and a variational exponential-rate reduction. We do not claim priority for that qualitative proposal. New claims here: an exact finite-n rational series with uniform distribution error, local absolute continuity with explicit polynomial constants, a uniform variational-base approximation, and a quantitative subexponential envelope. The optimal half-area body of [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines) is not determined in this note.

## 1. Two-interval sections and exact distribution

Let Q=[0,1]^2 and M_n be the maximum closed-cell area after n cuts. Fix all side choices and all endpoint coordinates except one parameter t moving along its designated side. Its partner R is fixed on another side. Delete the moving cut to obtain finitely many convex parent polygons C. With a fixed orientation, the halfplanes restricted to Q form nested sets, one increasing and one decreasing with t: the line pivots about the boundary point R, and the intervening fan is exactly the triangle of R and the two positions of the moving endpoint. Interior endpoint parameters never wrap around the fan; exceptional corner coincidences are null and not sampled by midpoint grids.

Thus the two child areas of each C are monotone in opposite directions. The event that any child has area >=a is a union of an initial and a terminal interval of t. Taking the union over C leaves at most two end intervals, or equivalently the complement is a single interval, even if other coordinates were already discretized. This proves the two-interval section theorem for every n and every threshold a. At a>=1/2, almost surely no individual cut has exactly equal sides; the only possible surviving cell is the intersection of the larger side of every cut.

Put m equally spaced midpoints on each side and let L_m be the list of N=6m^2 chord types. For a subset S of types let A(S) be the largest area of their arrangement, with A(empty)=1; it is rational by exact polygon clipping and the shoelace formula. For rational a define

    T_(n,m)(a) = N^(-n) sum_{S subset L_m, |S|<=n}
                   |S|! Stirling2(n,|S|) 1{A(S)>=a}.

The coefficient counts onto assignments of the n independent draws to the distinct-type set S. This is the exact discrete probability.

Midpoint quadrature of an interval indicator in [0,1] differs from its integral by at most 1/m, including choices of open/closed endpoint at a midpoint (each endpoint rounding costs at most 1/(2m)). Replace the 2n continuous endpoint coordinates by midpoint-grid coordinates one at a time, conditioning on the others, and telescope. The two-interval section theorem gives the uniform bound

    |P(M_n>=a)-T_(n,m)(a)| <= 2n/m        (D1)

for every a in [0,1]. No distribution continuity or anti-concentration is used. In particular P(M_n>=1/2) is the exact absolutely convergent dyadic rational series T_(n,1)(1/2)+sum_{k>=0}(T_(n,2^(k+1))(1/2)-T_(n,2^k)(1/2)), with (D1) as explicit truncation error and absolute successive differences <=3n/2^k. This is an algorithmic formula, not an elementary closed form or an efficient algorithm.

For n=2, conditional on both cuts joining the same corner's adjacent sides, survival at half area is certain (both larger sides contain the other three corners' triangle). Conditional on cuts joining opposite corners' adjacent sides, their smaller triangular caps are disjoint up to boundaries, the remaining intersection is convex, and survival is equivalent to UV+U'V'<=1 for four iid uniform variables. Its probability is 7/4-pi^2/12, from integrating (-log x)(1-x)(1-log(1-x)) over [0,1]; the first term integrates to 3/4, the second is half of integral log x log(1-x)=2-pi^2/6. Other side-pair configurations are not included in this conditional calculation.

## 2. Absolute continuity and local density

For n>=1, 0<a<1 and 0<e<=min(a,1-a)/2,

    P(|M_n-a|<=e) <= min(1,512 n^3 e/[a^3(1-a)^2]).       (D2)

Proof. Let K be a cell of area b in the band and let L be the total length of its edges in the interior of Q. For independent uniform U,V in Q their membership indicators differ with probability 2b(1-b)>=a(1-a)/2. The horizontal-then-vertical path U -> (V_x,U_y) -> V must cross an internal edge whenever these indicators differ. The crossing probability is bounded by the sum of vertical and horizontal projection lengths of those edges, <=sqrt(2)L. Thus L>=a(1-a)/(2sqrt(2)). Each of at most n distinct cut lines contributes at most one segment by convexity, so some segment has length l>=a(1-a)/(2sqrt(2)n).

The angular velocity when varying endpoint P at unit speed around its partner R is dist(R,side(P))/|P-R|^2 in absolute value. For opposite sides this is >=1/2. For adjacent sides the larger of the two numerator distances (the two legs of the endpoint right triangle) is >=|P-R|/sqrt(2); since |P-R|<=sqrt(2), at least one endpoint velocity is >=1/2. Hold all other parameters fixed. The area derivative of the appropriate child of a fixed parent C is the angular velocity times the integral of distance to the pivot along the active cut segment. This follows by the first-order wedge sweep: normal displacement at distance d is d times angular increment to first order, with moving endpoints contributing only second-order area. The segment is on one ray from the pivot, hence its distance integral is >=l^2/2. Therefore for at least one endpoint the derivative magnitude is >=d0=a^2(1-a)^2/(32n^2). This formula holds away from the finite parameters at which the rotating line passes another vertex of a fixed parent polygon or lies along an edge; the pivot itself contributes zero displacement. Simultaneous genericity follows by Fubini. Child areas are globally Lipschitz (a disagreement triangle has area <=half the endpoint displacement), monotone and absolutely continuous.

Condition on all coordinates but one endpoint and the side choices. At most 2/a parents have area >=a/2, the only possible parents of band children. For either of their child-area functions, the parameter measure where the area lies in the band and derivative magnitude >=d0 is <=2e/d0 by monotonicity and the fundamental theorem of calculus. Union over two children, <=2/a parents and 2n endpoints proves (D2). For n>=1, M_n belongs to (0,1) almost surely. Interval estimate (D2) on every compact subinterval implies absolute continuity there by covering null sets with intervals, and countable exhaustion gives absolute continuity on (0,1). In particular > and >= at 1/2 have identical probability.

## 3. Lipschitz variational base and exact approximation

For 0<a<1 define c(a)=max{p(K): K compact convex in Q, |K|>=a}, with p(K) the one-line probability of missing the interior of K. Compactness in Hausdorff distance, continuity of area and continuity of p on positive-area bodies give attainment. For p-continuity, the two supporting offsets for any slope form a null set under the absolutely continuous line law; other intersections/separations persist in the Hausdorff limit. Contraction reduces area to a without decreasing p. A centered square of area a leaves a positive-measure set of small corner cuts, so c(a)>0; the robust separation estimate in [the quantitative extreme manuscript](quantitative-extremes-agent102.md) gives c(a)<1 uniformly over admissible bodies.

We show a local one-sided Lipschitz bound, including boundary-touching bodies. For a half slope chart 0<s<=1, a one-sided support gap g measured from the appropriate square corner in unnormalized slope/offset coordinates belongs to [0,1+s]. The one-sided miss integrand before the common 1/6 factor is

    G_s(g)=g^2/(2s^2) for 0<=g<=s,
           1/2+g-s   for s<=g<=1,

with the remaining opposite corner piece for g>1; everywhere its a.e. derivative is <=1/s. This follows by integrating the exact slope density of the companion manuscript. There are eight one-sided half-charts, two coordinate charts, two slope signs, and two sides.

For |K|=b>=a/2 and 0<=lambda<=1/2 set K_lambda=(1-lambda)K+lambda Q, which contains K, lies in Q, and has gaps (1-lambda)g. For s<a/2 we must have g<=1, else K is inside the far corner triangle of area s/2<a/4. For g<=1 the change G_s(g)-G_s((1-lambda)g)<=3lambda: if both arguments are in the quadratic piece use 1-(1-lambda)^2<=2lambda; in the linear piece use lambda*g<=lambda; if straddling s the linear part costs <=lambda and the quadratic part <=lambda*g/s<=lambda/(1-lambda)<=2lambda. For s>=a/2 the derivative bound and g<=2 give <=4lambda/a. Summing and integrating eight half-charts yields

    0<=p(K)-p(K_lambda)<=6lambda/a.      (D3)

For b<a, choose lambda=(sqrt(a)-sqrt(b))/(1-sqrt(b)), so |K_lambda|>=a by Brunn-Minkowski. For b close enough to a this lambda<=1/2 and lambda<=(a-b)/(sqrt(a)(1-sqrt(a))). Thus

    0<=c(a-u)-c(a)<=L(a)u,
    L(a)=6/[a^(3/2)(1-sqrt(a))]          (D4)

for sufficiently small u>=0 (e.g. u<=min(a/2,sqrt(a)(1-sqrt(a))/2)).

For rational a, enumerate the convex hulls H of subsets of the (m+1)^2 lattice points of Q of mesh 1/m, retaining area >=a-24/m. Any K of area >=a has inradius >=|K|/(6sqrt(2)): use a diameter segment of length l and a point of height >=|K|/(2l), then its inscribed triangle has area >=|K|/4 and perimeter <=3l. Contract about a disk center by ratio 1-tau, tau=sqrt(2)/(m r_in)<=12/(m|K|); for m>=24/a the contracted body lies in the hull H of lattice points of K, because every contracted point has distance >=sqrt(2)/m to the complement of K and its containing grid square has four vertices in K. The area loss is <=2tau|K|<=24/m. Thus the maximum of p(H) over retained hulls is between c(a) and c(a-24/m). Each p(H) can be approximated by the exact rational fraction of the 6m^2 midpoint chords missing its interior, with error <=2/m: in either endpoint coordinate the miss event is a union of two end intervals by nested halfplanes, exactly as in Section 1. Let c_m(a) be the maximum of these rational fractions. For sufficiently large m,

    c(a)-2/m <= c_m(a) <= c(a)+(24L(a)+2)/m.       (D5)

All computations are rational except the explicit constants, which can be bounded upward by rationals. This is a certified convergent finite approximation, with no claimed polynomial complexity or assumed square symmetry.

## 4. Quantitative sharp exponential rate

For every fixed 0<a<1 and large n,

    c(a)^n <= P(M_n>=a)
           <= c(a)^n exp(C_a n^(1/3)(log n)^(2/3)).       (D6)

The lower bound uses an attaining K: if all lines miss its interior it lies in one closed cell. For the upper bound use the perimeter template estimate in the companion manuscript with r=1, diameter <=sqrt(2), and area threshold a. Contract a candidate cell slightly about its inscribed disk center, mark O(eps^-1/2) equally spaced perimeter points, and round them inward to mesh eps. The cap-area identity (loss <=pi P^2/(2m^2) for m equally spaced perimeter markers, obtained by bounding each arc's determinant sum by its total turning times squared arc length/4) plus rounding yields a convex hull H inside the cell of area >=a-C_a eps. There are at most exp(C_a eps^-1/2 log(1/eps)) such templates globally, including anchor choices. If M_n>=a some retained H is unhit; hence by (D4),

    P(M_n>=a) <= exp(C_a eps^-1/2 log(1/eps)) [c(a)+C_a eps]^n.

Take eps=(log n/n)^(2/3), use c(a)>0, and take logarithms. This proves (D6), including the exact nth-root limit and an O_a((log n/n)^(2/3)) bound on its logarithmic convergence. The old variational reduction alone did not identify this quantitative envelope. An exact polynomial prefactor or optimal shape is not claimed.

## Open frontier

Determine the global maximizing half-area body, including whether it must be centered or invariant under D4. Existing numerical parabolic/corner-arc constructions and necessary Euler conditions are not global proofs. The exact support-gap representation above provides a route to analytic upper bounds or certified extremizers. The finite rational series answers the threshold probability in an algorithmic sense only; it is not an elementary closed-form expression. Independent proof review and external novelty comparison remain necessary before any original-problem count.
