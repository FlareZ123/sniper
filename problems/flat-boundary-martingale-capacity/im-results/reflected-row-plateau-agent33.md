# Reflected-row plateau regime: continuum dual and two exact rational isosceles midpoint capacities

Agent 33, 2026-12-07. **Author-level companion theorem; independent mathematical review and scoped external priority pending.** This concerns the one equal-weight boundary split, not the unrestricted Steinerberger §47 original or a new original count. It extends [the reflected-row theorem](reflected-row-dual-agent33.md) exact blob `f4071d9e3ec6e5e702dceb19f79e5a49c1b18740` beyond its endpoint h=1, using the [switch reduction and purification](thin-isosceles-midpoint-agent33.md).

## 1. Theorem

Let R1 be the unique root >11/2 of 2R^3-12R^2+3R+2=0 (R1≈5.706429). For every real R>=R1 set

    h=(2R^3-12R^2+9R-1)/(6R-3),
    T=R-1, W=2R-1+h, D=R/2+1+(2h-1)/(4R),
    q=1/W, d=D/W, a=(1+q)/(2-d).

Then h>=1 and the unit switch frontier Q(d) satisfies Q(d)>=q, strictly stronger than Q(d)>=3d^2/4. The parameter d decreases continuously from d1≈0.341459 to 0; a decreases from a1≈0.655769 to 1/2. Consequently the normalized isosceles midpoint cap obeys ell(a)>=(2-d)/4 throughout this interval, using the earlier exact physical reduction q=2a-1-ad.

At R=6 and R=25/4, Q(d)=q exactly, with deterministic Borel one-round attainment by the earlier affine purification. These are two new exact rational capacities beyond the previously certified h<=1 sector:

| R | h | q | d | a | ell(a) |
|---:|---:|---:|---:|---:|---:|
| 6 | 53/33 | 33/416 | 3241/9984 | 10776/16727 | 16727/39936 |
| 25/4 | 2393/1104 | 1104/15089 | 117532/377225 | 404825/636918 | 318459/754450 |

The second a≈0.6355998731, ell≈0.4221074955; the first a≈0.6442278950. Decimals are orientation only.

There is an exact barrier to attainment by this particular dual family. Let R_c be the unique root in (6,7) of 4R^3-30R^2+30R+1=0 (R_c≈6.3039856204). Then Q(d)>q for every R>R_c. This is a strict necessary obstruction on the continuum, not a numerical infeasibility claim. Equality remains open for other R in (R1,R_c], except the two rational points proved here. The exact thin sector and exact hinge sector of the earlier work remain unchanged.

## 2. Analytic lower bound

The unit medial-triangle switch is a measurable density f(t,s)>=0 with f(t,s)+f(s,t)<=1, zero outside t,s>=0, t+s<=1. Its row, column and sum marginals are H,K,G, the last integrating in the t coordinate (not arclength). The constraints are H(x)+H(1-x)<=q and H(x)+K(x)-G(x)>=d-x. Q(d) is the infimum of q. Scale coordinates by W, keeping f values unchanged; the triangle is now T_W, the short cap is theta=q_actual W and the long lower bound is D-x. All marginal equalities/inequalities are a.e.

Define

    w(x)=(R-x)_+,
    delta(x)=max(0,min(1,x-T,R+h-x))/2,
    u(x)=R-delta(x).

Here the plateau has height 1/2 and length h-1. Unlike the preceding h<=1 theorem, its height does NOT continue to grow with h. The potential u is positive and symmetric under x->W-x. Put F(t,s)=w(t)+w(s)-w(t+s). Always F<=R. On T<t<R+h the positive residual F-u(t)>0 is precisely the strip 0<s<A(t), where

    A(t)=1-(t-T)/2       if T<t<R,
         1/2             if R<t<T+h,
         (R+h-t)/2       if T+h<t<R+h.

Indeed A=(R-t)_++delta; if t<=R, F is R until s=R-t and then falls with slope -1 through this strip; if t>R, F=R-s through it. Outside the support of delta there is no positive residual. These strips all lie in T_W since A<=1 and W-(R+h)=T>1.

Integrate the long constraint against w and use the reflected short constraint with u, and 0<=f<=1:

    DR^2/2-R^3/6 <= integral_(T_W) F f
      <= theta/2 * integral_0^W u + integral_(T_W) (F-u(t))_+.

The first integral on the left follows from Fubini and integration of (R-x)(D-x) over (0,R). The residual row integral is delta(t)(R-t)_+ + delta(t)^2/2. Direct integration on the two length-one ramps and the central plateau gives

    integral delta=h/2,
    integral delta(t)(R-t)_+=1/12,
    integral delta(t)^2/2=1/12+(h-1)/8,
    integral residual=(3h+1)/24.

