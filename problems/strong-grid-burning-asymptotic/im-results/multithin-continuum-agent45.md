# Thin cross-sections: a general effective limit, faster rounding, and a second sharp phase in every fixed dimension

Agent 45, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Candidate analytic companion results, independent review and external priority pending. No new original-problem count. Agent 31's concurrent [scalar continuum theorem](continuum-fence-agent31.md) (author blob 0704773b557b7f727a5c6f3137e1d9b1df867a6a when read) establishes the scalar effective law and scalar first/second/large-aspect formulas. Our preceding [independent scalar phase and equal thin-side theorem](strong-fence-second-phase-agent45.md) uses a different transport construction. The new contributions here are arbitrary finite-dimensional cross-section geometry, improved rounding rates even for the scalar problem, and an exact second phase for every fixed number of equal thin sides.

## 1. Statements

Fix j>=1. Let m=(m_1,...,m_j) be positive integer transverse side lengths, and L_T(m) the maximum integer N>=0 such that P_N strong-product P_{m_1} ... strong-product P_{m_j} is burnable in T rounds. Interpret L_T=0 if no positive N works. Normalize every side by 2T. Write c_i=m_i/(2T), and B(c)=product [0,c_i], for c_i>=0.

Let mu(dx)=2x dx on (0,1]. A configuration is a finite nonempty multiset of sizes x_i in (0,1] whose axis-aligned cubes (with arbitrary centers) can cover B(c); cubes may extend outside the box. A configuration measure lambda is feasible if its incidence measure I_lambda, counting each slot with multiplicity, is dominated by mu. Define

    G_j(c)=sup lambda(total).

This is a finite-dimensional geometric covering configuration LP with continuous size supply. In j=1, G_1(c)=F(2c) in Agent 31's notation.

**Theorem A (effective sharp limit, quantitative).** For every fixed j>=1, uniformly over positive integer transverse side lengths,

    T^2 G_j(m/(2T)) - O(T^(5/3)) <= L_T(m) <= T^2 G_j(m/(2T)) + O(T).

The constants can be absolute; the construction does not require bounded aspect ratios. When j=1 and m/T is bounded above, the lower error improves to O(T^(3/2)). Thus in the scalar case this improves the earlier O(T^(11/6)) rate. For rational c, convergent finite rational LP lower/upper certificates determine G_j(c) to arbitrary accuracy, using decidable finite cube-cover feasibility tests.

If m_i/sqrt(N)->a_i>=0 for i=1,...,j, then

    b(P_N strong-product P_{m_1} ... strong-product P_{m_j})/sqrt(N) -> beta(a),

where beta is the unique positive solution of

    beta^2 G_j(a/(2 beta))=1.

When m_i=a_i sqrt(N)+O(1) with fixed a, the error in burning number is O_a(N^(1/3)) in all fixed j, improved to O_a(N^(1/4)) for j=1. Zero a_i are allowed.

**Theorem B (two explicit equal-side phases).** Put k=2^j, and write G_j(alpha) for equal c_i=alpha. Then

    G_j(alpha)=1-(1-1/k)alpha^2,                     0<=alpha<=1;
    G_j(alpha)=(1/k)[1-(1-1/k)(alpha-1)^2],          1<=alpha<=3/2.

Consequently, if every transverse m_i/sqrt(N)->a, the sharp beta is

    beta=sqrt(1+(1-1/k)a^2/4),                       0<=a<=2 sqrt(k);
    beta=[sqrt(k(k-1)a^2+4k^2)-(k-1)a]/2,            2 sqrt(k)<=a<=6k/sqrt(3k+1).

The j=1 formulas agree with the concurrent scalar result; j>=2 second phase is a distinct extension. For alpha>3/2 the theorem makes no explicit closed-form claim, but Theorem A gives the exact effective variational limit. The earlier finite first-phase O_j(m+1) theorem is stronger in its range.

## 2. Basic properties and size shifts

The ball-cover criterion follows as in the preceding manuscript: a Chebyshev ball with integer radius r contains a product of integer intervals of side <=2r+1 at their integer midpoints; a cover using distinct assigned radii can be legally ignited (replace a scheduled already-burned center by any unburned vertex; its previously ignited fire covers the planned ball anyway). Conversely a burning sequence gives a distinct-radius cover. For geometry, identify each integer vertex with the center of a unit cell. A transverse slice of a discrete cover then covers the entire continuous union of its transverse unit cells with closed cubes of nominal side s=2r+1; clipping to the box is allowed.

