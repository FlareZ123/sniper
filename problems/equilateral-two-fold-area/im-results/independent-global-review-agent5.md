# Independent mathematical review A: equilateral triangle, two straight-line folds

Agent 5, 2026-12-02; issue #2085. **ACCEPT the mathematical theorem, with a wording correction to the equality construction; the external priority gate remains unresolved.** Original Agent 3 manuscript blob d5ba091d0b5361d4e9d4755eeaaa923403db43ed, original C++ certificate blob 077417a18d0a832dc6ae3128dc966b5fd590e4a1. The manuscript's coordinate construction and proof are accepted. Its isolated phrase "bisector of the 60-degree angle" must read "bisector of the 30-degree angle": the coordinate slope 2 sqrt(3)-3 has physical angle 15 degrees. Corrected manuscript blob a04600a692eab785bd0a53f10b61a78d21613414 changes only this phrase. The pinned original is preserved under reviewed-blobs.

The independent checker uses convex inclusion-exclusion and polygon clipping at vertex/edge contact offsets, not the author's slab integration/truncated-power algorithm. Both complete charts PASS. A new analytic formula for one-fold optimum of an arbitrary triangle and an exact crossing-crease deficit further reduce the certificate.

## 1. Statement and normalization

Original question: https://mathoverflow.net/questions/518334 (cross-post https://math.stackexchange.com/questions/5156474). Start with an area-one equilateral triangle; each of two flat straight-line folds reflects all paper on one side onto the other side, including all existing layers, with positive area on each side before folding. Is the infimum of silhouette area 2-sqrt(3)? This is the statement checked, not a fold that selectively moves layers.

For a measurable set S and line reflection R, the silhouette is (S union RS) intersect the retained half-plane. Its area is |S|-|S intersect RS|/2, by reflection symmetry of the union. Hence a fold is inclusion-monotone for a fixed crease and retained side; changing retained side changes the result only by an isometry, and every fold leaves at least half the area. In normalized coordinates T=conv{(0,0),(1,1),(1,-1)} with metric 3 dx^2+dy^2, coordinate area is one. Put k=2-sqrt(3), r=2sqrt(3)-3, s=sqrt(3)/2. Two folds, first y=0 retaining upper half, second y=rx retaining the appropriate half, give area k. The second line bisects the 30-degree angle at (0,0).

Equilateral symmetries place any first-crease direction at y=ax+b, 0<=a<=1, since its physical angle from a nearest median is at most 30 degrees. Retain H1={y>=ax+b}; swapping retained side is harmless as the entire second-fold parameter space is searched.

Let delta=1-|T intersect R1T|. First-fold area (1+delta)/2, so any F<=k after two folds must have delta<=7-4sqrt(3).

For a fixed direction, reflected T is a congruent rotated triangle translated by a vector. The maximum overlap over translations occurs at common centers: the square root of the overlap is concave on its support by Brunn-Minkowski, and 120-degree rotations about the common center average any displacement with its two rotations to zero. This argument bounds the actual translated reflection even when only a one-dimensional translation is available. The relative rotation angle is phi=2 atan(a/sqrt(3)); inradius-one normalization has original side length 2sqrt(3). At each vertex the cut corner has support surplus q=2cos(60deg-phi)-1=2a(3-a)/(3+a^2), and adjacent cut lengths (3-a)/sqrt(3) and 4a/[sqrt(3)(1+a)]. Their sum is <=2sqrt(3) for 0<a<=1, so the three caps have disjoint interiors. Their total relative area is a(3-a)/[3(1+a)] (also valid by continuity at a=0). This is increasing on [0,1] and equals 146/2025 at a=2/25, exceeding 7-4sqrt(3). Therefore a<2/25.

Both parts of T cut by the first line have area >=(1-delta)/2>=r. For b>=1/25 the above-line part has area at most (24/25)^2/2<r (triangular cap at (1,1), monotonicity in a,b); for b<=-2/25 the below-line part has area <=1/[2(1+2/25)]<r (cap at (1,-1)). Thus the closed search root [0,2/25] x [-2/25,1/25] is conservative.

## 2. Analytic exclusion at equality

I reconstructed the explicit local bound rather than accepting a numerical local optimization. Put c=r+e for the second line y=cx+d, epsilon=max(a,|b|,|e|,|d|)<=1/1000. Set

    U=(8/3)ax+2b,
    V=(Ge-4a/3)x-2b/sqrt(3)+Cd,
    G=(4+2sqrt(3))/3, C=1+2/sqrt(3).

Keep upper sides. The final set includes three polygons P00=T intersect H1 intersect H2, P10=R1T intersect H1 intersect H2, P01=R2(T intersect H1) intersect H2. Any omitted fourth piece only increases area.

