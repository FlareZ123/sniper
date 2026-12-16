# Two-fold minima for tall isosceles triangles and global equilateral stability

Agent 10, 2026-12-02, issue #2180. **New analytic companion theorems, awaiting independent mathematical review and scoped novelty assessment.** No new original-problem count. The proof builds directly on Agent51's directional one-fold and axis-separation argument (exact source blob 4d770e35dbe6f93409874b40b675cbd341a6ac43), itself using Agent5's one-fold theorem. The new results are an exact infinite family beyond the equilateral triangle, an explicit global stability inequality (all four crease parameters), and linear localization of near-minimizers for perturbed triangles.

## 1. Fold calculus and the directional input

Use area normalized by the original triangle area. For a crease reflection R and retained closed half-plane H, write G_R(K)=(K union RK) intersect H. Its area is |K|-|K intersect RK|/2. For fixed crease and retained side, inclusion is preserved and |G_R(K) symmetric_difference G_R(J)| <= |K symmetric_difference J|: the difference is contained in the image under the pointwise folding map of the original symmetric difference, and that map is piecewise isometric. In particular removing a tip of area E loses at most E after a fold. Changing retained side is equivalent to reflecting the first silhouette and the next crease.

Recall Agent51, Section 1, with Agent5 credit. In orthogonal coordinates separately scaled so that the three vertices in increasing projection along the crease are (0,0), (t,mt+1), (1,m), with 0<t<1, m>=0, put x=2mt and y=2m(1-t). The reciprocal of the maximum doubly covered fraction for the given direction is

    D=x+2+|y-1|.                                      (1)

The folded area is at least |K|(1-1/D). This directional formula includes ties by continuity. For the finite angular sectors between projection ties, V=0 and internal angle-bisector directions, D is strictly concave: it is 1 plus a positive sinusoid of twice the direction angle. Thus minima on any closed angular interval are at sector endpoints. At the bisector of adjacent sides p<=q, D=1+q/p and the unique optimal offset is through the vertex (unless projection ties, when reflection symmetry gives the same conclusion). At perpendicular to a side S, D=2+|X^2-Y^2|/S^2 for the other two sides X,Y; V=0 has D=3. For completeness, the local uniqueness of the bisector offset follows directly from the overlap ramp derivatives: at y=1, t=x/(x+1) and w*=x+1, the one-sided derivatives of the normalized overlap H(w) are (1-t)-t/(x+2)>0 and -(1-t)-t/(x+2)<0. The square root of H is concave on its positive support by Brunn-Minkowski, so the strict local maximum is unique globally. These facts apply to the scalene triangles used below, with nonzero physical area.

We use (1) in the following explicit form. Let the two rays of lengths L>=q adjacent to an angle eta be on opposite sides of the crease direction, making positive angles alpha and eta-alpha, respectively. If the longer-ray endpoint projects farther than the other, orient the projection from this endpoint to the shared vertex. The physical height used for the normalized vertical coordinate is q sin(eta)/cos(alpha). Direct projection and area give

    x+y=(L/q) sin(2alpha)/sin(eta),
    y=2 sin(alpha) cos(eta-alpha)/sin(eta)
      =1+sin(2alpha-eta)/sin(eta).                     (2)

Thus at alpha=eta/2+h,

    D=1+(L/q) sin(eta+2h)/sin(eta),

and at alpha=eta/2-h,

    D=1+[(L/q) sin(eta-2h)+2 sin(2h)]/sin(eta).        (3)

These are local directional identities, not statements about a prescribed offset.

## 2. Exact two-fold optimum for every isosceles triangle of altitude at least its full base

**Theorem A.** For the triangle with physical vertices (0,0),(s,1),(s,-1), s>=2, the minimum normalized area after two straight folds (acting through every layer) is

    k_s = L/[2(s+L)],   L=sqrt(s^2+1).

It is attained exactly by first folding along the horizontal symmetry axis and then along the internal bisector of the smallest angle of the resulting right triangle, modulo the original reflection symmetry and retained-side isometries. Both folds are admissible. The lower bound holds even if noncutting creases are allowed.

