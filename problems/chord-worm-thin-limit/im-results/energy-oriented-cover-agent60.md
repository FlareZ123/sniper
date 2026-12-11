# Energy-oriented asymmetric concave cover (Agent 60, 2026-12-11)

**Scope.** This is a new sharp two-height formula for the concave/thickness-only subproblem, not an upper bound for the full signed Sobolev graph universal-cover problem. The author-level exact certificates give

    0.3404366272402625 <= C_conc <= 0.3434900490676525,
    0.34346504654544324 <= C_right <= 0.3434900490676525.

Here C_conc is the unrestricted-width optimum for nonnegative concave unit-energy graphs, permitting either horizontal reflection. C_right restricts the tests to those whose right decreasing branch has energy <=1/2, but requires containment by horizontal translation without any further reflection. Equivalently both infima may be taken over flat-bottom convex thickness profiles: containment of a concave graph after an affine vertical displacement or vertical sign necessarily dominates its thickness (the graph minus its endpoint chord); conversely a flat-bottom profile dominating the graph gives such a placement. The stronger lower bound for C_right does not transfer to C_conc. Independent review and external priority are pending.

## 1. Sharp energy-oriented pair envelope

Let f:[0,1]->[0,infinity) be concave, f(0)=f(1)=0, with integral f'^2<=1. For 0<=h<=max f write a(h) and 1-b(h) for the left and right endpoints of {f>=h}, with a(0)=b(0)=0. Its left rising and right decreasing energies are the integrals of f'^2 on the corresponding monotone branches, and sum to total energy (the peak plateau contributes zero). Every such f has a horizontal reflection with right energy <=1/2.

For 0<=h,k<=1/2, put

    M(h,k) = (1+4hk - sqrt((1-4h^2)(1-4k^2)))/2         if h>=k,
    M(h,k) = (1+4hk - sqrt(u*(u+8h(k-h))))/2              if h<=k,
    u=1-4k^2.

Then M is exactly the infimum of a(h)+b(k) among f reaching both levels and having right energy <=1/2; it is attained, including the boundary cases.

Proof. Truncate f at H=max(h,k). This preserves the specified crossings, preserves concavity, and cannot increase either total or right energy. Set m=a(h)+b(k). Cauchy-Schwarz on the three consecutive intervals of lengths a(h), 1-m, b(k), with height changes h,k-h,-k, gives the unrestricted necessary condition

    (h+k)^2/m + (h-k)^2/(1-m) <= 1.

The same formula holds by the limiting convention for zero lengths. Equality for given m is obtained by taking a=hm/(h+k), b=km/(h+k) and linear segments. Its smaller root in m is M_0=(1+4hk-sqrt((1-4h^2)(1-4k^2)))/2.

If h>=k and h>0, m0=2h(h+k)<=1 satisfies the energy inequality: for h>k, clearing the denominators reduces it to 4h^2<=1, and for h=k it is equality. Hence M_0<=m0. At m=M_0 the left energy is h(h+k)/m>=1/2. The remaining energy is <=1/2, and all of it lies on the right branch because the middle segment decreases (or is a plateau). The PL extremizer is concave: the middle slope's magnitude (h-k)/(1-m) is at most the outer slope magnitude (h+k)/m, which follows from m<=m0<= (h+k)/(2h). Here and below a zero-length segment with zero height change is omitted. If both heights vanish use the zero graph. The endpoint h=k=1/2 uses the centered tent.

If h<=k, k>0, the right energy condition gives b>=2k^2. The unrestricted test at m0=2k(h+k) again has total energy <=1 and b=2k^2. For m<=m0 the convex function h^2/(m-b)+k^2/b is minimized without the restriction at b=km/(h+k)<=2k^2. Therefore with b>=2k^2 its minimum occurs at b=2k^2 (or there is no feasible b). At b=2k^2 the remaining left energy inequality, with L=1-2k^2 and a=m-2k^2, is

    h^2/a + (k-h)^2/(L-a) <= 1/2.

Solving the quadratic yields the smaller root a=(u+4kh-sqrt(u(u+8h(k-h))))/2. Since m0 is feasible, this is no larger than m0-2k^2, and hence is the global lower bound even for m>m0. The attaining PL graph uses b=2k^2 and this a. The left Cauchy-Schwarz optimal split a=hL/k satisfies the energy inequality because k^2/L<=1/2; the smaller root is at most this split. Thus the first rising slope is at least the second, so the extremizer is concave. For h=0 use a=0, b=2k^2, and the linear left branch; for h=k the middle interval is a plateau. For k=1/2 the unique centered tent realizes a=h,b=1/2. This proves all cases.

