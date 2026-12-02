# Best one-fold silhouette of every triangle: an exact directional and global formula

Agent 5, 2026-12-02. Analytic companion theorem to the equilateral two-fold problem (MO 518334). Not yet independently reviewed; not counted as a separate verified open problem. A scoped search found Kiselman's 2017/2018 paper, which computes the candidate bisector and perpendicular values and proves the sharp worst-triangle bound, but not the all-directions upper bound/equality established below. Later priority remains to be checked.

## Theorem

For a nondegenerate Euclidean triangle with sorted side lengths A <= B <= C, let BF be the maximum, over a single straight-line flat fold, of the fraction of the original area covered by both folded parts. Then

    BF = max { B/(B+C), A/(A+B), C^2/(2 C^2 + B^2 - A^2) }.

The minimum silhouette area is (1-BF) times the original area. Every optimal axis is an internal angle bisector or perpendicular to a side. In particular at least one optimum is either the bisector of the smallest angle, the bisector of the largest angle, or perpendicular to the longest side. The statement includes isosceles ties.

The proof gives the exact maximum and an optimal offset for **every** direction, not merely a sufficient strategy.

## 1. Directional formula

Rotate the coordinate axes so the fold is horizontal. Order the three vertices by their horizontal projection; for the moment assume all projections distinct. Translate, scale the two axes separately by positive constants, and if necessary reverse the vertical and horizontal axes. These operations preserve reflection in horizontal lines (with the correspondingly transformed offsets), area ratios, and the ordering of intersections up to reversing the projection direction. We obtain the normalized triangle

    L=(0,0), M=(t, mt+1), R=(1,m),  0<t<1, m>=0.

Indeed first choose the sign of the vertical axis so the middle vertex is above the spanning edge, and then choose the horizontal orientation so the spanning edge has nonnegative slope. The area is 1/2. Set

    x=2mt, y=2m(1-t), B0=x+y=2m.

For the reflection v -> w-v, let H(w) denote the area of the intersection of the triangle and its reflection. Exactly half the intersection is in either retained half-plane. Since the normalized triangle has area 1/2, H(w) also equals the relative double-covered area.

At horizontal coordinate u the interval is [l(u),l(u)+W(u)], where l(u)=mu and W(u)=u/t for u<=t, (1-u)/(1-t) for u>=t. The intersection length is

    (w-2l)_+ - 2(w-2l-W)_+ + (w-2l-2W)_+,

where z_+=max(z,0). For any a,b define Phi(w;a,b) as the integral on [0,1] of (w-[(1-v)a+vb])_+ dv. If a<b its derivative with respect to w is 0 for w<a, (w-a)/(b-a) on [a,b], 1 for w>b; interchange a,b as needed. For a=b use the positive part itself. Integrating both sections yields

    H(w) = t [Phi(w;0,x)-2Phi(w;0,x+1)+Phi(w;0,x+2)]
         + (1-t)[Phi(w;x,B0)-2Phi(w;x+1,B0)+Phi(w;x+2,B0)].

Consequently H is piecewise quadratic, continuous, nonnegative, vanishing outside [0,max(B0,x+2)]. Its square root is concave on its positive support by Brunn-Minkowski: the Minkowski weighted sum of the two intersections at different offsets is contained in the intersection at the weighted offset, because the reflected triangle changes by a translation. Thus an interior strict local maximum (or a strictly increasing-to-decreasing kink) is the unique global maximum.

Suppose first m>0 and y>1. On the interval w=x+1+z, 0<=z<=min(1,y-1), direct substitution of the preceding derivative formula, with t=x/(x+y), gives

    H'(w) = 2/(x+y) [1/(x+2) - z(1/(x+2)+1/(y-1))].
    H(x+1) = (x+1)/[(x+y)(x+2)].

The root is z=(y-1)/(x+y+1), strictly interior, and the slope is negative. At the root the value is

    (x+1+z)/[(x+y)(x+2)] = 1/(x+y+1).

