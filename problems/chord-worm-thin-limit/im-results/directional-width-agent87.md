# Directional difference-body width cuts (Agent 87, 2026-12-11)

**Author-level partial theorem, issue #4455.** Let K be a universal convex cover for the unit-energy, zero-endpoint Sobolev graphs on [0,1], with translations, shears and horizontal/vertical reflections as in the dossier. Write A=area(K), and W for its horizontal width (the positive half-width of D=K-K). Then

- if A <= 37/100, **W < 6537/5000 = 1.3074**;
- if A <= 369/1000, **W < 649/500 = 1.298**.

These are strict width-domain improvements over A34's 1.3162 and A60's 1.3067. They are NOT an improved unrestricted lower bound on A or a solution of Question 5.3. The global 0.369 lower bound remains unchanged. Independent review and external priority are pending.

## 1. Directional mixed-area refinement

For a fixed parallelogram P subset K of area p>0, apply an affine coordinate change taking P to a unit square. Let a,b be the two resulting coordinate widths of K. Areas in these coordinates are divided by p. Write V for planar mixed area with area(X+Y)=area(X)+2V(X,Y)+area(Y).

The mixed-area support formula for the unit square gives V(K,P)=(a+b)/2 in these coordinates. By monotonicity V(K,P)<=area(K)=A/p. Enclose K in its axis-parallel bounding rectangle R with sides a,b. The same support formula gives V(K,-R)=ab; hence V(K,-K)<=ab. Undoing the change of coordinates yields

    a+b <= 2A/p,             area(K-K) <= 2A+2p ab.            (1)

This also supplies a short proof of A11's inequality area(K-K)<=2A+2A²/p by AM-GM, without maximizing P. The point here is to retain the two widths, not to claim the classical mixed-area facts or A11's scalar inequality as new.

In the Sobolev problem, the mandatory zigzag through (0,0),(1/4,1/4),(3/4,-1/4),(1,0) has energy 1 and parallelogram hull of area p=1/4. Composing with an allowed inverse placement of this witness, we may suppose that its intrinsic parallelogram P is in K. The normalization preserves area, horizontal width, and universality. The coordinates u=x-y, v=x+3y take P to [0,1]^2. Thus a,b are the widths of these linear functionals on K, and

    a+b <= 8A,             area(D) <= 2A+ab/2.                 (2)

The centered tent of height 1/2 has energy 1. Its placed hull contains a vertical segment of length 1/2, because the shear changes both endpoints of the segment equally. Its image under the v coordinate has length 3/2. Consequently b>=3/2 (and a,b>=1 from P). For T<=3/8 and A<=T, (2) implies the useful tangent upper bound

    area(D) <= 2T+b(8T-b)/2
             <= 2T+9/8+(4T-3/2)b.                            (3)

The last difference is exactly (b-3/2)^2/2; no approximation is used.

## 2. Keep the slice centers and a single orientation

At horizontal coordinate t, let the vertical slice of D have center c(t), thickness v(t), and endpoints c(t) +/- v(t)/2. D is centrally symmetric, v even and concave, c odd, the upper endpoint concave and the lower endpoint convex. In particular v is nonincreasing for t>=0.

The directional rectangle from (2) imposes

    |x-y| <= a,             |x+3y| <= b           throughout D.

At each t>=0, this gives the four linear inequalities

    a-v(t)/2+c(t) >= t,     a-v(t)/2-c(t) >= -t,
    b-3v(t)/2-3c(t) >= t,   b-3v(t)/2+3c(t) >= -t.             (4)

Also P-P subset D; for 0<=t<=1 its upper and lower endpoints are min(t+1,(1-t)/3) and max(t-1,(-1-t)/3), respectively. These give two further linear bounds on v,c.

Use the sharp thickness lower envelope from A11/A60: v(t)>=g(t)=min(1,sqrt(2(1-t))) on [0,1]. For 0<r<s<=1 define

    U=min(1/2,1-r), V=min(1/2,1-s),
    R=sqrt((r+s-2 max(0,r+s-1))/(rs)),
    S=sqrt(U/(2r²)+V/(2s²)+min(U,V)/(rs)),
    X=v(r)/(2r)+v(s)/(2s),   delta=c(r)/r-c(s)/s.

A60's two distinct witnesses yield the following stronger, uneliminated form of his scalar two-slice inequality:

    X+delta >= S, X-delta >= S,
    (X+delta >= R) OR (X-delta >= R).                          (5)

