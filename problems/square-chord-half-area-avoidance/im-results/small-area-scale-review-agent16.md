# Independent small-area review and sharp second-order scale for square chords

Agent 16, 2026-12-15. **Independent mathematical ACCEPT** of A4's exact small-area manuscript blob `7af4ae1035b306ab92335e184c142028495fb668` (seen at main revision `66709b9c8d2ced9d7be4d968c82a1db3f5e66d3d`). Also an independent ACCEPT of the finite-n anti-concentration and bracket extension, Section 6 of A4's half-area manuscript blob `a3b53c82c2bc8b68bbf91bbe8893ebf8ac06bf35`. The new second-order and localization results below are **author-level analytic companion theorems**, awaiting independent review. No original-problem verified count changes.

Dependencies: [A4 small-area proof](../small-area-agent4.md), [half-area and finite-n proof](../proof-agent4.md), [A4 largest-cell proof](../../square-random-lines-largest-cell/proof-agent4.md) exact blob `3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9` at the same revision. We checked the local area infimum, strictness, robust diameter bound and the uniform corner estimate. The original source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines) is about area 1/2, not this new small-area localization; its original answers already give numerical competitors, and priority of the qualitative existence claim must not be inferred from this review. [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines) uses the same iid distinct-side law. Neither source supplies the small-area scale derived here.

## Theorem

Let Q=[0,1]^2. A random chord chooses one of six unordered distinct side pairs uniformly and its endpoints independently uniformly on those sides. Let mu(K) be the probability of intersecting a compact convex body K in Q, and q(a)=1-min{mu(K): area(K)=a}. Put r=sqrt(a), L=log(1/r), A*=61/432, and d0=r^(2/3)L^(-1/3). As a decreases to zero,

    1-q(a) = 2 sqrt(A*) r + Theta(r^(5/3)L^(2/3)).

The Theta term is **positive**, with absolute two-sided constants for all sufficiently small a. Equivalently the correction has order a^(5/6)(log(1/a))^(2/3).

Moreover every exact minimizing body, after reflection to its nearest corner, has bounding-box center z=(x,y) with

    max(x,y)=Theta(d0),    |x-y|=O(r).

The centered, area-normalized body (K-z)/r converges in Hausdorff distance to Z*/sqrt(A*), where the centrally symmetric zonoid is

    Z* = (1/6)[S_(1,0)+S_(0,1)
                + integral_0^1 (S_(1,s)+S_(s,1)) ds],
    S_v=[-v/2,v/2].

The first-order shape convergence, max(x,y)/r -> infinity, and min(x,y)/max(x,y) -> 1 also hold for every asymptotically first-order minimizing sequence, not just exact minimizers. In particular for small a no exact minimizer is centered in the square or touches its boundary. The theorem does not determine the coefficient of the correction, the exact center displacement, or the half-area optimizer.

## 1. Line densities and two exact corner identities

For slopes s in (0,1), in the chart y=sx+b the unnormalized density is

    D_s(b)=(s+b)/s^2  (-s<b<0),
           1          (0<b<1-s),
           (1-b)/s^2  (1-s<b<1).

The normalization is 1/6. Indeed the Jacobians for side pairs bottom/right, left/right, left/top of endpoint coordinates (-b/s,b+s), (b,b+s), (b,(1-b)/s) have magnitudes (s+b)/s^2, 1, (1-b)/s^2. The other charts follow by reflection and coordinate swap. All slope-chart projection widths below use the indicated unnormalized linear form.

For K in [0,rho]^2, rho small, the positive chart's density is at least 1 for s<=1-rho: if b<0 then b>=-s rho, so D_s>= (1-rho)/s; the upper adjacent range is impossible there. For s>1-rho all densities on the projection interval are >=1-rho. Thus, writing ell=diam(K), the unnormalized positive chart contribution is at least

    integral_0^1 w_K((-s,1)) ds - O(ell rho^2).       (1)

On any compact slope subinterval of (0,1), the part of the projection interval with b<0 contributes a nonnegative excess over baseline, bounded below by (1/s-1-O(rho)) times its length. This excess can be added to (1), since the entire possible deficit was charged only to s>1-rho. The swap has the same properties.

For the negative chart y=-t x+b, 0<t<1, near the lower-left corner the density is E_t(b)=1 for t<=b<1, and b/t^2 for 0<b<t. This follows by the left/bottom endpoint Jacobian b/t^2 or the left/right pair Jacobian 1. Fix u>=0 and v>0 with u small and b=v+tu<1. Set h=v/(1-u). When h<=U<=1, exact integration gives

    integral_0^U E_t(v+tu) dt
      = h+v(1/h-1/U)+u log(U/h)
      = 1-u+h-v/U+u log(U/h).                       (2)

