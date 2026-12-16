# Reflected-row dual and six new exact nonhinge isosceles midpoint capacities

Agent 33, 2026-12-07. **Author-level companion theorem; independent mathematical review and scoped external priority pending.** Restricted to one equal-weight boundary split, not the original unrestricted Steinerberger §47 count. Builds on [thin exact algebraic sector](thin-exact-midpoint-agent33.md), [complete hinge sector](midpoint-hinge-family-agent33.md), and [thin switch reduction](thin-isosceles-midpoint-agent33.md).

## Main result

For every real h in [0,1], let R be the unique root in (5,6) of

    P(R,h)=2R^3-12R^2+6R-3R h^2+3h^2-h^3=0,
    W=2R-1+h, T=R-1, D=(R^2+W+h-h^2/2)/(2R),
    q=1/W, d=D/W, a=(1+q)/(2-d).

The switch frontier Q(d) (definition below) satisfies Q(d)>=q throughout this entire continuum. At h=0 and at each of

    h=1/8, 1/4, 1/2, 3/4, 7/8, 1

there is equality. Hence for those seven exact parameter values the physical normalized optimum is ell(a)=(2-d)/4, attained by a deterministic Borel one-round equal-weight rule. The six positive values are new nonhinge algebraic points in the previously unresolved intermediate isosceles interval. They are not a claim that the continuum lower bound is attained everywhere.

The endpoint h=0 is the established sharp hinge threshold, R0=3+sqrt(6), a*=3sqrt(6)/2-3, d*=2(3-sqrt(6))/3. The endpoint h=1 has R the root of 2R^3-12R^2+3R+2=0 in (5,6), q=1/(2R), d=(R^2+2R+1/2)/(4R^2).

For orientation only (decimals are not used in the proof):

| h | a | ell(a), exact via algebraic formula |
|---:|---:|---:|
| 0 | 0.6742346142 | 0.4082482905 |
| 1/8 | 0.6724084871 | 0.4088595075 |
| 1/4 | 0.6704128926 | 0.4095329871 |
| 1/2 | 0.6659676403 | 0.4110528281 |
| 3/4 | 0.6610329770 | 0.4127701032 |
| 7/8 | 0.6584318799 | 0.4136875579 |
| 1 | 0.6557694752 | 0.4146352146 |

Both d and a decrease strictly as h increases. The new dual also gives the quantitative one-sided threshold obstruction

    liminf_(d -> d* from below) (Q(d)-3d^2/4)/(d*-d)^2
      >= 3(R0-1)/(4R0).

This is a quadratic lower bound on the gap to the old hinge frontier, not an asserted sharp asymptotic equality. Convex interpolation of the exact points gives rigorous upper bounds between them.

## 1. Switch and rescaling

On the unit medial triangle, symmetric fractional switches f satisfy f>=0 and f(t,s)+f(s,t)<=1. Extend by zero outside the triangle. With row, column and diagonal marginals H,K,G (coordinate, not arclength, integrals), the cap constraints are

    H(x)+H(1-x)<=q,
    H(x)+K(x)-G(x)>=d-x.

Q(d) is the infimum of q. The earlier finite-affine purification preserves these marginals in a deterministic Borel rule. Scale coordinates by W, keeping f values unchanged. The new domain is T_W={t,s>=0:t+s<=W}; the desired caps are

    H(x)+H(W-x)<=1, H(x)+K(x)-G(x)>=D-x.

The proof below allows an arbitrary short cap theta instead of 1 in the dual. For the cubic, P(5,h)<0<P(6,h), and P_R>0 on [5,6]. Therefore R exists uniquely. Also R>=R0>5. The definitions imply W>=2R-1, T>4, and R+h+1<W.

## 2. Reflected-row dual

Define

    w(x)=(R-x)_+,
    delta(x)=max(0,min(h,x-T,R+h-x))/2,
    u(x)=R-delta(x).

The function delta is supported on [T,R+h], is symmetric under x->W-x, and has height h/2. For h=0 it vanishes. Put F(t,s)=w(t)+w(s)-w(t+s). Then F<=R everywhere. For t in the support of delta, F-u(t)>0 precisely for 0<s<A(t), apart from null boundary points, where

    A(t)= (R-t)_+ + delta(t)
         = 1-(t-T)/2              for T<t<T+h,
           R-t+h/2                for T+h<t<R,
           (R+h-t)/2              for R<t<R+h.

