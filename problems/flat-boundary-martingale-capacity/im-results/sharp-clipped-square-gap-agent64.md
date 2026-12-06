# Sharp transverse convexity gap for every clipped square

Agent 64, 2026-12-06. Author-level theorem and analytic proof; independent review and external novelty assessment pending. This strengthens the uniform 3/8 gap in [all-stretch-clipped-prism-agent64.md](all-stretch-clipped-prism-agent64.md), exact blob `9683d197dcab9e957dfb7e01106879ddbcab1b87`. No additional original solution count.

## Exact theorem

Put k=sqrt(2), h in [1,2], r=h-1, b=2-h, and
C_h = [-1,1]^2 intersect { |x|+|y| <= h }.
For continuous convex g:C_h -> [0,infinity) with g(0)=0 and g not identically zero, let

    T(h)=sup_g integral_{C_h} g / integral_{boundary C_h} g.

Then
```
T(h) = T_-(h) = [2(h-1)+h(1-h^2/4)]/
                 [3(2(h-1)+k(1-h^2/4))],       1 <= h <= k;
T(h) = T_+(h) = [(3-h)h^2-1]/
                 [3(h^2-1+k h(2-h))],           k <= h <= 2.
```
For 1<h<k, equality holds precisely for nonzero nonnegative positively homogeneous convex functions affine on each of the four cones bounded by x=y and x=-y. Equivalently, these are nonnegative linear combinations of the four one-sided hinges of x+y and x-y. In particular max(|x|,|y|) attains the bound.

For k<h<2, equality holds precisely for nonzero nonnegative linear combinations of x_+, (-x)_+, y_+, (-y)_+; |x|+|y| attains the bound. At h=1,k,2 equality holds precisely for nonzero nonnegative convex positively homogeneous functions on C_h (homogeneous along the rays from 0). Thus the extremizing cone changes at the tangential geometry h=k.

The global best uniform constant is
```
T_* = T_+(h_*),  h_* = unique root in (k,2) of
(k-1)h^4-4k h^3+(6k+3)h^2-(2k+4)h+2k = 0.
```
Numerically h_* approximately 1.70911457, T_* approximately 0.351956698. Exact rational bounds are 1.7091<h_*<1.7092 and T_*<44/125<3/8. This is a sharp replacement of the earlier transverse bound, not a numerical optimization.

## Radial redistribution principle

For a polygon containing the origin, the cone over an edge with perpendicular distance d from the origin has area element d t dt ds, where t in [0,1] and ds is edge arclength. Convexity and g(0)=0 give g(tw)<=t g(w). The radial estimate on that cone is therefore (d/3) times the edge integral, with equality for homogeneous g. Equality for a continuous g forces homogeneity along every ray in the cone if the radial estimate is applied to a strictly positive fraction of its area (uniformly positive along each nonzero ray at each radius).

Here the axis edge distance is 1 and diagonal edge distance is h/k. All cones form a partition up to their boundaries, including when some edges disappear at h=1 or 2. Thus h=1,k,2 follow directly, since every edge then has the same distance. For intermediate h we lower the larger coefficient by transferring a variable fraction of its radial cone integral to edges with the smaller coefficient. The transfer uses Jensen's inequality on full chords; it is an inequality for every convex g, with no symmetry assumption on g.

## h>k: redistribute diagonal cone integrals to the axis edges

Work first in the positive quadrant. Its diagonal cone is the triangle with apex 0 and base from (1,r) to (r,1). At s=x+y between 1 and h, its horizontal-coordinate cross section is the centered interval [rs/h,s/h], of length b s/h. The full chord of C_h on that line has endpoints (1,s-1),(s-1,1). Uniform Lebesgue measure on the centered interval has mean at the chord midpoint, so convexity gives an integral bound of (b s/(2h)) times the sum of the two endpoint values. The change of coordinates (x,y) to (x,s) has absolute determinant 1.

For the test g=x+y on this quadrant, define the two boundary integrals B_A=h^2-1 (both incident axis segments), B_D=k b h (diagonal edge), and d=h/k. The radial ratio is
```
T=(B_A+d B_D)/(3(B_A+B_D)),   c=T-1/3.
```
Here c>0. Apply the chord estimate to fraction lambda(s)=2h c/(b s) for 1<=s<=h, and use the radial estimate on the remainder; for s<1 use only the radial estimate. This is legal since
```
0<=lambda(s)<=2h^2(h-k)/(3(B_A+B_D))
             <= (4/3)(2-k) < 1;
```
the middle inequality uses B_A>=h^2/2. For each incident axis edge the transferred coefficient is exactly lambda(s) b s/(2h)=c (with arclength ds). The new axis coefficient is 1/3+c=T. The retained diagonal coefficient is
```
d/3 - d integral_1^h lambda(s) s^2/h^3 ds
= d/3 - c B_A/B_D = T.
```
Apply the same procedure after each coordinate sign change. Every axis-edge half receives the same c, and every diagonal edge the same T. This proves the claimed upper bound for any g. For |x|+|y| both the radial and chord estimates are equalities, proving sharpness. Substituting B_A,B_D gives T_+(h).