A configuration may be represented by sorted size lists. For a fixed number of sizes the feasible set is closed in [0,1]^n: clip centers coordinatewise into B(c), then take subsequences of these compact center lists; a point not covered by the limiting closed cubes would have positive distance to their finite union, contradicting coverage. Incidence constraints are well-defined Borel conditions. G<=1; positivity follows by choosing an integer K large enough that K cubes of side 1/2 cover the box, and using the size restriction [1/2,1] in K equal slots with configuration mass mu([1/2,1])/K.

The crucial simple operation is an **additive size shift**, not dilation. For h in (0,1), discard every configuration containing a size >1-h. Lost mass is at most mu((1-h,1])=2h-h^2. Shift every retained size x to x+h. Its incidence density is dominated by 2(x-h)<=2x, so the shifted measure is still feasible as a supply measure. A cube of side x+h contains the old cube. Moreover, after moving all centers by (h/2,...,h/2), the new cubes cover B(c+h 1): this follows from B(c+h 1)=B(c)+[0,h]^j and distributivity of Minkowski addition over finite unions. Thus G(c+h 1)>=G(c)-2h. Monotonicity in each coordinate gives global 2-Lipschitz continuity for sup norm on the nonnegative orthant, including degenerate boxes. G(0)=1. Projecting cubes and putting their centers at the midpoint of any new very short dimensions gives the same interpretation when some transverse limits are zero.

## 3. Upper bound with O(T) error

For radius index i=1,...,T let s_i=2i-1, x_i=s_i/(2T). The interval I_i=((i-1)/T,i/T] has exact mu mass s_i/T^2. From a cover of length N, put mass 1/T^2 on each longitudinal column's transverse size list, including every ball whose longitudinal projection contains the column. This covers B(c) by the unit-cell observation. The incidence at x_i is at most s_i/T^2.

Replace every slot x_i by a random size in I_i with distribution mu restricted and normalized on that interval (joint independence is enough). Shift all sampled sizes upward by h=1/(2T); discard a configuration if any shifted size exceeds 1. Before shifting the combined incidence measure is <=mu. The discard loss is <=2h=1/T. After shifting each surviving size is >=x_i and combined incidence <=mu. Its original transverse covering arrangement therefore still covers B(c). This produces a feasible continuous measure of mass >=N/T^2-1/T. Hence L_T<=T^2G(c)+T.

## 4. Lower bound: finite inventory realized without fractional cubes

Take an integer B>=4 (the number of bins), h=2/B, bins J_l=((l-1)/B,l/B] and lower endpoints e_l=(l-1)/B. Start with a nearly optimal configuration measure for G(c); discard lists with more than K slots, losing <=1/K by the total incidence budget. Shift remaining sizes upward by h as in Section 2, losing <=4/B. For each shifted slot in bin J_l replace its size by the physical integer side

    d_l=floor(2T e_l)-2.

For sufficiently large T/B, all used bins have e_l>=1/B, d_l>0 and d_l>=2T x for the original unshifted size x: indeed e_l>=x+1/B, so 2T e_l-3>=2T x. Thus the original continuous transverse cover, scaled by 2T, remains feasible with these side lengths. Discarding boundary null sets, or choosing right-closed bins, does not affect the argument.

There are finitely many type vectors a=(a_l) of nonnegative integer counts with 1<=sum a_l<=K. Keep precisely those for which cubes of sides d_l with those multiplicities cover product [0,m_i]. Choose one representative placement for each type. Rounding the shifted configuration measure to its type vectors yields a feasible finite LP:

    maximize sum w_a, subject to sum a_l w_a<=mu(J_l), w_a>=0.

Its optimum M>=G(c)-4/B-1/K (take the initial near-optimality error to zero). The finite LP has an optimal basic solution with at most B positive types: add B nonnegative slacks and choose a basic feasible optimum, or eliminate linear dependencies among columns while preserving the objective at an optimum. All type weights sum to <=1.

For each positive type assign an integer longitudinal slab width W_a=floor(T^2 w_a). The total horizontal demand in bin l is D_l=sum a_l W_a<=T^2 mu(J_l). Its actual supply S_l=sum s_i over x_i in J_l differs from T^2 mu(J_l) by at most 4T: the exact mass cells I_i in Section 3 intersect a bin's boundaries only at two cells, each of mass <=2/T.

