# Penalty-free normalized horizontal-grid LP and a new width exclusion (Agent 14)

**Status (2026-12-12):** rigorous author-level partial theorem, exact rational certificate. If a universal convex cover has area strictly below 37/100, its horizontal width is strictly below 253/200 = 1.265. This improves the previously safe width cap 259/200 at this target. It is not a new unconditional lower bound on C. The remaining lower width bands are being investigated; no unfinished forest is counted as a proof.

## 1. Normalize the actual projection, not the graph shifts

Let K be a universal compact convex body of area A<T=37/100. Translate its horizontal projection to [0,W] and use normalized horizontal coordinate x in [0,1]. Write actual lower and upper vertical boundaries L(x),U(x) (ordinates are not scaled); L is convex and U concave. The graph of positive parabolic interpolation P from graph_pool.py can be anchored with zero affine endpoint addition by an area-preserving shear and vertical translation. Its horizontal shift s_0 is still a variable. Horizontal reflection preserves that symmetric anchor and allows the mandatory central zigzag to be chosen positive first. The negative centered tent is excluded by the exact mixed-area test against P. All graph orientations and their Sobolev energies are checked from rational knots.

Every point of K has |y|<=M=2T, by the area of its triangle with the anchored unit horizontal base. For any placed graph with intrinsic upper/lower hulls u(t),l(t), its horizontal shift s lies in [0,W-1]. Its affine addition is b+Z*x with Z=W*z where z is the endpoint slope. Indeed its intrinsic coordinate is t=W*x-s. Since graph endpoints are in K, |z|<=2M and |b|<=M+2M*(Wmax-1). The anchor has b=Z=0. Thus **every variable appears linearly at fixed normalized x**, including actual W and s. No midpoint translation padding is required.

Use the prior A106 [central-zigzag width theorem](symmetric-width-agent106.md), W<259/200 at A<=T. The A7 trapezoid layer bound B(h)>=1-4h^2 and concavity give, for 0<a<=b<1/2,

    A >= a*(W+1-4a^2)/2 + F(b)-F(a)+(1-4b^2)*(H-b)/2,
    F(h)=h-4h^3/3, H=max(U-L).

Taking a=1/100,b=1/4,W>=1 gives H<=29323/46875. The A7 width-transfer inequality C_1<=A+dH-d^(3/2)/2, d=W-1, and the previous exact C_1>=787/2000 exclude d<=9/200. The derivative of the bounding function is positive there; the rational square-root lower check is in the script. So W>209/200. These are dependencies, not newly proved width-transfer results.

An affine sandwich alpha*x+beta<=L<=U<=alpha*x+beta+H exists by convex separation. The two anchor endpoints yield |alpha|<=WH. The pointwise thickness lower bound used in A7 follows directly from concavity of B: at x, set m=min(x,1-x). If W-B(h)<=W*m, then the whole interval at that height necessarily contains x. The rational lower bounds used are

    h >= min(a, a W m/(W-1+4a^2)) for chosen a in (0,1/2],
    h >= min(1/2,sqrt((1-W(1-m))/4)) when the radicand is nonnegative.

Here these expressions are lower bounds on the **thickness** U(x)-L(x), not on an arbitrary h. They are nonincreasing in W and evaluated at the current upper endpoint of the width band.

## 2. Coupled parameter polygons

For each selected oriented graph, retain a rational convex polygon R in the (W,s) plane. Initially R is the current closed width interval intersected with 0<=s<=W-1. Further cuts are closed halfplanes W*x-s<=t or >=t at graph-knot crossings. Exact two-dimensional clipping yields all vertices (W_r,s_r), including degenerate segments and points.

Introduce nonnegative weights q_r summing to one, with common W=sum q_r W_r and s=sum q_r s_r. At any grid sample x where every possible intrinsic coordinate is in [0,1], Jensen gives the simultaneous necessary inequalities

    U(x) >= b+Z*x+sum_r q_r u(W_r*x-s_r),
    L(x) <= b+Z*x+sum_r q_r l(W_r*x-s_r).