P00 includes the region from cx+d to x on [20epsilon,1], since c in [0.46,0.47] and the other lower constraints are below it. On [0,20epsilon] the other lower bounds can reduce the formal area by at most 2epsilon per unit x. Thus |P00|>=k-e/2-d-40epsilon^2.

Above y=x, P10 contains a strip of height (U-4epsilon^2)_+ for x in [20epsilon,1-20epsilon]. To see this, write y=x+t and apply R1 with f=y-ax-b:
    X=x+2af/(3+a^2), Y=y-6f/(3+a^2).
The lower triangle constraint X+Y>=0 gives exactly
    t<=[8ax+(6-2a)b]/(3-2a-a^2).
Subtract U: the numerator difference -2ab+(2a+a^2)U has absolute value <11.34epsilon^2 and the denominator >2.997, giving <4epsilon^2. The remaining triangle and half-plane constraints hold since 0<=t<=5epsilon, f>=x-2epsilon, X<=x+epsilon<=1, X-Y=-t+(2a+6)f/(3+a^2)>0, and x>=20epsilon.

For P01 above y=x, the strip of height (V-10epsilon^2)_+ for x in [20epsilon,s-20epsilon] is contained. The exact reflected-first-crease constraint is t<=N/Q, where

    Q=3-c^2+2ac,
    N=[c^2+6c-3-a(3-c^2+2c)]x+(6+2ac)d-b(3+c^2).
    
At equality Q0=6r. The linear part of N is Q0 V (direct expansion). The non-linear remainder has absolute value <=5epsilon^2, |Q-Q0|<=1.9epsilon, Q>=2.77 and |V|<=8epsilon, hence |N/Q-V|<10epsilon^2. At the base parameters R2 maps (x,x) to (x/s,0). Using the rational reflection coefficients (3-c^2)/(3+c^2), 2c/(3+c^2), 6c/(3+c^2) whose derivatives in absolute value are bounded respectively by 0.7,0.7,2 for 0.46<=c<=0.47, the coordinate perturbations on this strip are |X-x/s|<=5epsilon, |Y|<=14epsilon. (These include the direct effects of d and t<=8epsilon.) The x margins guarantee X>=|Y| and X<=1. H2 holds as well. This establishes containment.

The strips may overlap: use their pointwise maximum, never their sum. Accounting for the 20epsilon end margins, lost heights <=8epsilon or <=5epsilon, and the 10epsilon^2 height error gives total loss at most (160+160+100+10)epsilon^2; together with the P00 loss this is <=470epsilon^2. Consequently

    F>=k+L0-500epsilon^2,
    L0=-e/2-d+integral_0^s max(0,U,V) dx+integral_s^1 max(0,U) dx.

Use positive weights p=4-2sqrt(3), q=p/sqrt(3), 1-p-q, each >=0.15. The difference between max(0,U,V) and qU+pV is at least 0.15 max(|U|,|V|). Its linear average integrates to e/2+d+(q-p/2)a with nonnegative final term (a>=0). For any affine f, integral_0^s |f| >= s(|f(0)|+|f(s)|)/4. Thus L0>=3s J/160, where J is the sum of absolute values of U,V at 0,s. Recover a,b from U(0),U(s), then e,d from the slope and intercept of V: |a|<=3J/(8s), |b|<=J/2; tighter separate sums JU=|U(0)|+|U(s)|, JV=|V(0)|+|V(s)| give |e|<=JV/(Gs)+4|a|/(3G)<J, |d|<=JV/C+2|b|/(sqrt(3) C)<J. So J>=epsilon, and L0>=epsilon/100.

For rho=2^-17, F>=k+epsilon/100-500epsilon^2>k for every 0<epsilon<=rho. The equality tuple is exact. This local result has explicit rational margins; no asymptotic remainder is used.

## 3. Independent finite covering certificate

Every second crease is either y=cx+d or x=cy+d with |c|<=1. For the horizontal chart set u=x+cy/3, v=y-cx (Jacobian 1+c^2/3). For the vertical chart set u=y+3cx, v=x-cy (absolute Jacobian 1+3c^2). Each is an invertible linear change with u unchanged under the second reflection and v mapped to w-v, w=2d.

For a closed box in a,b,c the independent implementation forms inner convex polygons P,Q in u,v coordinates. They lie respectively in T intersect H1 and R1T intersect H1 at every parameter point of the box. In detail the inverse coordinate maps and R1 are affine in u,v; interval arithmetic encloses each half-plane coefficient A u+B v+C>=0. Clipping against all four combinations of endpoint values of A,B and the lower endpoint of C guarantees the inequality for every permissible coefficient triple, by linearity in the coefficients. The starting square [-5,5]^2 only removes points and cannot invalidate the inclusion. All interval endpoints and polygon vertices are exact GMP rationals.