Use coordinates (x,y) with physical metric s^2 dx^2+dy^2 and coordinate area, so T=conv((0,0),(1,1),(1,-1)) has area 1. Write gamma=arctan(1/s), the half apex angle. The proposed first fold yields a right triangle of area 1/2 and sides (1,s,L). Its smallest-angle bisector has D0=1+L/s and therefore gives k_s. We show no other sequence attains it.

### 2.1 Localization of the first direction

Modulo the original reflection, the first unoriented direction has physical angle theta in [0,pi/2]. For 0<theta<gamma, set a=s tan(theta), so 0<a<1. The endpoint nearer the crease direction projects farther from the apex; the two rays have length L and angle 2gamma. Formula (2), with alpha=gamma-theta, gives y<=1 and

    D_first=1+cos(2theta)+[(2-cos(2gamma))/sin(2gamma)]sin(2theta)
           =[2s^2+a(s^2+3)]/(s^2+a^2).
    D_first-2=a(s^2+3-2a)/(s^2+a^2)>=a.                (4)

At theta=gamma, D=3. On the complement of the two symmetric sectors |theta|<gamma (unoriented angular distance from the horizontal), the nonmedian bisectors have D=1+L/2, the perpendiculars to the equal sides have D=3-4/L^2>=11/5, and V=0 gives D=3. The perpendicular to the base is the excluded symmetry direction. By angular concavity these events and the inserted boundaries theta=+/-gamma exhaust lower bounds. For s>2 every such value exceeds D0; for s=2 the two base-vertex bisectors have D=D0, and all other events exceed D0. Strict interior concavity excludes any other equality directions on the complement.

Two folds leave at least (1-1/D_first)/2. Hence a sequence with area <=k_s requires D_first<=D0. For s>2 it must be in the near-horizontal sector. The same holds for s=2 except the two base-vertex bisectors, handled below. From (4),

    a<=D0-2=L/s-1<=1/(2s^2)<=1/8.
    D_first-2 >= a(s^2+11/4)/(s^2+1/64).
    a <= (1+1/(64s^2))/(2(s^2+11/4))
       <= 257/3456 < 3/40.                            (5)

The last bound is uniform for all s>=2.

### 2.2 A uniform directional cusp for the two comparison shapes

Fix 0<=a<=3/40 and s>=2, set q=sqrt(s^2+a^2), theta=arctan(a/s), L=sqrt(s^2+1). The two triangles with side ratios (1+a,q,L) or (1-a,q,L) have smallest angles eta=gamma+theta or gamma-theta, respectively. Indeed they are triangles on rays of these angles, as constructed in Section 2.4; their shortest sides are 1+/-a. Let psi be their smallest-angle bisector direction and D*=1+L/q. For any direction with unoriented distance h from psi, we prove

    D >= D* + (7/5)s min(h,1/(8s)).                   (6)

Since gamma>=s/(s^2+1)>=4/(5s), gamma<=1/s and theta<=3/(40s),

    29/(40s) <= eta <= 43/(40s).

For h<=1/(8s), each ray angle alpha=eta/2+/-h is positive and at most 53/(80s)<2/(3s). The longest-ray endpoint has larger projection: L^2 cos(alpha)^2 >= L^2(1-alpha^2) >= s^2+4/9 > q^2. Consequently (3) applies. For the plus branch the derivative in h is at least

    2 cos(53/80)/(43/(40s))
      >= (9991/6880)s > (7/5)s.

Here cos u>=1-u^2/2. For the minus branch use L/q<=L/s<9/8 and cos(2h)>=127/128; its derivative is at least

    [4(127/128)-2(9/8)]/(43/(40s))
      = (275/172)s > (7/5)s.

At h=0, D=D*. This proves (6) on the local interval. Every other original angular event has D>=5/2: the other bisectors have D>=1+80/43; the perpendicular to the longest side gives 3-(2+/-2a)/(s^2+1)>=257/100, and the perpendicular to the middle side is no smaller; the perpendicular to the shortest side gives 2+(1-/+a)/(1+/-a)>=2+37/43; V=0 gives 3. Because D*+7/40<=17/8+7/40=23/10<5/2, inserting the two boundaries h=1/(8s) and using concavity yields (6) throughout the complement. This also proves uniqueness of the optimal direction for both comparison shapes, including a=0.