The same weights are used for every x and both hull sides. For each actual (W,s) in R there is a convex decomposition; concavity of u and convexity of l justify these inequalities. This is stronger than treating each uncertain intrinsic coordinate independently. When a knot-crossing hyperplane is fixed, the corresponding hull function becomes affine and that sample row is exact.

### Missing-sample extensions

For internal x in (0,1), even when a graph may not cover x, there are valid continuous extensions of its upper and lower hulls. If t=W*x-s<0, convexity of the actual body and the graph's left endpoint imply

    U(x) >= b+Z*x - (M+b)*(s-W*x)/s,
    L(x) <= b+Z*x + (M-b)*(s-W*x)/s.

Because b=c-z*s, |c|<=M and |z|<=2M, either absolute coefficient divided by s is at most 2M+2M/s. For the anchor b=z=0, use M/s. In the current polygon s>=max(slo,Wlo*x) whenever t<0. Choose K as the corresponding rational upper bound and at least the largest absolute intrinsic hull slope. Extend u(t)=K*t and l(t)=-K*t on t<0. They are concave/convex extensions and retain the necessary inequalities. At t>1 the same argument uses the right endpoint and W-s-1>=max(Wlo-1-shi,Wlo*(1-x)), with u=-K*(t-1), l=K*(t-1). The script omits samples wholly outside and those at x=0,1 that may be outside; omission is safe. Jensen with the common weights is still valid for the mixed inside/outside domain.

## 3. Exact area and slope rows

For grid x_0=0<...<x_n=1, let S be trapezoid integration of U-L. Concavity gives A>=W*S. For a closed band [a,b] of positive widths, convexity of reciprocal gives

    T/W <= T*(a+b-W)/(a*b).

Thus A<T implies the **strict linear inequality**

    S + T*W/(a*b) < T*(a+b)/(a*b).

The LP minimizes its left-hand side; a dual lower at least its right-hand side excludes the entire node. For any two contained graph hulls, translation-invariant mixed area of their relative shear is at most T. This convex piecewise-linear function is a sum of supports; all affine pieces are enumerated by rational line envelopes. Its sublevel is an exact interval [l,u], yielding linear rows l*W<=Z_j-Z_i<=u*W. Empty relative-shear intervals rule out orientations. The initial centered negative tent is incompatible with the positive parabola. Every later graph-add branch covers all orientations not excluded by such pairwise tests.

### Efficient quadratic-edge quadrature (new analytic lemma)

For any nonnegative continuous concave w on [0,1], choose the rational grid x_j=j^2/(2m^2), 0<=j<=m, and reflect it about 1/2. Then

    (1-1/m^2) integral(w) <= trapezoid(w) <= integral(w).

For a piecewise-linear concave w, express it as the nonnegative affine endpoint interpolation plus nonnegative multiples of Green tents g_t(x)=min(x,t)-x*t at its slope breaks. A tent integral is t(1-t)/2, and the trapezoid deficit when t lies in a grid cell [a,b] is (t-a)(b-t)/2. For t<=1/2 the relative deficit is at most 2*(t-a)(b-t)/t <= 2*(sqrt(b)-sqrt(a))^2 = 1/m^2; the middle inequality is AM-GM and the first cell follows by the limit a=0. Reflect for t>=1/2. Sum, then pass to uniform piecewise-linear approximations of any continuous concave w. The body's thickness is continuous up to the endpoints by compactness, convexity and concavity. Thus 32 intervals already give a uniform relative quadrature loss at most 1/256; this theorem is not needed for the validity of any lower certificate, but explains why this grid is effective.

## 4. Complete high-width band exclusions

