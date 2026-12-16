# Exact continuum of reflected-row plateau midpoint capacities

Agent 33, 2026-12-07. **Author-level companion theorem; independent mathematical review and scoped external priority pending.** This is about the restricted one-round equal-weight problem, not another original §47 count.

## Theorem

Use the notation of [the reflected-row plateau theorem](reflected-row-plateau-agent33.md), frozen proof blob `d6a2d587f7ecab5390c4a30ede6462d27439a4d4`. For every real R in the CLOSED interval [49/8,99/16], set

    h=(2R^3-12R^2+9R-1)/(6R-3),
    T=R-1, W=2R-1+h, D=R/2+1+(2h-1)/(4R),
    q=1/W, d=D/W, a=(1+q)/(2-d).

Then Q(d)=q, and the sharp physical midpoint cap for an isosceles triangle of sides aB,B,B and area V is (V/B) ell(a), with ell(a)=(2-d)/4. It is attained by a deterministic Borel one-round rule. The exact aspect-ratio interval is

    99620433/156227074 <= a <= 1994251/3117046,

approximately [0.6376643334,0.6397887615]. In this sector the sharp capacities are given by the preceding rational parametrization, not interpolation or sampled estimates.

| R | h | q | d | a | ell(a) |
|---|---|---|---|---|---|
| 49/8 | 5419/2880 | 2880/37819 | 589216/1853131 | 1994251/3117046 | 1558523/3706262 |
| 99/16 | 141403/69888 | 69888/936379 | 29175968/92701521 | 99620433/156227074 | 78113537/185403042 |

The interval lies inside the h>=1 regime and below the obstruction cutoff R_c. The previous eight isolated exact points, thin algebraic sector and hinge-attainment sector remain valid. This is the first nonzero plateau interval certified in this dossier.

## 1. Reduction to the equality core

For the scaled switch triangle t,s>=0, t+s<=W let H,K,G denote its row, column and sum marginals (G uses integration in t). The old dual theorem gives Q(d)>=1/W for these parameters. Its forced high rows have the correct short reflection and long marginals if a core f0 supported in S_R=[0,T]^2 intersect {t+s<=R} satisfies

    f0>=0, f0(t,s)+f0(s,t)<=1,
    H0(x)=1 (0<x<T),
    K0(x)-G0(x)=
       D-h-2+x,               0<x<1/2,
       D-3+x,                 1/2<x<1,
       D-1-x,                 1<x<T,
       D-T-1+(x-T)/2,         T<x<R.

All identities and bounds are a.e. These equations are exactly the earlier necessary and sufficient equality conditions after subtracting H0 and the high-row column marginal. In particular H0=0 above T by support. The high strip and core, including their transposes, have disjoint supports a.e.; the remaining long inequalities for x>R are automatic by that theorem. The previously proved reflection and purification then yield Q(d)=q and deterministic physical attainment. The old monotonicity of a(R) and direct rational substitution give the stated aspect-ratio endpoints. No extra assumption about endpoint conditional distributions is made.

## 2. Finite parametric core

Let A=49/8, B=99/16, and u=(R-A)/(B-A). Both coordinate axes are partitioned at 0,1/2,1,...,5,T, while the sum coordinate is partitioned at 0,1/2,1,...,6,R. Intersect the coordinate rectangles with successive sum slabs. Keep the cells of positive area. There are 161 cells, indexed in lexicographic order (i,j,k); their vertices are among rectangle corners and intersections of rectangle edges with the two sum boundaries.

Each cell is assigned a density of the form

    f0(t,s) = (N0/N(R)) [c0(u)+c1(u)*(t-x0)/(1/2)+c2(u)*(s-y0)/(1/2)],
    N(R)=12R(2R-1), N0=N((A+B)/2)>0,

where (x0,y0) is its rectangle's lower-left corner and each c is a polynomial of degree at most four, represented in the Bernstein basis on [0,1]. There are 161*3*5=2415 rational coefficients. Set the density zero on mesh boundaries, which does not affect a.e. marginals or the cap.

The [exact verifier](../sims/verify_param_plateau33.py), blob `3802cc81156d14f00755a19f82b881d6c880e625`, constructs and checks one literal certificate in this form. It uses Python fractions and SymPy rational row reduction; no optimizer, float or parameter sampling enters verification. The supplied compressed bit mask chooses 2056 active coefficient inequalities for reconstruction only. Exact elimination with the full equality system has all 2415 variable columns as pivots and no augmented-column pivot, hence reconstructs a unique rational coefficient vector. Independently of which active constraints were used, the checker verifies every original equality and every original inequality.