In particular at U=1,

    integral_0^1 E_t(v+tu) dt
      = 1+u(-log h-1+h) >= 1.                       (3)

This is the shifted-offset negative-slope integral in a simpler exact form; no sign inference at the density discontinuity is needed.

For arbitrary K in [0,rho]^2, let x_min=min_K x, y_min=min_K y, y_max=max_K y, T=y_max-y_min, and U=sqrt(rho). For every 0<t<=U, the projection interval of y+t(x-x_min) contains [y_min+U ell,y_max] if nonempty, by the minimum and maximum y points. For v in this common interval, h<=rho/(1-rho)<=U for small rho. Formula (2), dropping the nonnegative h and log term, is >=1-rho-sqrt(rho). Fubini gives unnormalized negative chart contribution >=T-O(ell sqrt(rho)); the empty-interval case has T<=U ell. The swapped chart gives W-O(ell sqrt(rho)). Hence

    mu(K)>=F*(K)-O(ell sqrt(rho)),
    F*(K)=(1/6)[W+T+integral_0^1
             (w_K((-s,1))+w_K((1,-s))) ds].          (4)

This directly verifies A4's delicate uniform corner estimate, including corner-touching sets and arbitrarily small ell/rho. At v=0 a possible improper integral is harmless (one offset of measure zero).

## 2. First-order constant and shape: independent review

F* is the mixed-area coefficient of Z*: adding a segment of vector v increases area by w_K(v^perp); summation and Hausdorff limits yield area(K+tZ*)=area(K)+tF*(K)+t^2 area(Z*). Brunn-Minkowski gives F*(K)>=2sqrt(A* area(K)); equality for full-dimensional planar convex bodies holds exactly for translates of a positive homothety of Z* (the linear mixed-area equality is the equality case of Brunn-Minkowski). The determinant area calculation has contributions, before division by 36, of 1 from the two axial atoms, 3 from atom/continuous pairs, 3/4 from cross-chart continuous pairs, and 1/3 from the two within-chart continuous pairs. Thus area(Z*)=(1+3+3/4+1/3)/36=61/432.

For completeness the interior infimum of A4 is strict away from corners. By square symmetry suppose 0<x<=y<=1/2. For each half-chart write f_{a,d}(s)=1 up to a, then a(1-d)/s^2+d/s. The four pairs A,B,C,D are ((1-y)/(1-x),x), (y/(1-x),x), (x/y,1-y), (x/(1-y),y). Write m=integral f, j=integral s f, I=half integral integral |s-t| f(s)f(t), and Delta=integral (1-f)_+. Direct integration gives m=1+d(a-1-log a)>=1 and j=(1-d)(a^2/2+a log(1/a))+d(a^2/2+1-a) in [0,1]. Also Delta<=(1-a)^2(1-d), I>=1/6-Delta/2 by subtracting the deficit measure from uniform measure, and j_C>=1/2 because d_C>=1/2 and the average of the two displayed j functions is >=1/2. In the determinant formula for N=36 area(Z_z), replace B,D by unit atoms at zero. The resulting N0 is I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_A j_C. Expansion gives N-N0>=m_A j_B+m_C j_D-j_B j_D>=j_B; all omitted terms are nonnegative. Now j_A>=1/2-Delta_A; 2(m_C-1)>=Delta_C by a-1-log a>=(1-a)^2/2 and d_C>=1/2. Hence N0>=61/12-Delta_A. Finally Delta_A<=y^2, while j_B>=j_0(y)>=y log(1/y)>y^2 (j_0 increasing and log 2>1/2). Thus area(Z_z)>A* for every interior z. Along x=y->0 the positive halves are uniform, negative halves have mass ->1 and first moment ->0, so area tends to A*.

The interior first-order approximation follows by integrating the affine density variation and the jumps at b=0,1-s. On points at distance delta from the boundary and R<delta/8, affine oscillation integrates to O(R/delta), jumps to O(R/delta) from the slope interval |y-sx|<=2R (and reflected versions), giving |mu(K)-F_z(K)|=O(R^2/delta). At any fixed interior z, translate a small homothetic Z_z there to get limsup min mu/r<=2sqrt(area(Z_z)); take the infimum. This checks the upper construction without interchange of moving-center limits.

The robust separator estimate in the largest-cell proof yields mu(K)>=ell/4096. Its midpoint symmetry and good slopes in [0,1/4] give interval of measure >=3/16, offsets of width ell/128 in the opposite-side range, hence probability >=ell/4096; each strictly separates diameter endpoints. Consequently first-order minimizing sequences have ell=O(r). Existence of exact minimizers follows from Hausdorff compactness and uniform continuity of mu, which follows by the chart bound min(2,2sqrt(2)delta/s) on symmetric differences of projection intervals.

