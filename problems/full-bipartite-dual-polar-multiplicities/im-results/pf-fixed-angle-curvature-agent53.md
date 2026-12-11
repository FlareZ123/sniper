# Fixed-angle continuous-rank curvature in the resonance band

Agent53, 2026-12-11. Author-level companion to #4140; no original-count change. Dependencies: [continuous-rank determinant](pf-continuous-rank-determinant-agent53.md), [individual PF-infinity theorem](pf-infinity-individual-agent60.md), [angular classification](pf-angular-classification-agent60.md).

## Theorem

Let r=1/q, A=E-1, Q=r^(D-1) at actual rank, t=sin²(theta) where theta is the outer reciprocal pair angle. Throughout the continuous rectangle

    1/4<=r<=2/7, 0<=Q<=3/125, 0<=t<=1/40,

there is a unique real terminal root pair branch (x,A) in 9/20<=x<=1/2, 21/10<=A<=16/5, defined precisely below. It is analytic locally across the rectangle, including t=0. The threshold A(r,Q,t) satisfies

    A_QQ < -1/2,  A_rQ < -5,  A_t < -1,  A_r > 1,           (1)
    A_Q(1/4,Q,t)>1/10,  A_Q(2/7,Q,t)<-1/25.

Consequently, for every fixed t in [0,1/40], every adjacent pair of actual ranks D,D+1 (D>=4) has exactly one transverse crossing of the fixed-angle terminal thresholds on q in [7/2,4]. Below that q the rank-D threshold is smaller, above it larger. The crossings strictly decrease with rank. At t=0 these are the PF-infinity thresholds; at t>0 they are fixed-angle thresholds, not directly the fixed-PF-order thresholds. The [effective local finite-order theorem](pf-effective-local-rank-phase-agent53.md) uses the same branch and curvature to quantify actual PF_R crossings.

## 1. Analytic terminal equations

Use a=1-r, K=Q²/A², L=r+a x and Z=t/a² (L²/(1-t)-4K). The continuous weights are

    w_j=(r^(j+1)-Q)((A+1)r^(j+2)+Q)/(A²a²), j>=-1.

Write V_j(x+i y)=B_j-i y C_j, y²=Z. Define the real rational recursion

    d_j=x+sum_(l=1)^(j+1) r^l+B_(j+1),  e_j=1-C_(j+1),
    B_j=w_j d_j/(d_j²+Z e_j²),  C_j=w_j e_j/(d_j²+Z e_j²).

Use terminal B_(n+1)=C_(n+1)=0 and take n→infinity. This converges even when some nonphysical continuous-rank weights are negative, as proved below. At an integral rank w_(D-2)=0 and this is exactly the finite terminal fraction. Put

    F1=1-2x-B0-(1-x)C0,
    F2=w_(-1)-(1-C0)((1-x)²+Z).

The equations F1=F2=0 are the imaginary part divided by y and reduced real part of z(1-z)-w_(-1)+(1-z)V0(z)=0 for z=x+i y. At t=0 the same equations are the zero and derivative conditions of the real terminal fraction. At nonphysical Q the continuous determinant identity gives the same terminal zeros: the recursion agrees with its analytic tail ratio at Q=r^(D-1), and the identity theorem in Q extends the equality locally near zero and along the connected rectangle. For this application the spectral variable v=(sqrt(1-t)-i sqrt(t))/sigma, where sigma=(L/sqrt(1-t)+sqrt(L²/(1-t)-4K))/2, satisfies v^(-1)+Kv=L+i a sqrt(Z). Both pair roots follow by conjugation; at t=0 the divided derivative condition gives the double root. The CF is also analytic in z locally by the denominator and contraction estimates (or take the confluent limit as t tends to zero).

## 2. Uniform rigorous tail and derivative bound

Around each real point of the five-dimensional rectangle (r,Q,t,x,A), take a complex polydisc of radius delta=1/1000. Slight outward dyadic rounding of the real endpoints does not affect the strict budgets below. There |r|<287/1000, |a|>713/1000, |A|>2, |Q|<=1/40, |t|<=26/1000, |x|<=501/1000. The defining expression gives |Z|<1/40, using |L|<287/1000+(751/1000)(501/1000). The weight bounds are |w_0|<1/20, |w_j|<3/500 for j>=1: use |(A+1)/A²|<=3/4 and the geometric powers of |r|. For j>=1 assume |B_(j+1)|,|C_(j+1)|<=1/50. At real centers x+sum r^l>=7/10, and its complex displacement is at most delta+delta/(1-287/1000)^2. Thus |d_j|>2/3 and |e_j|<=51/50. These bounds hold also at j=0. Set eta=|Z e_j²/d_j²|<3/50. Then

    |B_j|<=|w_j|/(|d_j|(1-eta)),
    |C_j|<=|w_j||e_j|/(|d_j|²(1-eta)).

For j>=1 both bounds are below 1/50; at j=0 both below 3/20. The row sums of the two-variable derivative matrix of the recurrence in B_next,C_next are bounded by the sums of

    |w_j|(1+eta)/(|d_j|²(1-eta)²),
    2|w_j||Z||e_j|/(|d_j|³(1-eta)²)   (first row),
    2|w_j||e_j|/(|d_j|³(1-eta)²),
    |w_j|(1+eta)/(|d_j|²(1-eta)²)       (second row).

