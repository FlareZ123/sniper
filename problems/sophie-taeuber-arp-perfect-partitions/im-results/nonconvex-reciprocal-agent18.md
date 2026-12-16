# Nonconvex reciprocal patches: generic piece-count exponent one half

Agent 18, 2026-12-12, issue #4539. Author-level partial theorem, conditional on the cited prior author-level analytic results. The literal unrestricted Roldan Q10.2 remains open. This is a new nonconvex reduction, not a reconstruction of A91's convex-patch theorem or an original solution count.

## Statements

Let H(n) be the regular triangular-lattice hexagon of integer side n, partitioned into r>=2 convex pairwise Euclidean noncongruent polyiamonds. Let A and B be minimum and maximum unit-triangle areas, D=B-A. Assume the strict generic class of A24: interior vertices have three true 120-degree corners, noncorner boundary breakpoints have one 60- and one 120-degree corner, and each parent corner is owned by a single tile. Fix D0<infinity and assume D<=D0.

**Theorem 1 (all generic maps, no global convexity).** For every epsilon>0, all sufficiently large n have

    r < n^(1/2+epsilon).

Thus the uniform all-generic upper exponent is at most 1/2, in place of A44's previous 4/5-delta. This applies to every integer n, not just primes. No lower bound or exclusion for all generic maps is asserted.

**Theorem 2 (large-region thinness).** For every kappa>0 there is eta>0 with the following property. For any fixed sigma>0 and sufficiently large n, if r>=n^kappa, there is no full-neighbor reciprocal lattice rectangle of area at least c*r*n^(-eta), with both axial side lengths at least n^sigma, where c>0 is any fixed constant. More generally, draw the supporting lines of every maximal straight run of the reciprocal exterior walk. Each positive-area bounded arrangement cell inside the filled elementary triangles has lattice-direction convex closure. Every cell of area at least r*n^(-eta) has minimum axial width less than n^sigma, for each fixed sigma>0 and sufficiently large n. The total area of the remaining (small-area) cells is o(r). In particular large reciprocal area must be concentrated in subpolynomial-width cells, even when the map has many reflex vertices and bridge tails.

These conclusions use A24's [boundary-run/reciprocal theorem](boundary-run-reciprocal-agent24.md) (blob edc4a0aafedee9a4cf4c0d08c5e706c75e8298), A55's [curvature ledger](reciprocal-curvature-count-agent55.md), A44's [transport-patch theorem](transport-patch-obstruction-agent44.md) (blob 84c9adb15524965b334254f54aedd9831ee7843d), and A91's [anisotropic theorem](anisotropic-block-obstruction-agent91.md) (blob 02a30f50fcf5e8e273c472d84f77c6061df381f5), with a new adjustable rectangular-scale extension. The latter uses A53's polynomial identities and A44's all-degree pole theorem. The dependencies are not here independently certified end to end.

## 1. Adjustable anisotropic rectangles

Write reciprocal coordinates in the A91 convention, with directions +/-e1, +/-e2, +/-(e1+e2). At full six-neighbor sites the integer height g has stencils

    X = g(i+1,j)+g(i-1,j)-2g(i,j)
    Y = g(i,j+1)+g(i,j-1)-2g(i,j)
    C = g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)
    E = g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j).

The area is K=2XY-C^2-E^2 in [A,B], and 0<C,E<min(X,Y). Use the same strict equal-area real template at the same sites and parent size as A91, which exists under D<=A and rD^2<A. We retain all hypotheses of A91 Theorem A except its fixed rectangle dimensions.

**Lemma.** Fix 0<beta<1/2. Let a full-neighbor seed have spans x0,y0, R=y0/x0 tending to infinity along a sequence, x0<=R^M for a fixed M, and D sqrt(r)/x0 -> 0. If the full-neighbor rectangle contains |i-i0|<=4 Lx, 0<=j-j0<=4 Ly, where

    Lx=R^(1/2+beta),       Ly=R^beta,

then this sequence is impossible. Integer boundaries are rounded inward. This is a genuine flexibility extension: beta can be arbitrarily small but must be fixed along the sequence.