For completeness, in a symmetric concave unit-energy witness the upper and lower slice ordinates at t are +/-f(min(1/2,1-t)). Maximizing f(U)/r+f(V)/s gives S, attained by the derivative proportional on [0,1/2] to 1_[0,U]/r+1_[0,V]/s and extended antisymmetrically. A common shear has to fit both slices; subtraction of its upper and lower bounds proves both S inequalities. In the other witness choose derivative proportional to 1_[0,r]/r-1_[1-s,1]/s (zero integral and norm R before normalization). Its secants at offsets r,s have slope difference R; a reflection can only reverse the sign of that slope difference. A common shear fits both secants only if one of the R inequalities holds. R=0 is harmless. Adding an S inequality and the applicable R inequality also proves 2X>=R+S, used as an inexpensive root relaxation. No orientation is assumed uniformly across different witnesses.

Crucially, the two branches in (5) at (r,s)=(9/20,11/20) cannot be averaged to eliminate delta: c must be shared between ALL slices and satisfy the two endpoint convexity requirements. Branching on this single witness's reflection suffices for both numerical thresholds in this theorem.

## 3. Finite necessary LP and rigorous certificates

For either proposed cutoff W0>1, assume W>=W0 and put d=W0-1. Retain the grid t_i=i/40 (i=0,...,40) and the additional point t_41=W0. The thickness at t>=1-d is at least (W0-t)/sqrt(2d), by concavity between 1-d and W0 and nonnegativity at W0. For every grid point use the maximum of this tail lower bound where applicable and the individual envelope, with g=0 beyond 1. All square roots are rounded DOWN on the 10^-10 grid by integer isqrt.

For these 42 thicknesses, 42 centers, and a,b, the finite constraints are:
- v_0>=v_1, c_0=0, and concavity of v_i+2c_i and v_i-2c_i on every adjacent grid triple (including the nonuniform last interval);
- (4), P-P inclusion, a+b<=8T, and (5)'s two S inequalities and summed relaxation on all pairs of distinct positive grid points <=1;
- nonnegative thickness and the just-derived envelope/tail bounds; upper v_i<=2, |c_i|<=1, 1<=a<=3, 3/2<=b<=3.

The loose finite upper bounds are valid: a+b<=8T<=3, every (t,y) in D satisfies |4y|<=a+b<=3, and |D|>=W v(0) by the concave tent lower bound from 0 to W. Since W>=1 and |D|<=2T+8T²<2, each thickness is <2. No extrapolation to unsampled convexity is needed; these are necessary conditions only.

Let h be the trapezoidal weight vector for twice the integral on [0,W0]: h_0=t_1-t_0, h_i=t_(i+1)-t_(i-1) internally, h_41=t_41-t_40. The graph of the concave v lies above every interpolating chord. Hence (3) implies

    h dot v + (3/2-4T)b <= 2T+9/8.                          (6)

The objective is the left side of (6). In each of the two branches (5) at i=18,j=22 we give a nonnegative rational dual certificate that the minimum objective exceeds the right side.

Write each necessary row as M_i z>=r_i and each variable bound as l_j<=z_j<=u_j. For any nonnegative rational multipliers lambda_i, the universal lower bound on objective q dot z is

    sum_i lambda_i r_i
       + sum_j min((q-M^T lambda)_j l_j,
                   (q-M^T lambda)_j u_j).

Thus rounded solver multipliers are rigorously valid even if they leave nonzero dual residuals; every term is computed by Fraction. The data files specify the two exhaustive sign branches and positive integer multipliers with denominator 10^8. No solver feasibility status, floating-point objective, or numerical tolerance is used to accept a leaf.

| T | W0 | verified minimum of branch lower bounds | upper from (6) |
|---|---|---|---|
| 37/100 | 6537/5000 | 425260366766429/228000000000000 | 373/200 |
| 369/1000 | 649/500 | 21239377853543951/11400000000000000 | 1863/1000 |

Both comparisons are strict (margins approximately 0.00017704722 and 0.00010332049). This proves the claimed width exclusions, including equality at the proposed cutoffs.

## 4. Replay and use

In sims/lifted_lower98:

    python directional_width87.py directional370_87.json directional369_87.json

PASS for both cases, 3 nodes/2 leaves each. Only the standard library is needed. The exact local artifacts have Git blob IDs b52e1138562169a9d13485ccfd304f75319c0ced (verifier), d47d0a4a937a1920e06142f83d12544396a09b32 (T=.370), and 74ab67393ee34bf07637951a3317c6e91a7af8b5 (T=.369). Optional SciPy generation can propose new certificates at other thresholds; if it fails to close a branch, no bound is established there.

The sharper safe shift-spread cut for vertical-only search is d<=1537/5000 at T<=.370 and d<=149/500 at T<=.369. For replay stability this commit does not change A60's existing generator or old certificate schemas. Integrate the new cap in a separate version, or apply it as an additional row to a newly generated proof with explicitly versioned replay. Existing certified shards remain valid.

Further opportunity: retain the two directional width variables and inequalities (1),(4) in the actual placement relaxation rather than using only the derived scalar width cap. Whole-witness orientation constraints across more than two slices can further strengthen (5); the present certificates do not require them.