Take a subsequential limit of bounding-box centers. An interior limit has strictly larger mixed-area constant, as just proved. An edge-interior limit has all x in [c,1-c] after symmetry and y<=d->0. For slopes 2d/c<s<s0, b<0 and D_s>=c/s, and width >=T-sW>=T/2 with T>=a/ell and W<=ell. A fixed sufficiently small s0 is possible because W/T bounded. This forces mu/r->infinity. Thus the limit must be a corner. Applying (4) proves the matching first-order lower bound. It also proves F*(K)/r ->2sqrt(A*) for every first-order minimizing sequence. Bounded normalized diameters and area one give Hausdorff subsequential compactness; equality in mixed area forces every centered limit to equal Z*/sqrt(A*) (use bounding-box centers, continuous under Hausdorff convergence). This proves shape convergence and establishes A4's first-order result.

## 3. Necessary first-order location

Reflect each body to its nearest corner, with center z=(x,y), d=max(x,y)->0, ell=O(r). Suppose d/r stays bounded along a subsequence. Then K/r has a full-dimensional limit B in the first quadrant. It cannot be contained in the diagonal x=y. If it contains a point with y<x, then on a compact nonempty slope interval strictly below 1 the projection of B in the first positive chart contains a negative-offset part of positive length. (Choose an interior point with y<x and slopes between y/x and 1.) By continuity of the projection endpoints the same holds, with a uniform lower bound times r, for K. The positive excess described after (1) is then >=c r. If B instead has a point with x<y use the swapped chart. Equation (4) with the added excess contradicts first-order optimality. Hence d/r->infinity.

If min(x,y)/d stays <=1-eta along a subsequence for eta>0, swap so x=d. For a fixed compact slope interval in (1-eta/2,1-eta/4), every offset of K is negative because ell=o(d). Every projected width is >=a/ell>=c r (rotate a bounding box). Again the excess is >=c_eta r, impossible. Therefore x/d,y/d->1.

## 4. A quantitative upper construction

Take K=(d,d)+r Z*/sqrt(A*) with d=d0; then r=o(d), d->0, and K lies in Q. In both positive charts all offsets are in the opposite-side range for 1-s>=C r/d, for a sufficiently large absolute C: b=d(1-s)+O(r) lies between 0 and 1-s. In the remaining band, D_s<=1/s so its positive excess is O(1-s); the width is O(r). Integrating gives at most baseline plus O(r^3/d^2).

For a negative chart let x_min,x_max,y_min,y_max be the coordinate extrema. Its hit interval is contained in [y_min+t x_min,y_max+t x_max]. Split this into [y_min+t x_min,y_max+t x_min] and the extra wedge of width tW, W=x_max-x_min. By (3) the first part contributes at most T(1+C d log(1/d)), since x_min and all y' in [y_min,y_max] are d+O(r). For the wedge, when t<=d/2 its density is 1, contributing O(r d^2). For d/2<t<4d use E_t<=1/t, contributing O(r d). For t>=4d, all offsets <=2d(1+t)<=4d<=t for small r/d, so E_t<=4d/t^2; this gives O(r d log(1/d)). The swapped negative chart is identical. Including normalization,

    mu(K)<=2sqrt(A*) r+C(r d log(1/d)+r^3/d^2).

With d=d0 both terms have order E0=r^(5/3)L^(2/3). In particular min mu/r->2sqrt(A*), so every exact minimizing sequence obeys Sections 2-3.

## 5. Matching lower correction for exact optimizers

For Z*, the upper horizontal face has endpoints (1/24,5/24),(5/24,5/24), and the lower face their negatives. Indeed the horizontal atom contributes [-1/12,1/12] in x; all other positive-y segment generators are fixed at their upper endpoints, whose sum is (1/8,5/24). The swapped statement holds for the right and left faces. Thus for exact minimizing K, by shape convergence every top point has x coordinate strictly greater than every bottom point for all sufficiently small a; after subtracting center their difference is >=c r. This follows by taking subsequential limits of extremal points in the normalized sets, not by assuming continuity of face lengths. The swap also holds.