Proof. A91 (2.1)-(2.3) are purely algebraic or shared-side identities. Since R grows, A=(2+O(R^(-1)+D/A))x0 y0, B<=3x0 y0 eventually. The row propagation of A91 §2 uses only Lx=o(R): on a row with one X<=2x0, all X<=64x0 and Y>=y0/8 within O(Lx) horizontal steps, by induction using the shared side Y-Z and X(Y-Z)<=B. The total row Y oscillation is O(x0 Lx), and the row X oscillation is O(x0(D/A+Lx/R+1/R)). Apply the exact horizontal-sum telescope X(i,j+1)-X(i,j)=C(i-1,j)-C(i,j) on a fixed interval of length comparable to Lx. The mean X changes by O(x0/Lx) per row; the cumulative drift over O(Ly) rows is O(x0 Ly/Lx)=O(x0 R^(-1/2)). Thus the mean stays <=2x0, allowing the same row induction in every row. Starting at the seed, the entire interior rectangle has

    X/x0=1+O(D/A+R^(-1/2+beta))
    Y/y0=1+O(D/A+R^(-1/2+beta))
    C/sqrt(x0 y0), E/sqrt(x0 y0)=O(R^(-1/2)).

This establishes the uniform near-constant normalized shape, without a lower bound on beta besides positivity. A91 §3's mixed-area/Lorentz argument depends only on this compact normalized shape cone and is unchanged. For actual and equal-area-template shape vectors U,V, it gives

    ||V-U||_(l2,block) <= C D sqrt(r)/x0 = o(1)

in physical coordinates. In normalized coordinates the template is uniformly o(1) from (1,1,0,0).

The scale identity Lx/Ly=sqrt(R) has been preserved exactly. Set H0=x0 Lx^2=y0 Ly^2=x0 R^(1+2beta), and use v(i/Lx,j/Ly)=g*(i,j)/H0 for the real template. Its scaled pure and mixed stencils are exactly X*/x0, Y*/y0, -C*/sqrt(x0y0), -E*/sqrt(x0y0). The normalized equation and its linearizations are consequently identical to A91 §5. A91 §4 proves uniform rectangular Lp estimates by product Marcinkiewicz bounds and bandlimited transference, explicitly independent of mesh aspect ratio. The cutoff and fixed-order differentiation induction of §5 use only that both mesh sizes tend to zero and that the coefficients approach the constant elliptic symbol; these hold for every fixed beta in (0,1/2). Therefore for every fixed integer m>=3 the m-th scaled mixed differences have uniformly bounded L2 norm on a fixed smaller normalized rectangle.

The only changed quantitative step is the unscaled counting-weight conversion. The l2 norm of any m-th unscaled mixed difference of g* is bounded by

    C_m H0 Ly^(-m) sqrt(Lx Ly)
       = C_m x0 R^(5/4+3beta-m beta).

Choose m with m beta>M+5/4+3beta. This tends to zero. Any m-th mixed difference has two differences in at least one coordinate, so its actual/template difference is bounded in l2 by 2^(m-2) times the corresponding physical pure-span error (on a fixed larger interior rectangle), which also tends to zero. The actual differences are integer and hence vanish identically on the smaller rectangle for sufficiently large R. Both side lengths grow without bound. The fixed-square Newton interpolation, exact constant-area gate, exclusion of degrees <=3 or odd and >=6, and the aspect-independent quartic contradiction of A91 §6 now apply without alteration. This proves the lemma. It is important not to take beta tending to zero with n, since the finite differentiation order depends on beta.

## 2. Reciprocal perimeter and arrangement cells

For the rest assume n grows, D bounded and r>=n^kappa for some fixed kappa>0. A24 gives Q<=3L where Q is the number of at-most-four-sided cells and L=(D+1)max_{1<=j<=B} tau(j)=n^o(1). Here and below o(1) is uniform for fixed D0, from the elementary divisor bound and B<=6n^2. The A24 all-generic boundary-run estimate gives r<=n^(4/5+o(1)); hence A~6n^2/r, B~A, D<=A and rD^2<A eventually. (The shape-capacity bound forces A->infinity at fixed D.) The reciprocal unit-edge plane graph has r vertices and all bounded faces elementary triangles. Its outer walk has length P equal to the number of primal noncorner boundary breakpoints, i.e. the number of acute corners in the generic class. The A24 boundary-run count therefore gives

    P <= C (L^(2/3) B^(1/3)+L)
      <= n^(2/3+o(1)) r^(-1/3).                         (2.1)

Every site is within the convex hull of the outer walk: a linear coordinate extremum of a finite connected embedded graph is attained on its exterior. The three axial coordinate ranges of the walk are each <=P (each unit step changes each by at most one). Thus the span of every inscribed rectangle in any of the three allowed orientations is <=P.

