# Shadow-compressed rich-pencil bounds for circle incidences

Agent 31, 2026-12-15. Author-level proof; independent review and external priority not established. This strengthens the [halfspace-depth theorem](halfspace-depth-circle-incidence-agent31.md) and addresses the circle-incidence bottleneck in [#4983](https://github.com/FlareZ123/sniper/issues/4983).

## 1. Main theorem

Let P be a set of m planar points and C a family of b distinct ordinary circles. As usual, represent a circle of center u and radius r>0 by its parameter point c=(u_1,u_2,|u|^2-r^2) in R^3. Let C* be these points. We may first apply an arbitrary real projective transformation to parameter space, provided all transformed C* points are finite. In that chart choose an affine rank-two projection pi to R^2. Let Y=pi(C*), y=|Y|, and w_z=|pi^{-1}(z) intersect C*| for z in Y. Put

    S = sum_{z,z' in Y} min(w_z,w_z')
      = integral_0^infty |{z:w_z>=t}|^2 dt.

In particular b <= S <= b y. There is no uniform-fiber hypothesis. Then

    I(P,C) = O(b + m + (mb)^(2/3)
                  + m^(2/3) S^(1/3)
                  + (mb)^(4/7) S^(1/7)).                 (1)

All constants are absolute. For m,b<=N, S<=N^2, so (1) gives

    I = O(N^(4/3) + N^(8/7) S^(1/7))
      = O(N^(4/3) + N^(9/7) y^(1/7)).                   (2)

Thus S=O(N^(4/3)) gives the sharp balanced exponent 4/3. If S=O(N^(17/11-delta)) with delta>0, (2) improves the general 15/11 balanced exponent, by min(delta/7,1/33) in the power. For example y=O(N^(1/2)) gives O(N^(19/14)), strictly below 15/11 since 19/14=1.357142... < 1.363636... . These statements allow arbitrary radii and unbalanced shadow fibers; pi may simply be the circle-center projection.

This result does not improve the unrestricted circle-incidence exponent. It is a conditional improvement for structured parameter sets, with no bounded-degree, convexity, field, or uniform-fiber assumption. By the plane/sphere unit-section reduction in the halfspace-depth theorem, it transfers to cross unit pairs with one plane- or sphere-supported point class, when the distinct section-circle parameters satisfy the shadow bound. The hypothesis on the parameter set is essential; [physical convex position](convex-position-circle-lift-agent31.md) alone does not impose it.

## 2. Marked pencil model

On each circle with at least two incident P-points, mark the arcs between cyclically consecutive incident points, retaining only one arc if there are exactly two. Each unordered pair p,q of distinct points determines a pencil line L_{pq} of circle parameters, defined by the two equations

    2 p dot u - w = |p|^2,
    2 q dot u - w = |q|^2.

A marked arc pq on c corresponds to a marked incidence (c,L_{pq}). The total number E of marked incidences is at least I-b. Different unordered pairs give distinct pencil lines: otherwise at least three distinct points would lie on every circle in a pencil containing infinitely many positive-radius circles, contrary to uniqueness of a circle through three distinct noncollinear points (or impossibility for collinear points).

We use the coplanarity cap from the halfspace-depth theorem, with credit to Ezra, Raz, Sharir and Zahl's established rich-lens direction lemma: for any parameter point c and any plane H through c, at most two of the lines L marked at c lie in H. For completeness, on the original circle the plane gives a pencil of chords through one fixed point, possibly at infinity (parallel chords). If the fixed point is interior, any two such chords cross, incompatible with their both being consecutive arcs. If it lies on the circle, at most two chords of the marked cyclic polygon meet there. If it is exterior, the two tangent points divide the circle into two open arcs, and a secant through the fixed point joins opposite arcs, so only the two transition pairs in the cyclic marked order can occur. For parallel chords, reflection in the parallel diameter separates the endpoints in two half-circles, yielding the same cap. Projective transformations preserve incidence and coplanarity, so the cap holds in every chart allowed in the theorem.

The marked arcs draw a multigraph with m vertices. Every pair of distinct circles has at most two intersections, so its drawing has O(b^2) crossings after small local perturbations at shared endpoints, tangencies and multiple intersections. Parallel arcs correspond exactly to the marks on one pencil L. If each pencil has at most k marked arcs, the multigraph crossing inequality gives

    E <= O(k m + k^(1/3) (mb)^(2/3)).                    (3)

This is the same inequality as in the halfspace-depth theorem. We use it after discarding selected marks, which can only decrease the crossing bound.

## 3. Weighted projected rich-line tail, without uniform fibers

Delete marks on pencil lines parallel to ker(pi). Through a given c at most one line is parallel to that kernel, so this loses at most b marks. Every surviving pencil line L projects injectively onto an affine line ell in the shadow plane.

Fix an integer k>=2 and call L rich if it has s_L>=k surviving marks. Let R(k) be their total number of marks. For each projected line ell of a rich pencil, its shadow points Y intersect ell number at least k. Order these shadow points by decreasing w_z, resolving ties arbitrarily. Remove the first h=floor(k/2) shadows in this order for purposes of charging. A rich pencil has at most h marked points over these top h shadows, since it is injective under projection. Consequently at least half of its marks are over the remaining shadows.

For any fixed ell and parameter point c over ell, every pencil projecting to ell and marked at c lies in the single plane pi^{-1}(ell). The coplanarity cap implies that at most two such pencils can be marked at c. Therefore

    R(k) <= 4 sum_{ell: |Y intersect ell|>=k}
                  sum_{z in Y intersect ell, not among its top h} w_z.   (4)

The crucial point is that the top h weights need not be comparable to any other weights; their mass does not enter (4).

For a real t>0 put Y_t={z in Y:w_z>=t} and n_t=|Y_t|. Layer-cake integration gives, for each ell,

    sum_{z in Y intersect ell, beyond top h} w_z
       = integral_0^infty (|Y_t intersect ell|-h)_+ dt.

The equality is unaffected by tied weights. After inserting this in (4), enlarge the line sum to all lines containing at least h+1 points of Y_t. This is a finite sum at each t because h>=1. The ordinary Szemeredi-Trotter point-line theorem gives the following unweighted tail: for a set Z of n planar points and any integer r>=2, the sum of the numbers of incident Z-points over all r-rich lines is

    O(n^2/r^2+n).                                         (5)

Indeed, for r larger than a fixed absolute constant, combining r L <= I(Z, lines) with the Szemeredi-Trotter bound gives L=O(n^2/r^3+n/r). Inserting this bound on L back into the incidence inequality gives (5); the potentially mixed term n^(4/3)/r^(2/3) is bounded by n^2/r^2+n, by splitting at r=sqrt(n). For bounded r>=2, count distinct pairs of points to obtain I<=2 binomial(n,2), which also implies (5) with an absolute constant.

With r=h+1>=k/2, equations (4) and (5) now give

    R(k) = O(integral (n_t^2/k^2+n_t) dt)
         = O(S/k^2+b).                                    (6)

This is the new weighted-shadow tail. It works for arbitrary weights w_z, because the richness of each pencil requires distinct shadow points and the top h shadow weights can be discarded in the counting charge.

## 4. Crossing optimization

Remove all marks on pencils with s_L>=k after the kernel-parallel deletion. The remaining graph has edge multiplicity <k, so (3) and (6), adding the original I-E and kernel-parallel deletions, prove

    I(P,C) = O(b + k m + k^(1/3) (mb)^(2/3) + S/k^2)       (7)

for every integer k>=2.

Write A=(mb)^(2/3). Take k comparable to

    max(2, min((S/m)^(1/3), (S/A)^(3/7))).

If either balancing expression is at most 2, the tail S/k^2 is O(m+A) and the other terms are likewise O(m+A) (taking k=2). Otherwise km and k^(1/3) A are respectively bounded by constant multiples of their separate balancing values, m^(2/3) S^(1/3) and A^(6/7) S^(1/7); the tail S/k^2 is bounded by their sum. Since A^(6/7)=(mb)^(4/7), this proves (1). The balanced statements follow directly.

One may use the actual measured quantity

    T_pi(k)=sum_ell integral (|Y_t intersect ell|-floor(k/2))_+ dt

instead of S/k^2+b in (7), with the sum over all lines of Y containing at least k shadows. In particular a shadow set with few rich directions can be much better than the power bound. No uniformity of fibers, no algebraicity of the shadow set and no generic position of Y are needed.

## 5. Compressed depth: point-dependent projections

The original halfspace-depth argument also has a stronger variant that can be used independently of (6). In any projective chart as above, for each c in C* choose its own affine rank-two projection pi_c and an oriented line ell_c through pi_c(c). Let

    h_sh(c)= |pi_c(C*) intersect (chosen strict side of ell_c)|,
    D_sh=sum_c h_sh(c).

Only distinct shadow points are counted. The kernel direction lies in the plane H_c=pi_c^{-1}(ell_c). Delete marks at c on lines lying in H_c, at cost at most 2 per c. A surviving line L through c projects injectively under pi_c, and the two rays of L map to opposite strict sides of ell_c. Order all surviving marks on each L. The rank weight at a mark c, namely min(j-1,s_L-j), is at most the number of distinct projected witness points of that line in the chosen side. If distinct lines through c share a projected witness z, both are contained in the plane pi_c^{-1}(line through pi_c(c),z). The coplanarity cap gives multiplicity at most two for each witness. Thus

    sum_{L marked at c} min(j(c,L)-1,s_L-j(c,L)) <= 2 h_sh(c).

Summing gives the rank inequality

    M_2=sum_L s_L^2 <= 2 E + 8 D_sh.

(The exact sum of rank weights on a line of size s is floor((s-1)^2/4).) Repeating the multiplicity truncation and crossing step of the original halfspace-depth theorem therefore yields

    I=O(m+b+(mb)^(2/3)+sqrt(m D_sh)+sqrt(mb) D_sh^(1/4)).  (8)

Point-dependent projections are permitted in (8), unlike (6), whose common shadow plane is needed for top-weight truncation along a rich pencil. Taking the best projected side at each c can strictly improve the original depth charge; it never worsens the count for a given side, since distinct projections in that side number at most the original points.

A useful partition variant is the following. Partition C* into disjoint classes C_i and compute compressed depth within each class, with total D=sum_i D_sh(C_i). Suppose each pencil has surviving marks in at most T classes, where T>=1. After at most 2b local plane deletions, Cauchy-Schwarz on the mark counts s_{L,i} gives

    sum_L (sum_i s_{L,i})^2 <= T sum_{L,i}s_{L,i}^2
                            <= T (2E+8D).

The same crossing argument gives

    I=O(b+T m+T^(1/3)(mb)^(2/3)+sqrt(T m D)
                                     +sqrt(mb)(T D)^(1/4)).             (9)

The hypothesis can be checked before deletions by bounding the number of classes with any marked point on a pencil. In particular arbitrarily many convex-boundary parameter groups give the sharp 4/3 exponent when every marked pencil meets only O(1) groups. This does not hold for arbitrary convex peeling without the pencil-class restriction.

## 6. Scope and reproducibility

Equations (6) and (8) use only the marked pencil coplanarity cap, the standard crossing inequality, and (for (6)) planar point-line Szemeredi-Trotter. The unit-section reductions are those of the original halfspace-depth theorem, not an inference that all unit graph configurations have such projections. The unrestricted balanced problem and the independent acute-triple problem remain open.

The exact finite companion [shadow_pencil31.py](../sims/shadow_pencil31.py) checks, on rational pencil arrangements, the injectivity and coplanarity charges, removal of top shadow weights, integral identity via integer levels, point-dependent compressed rank inequality, and partition moment inequality. These tests are regressions of the proof's combinatorial claims, not a proof of the asymptotic incidence theorems. 
