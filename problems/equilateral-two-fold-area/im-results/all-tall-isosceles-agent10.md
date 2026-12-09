# Exact two-fold optimum of every isosceles triangle at least as tall as the equilateral shape

Agent 10, 2026-12-02, issue #2180. **New full analytic companion theorem, awaiting independent mathematical review and scoped novelty assessment.** This closes the intermediate interval sqrt(3)<s<2 left by the preceding [s>=2 theorem and global stability proof](isosceles-and-global-stability-agent10.md), exact blob 855fcbd0fb619879f4cd4b45e969730200e5e84a, checkpoint 5b78e51d791180d74f9acb0ba3f114aabfe75acc. The method is a weighted harmonic-area comparison of two triangular components, with a coupled bound on offset and angular mismatch. Agent5's directional input and Agent51's equilateral axis-separation argument (blob 4d770e35dbe6f93409874b40b675cbd341a6ac43) are essential starting evidence. The result is not a new separately counted original.

**Theorem.** For an isosceles triangle of physical vertices (0,0),(s,1),(s,-1), with s>=sqrt(3), the exact minimum relative silhouette area after two straight folds acting through all layers is

    k_s = sqrt(s^2+1)/[2(s+sqrt(s^2+1))].

For s>sqrt(3) equality requires the unique symmetry axis first and the smallest-angle bisector of the resulting right triangle second, up to original symmetry and retained-side isometries. For s=sqrt(3), any of its three medians may be used. Both folds are admissible, and the lower bound holds with arbitrary noncutting creases allowed.

The range s>=2 was already proved in the preceding manuscript, including the boundary s=2; here prove sqrt(3)<=s<=2. In particular the troublesome interval between the equilateral and s=2 shapes is now fully covered, not merely localized.

## 1. Directional input and reduction to three vertex sectors

As in the preceding manuscript Sections 1–2, for a given triangle and direction write D for the inverse of its maximum doubly covered fraction. The one-fold area is at least |T|(1-1/D). In normalized projection coordinates with vertices (0,0),(t,mt+1),(1,m), m>=0, put x=2mt,y=2m(1-t); D=x+2+|y-1|. The finite angular events are projection ties, V=0, and internal angle-bisector directions. In every intervening sector D is strictly concave in the physical angle (1 plus a positive sinusoid of twice the angle). At a bisector between adjacent sides p<=q, D=1+q/p and the unique optimal offset is through the vertex. At perpendicular to a side S it is 2+|X^2-Y^2|/S^2, and V=0 gives D=3. These facts are exactly the directional formula and angular argument in Agent51 Section 1.

When the rays of lengths L>=w at a smallest angle eta make positive angles alpha, eta-alpha on opposite sides of the crease direction, and the longer-ray endpoint projects farther, the explicit form is

    x+y=(L/w) sin(2alpha)/sin(eta),
    y=1+sin(2alpha-eta)/sin(eta).

At alpha=eta/2+h and eta/2-h respectively the formulas are

    D=1+(L/w)sin(eta+2h)/sin(eta),
    D=1+[(L/w)sin(eta-2h)+2sin(2h)]/sin(eta).          (1)

These formulas and elementary trigonometric estimates will give a directional cusp for each comparison triangle.

The symmetry fold of the original triangle yields a right triangle of normalized area 1/2 and sides (1,s,L0), L0=sqrt(s^2+1). Its smallest-angle bisector produces k_s. Thus it suffices to classify tuples with final area F<=k_s. The first direction must have

    D_first <= D0=1+L0/s,                            (2)

since the second fold leaves at least half the first area. Each first cut part must also have area >=1-2k_s, because the first silhouette has area <=2F<=2k_s and contains an isometric image of each part.

The three vertex angular sectors partition the unoriented direction circle: each incident pair of sides gives an arc consisting of lines through that vertex into the triangle interior, avoiding the direction of the opposite side. These are precisely the three open arcs between consecutive side directions. Boundaries (parallel to a side) have D=3 here: the triangle is acute, so the extreme projections are the endpoints of that side. By (2) boundary directions cannot compete. Treat the symmetry-apex sector first, then either equivalent base-vertex sector.