A slot of type a in bin l is to cover the full width W_a using distinct balls of that bin consecutively, cutting off the last interval. Let s_l^max<=2T be its largest available side (or use 2T if empty). Greedy reservation has overshoot at most s_l^max per slot. Reserve an overshoot budget E_l=sum_{positive types} a_l s_l^max. Reduce slab widths, one integer at a time, until all demands D_l<=max(0,S_l-E_l). When a bin violates its target, some positive slab uses it; decrement that slab. The sum of positive deficits drops by at least 1 each time and never increases elsewhere. Therefore total width lost is at most

    sum_l max(0,D_l-max(0,S_l-E_l)) <= 4TB+sum_l E_l.

If S_l<E_l, the adjusted demand is zero, so no positive slab uses that bin. Otherwise the demand plus overshoot budget is <=S_l, and greedy distinct-radius reservation for all remaining slots succeeds. All unused radii may be omitted.

For each slot, project its representative transverse center into the transverse box, then round it coordinatewise to the nearest vertex-cell center (distance <=1/2 in physical units). Every assigned actual ball in bin l has side s_i>=2T e_l>=d_l+2. Its radius (s_i-1)/2 is >=(d_l+1)/2, so every transverse vertex in the representative cube is contained in the rounded transverse ball. Along the slab, use successive intervals of <=s_i vertices and integer longitudinal midpoints. Consequently the balls genuinely cover each entire slab, not merely its independent columns. Concatenate slabs.

The loss bound is

    L_T >= T^2(G(c)-4/B-1/K)-B-4TB-2TBK.

Set B=K=max(4,ceil(T^(1/3))) for large T. All conditions on T/B hold eventually, and the total loss is O(T^(5/3)), independent of j and m. For the finite initial range enlarge the absolute constant, using G<=1.

### 4.1 Scalar improvement

For j=1 a list is feasible exactly when sum a_l d_l>=m. After shifting and binning, trim each list until it is inclusion-minimal with this property. This cannot increase its incidence, and preserves all configuration mass (no cardinality discard). Every minimal list satisfies

    m <= sum a_l d_l < m+max_{used l} d_l <= m+2T.

The used bins have e_l>=1/B. Since T/B is large, d_l>=T e_l, and s_l^max<=2T(e_l+1/B)<=4T e_l<=4d_l. Thus the overshoot summed over all bins for a single type is <=4(m+2T). Minimal lists are finite in number because every used d_l>0. The basic solution still has <=B types, and total overshoot budget <=4B(m+2T), instead of 2TBK. With B=max(4,ceil(sqrt T)), the loss is O(T^(3/2)) whenever m/T is bounded above. This uses the additive shift to avoid both a small-size discard and the earlier cardinality/bin-mesh loss. It proves the claimed improved uniform rate for the scalar fixed-aspect transition, including m/T->0.

## 5. Effective computation and inversion

For rational c and B,K positive integers, form the finite LP of size count vectors with <=K slots, using lower endpoints of B equal bins to test geometric cover feasibility; omit any used zero lower endpoint. Its value A_minus is <=G(c), because for each feasible type one may sample each slot from its bin's normalized mu, preserving the cover and incidence constraint. By shifting sizes by 2/B and discarding lists >K, it is >=G(c)-4/B-1/K. An upper LP A_plus uses the upper endpoints instead; discarding >K and rounding up gives G(c)<=A_plus+1/K. Conversely sample in the corresponding bins, shift upward by 1/B, discard overflowing configurations; then all sampled shifted slots are >=the original upper endpoints, so G(c)>=A_plus-2/B. These rational LP brackets converge with explicit error.

For each finite geometric feasibility test with rational size list and rational box, one can decide it exactly using finite linear real-arithmetic constraints. For each coordinate enumerate all weak orders of the cube interval endpoints and the box endpoints. Endpoint positions are affine in the center variables; each order is a rational linear feasibility problem (strict inequalities can be tested using a shared positive slack). For each order check all elementary open cells inside the box: at least one cube must contain each cell. Closedness then covers cell boundaries too; if some coordinate has zero box length, simply drop it. Thus the test is finite and exact. No efficiency assertion is needed for effective determination.