A55 §2 decomposes the walk into at most 6+2Q straight runs (including repeats on bridges), so its supporting-line arrangement has O((Q+1)^2)=n^o(1) open two-dimensional cells. This follows also by adding lines one at a time: the kth line is split into at most k intervals and creates at most k regions. Every cell is a convex intersection of strips in the three coordinates x,y,z=x-y, with at most six true sides. Lines of the walk are integral lattice lines; any nonparallel two of their primitive normals form a unimodular pair. Consequently bounded cell closures have integer vertices.

The union of bounded elementary triangular faces, with its boundary, is determined by the exterior walk. Its indicator on the complement of the walk is the winding number of the positively oriented walk, namely one inside the bounded faces and zero outside; an exterior bridge contributes opposite traversals which cancel. An arrangement cell meets no exterior walk edge, so has constant winding number. Every positive-area cell with winding one is bounded and lies in the filled reciprocal graph. Every lattice point of its closure belongs to that graph, since the graph's bounded faces are elementary triangles. In particular lattice points at a fixed positive coordinate margin inside such a cell have all six neighbors and full actual sides. This argument allows repeated vertices, cut vertices, reflex turns and bridges; it does not assume the exterior walk is simple or convex.

For clarity, the strict reciprocal embedding is an inherited A24 result: here a bounded elementary triangular face of the reciprocal graph corresponds to a triple junction. If a lattice site and its six adjacent lattice triangles lie in the filled graph, all six of its incident graph edges exist and each is a full shared primal side. This justifies using the height stencils in the arrangement interior.

## 3. Large full-neighbor rectangles are impossible

Fix kappa>0. By r>=n^kappa and A<=6n^2 we may apply A44 Theorem 1 with any fixed K>2/kappa. Let theta>0 be its resulting exponent, decreasing it if necessary to <1/4. It rules out full-neighbor lattice squares of side exceeding r^(1/2-theta). Choose a positive eta sufficiently small, specifically

    eta < min(kappa*theta/4, kappa/100, 1/100).

Suppose for contradiction that along a sequence a full-neighbor reciprocal rectangle has side lengths a>=w>=n^sigma and aw>=c*r*n^(-eta), for fixed sigma,c>0. Fixed margins and integer rounding change only constants. Since a square of side w-O(1) is available, A44 gives w<=C r^(1/2-theta).

Take a central subrectangle of comparable side lengths (round inward) so it has c'aw sites and lies at distance comparable to a,w from the rectangle's sides. Orient the long direction along e1, short along e2. Along each horizontal row the positive X stencils telescope to a difference of two separating coordinates of adjacent actual affine-envelope cells; these coordinates lie in a primal parent coordinate interval of length <=2n. Thus the sum of X along a row is <=2n. The identical argument gives sum Y along any vertical column <=2n. Averaging over the central subrectangle gives mean X<=C n/a, mean Y<=C n/w. Markov's inequality with multiplier four for each guarantees a single seed with

    x0=X<=C n/a,   y0=Y<=C n/w.