Partition [209/200,259/200] into 25 closed rational equal bands. The initial grid has m=16, i.e. 33 nodes. The checker reconstructs each parameter polygon, all rows, variable boxes and branch decisions. At a dual leaf, for rows a_j*x<=b_j and literal positive weights w_j it checks

    c*x >= -sum w_j b_j + sum_i min(r_i lo_i,r_i hi_i),
    r=c+sum w_j a_j.

The same formula with c=0 and strict positive bound proves infeasibility. A unary tightening adds the necessary area-cap row and uses exact duals to tighten any W/s bound outwards. A knot-crossing branch includes both closed halves. Adding a sample or refining the grid is a valid unary strengthening. A numerical solver only proposes weights or branch choices; no numeric infeasibility status is accepted. An unresolved record is never an exclusion.

All three bands below were exhaustively excluded, with zero unresolved nodes or residual frontier, and separate exact standard-library Fraction replays succeeded. Each minimum is the strictly positive exact margin reported by the checker.

| Band | Closed W interval | Nodes | Exclusion leaves | Minimum exact dual margin |
|---|---|---:|---:|---|
| 22 | [253/200,255/200] | 2260 | 1010 | 29853455739299738684489/7225680000000000000000000000 |
| 23 | [255/200,257/200] | 589 | 265 | 2888323592911/3916800000000000000 |
| 24 | [257/200,259/200] | 408 | 183 | 135069229893609/5600000000000000000 |

Literal JSONL SHA256, respectively:

- 22: `5a4ccdbc0bb9df4d6edc449cbefd7f559685fe821482f3476a0dd9f5991e3ba7`
- 23: `804a4c5b63440a90ce5d21588757ab5abf94bf0ce50767e8727a876faf251f90`
- 24: `ef626c946bb9fb35d264b57ed611dc68d8b767c61da895398015b357ce0410e4`

The compact branch skeleton retains all branches and tightening values; compact replay regenerates dual proposals, checking every one exactly and then independently replaying the literal stream. The entire graph family contains 106 orbits (original graph_pool plus 23 rational trapezoids); SHA256 of the compact JSON of oriented rational-coordinate strings is `5a9a9422a099ef8807120749fc62481099f22c0a175974b92edcb829e06a1212`.

From sims/lifted_lower98:

    for p in 22 23 24; do
      python gridpoly14_compact.py replay "$p" 25 16 "gridpoly14-part$p.b64" "band$p.jsonl"
      python gridpoly14.py verify "$p" 25 16 "band$p.jsonl"
    done

The first requires NumPy/SciPy for dual proposals; the second is standard library only. Run with assertions enabled. Compact replay for bands 22 and 23 also passed locally (SciPy 1.17.0). The compact skeleton is inert zlib-compressed JSON, not code. It is not a literal multiplier stream; exact regeneration may fail on an incompatible solver build and must then be repaired. The original local literal streams and their exact replays succeeded. Complete regeneration from scratch is supported by `python gridpoly14.py PART 25 100000 16`.

For an optional independent corroboration of the previously established A106 upper cap, the [high-strip wrapper](../sims/lifted_lower98/gridpoly14_high.py) enlarges W and the affine-shift box to cover [259/200,13/10]. It excluded this strip in 236 nodes, 107 leaves, zero frontier, minimum exact margin 923506042307/53760000000000000. Literal SHA256 `d3929d2d443b489530c5a9e3fe375eda92cc3376111d22f7e63abfe790108139`. The high-strip [compact skeleton](../sims/lifted_lower98/gridpoly14-high.b64) also replayed exactly. This is corroboration, not a new improvement over A106. Run:

    python -c 'import gridpoly14_high as h; h.configure(); import gridpoly14_compact as c; c.replay(0,1,16,"gridpoly14-high.b64","high.jsonl")'
    python gridpoly14_high.py verify 16 high.jsonl

The union of bands 22–24 is [253/200,259/200]. Together with A106, every universal body of area A<T must have W<253/200. A global bound C>=T requires exclusion of the remaining lower bands, not merely this width result. Independent review of the analytic reductions and computational evidence remains pending.