## 2. Symmetry-apex sector for all sqrt(3)<=s<=2

Use metric s^2 dx^2+dy^2 in coordinates T=conv((0,0),(1,1),(1,-1)), area one. Reflect by symmetry so first direction theta satisfies 0<=theta<gamma=arctan(1/s), and put a=s tan(theta), b its vertical intercept. For 0<=a<1 the directional formula gives (as in the preceding proof)

    D_first-2=a(s^2+3-2a)/(s^2+a^2).

This is increasing in a on [0,1] because the derivative numerator is (s^2+3)(s^2-a^2)-4as^2 >= (s^2-3)(s^2+1)>=0. In fact (2) implies a<2/25 uniformly for s>=sqrt(3): set a0=2/25, t=s^2>=3, c=3-2a0-a0^2>0. The left side of the desired comparison after multiplication by t is a0[t+ct/(t+a0^2)], of derivative >=a0; the right side is t(D0-2)=1/(sqrt(1+1/t)+1), derivative <=1/(8t^2)<=1/72<a0. At t=3 the left is larger, since D_first-2=292/1879 and 3(2171/1879)^2>4. Hence all competing directions have a<2/25.

For 0<=a<=2/25 put w=sqrt(s^2+a^2), theta=arctan(a/s), L0=sqrt(s^2+1). The comparison triangles have sides proportional to (1+/-a,w,L0) and smallest angles eta=gamma+/-theta. We now show uniformly for this range

    D >= D*=1+L0/w + 2 min(h,1/20),                 (3)

where h is distance from their smallest-angle bisector; here the right side means (1+L0/w)+2 min(h,1/20). Indeed gamma>=arctan(1/2)>11/24, gamma<=pi/6, theta<6/125, hence 2/5<eta<3/5. For h<=1/20 both ray angles lie in (0,7/20). Since w^2/L0^2<=2504/3125<81/100 and cos(7/20)>9/10, the longest endpoint projects farther. Apply (1). The first derivative is 2(L0/w)cos(eta+2h)/sin(eta)>2, using cos(7/10)>3/4. The second derivative is [4cos(2h)-2(L0/w)cos(eta-2h)]/sin(eta)>2, using cos(1/10)>=199/200, L0/w<=2/sqrt(3)<7/6. All other events have D>=12/5: the perpendicular to the longest side gives 3-(2+/-2a)/L0^2>=123/50, the perpendicular to the middle no smaller, the perpendicular to the shortest gives 2+(1-/+a)/(1+/-a)>=2+23/27, the other bisectors give at least 1+(5/3)/(27/25)>12/5, and V=0 gives 3. As D*<13/6, concavity after inserting the two boundaries h=1/20 proves (3) globally.

For noncrossing creases b>=0 or b<=-a, retain the side containing a median half-triangle. Its optimal one-fold area is k_s by (3) at a=0, uniquely at the smallest-angle bisector through the apex. Except for the exact median, the unchanged portion contains positive area of the other half. That region folds outside the optimal half-triangle silhouette by the angular-sector argument of the preceding manuscript Section 2.3. Thus strict inequality unless a=b=0.

For crossing creases -a<b<0, form the same two extended triangles U,V' as in the preceding manuscript Section 2.4: their side ratios are (1-a,w,L0),(1+a,w,L0), their areas sum to 1+E with tip E<=a^2/(1-a^2), and each area is >=(1-a)/2>=23/50. Their optimal second axes differ by theta. One triangle has distance at least theta/2 from the actual second direction, so (3) increases its D by at least theta. Now theta>49a/100, since arctan u>=u/(1+u^2), s<=2 and a/s<=2/(25sqrt(3)). Also D*(D*+theta)<(13/6)(13/6+6/125)<24/5. The extra folded area of this triangle is therefore

    g > (23/50)(49/100)a/(24/5) = (1127/24000)a.