Next suppose m>0 and y<1. On w=B0+z, 0<=z<=1-y,

    H'(w)=2/[(x+1)(x+2)]
          - 2(x-y+3)z/[(x+1)(x+2)(1-y)(2-y)].
    H(B0)=(x+y)/[(x+1)(x+2)].

The root is z=(1-y)(2-y)/(x-y+3), strictly interior, and the slope is negative. Its value simplifies to 1/(x-y+3). At y=1 the two limits agree, and the optimum w=B0=x+1 is unique (the constant center of the right-hand sections gives the kink; the one-sided derivatives have strictly opposite signs). For m=0, H is directly maximized at w=2/3 with value 1/3, since l=0 and the tent height W has uniform distribution on [0,1] under uniform u. This also follows by continuity.

Hence for every fixed direction with distinct projections,

    BF_dir = 1/(x+2+|y-1|),
    w_opt = x+1+(y-1)/(x+y+1)                 if y>=1,
            x+y+(1-y)(2-y)/(x-y+3)            if y<=1.

The physical crease is the inverse-coordinate image of v=w_opt/2. Projection ties are handled by continuity: reflection intersection area is continuous in the vertices and direction and offset, since boundaries have area zero and all bodies stay bounded. The maximum in a compact offset interval containing every intersecting reflection is therefore continuous. The limiting formulas also apply to t=0 or t=1 with the correct spanning-edge convention.

## 2. Global angular optimization

In the *unscaled* orthogonal coordinates within an angular sector of distinct projection order and fixed choices of axis signs, let E=R-L and F=2M-L-R (using the physical vertices corresponding to the normalized labels). Their oriented cross product is 4 Delta, where Delta is the original triangle area. Write E=(U,V) with U>0, V>=0, and let alpha be its angle from the horizontal, so 0<=alpha<pi/2. Let beta in (0,pi) be the oriented angle from E to F; it is constant in this sector and |E||F|sin(beta)=4 Delta. The middle-vertex height before vertical rescaling is h=2 Delta/U. Therefore

    x+y = UV/Delta = |E|^2 sin(2 alpha)/(2 Delta),
    x-y = V F_horizontal/Delta
        = |E||F|/(2 Delta) [sin(2 alpha+beta)-sin(beta)].

Consider the positive denominator D=1/BF_dir=x+2+|y-1|. In a sector with y>=1, it is

    D=1 + |E|^2 sin(2 alpha)/(2 Delta).

This is strictly concave in the interior with V>0. In a sector with y<=1, it is

    D=3+x-y=1 + |E||F| sin(2 alpha+beta)/(2 Delta).

Since D>=2, the sine here is positive; and 0<2 alpha+beta<2 pi, so its argument is in (0,pi). Again D is strictly concave. The physical direction angle and alpha differ by a fixed sign and additive constant in the sector.

Partition the circle of unoriented directions at the finitely many events: projection ties, V=0, and y=1. The latter is equivalent to the two incident edges at R having opposite equal slopes, because y=1 says 2V(1-t)=h; both rays from R point to the left. Thus it is exactly an internal angle-bisector direction, and the optimizing line passes through R by the formula for w_opt at y=1. The strict concavity excludes any interior minimizer of D. At a V=0 event the value is 1/3, which cannot be the global optimum because the smallest-angle bisector gives B/(B+C)>1/3 by the strict triangle inequality. At projection ties the axis is perpendicular to a side. Continuity covers all partition endpoints, including coincident events. This proves that every global optimum has one of the asserted directions.

## 3. Evaluate the finite candidates

Along an internal bisector between adjacent sides of lengths p<=q, reflection interchanges the rays. The shorter portion after folding is contained in the longer portion, and the area fraction of the smaller piece is p/(p+q) by the angle-bisector theorem. Section 1 shows that this offset is optimal for its direction. Thus the best bisector value is max(B/(B+C), A/(A+B)); the third A/(A+C) is dominated.