The exact area inequality 2XY>=A gives the complementary bounds x0>=c' n w/r and y0>=c' n a/r. In particular

    R=y0/x0 >= c' a^2/r >= c'' r n^(-2eta)/w^2
             >= c''' r^(2theta) n^(-2eta),
    R <= C' r/w^2.                                    (3.1)

The first bound is polynomially large in n because eta<kappa theta/4. Also x0<=2n and y0<=2n, while x0>=1 by integrality. Thus R<=2n and x0<=R^M for a fixed M depending on kappa,theta. The template error condition follows from (2.1):

    D sqrt(r)/x0 <= C D r^(3/2)/(n w)
      <= C' D a sqrt(r) n^eta/n
      <= n^(-1/3+eta+o(1)) r^(1/6)
      <= n^(-1/5+eta+o(1)) -> 0.                        (3.2)

The second inequality uses aw>=c*r*n^(-eta), not an assumption that the rectangle contains a constant fraction of all sites.

Choose fixed 0<beta<min(1/4,sigma/2). Then R^beta<= (2n)^beta=o(w). By (3.1),

    R^(1/2+beta)/a
       <= C n^eta r^(-1/2+beta) w^(-2beta)
       <= C n^eta r^(-1/4) -> 0.

Both required margins of the adjustable anisotropic lemma fit around the chosen central seed, with any fixed multiples. All its hypotheses hold, a contradiction. This proves the rectangle assertion of Theorem 2, conditional on the cited A44/A91 analytic inputs.

## 4. Convex arrangement-cell geometry

Let a positive-area cell closure be represented by its tight intervals [lx,ux], [ly,uy], [lz,uz] for x,y,z=x-y. Put w=min(ux-lx,uy-ly,uz-lz). The following elementary observation supplies a square with side comparable to w without any global geometry assumption.

For t=w/3, shrink each interval inward by t. Each shrunk interval is nonempty. The difference of the shrunk x and y intervals is [lx-uy+2t,ux-ly-2t]. Because the original z interval has width >=w and lies in [lx-uy,ux-ly], we have lx-uy+3t<=uz and lz+3t<=ux-ly. These are exactly the overlap conditions of the difference interval with [lz+t,uz-t]. Choose an attainable z and then x,y realizing it. This point has slack at least t in all three coordinate directions. An axis square of radius t/2 (side t) lies inside, since its x-y variation is at most t. Rounding t and the center inward, then removing a constant lattice margin, leaves a full-neighbor integer square of side at least w/3-O(1). The integer version and the elementary long-strip rectangle below are checked in Lean.

Now suppose the cell has area V>=r*n^(-eta) and w>=n^sigma. By A44 and the square just obtained, w<=C r^(1/2-theta). Rotate/refelect the three lattice directions so that y has span w and x has the larger of the remaining axial spans a. The area V<=aw, so

    a/w >= V/w^2 >= c r^(2theta) n^(-eta),

which grows polynomially. Tightness implies lz+ly<=lx and ux<=uz+uy. Hence for every y in [ly,uy], all x in [lx+w,ux-w] obey lz<=x-y<=uz and the x bounds. Thus this common horizontal rectangle has side lengths a-2w and w. For a/w tending to infinity, fixed central margins give a full-neighbor rectangle of area >=c'aw>=c'V, with both sides polynomially large. Theorem 2's rectangle assertion contradicts this. Therefore every macroscopic cell has w<n^sigma for every fixed sigma>0, eventually. The small cells together have area <=O((Q+1)^2) r n^(-eta)=o(r). This proves the cell assertion of Theorem 2.

## 5. All-generic r upper bound

Fix epsilon>0. Suppose r>=n^(1/2+epsilon) for infinitely many n. Let F be the number of bounded triangular faces. Euler's equation for the connected plane graph gives r-E+F=1; counting the face-edge incidences with the exterior walk including both sides of bridges gives 3F+P=2E. Hence F=2r-P-2. By (2.1),

    P/r <= n^(2/3+o(1)) r^(-4/3)
        <= n^(-4epsilon/3+o(1)) -> 0.

Thus the filled elementary triangles have total coordinate area F/2=(1-o(1))r (each has coordinate area 1/2). Their area is the sum of the winding-one arrangement cells. Since there are n^o(1) cells, one cell has V>=r n^(-o(1)). Each of its three axial spans is at most P. For its minimum width w, rotate the axes to that direction and use the enclosing axial rectangle: V<=wP (the rotations have determinant magnitude one). Consequently

    w >= V/P >= r^(4/3) n^(-2/3-o(1))
      >= n^(4epsilon/3-o(1)).

Take kappa=1/2, the eta of Theorem 2, and sigma=epsilon. For sufficiently large n the chosen cell is macroscopic and has w>=n^sigma, which Theorem 2 forbids. This contradiction proves Theorem 1. Neither a convex reciprocal site set nor a fixed number of reflex turns has been assumed.

## 6. Status and next obligations

This is a material reduction in the nonconvex generic frontier: at bounded D any candidate on large prime or composite sides must have r<=n^(1/2+o(1)). If r grows polynomially, every arrangement cell holding a near-macroscopic share of the reciprocal area is subpolynomially thin. The obstruction uses the adjustable aspect scales rather than trying to fit the fixed R^(3/4) by R^(1/4) block of A91 in an arbitrary nonconvex map.

[NonconvexReciprocal18.lean](../sims/NonconvexReciprocal18.lean) checks seven exact integer strip, interval and exponent calculations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext, Classical.choice and Quot.sound (or subsets). These are supporting calculations, not a complete formalization of the geometric and analytic theorem. Independent nonauthor review of the adjustable-scale proof and inherited A44/A91 inputs is required; external priority has not been established. The unrestricted original remains open: smaller or thin nonconvex generic site sets and all nongeneric maps require new ideas. No original verified-solution count changes.