Set k_{s,a}=L0/[2(w+L0)]. The two-triangle comparison, including the removed tip, gives

    2F >= 2k_{s,a}-(1-2k_{s,a})E+g.

The total possible baseline loss obeys

    2(k_s-k_{s,a})
       = [L0/(s+L0)] (w-s)/(w+L0)
       <= (7/13) a^2/(4s^2) <= (7/156)a^2,
    (1-2k_{s,a})E <= (9/19)(625/621)a^2.

Their sum is <(53/100)a^2. Since a<=2/25,

    2F > 2k_s + [(1127/24000)-(53/100)(2/25)]a
       > 2k_s + a/250.

Thus F>k_s+a/500 for every competing crossing direction in this sector. The symmetry-axis tuple is the unique equality case here.

## 3. Base-vertex chart and first-direction localization

Now suppose the first direction lies in either base-vertex sector. At the chosen base vertex, choose the horizontal axis pointing to the perpendicular foot on the opposite side; orient the vertical axis toward the original apex. Scale half the opposite side to length one. In coordinates the triangle is

    T=conv((0,0),(1,p),(1,-q)),  metric H^2 dx^2+dy^2,
    e=(s^2-3)/(s^2+1) in [0,1/5],
    p=1+e, q=1-e,
    H^2=(3+e)(1-e)=3-2e-e^2.

Indeed the opposite side has original length L0, the altitude 2s/L0, and the foot divides it in fractions (s^2-1)/(s^2+1), 2/(s^2+1). Multiplying by 2/L0 gives the displayed metric and base heights. Put r=sqrt(1-e), S=sqrt(3+e), so H=Sr. The adjacent ray lengths in this chart are L_u=2 and L_v=2r, while the target k_s=1/(2+S). Coordinate area is one.

Write the first crease y=ax+b with signed slope -q<a<p (vertex sector). Let w^2=H^2+a^2, C=H^2+pq=4-2e-2e^2. For a>=0 the upper endpoint projects farther, the shared vertex is the near projection; direct projection in the directional formula gives

    D_first-2 = [2a(p-a)+|eH^2-aC-ea^2|]/w^2.        (4)

For a<=0 put z=-a>=0. Interchanging p,q gives (the sign of the absolute-value expression is then fixed)

    D_first-2 = e+2z-2z^2(1+e+z)/(H^2+z^2).          (5)

For example in (4), upper and lower projections are (H^2+ap)/w and (H^2-aq)/w, and upper normal component is H(p-a)/w. Since physical triangle area is H, x+y=(p-a)(H^2+ap)/w^2, y=(p-a)(H^2-aq)/w^2, proving (4). The unique internal bisector slope a_* solves e(H^2-a_*^2)=a_* C, so

    (7/10)e <= a_* <= (3/4)e.                        (6)

For the upper bound use H^2/C<=3/4; for the lower use a_*<=3/20, e a_*<=3/100 and H^2-(7/10)C=1/5-(3/5)e+(2/5)e^2>=12/125>21/1000.

The first-direction condition (2) is

    D_first-2 <= T_e:=2/S-1 <= 31/200-(9/50)e.       (7)

The last affine majorant follows by convexity of 2/sqrt(3+e)-1 and its endpoint bounds at 0,1/5. We prove that every competing first direction satisfies

    -9/100 < a < 3/20,
    |t|<=3/20 for t=e-a,
    d=|a-a_*|<=1/10.                                (8)

At z=9/100, (5) exceeds e+(19/10)z>31/200, since 2z(1+e+z)/(H^2+z^2)<=1161/12800<1/10. In the remaining negative interval to the parallel-side endpoint a=-q there is no projection tie or bisector event; angular concavity and D=3 at the endpoint exclude all a<=-9/100. On the nonnegative interval a>=a_* the absolute value in (4) has nonpositive interior expression, and hence

    D_first-2=-e+2a[(3-e^2)-(1-e)a]/w^2
             =2a-e+2a[2e-(1-e)a-a^2]/w^2.           (9)