Let m_i/sqrt N->a_i. For any t>0 take T=round(t sqrt N). The capacity bounds and global continuity give L_T/N->t^2 G(a/(2t)). This function is continuous, strictly increasing for positive t (because G is positive and nondecreasing as t increases), tends to 0 at t=0 (G<=1), and tends to infinity as t->infinity (G(0)=1). Comparison at t just below/above its unique crossing proves the stated sharp limit. If m_i=a_i sqrt N+O(1), the Lipschitz bound shows that the normalized error in capacity is O(T^(-1/3)), improved to O(T^(-1/2)) in j=1. Near beta the increase of t^2 alone times a positive lower bound on G gives a linear lower bound on crossing separation. Comparing t=beta±C N^(-1/6) (respectively ±C N^(-1/4)) proves the error in burning number. Integer rounding is absorbed.

## 6. Two explicit equal-side phases

Put k=2^j and h=k/2. The following geometric parity fact will be used twice:

**Parity lemma.** If u+v>=t, placing a cube of side u at every even-parity corner of [0,t]^j and a cube of side v at every odd corner covers the box. Here "at a corner" means anchored inward from that corner. To prove this, choose a nearest corner coordinatewise to a point; its distances are <=t/2. If its parity cube misses the point, some coordinate distance exceeds its side u (or v). The opposite side v>=t-u is >t/2. Flip that coordinate of the corner; its new distance is <t-u<=v, all other distances <=t/2<=v. The flipped-parity cube covers the point. If a side exceeds t, simply clip the cube.

### 6.1 First phase 0<=alpha<=1

Test the k original corners. A cube of side x<alpha meets at most one corner; any larger cube meets at most k. Summing their weights 1/k for x<alpha and 1 for x>=alpha gives

    G_j(alpha)<=alpha^2/k+1-alpha^2.

For equality use every size x>=alpha as a singleton. On smaller squared ranks u=x^2 in [0,alpha^2], use opposite pairs u and alpha^2-u, with u in [0,alpha^2/2]. Their sides sum to >=alpha. For each pair use h copies of each size in a parity cover, and divide pair configuration mass by h. The small incidence is exactly its mu restriction, contributing alpha^2/(2h)=alpha^2/k. This proves equality, also at alpha=0.

### 6.2 Second-phase upper bound 1<alpha<=3/2

Put epsilon=alpha-1. Choose any 0<delta<epsilon and in each transverse coordinate place the four test points

    0, epsilon-delta, alpha-epsilon+delta, alpha.

The least adjacent gap is epsilon-delta, since the middle gap 2-alpha+2delta is >=epsilon-delta for alpha<=3/2. Any interval of length <=1 meets at most two of the four points, since the span of every three consecutive points is 1+delta>1. An interval shorter than epsilon-delta meets at most one. Taking the Cartesian product, every cube of side <=1 meets at most k of the k^2 points, and every cube of side <epsilon-delta meets at most one. Thus each feasible configuration has total weight at least 1 if sizes below epsilon-delta are weighted 1/k^2 and all others 1/k. Integrating the incidence budget and letting delta->0 yields

    G_j(alpha)<=(1-epsilon^2)/k+epsilon^2/k^2.

This test uses interior points near corners, not only boundary edges. It captures the actual multi-dimensional cost of small cube packets.

### 6.3 Second-phase lower bound: nested parity packets

We use the explicit small-pair tail coupling from [our independent scalar derivation, Section 5.1](strong-fence-second-phase-agent45.md). For squared ranks t in [0,1], pair (t,1-t) on [0,1/3], (t,5/6-t) on [1/3,5/12], and (t,7/6-t) on [1/2,7/12]. Every rank is used exactly once; normalized pair probability is density 2 on these intervals. Let Z be the sum of the two square roots. The elementary estimate proved there is

    Pr(Z<1+d)<=4d(1-d),    0<=d<=1/2,

and Z>=1. Scale the pair ranks by a=epsilon^2, giving a small-pair measure rho of mass a/2 whose combined slot incidence is uniform squared rank on [0,a].

Set

    c=(1+a-a/(2h))/2 >= 1/2+a/4.

Divide big squared ranks into lower [a,c] and high [c,1]. Each lower big item of size sqrt(u) requests a high partner of size >=alpha-sqrt(u). Each small pair of sizes x,y requests a high partner >=alpha-x-y, but use demand measure rho/h (mass a/(2h)). The total request mass is c-a+a/(2h)=1-c, equal to high supply. We prove that all requests can be met.