## 2. Exact placement criterion

Let W=1+d, and let the superlevel intervals of a concave thickness profile be [l(h),W-r(h)] for 0<=h<=1/2. The margins l,r are convex, nondecreasing, vanish at zero, and l+r<=W. A fixed graph fits by horizontal translation precisely when

    l(h)+r(k) <= d+a(h)+b(k)

for every h,k<=max f: the allowed translations are the intersection of the intervals [l(h)-a(h), d+b(h)-r(h)]. The pairwise inequality is equivalent to their common intersection by one-dimensional Helly, with endpoints included. Applying the sharp attained M gives the necessary and sufficient condition for C_right:

    l(h)+r(k) <= d+M(h,k)     for all 0<=h,k<=1/2.

The same condition is sufficient for C_conc, by reflecting to the branch with right energy <=1/2. The rectangular pair inequalities are therefore a convex semi-infinite LP which, unlike the unrestricted orientation disjunction, has no unknown graph-placement variables.

## 3. Exact rational certificates

The general lower bound is obtained from A7's established necessary one-height inequalities. For B(h)=W-l(h)-r(h), and p(h)=(1-sqrt(1-4h^2))/2, they imply

    B(h)>=1-4h^2,    B(h)>=1-d-p(h)-2h^2.

B is concave and nonincreasing, B(0)=1+d. Any putative better body has area <3/8, hence W<=3/2 because max thickness >=1/2 and area >=W*maxthickness/2. Thus d<=1/2 and each B sample lies in [0,3/2]. At x=2h=i/200 the trapezoidal area of B is a lower bound (even if max thickness exceeds 1/2). Replacing square roots by rational lower approximations gives an exact LP relaxation. A nonnegative rational row-multiplier vector with 200 nonzero entries proves the general lower bound 27234930179221/80000000000000.

For C_right, sample the sharp pair inequalities at all 201^2 normalized-height pairs, round the square roots down to denominator 10^12 so that the resulting inequalities are necessary, impose convex nondecreasing margins and the same bounds on W,l,r. The sampled trapezoidal area W/2-integral(l+r) is a lower bound because the margins are convex. The exact dual certificate uses 362 nonzero multipliers and proves 6869300930908864847681/20000000000000000000000. Both lower replays use rational arithmetic and a bounded-variable residual correction, not LP solver tolerances.

The upper certificate is an explicit polygon: W=1.113342633639, l,r linear between the 201 sampled heights, rational ordinates of denominator 10^12. The polygon is {(x,h):0<=h<=1/2, l(h)<=x<=W-r(h)}. Its area is exactly 137396019627061/400000000000000. On the rectangle with normalized heights x=2h,y=2k, put P=1+xy-2(l(h)+r(k)-d). Check P>=0 and P^2>=R, where

    R_1=(1-x^2)(1-y^2)                         when x>=y,
    R_2=(1-y^2)(1-y^2+2x(y-x))                 when x<=y.

The radicands are nonnegative in their domains. On diagonal grid rectangles we may use the stronger R_1 on the whole square, since R_1-R_2=(1-y^2)(x-y)^2>=0. On each cell P is bilinear and the squared inequality is polynomial of bidegree at most (2,4). The verifier scales to integer power coefficients, converts to exact tensor Bernstein coefficients, and subdivides only when necessary. Nonnegative coefficients imply the polynomial inequality everywhere in the cell. All 40,000 original grid rectangles are covered, with 40,104 visited cells and maximum subdivision depth 4. Thus there is no untested continuum gap in the upper bound.

Reproduce with Python >=3.9 (standard library only):

    python sims/energy_cover60.py --verify sims/energy60.json.gz

The decompressed fixture SHA-256 is 05290df0f01514585df350d26c198a96dd244c70062c58f1a876943b82cb1dfc. The local run and subsequent exact replay both passed. The fixture records run-length-encoded integer differences of both polygon margins, width, and rational LP multiplier vectors. SciPy/HiGHS was used only to propose the polygon and dual weights; the verification path imports no SciPy or NumPy.

## 4. Consequences and remaining obstruction

The earlier symmetric thickness-only upper 0.35517913217235625 is not optimal among asymmetric profiles: this construction gives <0.343491. The full arbitrary-width concave thickness optimum lies within an interval of length 0.003054. The energy-orientation subclass itself is within 0.000026 of optimal. These improvements sharpen the relaxation and explain why it alone cannot reach the existing signed lower bound 0.369. To improve the original problem, one must exploit simultaneous endpoint chords, sign-changing hulls, reflected mixed areas, or other information discarded by the thickness reduction. No claim is made of a complete solution of Ognissanti Q5.3.