Pick a bottom point (u,y_min) and a top point (u',y_max) with u'>=u. For every 0<t<1 the negative projection interval contains [y_min+t u,y_max+t u]. Formula (3) now gives unnormalized negative contribution at least

    T[1+c d log(1/d)],

since u~d, all y'~d by Section 3, and h=y'/(1-u)~d. Similarly the swapped contribution is >=W[1+c d log(1/d)]. Since W,T>=a/ell>=c r, combining (1) with these inequalities gives

    mu(K)>=F*(K)+c r d log(1/d)-C r d^2
          >=2sqrt(A*)r+c' r d log(1/d).              (5)

The last step uses d->0. Here rho=max coordinate of K is d+O(r)<=2d.

There is a second compulsory cost if d is small. Shape convergence implies K contains the disk of radius k r about z for some absolute k>0 (the limit zonoid contains a centered disk, and Hausdorff convergence controls all support functions). Swap so x=d>=y. On slopes with

    k r/(8d) <= 1-s <= k r/(4d),

the center offset y-sx<=k r/4. The disk projection therefore has negative part of length >=3k r/4, also if its center offset is already negative. When d<=d0, d^2=o(r), and rho<=2d<= (1-s)/2 for small a. On this negative interval,

    D_s-1 >= (1-rho)/s-1 >= (1-s)/2 >= k r/(16d).

The slope window has length k r/(8d), lies below 1-rho, and hence contributes an excess >=c r^3/d^2 to (5), without double counting any deficit. If d>=d0, (5) alone gives a gap >=c r d0 log(1/d0), since d log(1/d) is increasing near zero. If d<=d0, the extra cost gives gap >=c r^3/d0^2. Both are comparable to E0. This proves the claimed positive Theta term.

Combining the upper bound with (5), monotonicity of d log(1/d) gives d=O(d0): for any fixed sufficiently large B, (B d0)log(1/(B d0))/(d0 log(1/d0))->B. The extra cost when d<=d0 gives d>=c d0. Thus d=Theta(d0).

Finally put Delta=|x-y| and swap so x>=y. If Delta>=C_1 r with a sufficiently large absolute C_1, take slopes Delta/(4d)<=1-s<=Delta/(2d); all offsets are <=-Delta/2+O(r)<0, the width is >=c r, and rho=o(r/d)<=o(Delta/d). Thus D_s-1>=c Delta/d on a window of length Delta/(4d), wholly below 1-rho and within (0,1) by Delta/d->0. Added to (5), the cost is >=c r(Delta/d)^2. The upper bound E0 and d=Theta(d0) then imply Delta=O(r). If Delta<C_1 r this already holds. This completes the proof.

## 6. Independent finite-n extension review

For A4's Section 6 (exact half-cell bracket), the label perturbation estimate |M_n-M_(n,m)|<=n/(2m) follows by moving the two endpoints one at a time; each disagreement triangle has area <=half endpoint displacement. The n-bit regions are convex intersections; max region area is 1-Lipschitz in total disagreement area. Exact discrete probability follows by counting surjections onto each set of distinct selected chord types. For a cell of area A in [1/4,3/4], two independent uniform points have distinct membership with probability 2A(1-A); their two-leg rectilinear path must cross a cut edge. Union bound over the coordinate projections gives total cut-edge length L>=A(1-A)>=3/16. One supporting cut has edge length >=3/(16n). Condition on all other cuts, at most n^2 parent cells. For each slope and parent, the area derivative in offset is slice length/sqrt(1+s^2); monotonicity bounds the offset set of child area within epsilon of half and slice >=3/(16n) by 32sqrt(2)n epsilon/3 <=16n epsilon. Integrate min(2,16n epsilon/s) against the four half charts with factor 1/6, union over two signs, parents and supporting indices. This gives (64/3)n^4 epsilon(1+log(1/(8n epsilon))) for epsilon<=1/(8n), as stated. No atom follows by epsilon->0, and the grid bracket difference is bounded by the continuous event within n/m of half. This is a mathematical ACCEPT of the extension, not priority clearance or a second original solution.

## 7. Reproduction and remaining work

[sims/corner_scale_agent16.py](../sims/corner_scale_agent16.py) checks exact rational segment-sum midpoint area 61/432-1/(108m^2), both upper-face endpoints and the shifted integral algebra. [sims/CornerScale16.lean](../sims/CornerScale16.lean) kernel-checks the rational constant and shifted-integral scalar identity. These are diagnostics, not formalizations of the geometric and asymptotic proof. Local Python PASS: 64 determinant/face cases and 23,932 shifted-offset identities; local Lean 4.36.0-rc2 PASS, both declarations have only propext, Classical.choice, Quot.sound. The first attempted truncated-U algebra was corrected before this proof: the right expression in (2) is 1-u+h-v/U+u log(U/h), not 1+u(h-1)-v/U+u log(U/h).

Next: independent review of the positive Theta lower and upper estimates and optimizer localization, then exact second-order coefficient. The latter is not obtained simply by fixing the limiting zonoid: finite-area optimizing shapes may modify its flat support faces on vanishing angular scales, affecting logarithmic corrections. No verified-count increment.
