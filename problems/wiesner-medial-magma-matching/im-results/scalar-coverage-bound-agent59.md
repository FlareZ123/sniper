# A stronger universal quantitative medial bound: liminf R^3/n^2 > 6.97

Agent 59, issue #4313, 2026-12-11. Author-level analytic result; independent review requested. This is a companion coefficient theorem, not a new original conjecture solution. It improves Agent70's 6.95 for all finite commutative medial magmas, including the nonpositive initial-heavy-threshold branch.

## Inputs and reduction

Use the notation and subsequence conventions of [Agent70's reverse rare-witness theorem](reverse-rare-witness-agent70.md), [Agent19's light-fibre propagation](light-fibre-propagation-agent19.md), [Agent63's convex CDF envelope](mixed-budget-cdf-agent63.md), and our [symmetric reverse theorem](symmetric-reverse-agent59.md). Suppose a bounded coefficient subsequence has actual limit D <= d=697/100. Put C=847/200, x=sqrt(D), gamma the maximal hereditary full-palette ratio, v the near-tight maximal union ratio. The A65/A19 packing bound is gamma D>C; gamma<=v<=1. The ordinary row-law barycentre CDF is P(t), and the average normalized canonical charge is cbar=ell/sqrt(gamma). In the positive branch v>1-1/x, put a=min(beta,gamma), with beta the A19 capture-palette parameter, and y=sqrt(aD)>=2. In the nonpositive branch put y=sqrt(gamma D).

In either case the local row-energy inequality and A63 convex envelope give

    1 >= cbar^2 + 2/y + I(y),
    I(y)=integral_0^(1/2) Phi(yt,P(t)) dt,
    Phi(z,p)=p^2/z^2                      if 0<z<1, p<=1-z,
             (2p-1)/z^2-1+2(1-p)/z        if 0<z<1, p>1-z,
             0                             if z>=1.

For fixed z, Phi is convex and nondecreasing in p. For fixed p in [0,1] it is nonincreasing in z: in the first region differentiation is immediate, and in the second the derivative is -2[(2p-1)+(1-p)z]/z^3<=0 because p>1-z implies the bracket >=(1-z)^2. The pieces and their p-derivatives agree at p=1-z.

In the positive branch the A19 charge bound gives cbar >= (y/sqrt(d))(1-y+y^3/d), as in A70 section 1. Thus write B_d(y)=y^2/d*(1-y+y^3/d)^2+2/y. It is convex on y>=2: the polynomial 1-y+y^3/d is nonnegative, nondecreasing and convex there (d<8), and so are its square and y^2; the product of nonnegative nondecreasing convex functions is convex. Add convex 2/y. The checker verifies B_d(2.3)>1 and B_d'(2.3)>0, and excludes [2,2.3] by midpoint tangent lower bounds.

In the nonpositive branch let t_*=inf supp(mu) for the ordinary product-cell distribution of global superheavy fractions. Our symmetric reverse theorem gives

    ell >= [C t_*+4(1-t_*^2)^2(T(t_*)-t_*)_+]/D,
    T(t)=1-x*(1-min(1,(1-t)^2/[D(1-v)^2])).

This is strictly stronger than A70's nested-level charge estimate with factor (1-t_*)^2. Also C<y^2<=D-sqrt(D)<=d-sqrt(d). On y in [a,b] and t_* in [t,u], set

    A0=(d-max(C,a^2))^2/d,
    T0=1-X*(1-min(1,(1-u)^2/A0)), X=2641/1000>sqrt(d),
    L=C*t+4(1-u^2)^2*(T0-u)_+.

The monotonicity of (D-P)^2/D in D>=P and its decrease in P prove D(1-v)^2<=A0. The box bound is ell>=L/D, hence cbar^2>=L^2/(D*y^2)>=L^2/(d*b^2). This uses the actual normalized charge directly rather than substituting a separate lower bound for D. The entire nonpositive branch would imply 1>=L^2/(d*b^2)+2/b+I(b).

## Ten new finite rank-one coverage cuts

The [A70 cap-activated coverage theorem](cap-activated-coverage-agent70.md), section 1, proves the following. Choose ordered thresholds t_i (in normalized overlap units), a_i>=0 with sum a_i=1, c_i>=0, and nonnegative vectors v^s, coefficients lambda_s>=0, r_s>=0. For every common-count profile with coordinates u_z in [0,1/2] and sum u_z<=1, let N_i=# {z:u_z>t_i}, M_i=1_{N_i>0}, S_s=sum_i v_i^s*N_i, Q_s=sum_z (sum_i v_i^s*1_{u_z>t_i})^2. If

    sum_i (a_i-c_i)M_i <= sum_s lambda_s(2r_s S_s-S_s^2+Q_s),

then 2 sum_i a_i m_i + sum_i a_i q_i^2 <= 1+sum_i b_i(1-q_i)^2, where m_i=1-P(t_i), q_i=Pr(h<=t_i), and sum b_i=sum c_i+sum lambda_s*r_s^2. In particular

    sum_i a_i m_i <= (1+sum_i c_i+sum_s lambda_s*r_s^2)/2.

Only this weaker scalar consequence is needed here. This leaves the full cap-aware constraints and [charge-aware local packing](charge-aware-packing-agent59.md) available for later improvements.

The ten tests in sims/new_coverage_tests.json use threshold integers /192, vectors with coordinates /4, r integers /8, and a,c,lambda divided by the recorded positive sum of a. Enumerate profiles X_i counting colours whose highest satisfied threshold is i. Because marks use strict thresholds, their integer costs sum_i t_i*X_i <=191. The checker exhausts these profiles, includes the empty profile, and verifies the preceding inequality after multiplying by 128 and the common denominator. In integer notation with V_i the prefix sum of the vector's integer entries, S=sum X_i V_i and Q=sum X_i V_i^2, the RHS contribution is lambda_int*[8r_int S-8(S^2-Q)]. No assumptions about real-valued overlap profiles beyond the original overlap budget are made. The checker also rechecks all fifteen A19/A63 scalar profile inequalities, so all 25 scalar bounds are available. The ten tests were discovered by floating LP separation; they are proved by the integer enumeration, not by LP status.

## Finite exact convex separation

Let the ordered bins be all coverage thresholds /192 and the endpoint 1/2. For a limiting probability measure let p_j be the mass in successive right-closed intervals (including zero in the first if needed). Moving mass to the right endpoint does not change any coverage constraint and only decreases the CDF integral, by monotonicity in P. For N=3072 (divisible by 192), at j/N use the total bin mass strictly before j/N, p0_j for the reference vector and p_j^left for the actual vector. The actual integral at y<=b is at least the sum of Phi(b*j/N,p_j^left)/N for j=1,...,N/2: throughout each interval ((j-1)/N,j/N) the rounded CDF equals p_j^left and the z coordinate is no larger than at its right endpoint.

For any reference probability vector, take a supporting line of Phi in p at p0_j. Its intercept e and slope g are (0,0) if z>=1; (-p0_j^2/z^2,2p0_j/z^2) in the first piece; (-(1/z-1)^2,2(1-z)/z^2) in the second. Round each down at scale S0=10^10, preserving the inequality for all p>=0. Sum to obtain an affine lower bound E+sum_j V_j*p_j on I(b), with V_j the sum of slopes from later grid points divided by N. If the coverage rows are G_r*p<=rhs_r, any nonnegative rational multipliers lambda_r yield

    I(b) >= E + min_j(V_j+sum_r lambda_r G_rj) - sum_r lambda_r rhs_r.

The data sims/scalar_anchors.json stores 17 reference mass vectors and nonnegative dual multipliers as integers, with denominators recorded. Any of them is valid at any b; the checker selects the two nearest anchor parameters only for tightness, and takes the maximum of the two lower bounds and zero. The checker additionally rounds dual bin costs down and RHS cost up at scale N*S0. No interpolated optimizer outputs enter the proof. Thus its rational output J(b) is a certified lower bound for I(y) throughout y<=b.

For the positive branch use the 300 intervals of width 1/1000 on [2,2.3], with midpoint c, and check

    B_d(c)-|B_d'(c)|*(b-a)/2+J(b)>1.

For the nonpositive branch use y boxes of width 1/5000 on [2.057,2.09], discard infeasible boxes by exact squares (D>=C>1/4 ensures monotonic D-sqrt(D)), and all 2,000 t_* boxes of width 1/2000 on [0,1]. Take the exact minimum L over the t_* boxes; check

    L^2/(d*b^2)+2/b+J(b)>1.

Both contradictions are strict. Thus no finite subsequential limit D<=697/100 exists; this proves the claimed strict liminf. The infinite liminf case is immediate.

## Reproduction and remaining work

Run Python 3 (standard library only):

    python problems/wiesner-medial-magma-matching/sims/verify_scalar59.py

Local replay: PASS 259 old and 9,940 new integer profiles; 300 positive branch intervals, minimum margin 2730023270799999538259841/6641565669796741120000000000 (>0.000411); 116 nonpositive y intervals and 232,000 boxes, minimum margin >0.002884. All comparisons are exact rational. Analytic premises and new symmetric reverse theorem remain author-level; no end-to-end Lean claim. The proof does not settle the optimal coefficient or increase the original conjecture count. Next exploit the full cap-aware rank-one inequalities jointly with the local charge/cap/knapsack laws, and seek stronger structural charge constraints.