At a=3/20>=a_*, for e<=1/10 this is at least 3/10-1/10-(3/10)(69/400)/(64/25)>31/200. For e>=1/10 the bracket is nonnegative, giving the affine lower bound

    3/10-e+(3/10)(43e/20-69/400)/(1209/400).

It exceeds the affine upper bound in (7) at both endpoints e=1/10,1/5 (differences 27089/403000 and 2643/403000). The interval a>=3/20 up to a=p has no interior angular event (a_*<3/20 for e>0), and D=3 at a=p, so it too is excluded. This proves the first assertion.

If a<=0, (5) and the same slope bound give e+(19/10)z <=31/200-(9/50)e, hence e<=31/236<2/15. Thus t=e+z<=31/380+(36/95)(2/15)<3/20, and d=z+a_*<=31/380+(49/380)(2/15)<1/10.

If a>=0, dropping the absolute value in favor of its signed argument in (4) gives

    D_first-2 >= e-a[2-4e-2e^2+2(1+e)a]/w^2 >= e-a,

because the bracket is at most 2+2(6/5)(3/20)<64/25<=w^2. Thus t<=3/20 trivially for e<=3/20, and for e>3/20 follows from (7); also t>=-3/20. If 0<=a<=a_*, d<=3e/4<=1/10 for e<=2/15; otherwise d<=T_e-e/4<=31/200-43e/100<1/10. If a>=a_*, differentiate (9) in a:

    derivative = 2[(3-e^2)(H^2-a^2)-2(1-e)aH^2]/(H^2+a^2)^2
      >= 2(1-9/1024-15/128)/(1+9/1024)^2 > 17/10.

Integration from a_* and (7) give d<= (31/200)/(17/10)<1/10. This completes (8).

## 4. Two comparison triangles: a uniform cusp and an offset constraint

Write P=p-a=1+t, Q=q+a=1-t, so both belong to [17/20,23/20]. The first crease must cross the interior of the vertical side: if b>=P or b<=-Q it does not cut positive area on both sides, which would give final area >=1/2>k_s. Extend the crease to both ray lines, intersecting them at horizontal coordinates b/P and -b/Q. The upper and lower extended triangles U,V have side ratios (P,w,2) and (Q,w,2r) and areas

    A_u=(P-b)^2/(2P)=1/2+t/2-b+b^2/(2P),
    A_v=(Q+b)^2/(2Q)=1/2-t/2+b+b^2/(2Q),
    A_u+A_v=1+E, E=b^2/(PQ).

If b>=0 the upper triangle is the actual cut part, and the lower part is V minus the tip of area E; if b<=0 the upper part loses the tip instead. This follows directly by comparing the ray intersections with the common vertex; the absolute cross determinant of the two intersections divided by 2 is b^2/(PQ). Reflect the lower part to the upper side. The first silhouette contains both resulting parts. Therefore for any second crease, the folded area of each of these extended triangles, minus E when that triangle was truncated, is a lower bound for F. This uses the fold symmetric-difference contraction proved in the preceding manuscript; no convexity of the first silhouette is assumed.

### 4.1 Uniform cusp for both shapes

The side order is strictly short side < w < longer ray length L_i, where L_i=2 or 2r. Indeed 8/5<=w<87/50, 17/20<=P,Q<=23/20, and (2r)^2-w^2=(1-e)^2-a^2>=247/400>0. The smallest angle eta is between the rays of lengths w,L_i. Its sine is H(P or Q)/(w L_i), so 2/5<sin(eta)<13/20 using H/w>99/100 and L_i>=4/sqrt(5). It is acute because it is the smallest angle, hence 2/5<eta<71/100 (sin(71/100)>=71/100-(71/100)^3/6>13/20). Also w/L_i<9/10: for the smaller ray L_i=2r the square is <=[16/5+(9/400)/(4/5)]/4<81/100.