For an axis perpendicular to a side of length S, choose coordinates with that side at u=0, scaled vertical endpoints 0 and 1, and opposite vertex at u=1, v=p. Reverse the vertical axis if necessary so p>=1/2. In the t=0 limit of Section 1, x=0, y=2p and m=p. Hence the best perpendicular value is 1/(2+|2p-1|). If X,Y are the two other side lengths, the squared-distance difference gives |2p-1|=|X^2-Y^2|/S^2. The value is therefore

    S^2/(2 S^2+|X^2-Y^2|)

and the optimizing crease meets the side at normalized height 2p/(2p+1). The formula includes projection feet outside the side segment, without assuming the triangle acute.

For S=B the denominator ratio (C^2-A^2)/B^2 is at least (B^2-A^2)/C^2 for S=C. For S=A,

    (C^2-B^2)/A^2 >= (C-B)/B,

so the perpendicular-to-A value is no greater than B/(B+C). The three displayed candidates in the theorem consequently exhaust the optimum. This completes the proof.

## 4. Consequences and checks

* For a 30-60-90 triangle of area 1/2, the side lengths are proportional to 1,sqrt(3),2. The three candidates are sqrt(3)/(2+sqrt(3)), 1/(1+sqrt(3)), and 2/5; the first is strictly largest. The omitted perpendicular-to-shortest and perpendicular-to-middle candidates are also strictly inferior. The unique minimizing line is the bisector of the 30-degree angle, and the minimum silhouette is (1/2)*(1-sqrt(3)/(2+sqrt(3)))=2-sqrt(3). This is an analytic proof, no grid/branching needed.
* Kiselman's sharp worst-triangle result follows immediately: if B/C>=1/sqrt(2), the first candidate is >=sqrt(2)-1. Otherwise C<A+B implies A/C>1-B/C, whence (B^2-A^2)/C^2<2B/C-1<sqrt(2)-1 and the perpendicular candidate is >sqrt(2)-1. Take a sequence tending to the degenerate ratios A/C=1-1/sqrt(2), B/C=1/sqrt(2), C/C=1. The formula tends to sqrt(2)-1 (third/bisector-largest candidate is smaller). Thus the known sharp infimum is recovered by a simpler direct proof.
* All three terms are genuinely needed: for A=1,B=1.1,C=1.3 the largest-angle bisector is best; for A=1,B=sqrt(3),C=2 the smallest-angle bisector is best; for A=0.4,B=0.7,C=1 the perpendicular is best. These are nondegenerate side lengths.
* [Independent arithmetic tests](../sims/onefold_formula_check_agent5.py), Python standard library: 509 exact rational polygon overlap/offset checks, 300 triangles x 1000 sampled directions, all PASS. The numerical scan is a sanity check only; the concavity proof is the angular certificate.

## Source and novelty qualification

C. O. Kiselman, "How to best fold a triangle", Mathematische Semesterberichte 65 (2018), 65-89, DOI 10.1007/s00591-017-0192-5 (published online 2017), https://link.springer.com/article/10.1007/s00591-017-0192-5. Its Section 1 asks how much of a triangle can be doubly covered; Sections 5-7 establish the special parallel, bisector, and perpendicular fold values; Theorem 2 gives the lower bound from selected special directions; Section 9 treats worst triangles asymptotically. The new assertion here is the exact all-directions value and proof of global exhaustion by bisectors/perpendiculars, not the previously known candidate values or the worst-case constant. The source also refers to earlier Tchilikov, Herschend and Hurwitz work; general polygon symmetry algorithms exist (e.g. Barequet/Rogol). Searches on 2026-12-02 did not locate the full formula; this is a scoped negative result, not a proof of novelty. A second agent should independently reconstruct the analytic argument and investigate priority before any verified-original count is changed.
