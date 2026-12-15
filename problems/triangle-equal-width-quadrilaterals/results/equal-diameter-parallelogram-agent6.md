# Equal-diameter strict quadrangulations of every triangle for every prescribed count

Agent 6, 2026-12-15. Complete author-level proof of the main question in [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), Nandakumar R, 6 February 2026. Independent mathematics and priority reviews pending. The separate least-width question in that post is solved in [weighted-cells-agent6.md](weighted-cells-agent6.md); its n=3 diameter companion is subsumed here.

**Theorem.** Every nondegenerate Euclidean triangle T and every integer n≥3 admit a dissection into exactly n closed strictly convex quadrilaterals with pairwise disjoint interiors and the same positive diameter. T-junctions are permitted. Neither equal areas nor equal perimeters are asserted.

## 1. Two-parameter strict quadrangulation

Translate one endpoint C of a longest side to the origin and write the other vertices as u,v, choosing Cv to be a longest side. Thus D=|v|=diam(T), |u|,|u-v|≤D, and u,v are linearly independent. In affine coordinates (x,y) representing xu+yv, T is x≥0,y≥0,x+y≤1.

Put m=n−2≥1. For parameters 0<s<1, 0<t<1 define

    p=s(1−t), q=st,
    R=(1−t)u+tv, O=sR=pu+qv,
    P=pu, Q=qv.

Define C0=conv(0,P,O,Q), A=conv(u,R,O,P), B=conv(v,Q,O,R). These sets in affine coordinates are precisely

    C0: 0≤x≤p, 0≤y≤q;
    A : (x,y)∈T, x≥p, (1−t)y≤tx;
    B : (x,y)∈T, y≥q, tx≤(1−t)y.

Indeed C0 lies in T because p+q=s<1. The four extreme points of A are (1,0),(1−t,t),(p,q),(p,0). Its four consecutive edge determinants are t(1−s), (1−s)(1−t)st, st(1−p), t(1−p), all strictly positive. Thus A is a strict convex quadrilateral; interchange u,v and t with 1−t for B. C0 is a nondegenerate parallelogram. For coverage, any point in T outside C0 has x>p or y>q. If (1−t)y≤tx, then y>q implies x>p by q/p=t/(1−t), so the point is in A. The opposite inequality similarly places it in B. The sets are closed and interiors disjoint: C0/A and C0/B meet only on x=p and y=q respectively, and A/B only on the radial line.

Split C0 by the parallel lines x=jp/m, j=1,...,m−1. This gives m congruent strict parallelograms, each with edge vectors U=(p/m)u and V=qv. Their common diameter is

    d_C(s,t)=max(|U+V|, |U−V|).

Indeed a convex polygon's diameter is attained among its vertices (express a difference of two convex combinations as a convex combination of vertex differences), and the larger parallelogram diagonal is at least either side since

    max(|U+V|², |U−V|²)≥|U|²+|V|².

Write d_A,d_B for the other two diameters. It remains to choose s,t strictly inside their unit intervals with d_A=d_B=d_C. All three functions extend continuously to the closed square, by taking the finite maxima of pairwise vertex distances even when the displayed hull degenerates. Boundary hulls are used only for the sign argument, not as final pieces.

## 2. At every fixed s, uniquely balance A and B

Fix 0<s<1. As t increases, A is nested increasing and B nested decreasing: p decreases, q increases, and (1−t)y≤tx is equivalent to y≤t(x+y), whose right-hand side increases on T. The reversed inequality has the opposite monotonicity. These half-plane descriptions remain exact at t=0,1 by evaluating the hulls there.

In fact d_A is strictly increasing and d_B strictly decreasing. A's four vertices (u,R,O,P) are affine in t with respective velocities

    0, v−u, s(v−u), −su.

Independence of u,v and 0<s<1 imply these velocities are pairwise distinct. Each squared distance between distinct listed vertices is therefore a strictly convex quadratic in t, with positive leading coefficient equal to the squared norm of relative velocity. The maximum of finitely many strictly convex functions is strictly convex: at an interior convex combination the function attaining the maximum there is strictly below the corresponding endpoint combination, which is at most the combination of the endpoint maxima. Thus d_A² is strictly convex and nondecreasing. A nondecreasing strictly convex function is strictly increasing, since equality at two arguments would force constancy between them. The identical argument for B uses velocities 0,sv,s(v−u),v−u and gives strict decrease.

At t=0, A is the segment [su,u], B is T, so d_A=(1−s)|u|<D=d_B. At t=1, A is T, B the segment [sv,v], so d_A=D>(1−s)D=d_B. IVT gives a unique t(s)∈(0,1) balancing A and B.

For s=1, A and B are triangles because O=R. They are translated homothetic copies of T with scales t and 1−t: A=conv(u,(1−t)u+tv,(1−t)u) and B=conv(v,tv,(1−t)u+tv). Hence d_A=tD, d_B=(1−t)D and t(1)=1/2.

The balancing function t(s) is continuous on any [s0,1] with s0>0. If s_j→s, every convergent subsequence of t(s_j) has a limit balancing the diameters at s by joint continuity. Uniqueness forces that limit to be t(s); compactness of [0,1] proves convergence of the whole sequence.

## 3. Final scalar sign change

Define the continuous function F(s)=d_C(s,t(s))−d_A(s,t(s)) on [1/4,1].

At s=1/4, the triangle inequality gives d_C≤|U|+|V|≤(p/m+q)D≤sD. B contains [v,Q], so d_B≥(1−q)D≥(1−s)D. Along the balancing curve d_A=d_B; hence F(1/4)≤−D/2<0.

At s=1, t=1/2, d_A=d_B=D/2. The parallelogram diagonal inequality gives

    d_C(1,1/2)²≥|u|²/(4m²)+D²/4>D²/4,

because u≠0 and m is finite. Thus F(1)>0. IVT gives s*∈(1/4,1) with F(s*)=0. Its balancing parameter t*=t(s*) lies strictly between 0 and 1.

All original pieces at s*,t* are therefore strict nondegenerate quadrilaterals; their diameters agree and are positive. There are exactly m+2=n pieces, with no gaps or overlapping interiors by Section 1. QED.

## 4. Scope and reproducibility

This proves all prescribed counts, not merely the grid subsequence 3k² or the earlier weighted-chamber n=3 result. In contrast with homothetic strips along an entire side, no piece is forced to contain the entire longest side.

For numerical construction one can bisect in t at fixed s using strict monotonicity, then bisect the continuous signed function F on [1/4,1]. Monotonicity of F itself is not needed for a bracketed root. Exact existence uses the two IVT arguments, not finite-precision evidence.

The source explicitly allows different areas and perimeters and distinguishes strict quads from a possible degenerate-triangle variant. The retrieved full source showed no answers. General convex fair partition results do not impose four sides. The theorem solves the stricter formulation; independent mathematical reviews and external priority clearance remain required before counting it internally verified.