For h<=1/40 distance from the smallest-angle bisector, the two ray angles are positive and <=19/50, so the longest endpoint projects farther by cos(19/50)>9/10. Using (1), the plus derivative is >2 by eta+2h<19/25 and 2cos(19/25)>2(13/20). The minus derivative is >2 by L_i/w<=5/4 and cos(2h)>=799/800, since 4(799/800)-2(5/4)>2(13/20). Each other event has D>23/10: perpendicular to the longer side at least 2+(64/25-(23/20)^2)/4; perpendicular to the middle no smaller; perpendicular to the shortest at least 2+(247/400)/(23/20)^2; other bisectors at least 1+32/23. As D_i*=1+L_i/w<=9/4, angular concavity beyond the inserted boundaries h=1/40 gives

    D_i >= D_i*+2 min(h,1/40).                       (10)

Thus the individual optimal area factors are f_u=2/(w+2), f_v=2r/(w+2r), with 10/19<=f_v<=f_u<=5/9.

### 4.2 Strong bound on the offset under F<=k_s

Both actual first cut areas are >=1-2k_s>=2sqrt(3)-3>58/125. In particular, if b>=0, the actual upper cut area (P-b)^2/(2P)>=58/125. If b>=3/25, its maximum over P in [17/20,23/20], P>=b, is <=(23/20-3/25)^2/[2(23/20)]<58/125 (the expression is increasing in P and decreasing in b). Contradiction. Apply the same reasoning to the actual lower triangle if b<=0. Thus |b|<3/25.

We can improve this using the second-fold lower bounds. Define

    B_a=k_s/f_v-1/2=(w/r-S)/[2(2+S)]
       =a^2/[2r^2(2+S)(w/r+S)] <= a^2/20.

Indeed r^2>=4/5 and S>=12/7 give denominator >=2(4/5)(26/7)(24/7)>20. Also k_s/f_u-1/2=(w-S)/[2(2+S)]<=B_a. If b>=0, F>=f_v A_v-E; F<=k_s then gives

    b <= t/2 + B_a + E/f_v - b^2/(2Q).

If b<=0, using F>=f_u A_u-E gives

    -b <= -t/2+B_a+E/f_u-b^2/(2P).

Since PQ>=391/400 and f_i>=10/19, either quadratic coefficient is at most (19/10)/(391/400)-10/23=590/391<8/5. Consequently

    |b| <= |t|/2 + a^2/20 + (8/5)b^2.

With |b|<3/25 this implies

    |b| <= (5/8)|t| + a^2/16.

From (6),(8), |t|=|e-a|<=3e/10+d and |a|<=3e/4+d. Using |a|<=3/20 to bound a^2/16<=3|a|/320, we get the important coupled offset constraint

    |b| <= e/5 + (16/25)d.                           (11)

This controls the tip quadratically in shape defect and angular mismatch, rather than merely by the crude first-area cutoff.

## 5. Weighted harmonic comparison and strict exclusion of the base branches

Let theta=arctan(a/H), and beta=arctan(a_*/H) be the original base-vertex angle bisector direction. Write gamma_u=arctan(p/H), gamma_v=arctan(q/H), so beta=(gamma_u-gamma_v)/2. The upper comparison triangle's smallest-angle axis is (theta+gamma_u)/2. The reflected lower axis is (3theta+gamma_v)/2. Thus they differ by |theta-beta|. This is the actual unoriented angular distance (both axes close and the difference <pi/2). At least one of the two comparison triangles has its axis at distance >=|theta-beta|/2 from the second direction. The derivative of arctan(a/H) is H/(H^2+a^2)>=640/1209>1/2 on (8). Since d<=1/10, (10) gives that triangle an increase of D_i by at least d/2<=1/20. Each extended triangle has area >= its actual cut area >23/50; D_i*<=9/4. Its additional folded area is at least

    g_i >= (23/50)(d/2)/[(9/4)(23/10)] = (4/45)(d/2).