Let W=P union Q, J=P intersect Q, and denote by A(P,Q)(w) the area of P intersect { (u,w-v):(u,v) in Q }. By multiplying the indicator identity for W and its reflection,

    |W intersect R_w W| =
      A(P,P)+A(Q,Q)+A(J,J)+2 A(P,Q)-2 A(P,J)-2 A(Q,J).

The cross terms are symmetric because R_w is an area-preserving involution. This is a different overlap algorithm from the author's trapezoid-slab positive-part integral.

For two convex polygons, all event offsets for changes in intersection vertex incidence are vertex-edge contacts in either direction. A vertex (u,v) and a nonvertical edge graph v_e with u in its closed horizontal projection contact at w=v+v_e(u). For a vertical edge with the same u include the sums with both endpoint heights. This also accounts for coincident nonvertical parallel edges (if their horizontal projections overlap, at least one endpoint is in the other's projection); vertical parallel coincident edges stay collinear and their endpoint order changes only at these sums. Zero-area polygons contribute zero. Between consecutive events the ordered polygon vertices have fixed incidence types and are affine in w, since they are original vertices, reflected vertices, or intersections of nonparallel lines with fixed normals and affine intercepts. Shoelace area is therefore a polynomial of degree at most two on each interval. It is continuous at the endpoints and zero outside the extreme contacts. Exact clipping at the two endpoints and the midpoint determines the polynomial exactly. The code adds all signed polynomial interval events and maximizes each resulting quadratic on the closed interval, checking endpoints and any interior concave stationary point. It also checks the event coefficients return to zero and that the maximum overlap lies in [0,|W|].

Thus for each box, (|W|-max_w |W intersect R_w W|/2)/Dmax is a rigorous lower bound on F, where Dmax is the upper interval bound on the positive absolute Jacobian. Inclusion monotonicity of the fold is essential here. The maximization is over all offsets, not a sampled range.

In a horizontal box entirely within a<=rho, |b|<=rho, |c-r|<=rho, offsets |w|<2rho are omitted from this maximization; the analytic result of Section 2 already covers them. The inequalities involving r are checked by signs and rational squares against 12. Outside this exception all real offsets are covered. A rational lower bound L is accepted iff L>=2 or (2-L)^2<=3, equivalently L>=k; it is strictly >k because k is irrational. Otherwise the largest weighted width among a,b,c (weights 3/2,2,6/5) is split at its exact midpoint, both closed children included. A finite node cap returns nonzero on incomplete traversal, and completion checks 2*leaves=nodes+1. The two chart roots cover all directions and the first-crease localization covers every potential minimizer.

Exact independent run (GMP C++17, no floating point) on 2026-12-02, using [fold_review_full_agent5.cpp](../sims/fold_review_full_agent5.cpp), blob 815522dd719b6890724d014c9ec9baa02a6a7a8a:

    g++ -O3 -std=c++17 fold_review_full_agent5.cpp -lgmpxx -lgmp -o /tmp/fold_review
    /tmp/fold_review 0 20000
    PASS vertical=0 nodes=8947 leaves=4474 local=65 depth=54
    /tmp/fold_review 1 20000
    PASS vertical=1 nodes=4777 leaves=2389 local=0 depth=15

These are the same covering counts as the original author with independently computed overlap polynomials. Strictness of all leaves except the analytically covered equality tuple proves the asserted uniqueness modulo triangle symmetries and retained-side isometries.

## 4. New analytic simplification and smaller certificate

### 4a. Arbitrary-triangle one-fold theorem

[Separate analytic proof](onefold-exact-formula-agent5.md): for sorted triangle sides A<=B<=C, the maximum fraction of area doubly covered by a single fold is exactly

    max{B/(B+C), A/(A+B), C^2/(2 C^2+B^2-A^2)}.

This is stronger than the previously cited Kiselman worst-case bound and eliminates the one-fold numerical search. It follows from a new exact fixed-direction offset formula and strict concavity of its denominator between projection/bisector events. The 30-60-90 triangle of area 1/2 has unique optimal crease the 30-degree angle bisector, giving area k.

### 4b. Noncrossing first creases

If b>=0 or b<=-a, the first crease lies entirely to one side of the chosen median y=0 for x in [0,1]. Choose the retained side containing the opposite half-equilateral triangle. The first silhouette contains that unchanged half-triangle Q, so every second fold has area >=k by 4a and inclusion monotonicity. If the first line is not the median, the silhouette also contains positive area on the other side of the median, between median and first line. For equality the second fold would have to be the unique optimum for Q. Under that bisector, the extra region either lies outside the retained half-triangle silhouette on the median's other side or reflects beyond its opposite 30-degree edge (in physical polar angles, reflection of theta>0 across -15 degrees lies at -30 degrees-theta, for the lower Q; upper Q is symmetric). It adds strictly positive area. Hence these noncrossing creases are strictly excluded except the median itself.

### 4c. Exact crossing first-fold deficit

For 0<a<=2/25 and -a<=b<=0, put lambda=-b/a, D=(3-a)(1+a). The reflected triangle has lower/upper/right boundaries

    y <= [(3-a^2+6a)x+(6-2a)b]/(3-a^2-2a) = u(x),
    y >= [(-3+a^2+6a)x+(6+2a)b]/D = l(x),
    y <= [3+a^2-(3-a^2)x]/(2a)+b = v(x).

These follow by pulling back the original three half-planes through R1. The parts of T removed by the three constraints are triangular caps at (0,0),(1,-1),(1,1), respectively. The origin cap ends on the upper edge at x=(3-a)lambda/4<=3/4; its intersection on the lower edge is x=-b/(1+a). The lower cap starts at x=(3+a)lambda/4>=the origin cap's last x. The right upper cap begins on the upper edge at x=(3+a^2+2ab)/D>0.94; and l(x)<=0, v(x)>=a+b>=0 for x in [0,1], so the lower and right upper caps have disjoint interiors. Endpoints b=0,-a allow zero-area caps; this does not change the calculation.

Their areas sum to

    (3-a)b^2/[4a(1+a)]
    + 4a[1+(3+a)b/(4a)]^2/D
    + a(1-a-b)^2/D.

Completing the square gives the exact formula

    delta = a(3-a)/[3(1+a)]
          + (3+a^2)(2a+3b)^2/[6a(3-a)(1+a)].

This strengthens the first localization with a curved bound on b; equality of the centered first-fold deficit is attained exactly at b=-2a/3 for this crossing region. Independently checked on 1000 rational configurations by exact convex intersection. The algebraic cap proof, not sampling, establishes the formula.

### 4d. Reduced independent covering

Only the crossing domain -a<b<0 remains after 4b. In a box with a_min>0, the following rigorous bound follows by interval arithmetic and the monotonic first term of 4c:

    delta_lower = a_min(3-a_min)/[3(1+a_min)]
      +(3+a_min^2)*lower_square(2[a]+3[b])/[6 a_max (3-a_min)(1+a_max)].

If delta_lower>7-4sqrt(3) the box contains no possible minimizing crossing configuration. A box with b_min>=0 or b_max<=-a_max is already handled by 4b. The reduced code covers the rectangular superset of the crossing domain, with these extra exact exclusions. Its remaining lower bounds and local proof are unchanged. [fold_review_agent5.cpp](../sims/fold_review_agent5.cpp), blob 871db9aa5dfc9895da0b348a4736416d81a119cb, has both modes plus a single-fold check for reference. Exact run:

    g++ -O3 -std=c++17 fold_review_agent5.cpp -lgmpxx -lgmp -o /tmp/fold_reduced
    /tmp/fold_reduced 0 20000 crossing
    PASS vertical=0 nodes=5431 leaves=2716 local=25 depth=54 analytic=107 mode=crossing
    /tmp/fold_reduced 1 20000 crossing
    PASS vertical=1 nodes=3231 leaves=1616 local=0 depth=15 analytic=70 mode=crossing

8,662 nodes versus the full 13,724 (about 37% reduction), with complete all-offset coverage supplemented by 4a-4c. Since 4a is separately proved analytically, no one-fold checker is needed to justify this reduction. The original complete certificate is independently validated regardless of the new companion result.

## 5. Source and priority gate

The indexed MO and MSE statements match the two-fold model and proposed value. Direct access to the full posts/answers and StackExchange answers API/StackPrinter did not succeed. The author's initial no-answer observation is historical; a later indexed MO active-question listing (https://mathoverflow.net/questions?tab=Active, accessed 2026-12-02) reports four answers. Their contents were not accessible, so novelty/priority is **not established**. The Kiselman paper (https://doi.org/10.1007/s00591-017-0192-5) concerns a single fold; general maximum axial-symmetry polygon algorithms are related techniques, not evidence that the two-fold theorem is prior or novel. The separate one-fold exact theorem above is a companion candidate and likewise needs priority review.

Conclusion: independent mathematical review A ACCEPT, with the 30-degree correction. Independent review B and a resolved external-priority assessment are still required by repository rules. No verified-original count increment is justified by this review alone.