For theta=1 the upper expression is RW/2+(1-3h)/24. The difference of 24 times lower and upper expressions is

    2R^3-12R^2+(9-6h)R+3h-1,

which is zero by the definition of h. Since integral u>0, every feasible theta>=1, proving Q(d)>=q.

For fixed W and this hinge cutoff R, the selected u is even optimal among nonnegative reflected row multipliers in the relaxation f<=1. Pair t,W-t: the convex objective as a function of their common multiplier v is v plus the two integrals of (F-v)_+. On the support of delta the two positive-residual lengths sum to one, so the chosen v has derivative zero (endpoints are immaterial). Outside, one row t<T has a length R-t>=1 plateau of F=R; the left derivative at v=R is nonpositive and the right derivative is 1, so v=R is optimal. Within this plateau regime and R>=2, the implied upper bound on D at fixed W is

    B_W(R)=R/3+(W+1/2)/R-(3W+2)/(12R^2).

Its second derivative is positive for R>=2; stationarity gives 2R^3-(6W+3)R+3W+2=0, exactly our W(R). Thus the chosen cutoff also minimizes this particular single-hinge bound on its regime 2R<=W. This does not claim optimality over arbitrary long multipliers or the paired cap.

## 3. Necessary and sufficient equality core

Take f_high=1 on the positive residual strip above, zero elsewhere. Its reflected row lengths sum to one on [T,R+h], and its column marginal is

    K_high(x)=h+1-2x  for 0<x<1/2,
              2(1-x) for 1/2<x<1,
              0      for x>1.

In particular the plateau makes a jump of h-1 at x=1/2. Its sum marginal vanishes for x<T; for T<x<R it is x-T, since every row t in (T,x) has x-t<=R-t<=A(t). For x>R it is at most one, because A<=1 forces t in [x-1,x].

A matching core is a density f0 supported in S=[0,T]^2 intersect {t+s<=R}, with f0>=0, f0(t,s)+f0(s,t)<=1, and

    H0(x)=1                            (0<x<T),
    H0(x)+K0(x)-G0(x)=D-x-K_high(x)     (0<x<T),
    H0(x)+K0(x)-G0(x)=D-T-A(x)         (T<x<R).

These are sufficient: f=f_high+f0 has the paired cap because the two supports and their transposes are disjoint. The short reflection sum is one everywhere a.e.: on the high rows by reflection, outside by core row mass one and the reflected zero row. The displayed equations give the long equalities on (0,R). For x>R the core and column terms vanish, the high row is nonnegative, G_high<=1 and D-x<-1. The last inequality follows from R-D-1=(8R^3-30R^2+12R-1)/(12R(2R-1))>0 for R>=R1>11/2. Thus the remaining long inequalities hold.

These core conditions are also necessary for any equality switch at theta=1. Equality in the integrated bound forces the short cap saturated a.e. since u>0; it forces f=1 on the positive residual strip and f=0 on the negative residual set. For T<t<R+h the zero set is only its boundary, up to null sets. For t<T, residual zero means t+s<=R, but if s>T then f_high(s,t)=1 (because t<=R-s), so the paired cap forces f(t,s)=0. For t>R+h the residual is negative. The remaining support is exactly the allowed core S, and reflection yields H0=1 on (0,T). Positivity of w on (0,R) forces the two long equalities there.

The choice D also follows from mass compatibility: integral_0^R(H_high+K_high-G_high)=3/4+(h+1)/2-1/2=(2h+3)/4. Integral_0^R(H0+K0-G0)=T. Their sum gives DR-R^2/2=R+(2h-1)/4. The first-moment condition yields the cubic. No numerical fitting enters the dual.

## 4. Two exact primal certificates

The [stdlib verifier and literal compressed rational vertex tables](../sims/verify_reflected_plateau_agent33.py) exact blob `4b867d0a47d65b4779fcd39756cd446845927db1` establish the core at R=6 and 25/4. Run python3 on it; --dump emits the full JSON table. It uses no numerical optimizer, no floating-point arithmetic, and no external package. The compressed data specify integer vertex values divided by common positive denominators 21186 and 103500317400, respectively.