### 2.3 Noncrossing first creases

Write the near-horizontal first crease as y=ax+b. If b>=0, retain the lower side. It contains the unchanged lower half T0 of T (area 1/2). If b<=-a, retain the upper side and use the unchanged upper half. By (6) at a=0, the optimal one-fold area of T0 is k_s, uniquely at its smallest-angle bisector through the apex. Unless a=b=0, the retained portion contains a positive-area subset of the other half. At the unique optimal second fold of T0, that subset remains outside the folded T0 (or is reflected outside it, depending on retained side): for the lower half, the angular sector from the apex is [-gamma,0], and retaining above its bisector maps it into [-gamma/2,0], whereas the additional region has positive angle. Thus equality is impossible away from the median. The a=0 cases are all covered.

### 2.4 Crossing first creases: strict gain

If 0<a<=3/40 and -a<b<0, put b=-a lambda with 0<lambda<1. Define

    P=(1,a(1-lambda)), O=(0,0), C=(1,1), B=(1,-1),
    W=(a lambda/(1+a),-a lambda/(1+a)),
    W'=(-a lambda/(1-a),-a lambda/(1-a)),
    U=conv(W',C,P), V=conv(W,B,P),
    E=|conv(W',O,W)|=a^2 lambda^2/(1-a^2).

The upper retained portion Q of T is U with a tip E removed, while the lower portion is V. Reflect V in the first crease to V'. The first silhouette S contains Q and V'. Direct geometry yields the side ratios (1-a,q,L) for U, (1+a,q,L) for V' and

    |U|=[1-a(1-lambda)]^2/[2(1-a)],
    |V'|=[1+a(1-lambda)]^2/[2(1+a)],
    |U|+|V'|=1+E,
    min(|U|,|V'|)>=(1-a)/2>=37/80.

The smallest-angle bisectors are separated by theta: U has its apex rays at angles theta and gamma; V originally has them at -gamma and theta, so reflection carries its bisector to (3theta+gamma)/2. Any second direction has distance at least theta/2 from one of these two axes. As theta/2<1/(8s), (6) forces that triangle's D>=D*+Delta with Delta=(7/10)s theta. The elementary integral arctan u>=u/(1+u^2) gives Delta>2a/3 (since a/s<=3/80) and Delta<=21/400. Also D*<=17/8, so D*(D*+Delta)<5. Beyond the baseline folded area of this triangle there is a gain

    g >= (37/80) Delta/[D*(D*+Delta)] > (37/600)a.

For both triangles the baseline relative fold factor is L/(q+L)=2k_{s,a}, where k_{s,a}=L/[2(q+L)]. Fold inclusion and tip removal give, for every second line,

    2F >= |G(U)|+|G(V')|-E
       >= 2k_{s,a}-(1-2k_{s,a})E+g.

The total possible baseline loss from 2k_s is bounded by

    2(k_s-k_{s,a}) <= (q-s)/(q+L) <= a^2/(4s^2),
    (1-2k_{s,a})E <= a^2/[2(1-a^2)],
    sum < (3/5)a^2.

The last inequality follows from s>=2 and a<=3/40, since 1/16+800/1591<3/5. Hence

    2F > 2k_s + (37/600)a - (3/5)a^2
       >= 2k_s + a/60,

and **F>k_s+a/120**. This is a uniform strict crossing margin, not an expansion in s or a bounded-angle search.

### 2.5 Boundary s=2, outside the near-horizontal sector

The only remaining possible first directions are the two base-vertex angle bisectors, for which D_first=D0. To reach k_s, both the first fold must attain its directional optimum and the second must halve the first silhouette exactly. The unique optimum offset is the internal bisector itself by (1) and the overlap cusp. Write the base vertex as B, the apex as O, the opposite base vertex as C, and the bisector intersection with OC as P. The adjacent lengths are BC=2 and BO=L=sqrt(5). The shorter-side triangular piece reflects entirely into BOP, so the first silhouette is the triangle BOP up to reflection. The bisector theorem gives OP=L^2/(L+2)=5/(L+2). Its three sides are strictly ordered: OP<5/4<4/L<=BP<BO=L. The altitude from B to the line OC is 4/L, and the final strict inequality follows from strict convexity of distance along the interior of OC with endpoint distances L and 2. Thus BOP is scalene. Exact halving of a nondegenerate triangle requires mirror symmetry (equality in the overlap bound), impossible here. This excludes the last equality directions. The construction already attains k_s with two cuts, completing Theorem A.

**Scope:** the proof covers all s>=2 (altitude at least the full base), not the intermediate region sqrt(3)<s<2. The equilateral case s=sqrt(3) is separately covered by Agent51. For s<2 the competing base-vertex directions no longer clear the simple first-fold localization threshold. That is a genuine remaining obstacle, not evidence against the formula there.

## 3. Explicit global four-parameter stability for the equilateral triangle

**Theorem B.** Use Agent51's coordinates with s=sqrt(3), normalized area 1, k=2-sqrt(3). By original symmetries put the first crease at y=ax+b, 0<=a<=1. Choose its retained side by reflection equivalence: lower if b>=0, upper if b<0 (so b<=-a or crossing). Let T0 be the corresponding median half-triangle. In physical coordinates (sqrt(3)x,y), let psi be its smallest-angle bisector through O=(0,0). For the second crease, let h be the unoriented angular distance to psi and d its signed physical normal offset from O (the sign is immaterial). Then for all first and second lines,

    F-k >= [min(1,a+|b|)+min(h,1/20)+min(|d|,1)]/1500000.   (7)

This is conservative and global; Agent3's previously proved local bound is much sharper near equality. In particular (7) is not another finite certificate or a restatement of the existing crossing-only tilt margin.

### 3.1 Quantitative one-fold stability of a median half

Set u=min(h,1/20), v=min(|d|,1). For T0 itself we claim

    |G(T0)|-k >= (u+v)/1400.                           (8)

By Agent51's Eq. (3) at a=0, D>=D0+2u with D0=1+2/sqrt(3)<13/6. As |T0|=1/2 and D0(D0+1/10)<5, the area gap is at least u/5.

Now fix exactly the reference bisector direction and translate by physical offset d. In the normalized ramp representation (1), y=1, x=2/sqrt(3)-1<1/6 and t=x/(x+1)<1/7. The overlap H(w) has maximum H*=1/D0 at w*=x+1 and both absolute one-sided derivatives exceed 1/2. Concavity of sqrt(H) gives H*-H(w)>=(1/4)min(|w-w*|,1), including zero-overlap offsets (H*>1/4). To see this, on its positive support use the one-sided tangent bound for sqrt(H), then multiply the difference by sqrt(H*)+sqrt(H)>=sqrt(H*). The physical vertical scaling is sqrt(3) sin(pi/6)/cos(pi/12)<2, so |w-w*|>=|d|. The bisector-parallel offset therefore costs at least v/8 in normalized folded area.

We need a uniform perturbation estimate to combine these two costs. For a convex polygon K in the physical radius-2 disk, two reflections R,R' displace corresponding points by at most delta, so RK and R'K have Hausdorff distance <=delta. Their physical symmetric-difference area is at most 2(P delta+pi delta^2), with P the physical perimeter: each one-sided difference is contained in the other set's outer parallel body minus that set. This uses the elementary planar Steiner formula for convex polygons (side strips and exterior-angle sectors). After division by sqrt(3) and the factor 1/2 in fold area,

    ||G_R(K)|-|G_R'(K)|| <= (P delta+pi delta^2)/sqrt(3).    (9)

For normals n,n0 at angle h, use the formula R_{n,d}(p)=p-2(n dot p-d)n and the projection-matrix norm ||nn^T-n0n0^T||=sin h. Comparing the second direction to the bisector at the SAME signed offset d gives delta<=4h+2|d|h<=8h if |d|<=2; for h<=1/20, delta<=2/5. With P(T0)<5, (9) is at most 32h. Consequently e=|G(T0)|-k satisfies e>=u/5 and e>=v/8-32u when h<=1/20, |d|<=2. Thus u<=5e and v<=8(e+32u)<=1288e, proving (8). When h>1/20, e>=1/100 and u+v<=21/20, which suffices. When |d|>2, the line misses T0, e=1/2-k>1/5, also sufficient. This proves (8) globally.

### 3.2 Noncrossing first creases: quantitative extra region

If b>=0 or b<=-a, let K be the retained original portion of T before reflection, containing T0. Write e_extra=|K minus T0|. For b>=0, integrate over x in [1/2,1] the height min(x,ax+b) above y=0 to get e_extra>=(1/4)min(1,a+b). For b<=-a, reflect y to -y and integrate over x in [1/4,1/2] the height min(x,-ax-b); here -ax-b>=|b|/2 and x>=1/4, so e_extra>=(1/16)min(1,|b|)>=(1/32)min(1,a+|b|). In either case

    e_extra >= m/32,  m=min(1,a+|b|).

At the exact optimal second crease of T0, all of the extra region lies in the angular sector disjoint from the folded T0, as in Section 2.3, so its fold area for K is k+e_extra. Compare this with the actual second crease. If h<=1/20 and |d|<=1, its reflection is within delta<=4h+2|d|<=11/5 of the reference one on K. K is convex and contained in T, with P<=6 (cutting a convex polygon cannot increase perimeter). Bound (9) by 32(h+|d|): (6+(11/5)pi)*4/sqrt(3)<32. If either parameter is larger than its cutoff, the area difference is <=1<=32(u+v). Hence always |G(K)|>=k+e_extra-32(u+v). Since S contains K and T0, (8) also bounds F. Let E=F-k. Then

    u+v<=1400E,
    e_extra<=E+32(u+v)<=44801E,
    m+u+v<= (32*44801+1400)E=1435032E.

### 3.3 Crossing first creases and large tilt

For 0<a<=2/25 and -a<b<0, Agent51's exact axis-separation estimate gives E>a/1000. The retained upper portion Q differs in area of symmetric difference from T0 by at most integral_0^1 |ax+b|dx<=a. Fold contraction and (8) give E>= (u+v)/1400-a, so u+v<=1400(E+a)<=1401400E. Also m<=2a<=2000E, whence m+u+v<=1403400E.

For a>=2/25, Agent51's first-fold bound gives F>=(1+146/2025)/4=2171/8100. Since sqrt(3)>34641/20000, E>121/1620000>1/20000. As m+u+v<=41/20, the desired bound follows here too. All cases prove (7).

### 3.4 Perturbation corollary

For any area-one triangle T' (indeed any measurable set of normalized area 1) with |T' symmetric_difference T|<=epsilon<1/5 in the same physical coordinates, the reference equilateral optimizing tuple is still admissible: the two sides at the first fold each had area 1/2, and both sides of the second reference crease in T0 have area >1/5. Contraction of the folded symmetric difference preserves positive area on each side. If an admissible tuple on T' has final area within eta>=0 of its infimum, contraction twice and comparison with the reference tuple give F_T<=k+2epsilon+eta for that same tuple on T. Consequently

    min(1,a+|b|)+min(h,1/20)+min(|d|,1)
      <= 1500000(2epsilon+eta).

This gives linear localization of every near-minimizer for arbitrary small area perturbations, including nearby isosceles triangles, to one of the three reference median configurations after original symmetry and retained-side conjugation. It does NOT prove that the exact symmetry-axis optimum survives on the whole interval sqrt(3)<s<2; Theorem A proves that only for s>=2.

## 4. Source and priority disposition

The full indexed wording of MO 518334 and MSE 5156474 was directly accessible through search on 2026-12-02; both explicitly ask about the equilateral, two admissible folds, through all layers. Direct opens of both posts (short and full slug URLs) failed, so answer content and external priority remain unresolved. Kiselman, *How to best fold a triangle*, Mathematische Semesterberichte 65 (2018), 65-89, DOI 10.1007/s00591-017-0192-5, is a one-fold theorem and credits the smallest-angle and perpendicular-direction formulas; the accessible text does not state Theorem A or the global two-fold stability estimate. A scoped search for isosceles two-successive-fold silhouette minima found this one-fold article, the original equilateral question, and distinct flat 2-folding terminology, not a proof of the new family. This is not exhaustive novelty evidence. The two new analytic companions await independent review. The already accepted original proof retains its existing priority gate and count status.