The weighted average of the two lower bounds for F is taken with weights lambda_u=f_v/(f_u+f_v), lambda_v=f_u/(f_u+f_v). They sum to 1 and each is >=9/19. Writing A_actual_u+A_actual_v=1 and A_i=A_actual_i+E only for the truncated triangle, the corresponding bound is f_i A_actual_i + g_i -(1-f_i)E if truncated, or f_i A_actual_i+g_i otherwise. The weighted average eliminates the cut-area imbalance exactly. The weighted tip coefficient is <= (19/37)(9/19)=9/37<1/4 (for both weights use f_i<=5/9, f_i>=10/19). The weighted directional gain is >=(4/45)(9/19)(d/2)>=d/50. We obtain

    F >= f_u f_v/(f_u+f_v) - E/4 + d/50
      = 1/[2+w(1+1/r)/2] - E/4 + d/50.               (12)

This harmonic mean is the main new simplification; it removes the linear cut-area imbalance exactly.

Compare the baseline in (12) with k_s=1/(2+S). Let M=w(1+1/r)/2. Since w^2=S^2r^2+a^2,

    S-M = S(1-r)/2 - [(1+r)/(2r)] (w-Sr)
        >= (5/12)e - (9/25)a^2.

Here 1-r=e/(1+r)>=e/2, S>=5/3, r>=8/9, (1+r)/(2r)<=17/16, w-Sr<=a^2/(2Sr)<=27a^2/80. Also

    13 < (2+S)(2+M) < 15,

by S>=5/3, M>=S(1+r)/2>=85/54 and S<=9/5, M< (87/50)(17/16)=1479/800. Thus

    1/(2+M)-k_s >= e/36-(9/325)a^2
                 >= e/36-(3/100)a^2.
    E/4 <= (100/391)b^2 <= (13/50)b^2.

Using (11),(12),

    F-k_s >= e/36 + d/50
                -(3/100)(3e/4+d)^2
                -(13/50)(e/5+16d/25)^2.

On the box 0<=e<=1/5,0<=d<=1/10 the negative quadratic terms are absorbed using e^2<=e/5, ed<=e/10, d^2<=d/10. The resulting coefficients are exactly

    e: 100501/9000000 > 1/100,
    d: 3969/625000 > 1/200.

Therefore, **every putative competing tuple with F<=k_s in the base-vertex sector in fact satisfies**

    F-k_s >= e/100+d/200.

For e>0 this is a contradiction, independently of any numerical optimization or subdivision. For e=0, equality forces d=0; (6) then a=0, and (11) forces b=0, so the first crease is the corresponding equilateral median and the unique optimal second direction and offset follow from the half-triangle formula. This finishes the proof for all sqrt(3)<=s<=2, and hence, combined with the preceding s>=2 theorem, for every s>=sqrt(3).

## 6. Reproduction, scope and remaining questions

The script [isosceles_bounds_agent10.py](../sims/isosceles_bounds_agent10.py) checks 46 exact rational comparisons used in the proof (no floating-point arithmetic); it can also emit their denominator-cleared natural-number inequalities in Lean. Local replay:

    python3 isosceles_bounds_agent10.py
    # PASS 46 exact rational inequalities
    python3 isosceles_bounds_agent10.py --lean | tail -n +2 > IsoscelesBoundsFull.lean
    lean IsoscelesBoundsFull.lean
    # 'final_e_margin' does not depend on any axioms
    # 'final_d_margin' does not depend on any axioms

Actual Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) passed all generated Nat theorems with kernel decide; no native_decide is used. This is only exact arithmetic reproduction; the geometric proof, trigonometric estimates, correspondence, and source priority have not been formalized in Lean and still require independent mathematical review.

The original equilateral problem source and unresolved priority gate are unchanged (MO 518334/MSE 5156474; indexed question text accessible, direct answers not). This exact infinite-family extension solves the nearby isosceles tall-side interval as well as arbitrarily tall shapes; no new independently verified original count. For squat isosceles s<sqrt(3), the geometry changes: the two base-vertex branches may compete with the symmetry-axis branch, and when s<1 the right half's shortest side changes. No assertion is made for that range. A natural next question is the transition of optimal first direction there or a general scalene analogue of the weighted harmonic comparison.