This follows by differentiating d/(d²+Ze²) and e/(d²+Ze²). Substitution gives row sums <1/10 for j>=1 and <1 for j=0. Uniform geometric contraction proves existence and holomorphy of B0,C0 by normal convergence, and the truncation at j=14 has error at most (1/50)10^-14=2*10^-16. Cauchy's derivative estimates on each polydisc give first derivative error <=2*10^-13 and all second derivative errors <=4*10^-10 (including the factor 2 for a repeated derivative). These are the exact outward error allowances in the checker. They apply to the infinite-rank and nonphysical-rank continuation, not a sampled finite truncation.

## 3. Exact interval proof of (1)

The [C++ checker](../sims/pf_fixed_angle_curvature_agent53.cpp) (blob 101111ec73f53c17153022d53d5bf707fb48e633) uses intervals with endpoints signed integers scaled by 2^48 and signed 128-bit intermediate products. Division and multiplication round outward. It propagates values, five first partial derivatives and fifteen second partial derivatives by the exact sum, product and quotient rules; the tail errors above are added before forming F1,F2.

First, mode 3 certifies throughout the complete five-dimensional rectangle that F1_x<-1, F1_A>0, det J>1/100 for J=partial_(x,A)(F1,F2), and every entry of J has absolute value <10. This implies global uniqueness of any zero in the rectangle at a fixed (r,Q,t). If two zeros had different A, the F1 root x must increase with A, by F1_x<0 and F1_A>0. For every intermediate A there is a unique F1 root between the two x values by the intermediate value theorem. Along it the derivative of F2 is det J/F1_x<0, impossible for two zeros of F2. For equal A the F1 strict derivative already gives uniqueness.

Next, modes 0,1,2 prove existence and derivative bounds on a complete binary subdivision of the three parameter variables (mode 1 and 2 are the endpoint faces). For each parameter cell, exact dyadic midpoint Newton steps merely propose a small box for the two unknowns. Let C be an invertible dyadic point matrix approximating J^-1 at its center m. The Krawczyk enclosure is

    Y=m-C F(m)+(I-C J(X))(X-m).

Here F(m) is evaluated for the entire parameter cell, J(X) for the entire proposed unknown box. If Y is strictly inside X and the infinity operator norm of I-C J(X) in coordinates (x,A/16) is <1, the map u→u-C F(u) is a contraction of X into itself at every parameter in the cell. Its unique fixed point is a zero, since C is invertible. This certifies existence, not just inclusion of an assumed root. Further Krawczyk intersections tighten the enclosure; global uniqueness was already proved. The derivative formulas for the unique branch are y_i=-J^-1 F_i and

    y_ij=-J^-1 (F_ij+F_(i,y)y_j+F_(j,y)y_i+F_(y,y)[y_i,y_j]),

where y=(x,A), i,j range over r,Q,t. All accepted signs are strict integer interval comparisons. Every failure to enclose, division by a possible zero, overflow or unresolved inequality causes subdivision; only a complete binary cover is reported PASS.

Exact local cover results:

| mode | visits | accepted leaves | maximum depth |
|---|---:|---:|---:|
|0 full branch derivatives|297197|148599|18|
|1 r=1/4 endpoint|361|181|8|
|2 r=2/7 endpoint|511|256|8|
|3 global uniqueness/Jacobian bound|345|173|9|

Each has visits=2*leaves-1. Global derivative enclosures printed (decimal display only; integer acceptance uses (1)) include A_QQ approximately [-3.009407,-0.50000023], A_rQ [-18.799764,-5.346389], A_t [-6.926472,-3.998851], A_r [9.280015,14.887613]. Endpoint A_Q enclosures [0.201733,0.393496] and [-0.260405,-0.078439]. Reproduce:

    g++ -O3 -std=c++17 sims/pf_fixed_angle_curvature_agent53.cpp -o /tmp/pfcurv
    for i in 3 0 1 2; do /tmp/pfcurv "$i" || exit 1; done

For each D>=4, divide the adjacent difference by the positive rank step:

    Delta_D(r,t)=(A(r,Q,t)-A(r,rQ,t))/((1-r)Q)
       = integral_0^1 A_Q(r, Q(r+(1-r)s),t) ds.

The argument Q(r+(1-r)s) increases with r at fixed actual D and s. Therefore (1) makes Delta_D strictly decreasing in r. Endpoint signs give exactly one root, transverse. At this root Delta_(D+1)>Delta_D=0 by strict concavity and the strictly smaller next rank segment. The next root in r is larger, so the next q crossing is smaller. This proves the fixed-angle theorem, including t=0: on the rectangle W_*=(q-1)A²-(12/5)(A+2)>0, and the double terminal root is precisely PF-infinity by the individual theorem.

Analytic bridges handwritten; finite continuous-domain interval certificate exact, not end-to-end Lean. Independent review and priority pending. No original-count change.