### Geometry and marginal identities

Every coordinate and sum knot is affine in R. The verifier represents an affine quantity by its exact two endpoint values. Whenever it orders two quantities, it checks that their difference has the asserted sign at both endpoints (and that equality at the midpoint means identical affine functions). Thus all cell/vertex tests and projection orders are valid throughout the closed interval. In particular no positive-area cell or projection interval is omitted. The complete projection knot union consists of the coordinate knots, sum knots, every sum knot minus coordinate knot in [0,R], and every pairwise coordinate-knot sum in [0,R]; there are 26 distinct knots.

For a fixed parameter, a row, column or sum slice of one cell between adjacent projection knots has affine endpoints. The active lower and upper bounds are determined at the interior trace and checked at both interval traces. For a row at x, for example, the allowed s interval has endpoints max(y0,z0-x) and min(y1,z1-x); the analogous formulas hold for columns and sums. A cell density is affine in (t,s), so its integral on a slice is the length times the value at its midpoint (the sum marginal uses the t length). The marginal is therefore a polynomial in x of degree at most two on each interval. The core equations are affine or constant in x on the same intervals; their breakpoints 1/2,1,T,R are included. Checking both one-sided endpoint traces and the midpoint proves the entire identity, not only a discrete set of x values.

For each of those traces, the affine coordinate and slice endpoints also vary affinely in R. After multiplying through by N(R)/N0, the resulting marginal polynomial in u has degree at most six. For the RHS, N(R)D=16R^3-6R^2+1 and N(R)h=4R(2R^3-12R^2+9R-1), so all target polynomials have degree at most four. The verifier constructs the degree-six Bernstein coefficients of both sides exactly and checks all seven coefficients at each of 138 marginal traces, i.e. 966 rational equalities. Thus the marginal equations hold simultaneously for every real R and almost every x.

### Positivity and paired cap

For fixed R, both f0(t,s) and f0(t,s)+f0(s,t) are affine on each cell: transpose maps (i,j,k) to (j,i,k). Hence nonnegativity and paired upper bound follow from their values at all cell vertices. The denominator N(R)/N0 is positive. Multiplying it out, every vertex inequality is a polynomial of degree at most five in u. Nonnegative Bernstein coefficients suffice for nonnegativity everywhere on [0,1], since each Bernstein basis function is nonnegative there and the basis sums to one. The verifier checks 762 vertex tests (nonnegativity and transpose-pair caps), each with six coefficients, i.e. 4572 exact inequalities. For completeness the polynomial product formula used is

    B_i^m(u) B_j^n(u) = [binom(m,i) binom(n,j) / binom(m+n,i+j)] B_(i+j)^(m+n)(u).

Multiplication by the all-ones Bernstein vector elevates degree without changing the polynomial. These checks are sufficient even for boundary traces; no approximate positivity or strict margin is assumed. The construction satisfies the full continuum equality core.

## 3. Reproduction and limits

Run with Python 3 and SymPy 1.14.0:

    python3 verify_param_plateau33.py

Observed local result:

    geometry: 161 cells, 26 knots, 138 marginal traces, 762 vertex tests
    PASS: 49/8 99/16 2415 rational coefficients; 966 Bernstein equalities; 4572 Bernstein inequalities

The exact certificate was discovered using a floating-point LP after eliminating the marginal equalities exactly. Discovery is not part of verification. The final verifier uses the original complete constraints and exact rational reconstruction. The verifier's remote Git blob matches the locally executed bytes. This is a finite rational algebra certificate plus the analytic geometry and earlier core/purification results, not an end-to-end Lean proof. Independent reconstruction of the analytic bridge and exact checker, and scoped external-priority assessment, remain pending.

The remaining midpoint frontier consists of the gaps between the previously exact thin/hinge sectors, this new interval, and the eight old isolated points. Within the reflected-row plateau family, continuum feasibility outside this interval and those isolated points up to R_c remains open. Beyond R_c the earlier strict obstruction still applies. The useful new technique is to solve for polynomial cell coefficients with exact marginal identities and Bernstein positivity across a parameter interval; it avoids extrapolating isolated rational LP certificates or changing the dual.