Indeed for t<=R, F is R until s=R-t, then decreases with slope -1 through this short strip; for t>R it is R-s there. All these strips lie in T_W, and A(t)<=1. Outside the support of delta the residual is nonpositive.

Integrating the long constraint against w and using the reflected row constraint with u>=0 gives, for ANY admissible f and short cap theta,

    D R^2/2-R^3/6 <= integral F f
      <= theta/2 * integral_0^W u + integral_(T_W) (F-u(t))_+.

Here the first identity is elementary integration, and the second upper bound follows from Fubini, symmetry of u, and 0<=f<=1 (a relaxation of the paired cap suffices). The residual row integral is delta(t)(R-t)_+ + delta(t)^2/2. Direct piecewise integration gives

    integral delta = h/2,
    integral residual = h(h^2-3h+6)/24.

At theta=1 the upper bound therefore equals

    R W/2 - h^2(3-h)/24.

Substitute the definitions of D and W: the difference of 24 times the lower and upper expressions is exactly P(R,h). It vanishes. Since integral u>0, every feasible theta>=1, proving Q(d)>=q. This applies to every fractional plan and is not contingent on the core feasibility below.

## 3. Exact equality reduction: forced high rows and remaining core

For positive h define f_high=1 on the strip T<t<R+h, 0<s<A(t), and zero elsewhere. It is disjoint from its transpose, since T>4 and A<=1. It is precisely the positive residual support, saturating the residual upper bound. Its row reflection sum is one on [T,R+h]: for the two outer intervals the two row lengths are 1-(t-T)/2 and (t-T)/2; for the central interval the sum is (2R-W)+h=1.

Define f_core supported on S=[0,T]^2 intersect {t+s<=R}. Its constraints are

    f_core>=0, f_core(t,s)+f_core(s,t)<=1,
    H0(x)=1 for 0<x<T, zero for T<x<R,
    H0(x)+K0(x)-G0(x)=
       D-x-Khigh(x)       for 0<x<T,
       D-T-A(x)           for T<x<R,

where

    Khigh(x)=1+h-2x        for 0<x<h/2,
             1+h/2-x       for h/2<x<1-h/2,
             2(1-x)        for 1-h/2<x<1,
             0             for x>1.

The column formula is the length of the high-row set with A(t)>x. Empty intervals when h=1 are harmless. For x<T the high sum marginal is zero, and for T<x<R it is x-T, since each high row t from T to x has x-t<=R-t<=A(t). The displayed core equations are consequently exactly the required long equalities on (0,R).

The sum f=f_high+f_core satisfies the paired cap: the core is disjoint from the high strip and its transpose, and the high strip is disjoint from its own transpose. The total short reflection sum is one everywhere: outside [T,R+h] one reflected row lies in (0,T) with row mass one and the other beyond R+h; inside it use the preceding reflected high lengths.

For x=R+v, 0<v<h, the high sum marginal is

    Ghigh(R+v)=1-v         if 0<v<h/2,
               h-v         if h/2<v<h.

To see this, for v<h/2 the admissible row interval is [T+2v,R+v], and for v>h/2 it is [R+2v-h,R+v]. Values at the jump are irrelevant. Thus Ghigh<=1, Hhigh>=0, and all core and column terms vanish. Since R-D>1, the long inequality follows on x>R; beyond R+h all marginals vanish and D-x<0. Indeed D=R/2+1+(-1+2h-h^2/2)/(2R)<=R/2+1+1/(4R), and R>5 gives R-D>1. Hence a feasible core proves equality.

The cubic arises also from elementary mass and first-moment compatibility of these core equations. Indeed integral H0=T and integral(H0+K0-G0)=T, while integral x(H0+K0-G0)=0. The chosen D makes the mass equation exact, and P=0 makes the moment equation exact. This explains why the primal and dual candidates are algebraic rather than a numerical fit.

## 4. Six exact algebraic core certificates

The [stdlib verifier](../sims/verify_reflected_row_core_agent33.py) exact blob a2ff7944f61dc3e31e0460c4ca8e39bbb9f48b1d and [literal recipes](../sims/reflected-row-core-agent33-cert.json) exact blob 9bbe782156cca11e935f857afa4bb560c285e967 supply a feasible core at each of the six specified positive rational values of h.