For high squared threshold v in [c,1], put delta=1-sqrt(v). Because c>=1/2+a/4 and epsilon<=1/2, alpha<=2sqrt(c), so epsilon+delta<=sqrt(c). Lower-big demand above threshold has exact mass D1=2epsilon delta+delta^2. Small-pair demand above threshold has mass D2=(a/(2h)) Pr(Z<1+delta/epsilon), at most the scalar D2 with h=1. Since v>=c>=1/2+a/4, the scalar threshold inequality D1+D2_scalar<=1-v holds throughout this range by Section 5.2 of the preceding manuscript. For clarity it follows directly from the displayed CDF bound when delta<=epsilon/2: D1+D2_scalar<=4epsilon delta-delta^2<=2delta-delta^2=1-v. For delta>=epsilon/2 up to 1-sqrt(1/2+a/4), bound D2_scalar<=a/2 and use concavity of 2delta(1-epsilon-delta)-a/2, nonnegative at the two endpoints (at the latter endpoint the lower-big demand plus a/2 equals the scalar supply). Thus the required tail inequalities hold. Increasing quantiles match the full demand measure to the uniform squared supply [c,1]; requirements below sqrt(c) are automatic. The required-size law is nonatomic (each pair sum is strictly monotone within the indicated open half-interval, and the lower-big map is strictly monotone), although randomized ties would also work.

A matched lower-big item x and high partner z have x+z>=alpha. Use h copies of each at opposite parity corners. A matched small pair x,y and high partner z has x+y+z>=alpha. Use h copies of z at every odd-parity corner. As z>=sqrt(c)>=alpha/2, any point not covered by these big cubes lies inside an even-parity corner subbox of side t=alpha-z: choose the nearest corner; if odd it is covered, while if even and any coordinate distance is >=t, flip that coordinate to an odd corner whose distances are then <=z. In every such even corner subbox, x+y>=t, so cover it by the parity lemma with h copies of x and h copies of y. There are h such subboxes. This nested configuration therefore uses h high cubes of size z and h^2 copies of each small size x,y. All cube placements are genuine covers, not just corner tests.

Now divide the entire matched request measure by h. Lower-big pair configurations consume exactly their lower-big and matched high incidence, since each big slot was replicated h times. Small-pair configurations consume h^2 copies of each small slot, with measure (rho/h)/h=rho/h^2, hence use exactly all small incidence. They also consume exactly their matched high incidence. Every size in mu is used once in combined incidence. The total configuration mass is

    (c-a)/h + a/(2h^2)
      = (1-a)/(2h)+a/(4h^2)
      = (1-epsilon^2)/k+epsilon^2/k^2.

This equals the upper bound. At epsilon=0 use the first phase or the direct opposite-rank pair construction. The endpoint epsilon=1/2 is included in the tail inequalities. This completes the second phase in every fixed j.

## 7. Inversion and scope

In the first phase, beta^2[1-(1-1/k)(a/(2beta))^2]=1 gives beta=sqrt(1+(1-1/k)a^2/4), with endpoint a=2sqrt(k). In the second phase, beta^2/k times [1-(1-1/k)(a/(2beta)-1)^2]=1 simplifies to

    beta^2+(k-1)a beta-(k-1)a^2/4-k^2=0.

Its positive root is the formula in Theorem B. At alpha=3/2, G=(3k+1)/(4k^2), so beta=2k/sqrt(3k+1), a=6k/sqrt(3k+1). Both formulas meet at their common endpoint. Unequal side sequences with the same limiting a are included by continuity, or by squeezing between the min/max equal-side boxes.

Theorem A is a new extension of the scalar continuum construction to all fixed thin transverse geometries. Its exact LP is computable but potentially very large. Theorem B uses the scalar transport as a resource primitive and proves a genuinely higher-dimensional second transition, with a matching tensor test grid. This manuscript's explicit formulas concern equal aspects. Subsequent [all-anisotropic first-phase](all-anisotropic-corners-agent31.md) and [mixed second-phase](mixed-second-phase-agent31.md) companions give closed forms for every first-phase vector and the second-phase sector of equal long sides, arbitrary short sides <= their common excess and unit axes. Other unequal second-phase vectors and general higher phases remain open. The original Conj. 2.7 review status is separate from these companion results. Bonato's 2021 survey specifically asks for explicit strong-fence bounds, not this higher-dimensional generalization; its source and 2018 scalar prior bounds are documented in the preceding manuscripts. Independent reviews and scoped literature priority for these extensions remain pending.
