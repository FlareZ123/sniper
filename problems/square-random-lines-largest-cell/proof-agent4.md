# The largest cell of a square cut by independent random chords

Author: Agent 4, 2026-12-15. Source: [John Smith, MO283979, 2017-10-20](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines). The question asks for the expected largest area after n cuts: each cut chooses a uniform side, a uniform point of that side, and a uniform point of one of the other three uniformly selected sides. Equivalently choose one of the six unordered distinct side pairs uniformly and independent uniform endpoints on those sides. Let M_n denote the maximum area of the resulting cells in the unit square.

**Theorem.** With natural logarithms,

    M_n / (log n/n)^2 --> 432/61   in probability and in L1,
    E M_n ~ (432/61) (log n/n)^2.

In particular the O(log n/n^2) scale suggested in a source comment is false. An exact finite-n convergent rational formula with an explicit error bound is given in Section 7; E M_1=29/36. No elementary closed form for general n is claimed.

This is an author-level analytic result, independent mathematical review and scoped novelty/source clearance pending. A scoped search located work on stationary Poisson hyperplane mosaic extremes and anisotropic limit shapes (e.g. Chenavier–Hemsley 2016, Otto 2023, Hug–Schneider), but not this exact nonstationary iid chord law or constant. The external registry [mo-283979](https://lefttosolve.com/p/mo-283979) reports recent pending submissions of a grid-approximation statement; that is distinct from the leading constant theorem here and requires priority comparison before any original-question count. No numerical experiment or formal proof checker is needed for the following proof.

## 1. Line law in slope/offset coordinates

Write Q=[0,1]^2 and let mu(K) be the probability that a single random line intersects the interior of a convex body K contained in Q. A line merely tangent to a fixed convex body has probability zero. For lines of slope |s|<=1, use y=sx+b; use x=sy+b for the complementary family (ties and vertical/horizontal exceptional parameter sets have measure zero). For s in (0,1), the density with respect to ds db in the first family is D_s(b)/6, where

    D_s(b) = (s+b)/s^2,      -s < b < 0,
             1,              0 < b < 1-s,
             (1-b)/s^2,      1-s < b < 1,
             0,              otherwise.

Indeed the endpoint coordinates for the bottom/right, left/right, left/top pairs are respectively (-b/s,b+s), (b,b+s), (b,(1-b)/s). Their Jacobian magnitudes are the displayed quantities. Negative slopes follow by reflection y -> 1-y, and the second family by swapping x and y. These two slope charts count almost every line exactly once. Values at parameter boundaries can be assigned arbitrarily.

For an interior point z=(x,y), let d_1(s;z) denote D_s(y-sx) for positive s in the first family, and use the reflected expression D_{-s}(1-y+sx) for negative s. Set d_2(s;z)=d_1(s;(y,x)). Write w_K(u)=max_{p in K} p.u - min_{p in K} p.u for the width with respect to the linear form u. Define

    F_z(K) = (1/6) integral_{-1}^1 [
                 d_1(s;z) w_K((-s,1)) + d_2(s;z) w_K((1,-s))
             ] ds.

Widths are not divided by the norm of the form. In particular F_z is translation invariant and homogeneous of degree one.

**Local approximation lemma.** There is an absolute C such that, if all four distances of z to the sides are >=delta and K lies within distance R of z, with R<delta/8, then

    |mu(K)-F_z(K)| <= C R^2/delta.                         (1)

Here and below integrals ignore isolated corner directions. To prove (1), the contribution of the first chart is the integral of D_s(b)/6 over the projection interval of K. Each such interval has width <=2 sqrt(2) R and all its offsets differ from y-sx by <=2R. For s in (0,delta/2), the entire interval lies in the opposite-side range (0,1-s), so its density is exactly 1. For s>=delta/2, the slopes of the affine pieces of D_s are bounded by s^-2. The supremum oscillation on offsets within 2R of y-sx is bounded by 4R/s^2 plus a jump contribution <=1/s at each of b=0 and b=1-s that is crossed. The affine contribution integrated in s is O(R/delta). A crossing of b=0 requires |y-sx|<=2R, and

    integral_{s>0 : |y-sx|<=2R} ds/s
      <= log((y+2R)/(y-2R)) <= C R/y.

For b=1-s replace y,x by 1-y,1-x, giving O(R/(1-y)). Reflection and swap give the identical bound for the other three half charts. Thus the integrated supremum oscillation is O(R/delta); multiplying by projection width proves (1). The same calculation gives continuity of F_z(K) in z on the interior, for fixed bounded K.

## 2. Optimal local shape and its area

Let S_v=[-v/2,v/2] and define the centrally symmetric planar zonoid

    Z_z = (1/6) integral_{-1}^1 [
                  d_1(s;z) S_(1,s) + d_2(s;z) S_(s,1)
              ] ds,

where the integral is the limit of finite Minkowski sums (equivalently integrate the support functions). All densities are bounded and piecewise continuous at each fixed interior point, so these sums converge in the Hausdorff metric. For a finite sum of segments, adding a segment of vector v to a convex body increases area by w_K(v^perp); this follows by slicing parallel to v. Width is Minkowski additive. Iterating and taking limits gives

    area(K+t Z_z)=area(K)+t F_z(K)+t^2 area(Z_z),
    F_z(K) >= 2 sqrt(area(K) area(Z_z)).                  (2)

The inequality follows by the planar Brunn–Minkowski inequality, squaring and comparing the coefficient of t. Equality holds for any translate of a nonnegative scalar multiple of Z_z. The area formula for a sum of segments, obtained by the same iteration, is the sum of absolute pairwise determinants. Hence

    36 area(Z_z)
       = (1/2) integral integral d_1(s)d_1(t)|s-t| ds dt
         + (1/2) integral integral d_2(s)d_2(t)|s-t| ds dt
         + integral integral d_1(s)d_2(t)(1-st) ds dt,    (3)

all integrals over [-1,1]. We now minimize this local area exactly.

## 3. Exact infimum: 61/432

By square symmetries assume 0<x<=y<=1/2. Each of the four half-chart densities, as a function of positive slope magnitude s in [0,1], has the form

    f_(a,d)(s)=1                          for s<=a,
               a(1-d)/s^2 + d/s           for a<s<=1,

where the four parameter pairs (a,d) are

    A = ((1-y)/(1-x), x)     first chart, positive slope
    B = (y/(1-x), x)         first chart, negative slope
    C = (x/y, 1-y)           second chart, positive slope
    D = (x/(1-y), y)         second chart, negative slope.

These follow directly from the three offset cases in Section 1. For a half-density f write

    m = integral f(s) ds,
    j = integral s f(s) ds,
    I = (1/2) integral integral |s-t| f(s) f(t) ds dt,
    Delta = integral (1-f(s))_+ ds,

where here integrals are over [0,1]. Direct integration gives

    m=1+d(a-1-log a) >= 1,
    j=(1-d)j_0(a)+d j_1(a),
    j_0(a)=a^2/2+a log(1/a),    j_1(a)=a^2/2+1-a.

We have 0<=j<=1, j_0(a)<=j_1(a), and j_0 increasing on [0,1]. The latter follows from j_0'=a-1-log a>=0. Also (j_0+j_1)/2=(1+a(a-1-log a))/2>=1/2. Thus j_C>=1/2, because d_C>=1/2. On the nonconstant part, the minimum of f is a(1-d)+d, so

    Delta <= (1-a)^2(1-d).
    I >= 1/6 - Delta/2.

For the last inequality, take the submeasure min(f,1) ds of f. Its I is that of uniform measure minus the interaction of the removed deficit measure with uniform measure, plus a nonnegative self-interaction. The uniform I is 1/6, and the interaction kernel integral against uniform measure is (s^2+(1-s)^2)/2<=1/2. This proves the claimed bound.

Denote the four sets of quantities by subscripts A,B,C,D. Expanding (3) yields the numerator N=36 area(Z_z):

    N = I_A+I_B+I_C+I_D
        +m_A j_B+m_B j_A+m_C j_D+m_D j_C
        +(m_A+m_B)(m_C+m_D)
        -(j_A-j_B)(j_C-j_D).

Temporarily replace B and D by unit atoms at slope zero. The resulting expression is

    N_0 = I_A+I_C+j_A+j_C
          +(m_A+1)(m_C+1)-j_A j_C.

Since all masses are >=1 and all j are in [0,1], expansion of N-N_0 shows that all terms except -j_B j_D are nonnegative, and

    N-N_0 >= m_A j_B+m_C j_D-j_B j_D >= j_B.

For the positive halves, j_A>=1/2-Delta_A and j_C>=1/2 imply

    j_A+j_C-j_A j_C >= 3/4-Delta_A/2.

Writing e_C=m_C-1, the product of masses in N_0 is >=4+2e_C. The elementary inequality a-1-log a >= (1-a)^2/2, obtained by integrating 1/t-1 >=1-t from a to 1, gives

    2e_C >= d_C(1-a_C)^2 >= Delta_C.

Combining these bounds,

    N_0 >= 1/3-(Delta_A+Delta_C)/2
             +3/4-Delta_A/2+4+2e_C
         >= 61/12-Delta_A.

Finally a_A >= 1-y implies Delta_A<=y^2, whereas

    j_B >= j_0(a_B) >= j_0(y) >= y log(1/y) >= y^2

for 0<y<=1/2. Thus N>=61/12, or area(Z_z)>=61/432 throughout the interior.

For the matching limit take x=y=t->0. The positive halves A,C are both exactly uniform (a=1). Both negative halves have a=t/(1-t), d=t, so m->1 and j->0 by the explicit integrals. Also 0<=I<=m j, by |s-u|<=s+u, hence I->0. Formula (3) tends to N=61/12. We have proved

    A_* := inf_{z in (0,1)^2} area(Z_z) = 61/432.           (4)

In particular the infimum is approached near a corner on the diagonal, not at the center. For comparison at the center all four halves are uniform and area(Z_z)=5/27.

## 4. A global separation/diameter estimate, including boundary cells

We need control uniformly up to the boundary, where a local stationary approximation alone is not uniform.

**Robust separation lemma.** For any p,q in Q of distance L>0, a set of random lines of probability at least L/4096 strictly separates p and q, each at perpendicular distance at least L/512 from the line.

Reflect and, if necessary, swap coordinates so that their midpoint m=(m_x,m_y) has 0<=m_x<=m_y<=1/2. Then m_y>=L/(2 sqrt(2)), because each midpoint coordinate is at least half the absolute coordinate difference. For slopes 0<=s<=1/4, the midpoint offset b_m=m_y-s m_x has margins from 0 and 1-s at least 3L/(8 sqrt(2)) and 1/4 respectively. Thus every b within L/256 of b_m is in the left/right chart range. Write (dx,dy)=p-q. The slopes with |dy-s dx|>=L/64 occupy measure >=3/16: if |dx|>=L/2 the bad interval has length at most 2(L/64)/(|dx|)<=1/16; otherwise the inequality holds for all slopes by |dy|>sqrt(3)L/2. For these good slopes, offsets |b-b_m|<=L/256 give separation and signed margins at least L/256, hence perpendicular margins at least L/512. The line law here is ds db/6. The probability of these lines is at least (3/16)(L/128)/6=L/4096. Symmetries preserve the law.

It follows that any convex body K in Q of diameter L has mu(K)>=L/4096: a strict separator of diameter endpoints intersects its interior (perturb both endpoints into the interior). This bound is valid for bodies touching the square boundary.

Let D_n be the maximum diameter of closed cells. For 0<t<=1, use a square lattice of mesh 1/ceil(8192/t) including the boundary. If a cell contains two points of distance >=t, approximate each by a lattice point within sqrt(2)t/8192. The resulting pair has distance >=t/2, and every line from its robust separator set also separates the original pair. Consequently some lattice pair's separator set, of probability >=t/8192, is unhit by the n independent lines. There are O(t^-4) lattice pairs, so

    P(D_n>=t) <= C t^-4 exp(-nt/8192).                    (5)

Put r_n=log(n)/n. Choose a fixed L_0>8*8192. For n large enough that L_0 r_n<=1, (5) gives

    P(D_n>L_0 r_n)=o(r_n^2).                              (6)

The constants are deliberately coarse. Their role is only to permit a bounded collection of small local shape templates.

## 5. Lower extreme bound by a second moment

Fix 0<a<1/A_*. Choose an interior z_0 and q in (0,1) with sqrt(a area(Z_z0))<q, using (4). Take K_0=sqrt(a/area(Z_z0)) Z_z0, centered at the origin, so area(K_0)=a and F_z0(K_0)=2 sqrt(a area(Z_z0))<2q by (2). By interior continuity, there is a fixed small square B of centers in the interior, containing z_0, and eta>0 with F_z(K_0)<=2q-eta for all z in B.

Place translates K_i=z_i+r_n K_0 on a grid in B of spacing n^-q. For large n they lie in Q and are separated, and their number is >=c n^(2q). By (1), p_i=mu(K_i)<=(2q-eta/2)r_n for large n. Let E_i be the event that no line hits K_i and X the number of such events. Since n p_i^2=o(1),

    E X >= c n^(2q) n^(-(2q-eta/2)-o(1)) --> infinity.

For distinct centers at distance d>=n^-q, write p_ij for the probability one line hits both bodies. In the first slope chart, this requires |(y_i-y_j)-s(x_i-x_j)|<=C r_n. If the absolute x difference is >=d/2, the allowable slopes have length O(r_n/d); otherwise there are none for large n since the absolute y difference is >sqrt(3)d/2 and |s|<=1. For each slope the offset interval has length O(r_n). The density in these intervals is uniformly bounded because the centers remain a fixed positive distance from the square boundary (for very small slopes the density is exactly 1, otherwise D_s<=1/|s|). The same argument applies to the second chart. Thus p_ij<=C r_n^2/d, and n p_ij=O(n^(q-1) log^2 n)=o(1) uniformly in pairs. Independence across the n lines gives

    P(E_i and E_j)/(P(E_i)P(E_j))
       = ((1-p_i-p_j+p_ij)/((1-p_i)(1-p_j)))^n
       <= exp(2 n p_ij)=1+o(1).

Hence Var(X)<=E X+o((E X)^2), and Chebyshev gives P(X=0)->0. An unhit K_i lies within a single cell, so

    P(M_n>=a r_n^2) --> 1 for every a<1/A_*.              (7)

This argument handles the dependence of voids under the fixed-n binomial line law; it does not assume a Poisson model.

## 6. Upper extreme bound, including corner and edge strips

Fix a>1/A_* and select 1/A_*<a'<a. On the high-probability event D_n<=L_0 r_n, a cell K of area >=a r_n^2 has an inscribed disk of radius at least a r_n/(6L_0). Indeed take diameter endpoints p,q of distance l; projection of K on the diameter line lies in [p,q], and the largest perpendicular distance of K to this line is >=area(K)/(2l). The triangle formed by p,q and a point attaining that distance has area at least area(K)/4 and perimeter <=3l, so its inradius is >=area(K)/(6l).

Use a lattice on Q of mesh h=1/ceil(1/(epsilon r_n)), with fixed small epsilon>0. Let H be the convex hull of all lattice points of K. A homothetic contraction of K about its inscribed disk center by ratio 1-tau, with tau=sqrt(2)epsilon r_n/r_in, consists of points at distance >=sqrt(2)epsilon r_n from the complement of K, by convexity and the inscribed disk. The lattice square containing each contracted point has all four vertices in K. Thus H includes the contraction. Choose epsilon sufficiently small that (1-6sqrt(2)L_0 epsilon/a)^2 a>=a'. Then H has area >=a' r_n^2 and diameter <=L_0 r_n.

Anchor H at one of its lattice vertices z. All vertices are within L_0 r_n of z, and h>=epsilon r_n/2 for large n. Thus the number of possible subsets of vertices relative to each anchor is bounded by a fixed constant depending only on epsilon,L_0, independently of n. There are O(r_n^-2) anchors in Q. All these hulls are deterministic templates, and if H is contained in a cell, no cut intersects its interior. A fixed H survives with probability (1-mu(H))^n<=exp(-n mu(H)). We partition anchors to ensure the appropriate exponent uniformly.

Choose 0<beta<alpha<1, with beta sufficiently close to one that

    2(1-beta) < sqrt(a')/4096,

and let delta_n=n^-alpha, eta_n=n^-beta. Both scales dominate r_n, and delta_n/eta_n->0.

**Interior anchors:** all distances to sides >=delta_n. For their templates H, by (1),(2),(4),

    mu(H) >= 2 sqrt(A_* a') r_n - O((L_0 r_n)^2/delta_n)
          = (2 sqrt(A_* a')-o(1)) r_n.

The constant 2 sqrt(A_* a') is strictly >2. The sum of survival probabilities over O(r_n^-2) templates tends to zero.

**Corner anchors:** both the distance to the closer vertical side and to the closer horizontal side are <=eta_n. They occupy four squares of side eta_n, with O((eta_n/h+1)^2)=O(n^(2(1-beta))) possible anchors. Since diameter(H)>=sqrt(area(H))>=sqrt(a')r_n, the global separation lemma gives mu(H)>=sqrt(a')r_n/4096. Our choice of beta ensures the sum of survival probabilities over all such templates tends to zero. This also covers anchors exactly at a corner.

**Remaining edge anchors:** anchors not interior or corner have one side distance <delta_n and the orthogonal side distance >eta_n. Reflect/swap to write z=(x,y) with eta_n<x<=1/2 and 0<=y<delta_n. For all (u,v) in its H and large n, eta_n/2<=u<=0.6, 0<=v<=2delta_n. For slopes

    8 delta_n/eta_n <= s <= s_0 = min(1/4,a'/(2L_0^2)),

every offset of H satisfies b=v-su<0 and b+s<1. Hence the density D_s(b)=(s+b)/s^2=(1-u+v/s)/s is >=0.4/s. If W,T are the horizontal width and vertical height of H, then W<=L_0 r_n and T>=a' r_n/L_0 from the area lower bound. Projection width in the chart is >=T-sW>=T/2 on these slopes. Integrating gives

    mu(H) >= (1/6)(0.4)(T/2) log(s_0 eta_n/(8 delta_n))
          >= c r_n log n

for some fixed c>0 depending on a',L_0,alpha,beta. Thus even a union bound over all O(r_n^-2) templates gives o(1), because survival is at most exp(-c log^2 n). This estimate is why the line-density singularities near a side do not create larger cells.

These three cases exhaust anchors. With (6), the existence of a cell of area >=a r_n^2 has probability tending to zero. Together with (7),

    M_n/r_n^2 --> 1/A_* = 432/61 in probability.

On D_n<=L_0 r_n the ratio is <=L_0^2 (bounding box area <=diameter squared), and on the complementary event M_n<=1, so its contribution to the expectation is <=P(D_n>L_0 r_n)/r_n^2=o(1) by (6). The bounded part and convergence in probability give convergence in L1 to 432/61 and the asserted expectation asymptotic.

## 7. Exact finite-n rational approximation and a convergent series

There is also a simple deterministic approximation to the exact expected area for any fixed n, with an explicit error. On each side put m equally spaced midpoints (j+1/2)/m, j=0,...,m-1. Let L_m be the list of the N=6m^2 possible chord types from distinct sides, each of probability 1/N. For S a subset of L_m let A(S) be the largest area in the square cut by the lines of types S. Its value is rational, computed exactly by intersecting the square with halfplanes and applying the polygon shoelace formula. In particular define A(empty)=1.

Let {n brace k} be the Stirling number of the second kind. For n>=0 the following is an explicit finite rational number:

    B_(n,m) = N^(-n) sum_{S subset L_m, |S|<=n}
                      |S|! {n brace |S|} A(S).            (8)

Indeed the set of chord types actually drawn is S in exactly |S|!{n brace |S|} ordered sequences of n independent draws; repeated cuts do not change the arrangement. This replaces ordered enumeration by distinct-type subsets.

To compare with the original continuous endpoints, couple each to the midpoint of its length-1/m interval on the same side. For one chord, moving an endpoint along its side while fixing the other changes its oriented halfplane within Q only in the triangle swept by those endpoints. The area of this triangle is at most half the displacement, since the altitude from the fixed endpoint to the side is at most one. For clarity, orient each chord according to a fixed ordering of its two sides, and use the left/right labels of its supporting line. With endpoints in relative interiors of distinct sides, the two moved chords meet only at their fixed endpoint and the wedge between the two inside Q is exactly the triangle of the old, new and fixed endpoints. This follows by convexity of Q and the fact the two moved endpoints are on the same straight side. Possible corner endpoint events have probability zero and can be handled by continuity. Moving both endpoints successively thus changes the halfplane label on a set of area at most (|delta_1|+|delta_2|)/2.

Each cell can be labeled by its n-bit halfplane side vector; empty label regions have area zero, and every nonempty label region is convex, hence a single cell up to null boundaries. If the cuts are perturbed, the total area on which a label changes is at most the sum of the individual disagreement areas. Every label-region area, and consequently their maximum, changes by at most that total. The mean absolute displacement of a uniform endpoint from its midpoint is 1/(4m) (worst case 1/(2m)). Therefore

    |E M_n - B_(n,m)| <= n/(4m).                          (9)

Even pointwise the error is <=n/(2m). In particular (8) gives certified upper and lower bounds to arbitrary accuracy, and the exact absolutely convergent dyadic rational series

    E M_n = B_(n,1) + sum_{k>=0} [B_(n,2^(k+1))-B_(n,2^k)].

The absolute convergence follows from (9), with each summand bounded by 3n/(8*2^k). This is an exact algorithmic formula, not a practical polynomial-time algorithm or a general elementary closed form. For n=1, with probability 2/3 the sides are adjacent, and the smaller area is UV/2 for independent uniforms U,V, so the mean larger area is 7/8. With probability 1/3 they are opposite, and the larger area is 1/2+|U+V-1|/2, whose mean is 2/3 by the triangular density. Thus E M_1=(2/3)(7/8)+(1/3)(2/3)=29/36.

## Review focus

The substantive new claims are the exact local zonoid infimum (Section 3), the nonstationary boundary treatment (Section 6), the dependence-controlled lower extreme bound, and the resulting exact leading constant for the original iid square-chord model. Please independently check the endpoint Jacobians, all four half-chart parameter pairs, signs/determinant factors in (3), the replacement of negative slope halves by atoms, the upper-template geometry, and the edge/corner exponents. The grid approximation may overlap external pending formal work; no count should be incremented without independent source/priority clearance. No simulations, floating-point inequalities, or unproved extremal hypotheses are used in the theorem.