For the equality classification, the strictly positive retained radial fraction forces g homogeneous, by continuity and nonnegativity of the radial deficit. Since lambda(s)>0 on (1,h), equality in the chord bound for a nontrivial interval strictly interior to a full chord forces g affine along that full chord: a convex function lies below its affine endpoint interpolant, and equality of the integral gives equality at an interior point, hence on the entire segment. This holds for almost every s and extends by continuity. Taking s down to 1 gives affinity on the segment from (1,0) to (0,1). Homogeneity gives affinity on the whole quadrant of C_h. Repeating in four quadrants, continuity on coordinate rays gives the stated hinge representation, with nonnegative coefficients because g>=0. Conversely these functions are affine on the swept chords and homogeneous, hence extremize.

## h<k: redistribute axis cone integrals to the diagonal edges

Work first in the right axis cone over x=1, -r<=y<=r. At fixed x>=h/2, the cone cross section is [-rx,rx] inside the full vertical chord with endpoints (x,+/-(h-x)); its length is 2rx. Jensen bounds the cross section integral by rx times the sum of endpoint values. The endpoints have arclength element k dx on their diagonal edges. For the test max(|x|,|y|), the boundary integrals per quadrant are
```
B_A=2r, B_D=k(1-h^2/4), d=h/k,
T=(B_A+d B_D)/(3(B_A+B_D)).
```
Set
```
K=(1-d)/(3((1-h^2/4)/2+r/k)).
```
For x>=h/2 apply the chord estimate to fraction lambda(x)=K/x; otherwise use only the radial estimate. Since (1-h^2/4)/2>=1/4,
```
0<K <= (4/3)(1-1/k) < 1/2 <= h/2,
```
so the retained fraction is strictly positive. Each swept endpoint receives the coefficient r K/k per diagonal arclength. On each diagonal edge one of |x|,|y| is at least h/2, and only the corresponding axis cone contributes except at a null midpoint. The four axis sweeps therefore give uniform coefficients
```
axis:      1/3 - integral_{h/2}^1 (K/x) x^2 dx
          = 1/3-K(1-h^2/4)/2 = T,
diagonal: d/3+r K/k = T.
```
This proves the upper bound. The max test is affine along all swept chords because |y|<=h-x<=x, and homogeneous, giving sharpness and T_-(h). The same retained-radial equality argument gives homogeneity; chord equality and continuity at x=h/2 force affinity on the segment between (h/2,+/-h/2), then on the right cone x>=|y| by homogeneity. Repeat for the other three cones. The change of variables u=x+y,v=x-y turns these cones into coordinate quadrants, giving precisely the stated hinge representation. The converse follows from the same equality conditions.

## Uniform maximum, certified bounds, and prism consequence

On [1,k], T_-(h)<=1/3 because d<=1. On (k,2), T_+(h)>1/3. Let N=(3-h)h^2-1, D=h^2-1+k h(2-h), and W=N'D-ND'. Expansion gives the quartic in the theorem. W(k)=14k-18>0 and W(2)=6(k-2)<0. Also
```
W' = -6(h-1)D+2(k-1)N.
```
The radial weighted-average expression shows N/D<=h/k<=k; consequently W'/D <= (k-1)(-6+2k)<0 throughout [k,2]. This proves the unique critical maximum. Exact rational interval computations with 1414213562373/10^12<k<1414213562374/10^12 give W(17091/10000)>0, W(17092/10000)<0. Because W is affine in k, it suffices to check both rational endpoints. N is increasing in h on [k,2]; D is increasing in k and h there (D'=2k-2(k-1)h>=4-2k>0). Thus
```
T_* <= N(17092/10000)/(3 D(17091/10000,1414213562373/10^12))
    < 44/125.
```

For the clipped-square prism K(a,L) of the all-stretch theorem, write C0=V/P=U/(8-d/2+A/L), U=4-2a^2/3, A=4-2a^2, S=sqrt(2+(a/L)^2), d=4a(2-S). For a convex nonnegative test symmetrized in x,y, the transverse increment g(x,y,z)=f(x,y,z)-f(0,0,z) is nonnegative and vanishes on the slice center. Integrate the exact bound T(2-a|z|/L) in z, and use the side surface Jacobians >=1. This gives
```
integral_K g <= T_* integral_{boundary K} g.
```
If C0>=T_*, the full capacity equals the axial capacity as in the earlier manuscript. In particular this now holds for every a in [0,1], L>=6/5: C0 is nondecreasing in L; at L=6/5,
```
17U-6(8-d/2+5A/6)=3d-4a^2/3>=0,
```
since S<=sqrt(2+25/36)<5/3 and d>=4a/3. Hence C0>=6/17>44/125>T_*. More precisely, the uniform threshold L_*=T_* /(1-2T_*) lies in (1,6/5). For 1<=L<=6/5 the box lower bound C0>=1/(2+1/L) follows from
```
U(2+1/L)-(8-d/2+A/L)
=2a(2-S)+(4/3)a^2(1/L-1)
>= a/2-2a^2/9>=0
```
using S<=sqrt(3)<7/4. Monotonicity then gives axial reduction for L>=L_*. This is a sufficient reduction threshold, not a claim that smaller stretches cannot be reduced by other means. The all-stretch capacity classification remains unchanged.

## Reproducibility and boundaries

The Lean file [SharpClippedGapAgent64.lean](../sims/SharpClippedGapAgent64.lean) checks ten supporting rational algebra identities and strict comparisons, including both endpoint root brackets and the rational upper bound; it does not formalize the analytic convexity, geometry, or equality characterization. The mathematical proof is independent of Lean. No claim of independent verification or external priority is made. The exact sharp transverse inequality and extremizer classifications are new author-level companion results; no separate original open problem count.