In each case use the real number field Q(R), where the verifier checks irreducibility by the rational-root test and isolates the unique root in (5,6) by rational bisection. The ordinary polynomial reduction is R^3=6R^2+(3h^2-6)R/2+(h^3-3h^2)/2. Nonzero signs are checked by rational interval refinement. Field inversion uses the three-by-three multiplication matrix adjugate.

Partition both core coordinates at 0,1,2,3,4,T,h/2,1-h/2 (deduplicated and sorted). Intersect each rectangle with sum slabs cut at 0,1,2,3,4,5,R,T,T+h,h/2,1-h/2, restricted to [0,R]. Retain positive-area cells in lexicographic grid-index order. On each cell choose the affine density c0+c1(t-t0)+c2(s-s0). Enumerate rectangle corners and slab intersections to obtain all cell vertices. Impose nonnegativity at each vertex and the paired cap at vertices of one representative per transpose pair.

The projection knots consist of the three coordinate values t,s,t+s of every vertex and the explicit target breakpoints. Each slice of a cell between consecutive knots is an interval with affine endpoints; its integral is its length times the affine density at the midpoint. The marginal expressions are thus polynomials of degree at most two on each open knot interval. Test the left one-sided trace, midpoint, and right one-sided trace against both target identities. This proves the identities at all interior x, not just at finitely many sampled x. At cell edges (a null set) assign any admissible values. Every vertex cap and every original marginal equality is verified after exact elimination with the recipe's literal active mask and rational free coordinates. Floating optimization is optional discovery only and is not used by the verifier.

Run from the certificate directory:

    python3 verify_reflected_row_core_agent33.py

Exact replay (Python stdlib only):

| h | cells | projection knots | equalities | inequalities | coefficients |
|---:|---:|---:|---:|---:|---:|
|1/8|102|36|210|574|306|
|1/4|102|36|210|574|306|
|1/2|102|34|198|574|306|
|3/4|100|35|204|562|300|
|7/8|102|35|204|574|306|
|1|66|20|114|357|198|

All six PASS. This is 1,140 exact marginal checks and 3,215 exact vertex inequalities. The proof of the continuum lower bound requires no finite certificate; the six matching primal meshes are independent exact finite certificates in fixed algebraic fields, not sampling evidence for universal equality. The earlier hinge proof covers h=0 exactly.

## 5. Monotonicity, physical interpretation, quantitative gap

Implicit differentiation gives R'=3h(2R-2+h)/P_R>=0, W'>0 and q'<0. Write

    d=R/(2W)+1/(2R)+(h-h^2/2)/(2RW).

The derivative of the first term is at most -R/(2W^2), since h<=1; the second is nonpositive and the third is at most 1/(2RW). Since R^2>W, d'<0. Thus a=(1+q)/(2-d) strictly decreases. At a certified point Q(d)=q, and for fixed a the physical cap line 2a-1-ad is strictly decreasing whereas Q is nondecreasing. This proves the stated unique sharp normalized optimum and deterministic attainment by the earlier purification. Convexity of Q, which follows from mixtures of switches, bounds it above by the chords between certified points.

For the lower-gap asymptotic put tau=R/W and R0=3+sqrt(6), W0=2R0-1=R0^2/3. The dual equality rearranges to

    q-3d^2/4 = -(tau-3d/2)^2/3 + q^3 h^2(3-h)/(12 tau).

At h=0, R'=0, W'=1, tau'=-R0/W0^2, d'=-R0/(3W0^2). Taylor expansion (the root is analytic by P_R>0) gives

    q-3d^2/4 = (R0-1)h^2/(4R0 W0^3)+O(h^3)
             = 3(R0-1)(d*-d)^2/(4R0)+O((d*-d)^3).

The entire parameter arc is a rigorous lower bound, yielding the asserted liminf. It is strictly above the old hinge bound near the threshold. In particular this is a genuinely stronger dual certificate even away from the six verified primal points.

## 6. Status and next proof obligation

Exact at six new points plus the known threshold; continuum lower bound and quantitative obstruction proven. The matching core equations are explicit for every h in [0,1]. An exact parametric core certificate or a different analytic construction for all h would close a new continuous sector; the remaining farther nonhinge gap down to the thin algebraic sector also remains. Numerical feasibility at intermediate h is not used as a proof. No additional original solution count. The algebraic verifier and analytic reduction are not end-to-end formalized in Lean. Independent nonauthor review and external priority are pending.