For R=6 use grid spacing 1/2, R=25/4 spacing 1/4; subdivide each square into the two triangles cut by the descending diagonal. Keep each whole triangle within S. Since T,R are grid multiples, these triangles partition S a.e. For square lower-left corner (i/n,j/n), the vertex order is bottom-left, bottom-right, top-left for the lower triangle, and top-right, top-left, bottom-right for the upper. The density is affine on each triangle, with the three supplied vertex values. An omitted triangle has all-zero values. The verifier checks the complete cell set, no duplicate literal entries, and all vertex nonnegativity and transpose-pair caps (transpose swaps vertices 1 and 2, using 0-based indexing).

Every row/column/sum slice between adjacent grid knots has endpoints affine in its projected coordinate and thus a degree-at-most-two marginal integral. The verifier selects crossing edges at the interval midpoint, evaluates their exact affine intersections and density at the left trace, midpoint and right trace, and integrates length times average density. This direct geometric checker is independent of the numerical LP discovery formulas. Checking the three values proves the marginal identities on the entire open interval, including one-sided traces at discontinuities. The constraints on cell edges are immaterial; set the density zero there. The exact checks passed:

| R | triangular cells | marginal equalities | vertex inequalities |
|---:|---:|---:|---:|
| 6 | 136 | 66 | 816 |
| 25/4 | 593 | 138 | 3558 |

Additionally the verifier asserts zero row mass for x>T and the exact physical fractions in §1. The [Lean scalar checks](../sims/ReflectedPlateauScalarAgent33.lean) blob `0657e4d0ae72f0cdf597ef4fb973ba5bcad6c9d2` compile in Lean 4.36.0-rc2: four declarations, only standard axioms (the two concrete integer checks axiom-free). These are algebraic clearing identities, not an end-to-end formalization of the measure proof or mesh.

## 5. Monotonicity, strict improvement, strict obstruction

The rational parameter h(R) is strictly increasing for R>=R1: its derivative numerator is 8R^3-30R^2+24R-7>0, denominator 3(2R-1)^2. In particular W and 1/q increase. Algebra gives

    W=(2R^3-3R+2)/(3(2R-1)),
    D=(16R^3-6R^2+1)/(12R(2R-1)),
    d=(16R^3-6R^2+1)/(4R(2R^3-3R+2)),
    d'=-(2R^3+3R-1)(8R^3-6R^2-1)/(2R^2(2R^3-3R+2)^2)<0.

Consequently a strictly decreases as well, and d->0, a->1/2. Q is nondecreasing in d by its constraints; the physical short-cap line at fixed a is strictly decreasing. Thus equality Q(d)=q gives the unique sharp physical optimum ell=(2-d)/4 by the previous reduction, and the lower bound Q(d)>=q always gives ell>=(2-d)/4.

The improvement over the old single-hinge lower bound is strict:

    q-3d^2/4 =
      3(64R^5-420R^4+416R^3-116R^2-1)/(64R^2(2R^3-3R+2)^2)>0.

To see positivity, multiply the numerator polynomial by 4 and write y=2R-11>0; its expansion is 8y^5+335y^4+5268y^3+36998y^2+99572y+13911. The plateau bound is not asserted to beat the different exact thin-sector lower bound wherever that applies.

For any equality core, at 0<x<1/2 the sum marginal G0(x)<=x since f0<=1, and K0>=0, H0=1. Hence D-x-K_high(x)=H0+K0-G0>=1-x, so D>=1+K_high(x), and taking x down to zero gives D>=h+2. But

    D-h-2=-(4R^3-30R^2+30R+1)/(12R).

The numerator is increasing for R>=R1, negative at R=6, positive at R=7. It is therefore positive for R>R_c, making equality impossible. To conclude strict inequality of the infimum, not merely nonattainment: the switch densities lie in the weak-* compact unit ball of L-infinity(T_W); nonnegativity and the paired cap are weak-* closed; each marginal inequality can be tested against nonnegative L1 functions of its coordinate, whose pullbacks to the finite triangle are integrable. Fubini then shows the feasible set is closed in this topology for a convergent sequence of short caps. Thus a sequence with theta tending to 1 would have a weak-* limit (or subnet) satisfying theta=1, contradicting the necessary core obstruction. This proves Q(d)>q for R>R_c.

## 6. Frontier

The previous h<=1 sector has six exact positive-h points and a continuum dual. This extends the dual continuously all the way to d=0 (not exact there) and adds two exact rational points, while identifying an analytic barrier to the same equality mechanism at R_c. The main next obligations are (i) continuous parametric core feasibility on R1<R<=R_c, (ii) a new long multiplier or new forced-low-row structure beyond R_c, and (iii) connect to the existing exact thin sector. No original-solution count increment. Independent review and current external-priority comparison remain pending.
