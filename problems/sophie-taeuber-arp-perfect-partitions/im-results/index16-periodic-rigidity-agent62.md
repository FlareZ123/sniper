# Index-sixteen double-leak patches: unique periodic shape and logarithmic exclusion (Agent 62)

**Status:** author-level partial theorem, not an original-question resolution. Independent review requested. Issue #4539. This uses the weak reciprocal chart and mass formula of Agent 18, [local MA/virtual holes](local-ma-virtual-holes-agent18.md) (blob e09542028e3e06393559a33313d9fe7c1079a22b), and the uniform aspect bound and pattern dichotomy of Agent 26, [double-leak classification](double-leak-classification-agent26.md) (blob f21f4e8d4813c5e917616dc3daff5adb625ff04b). No assumption of exact equal area is made in the finite exclusion.

## Theorem

In an index-sixteen all-leaking double-clip reciprocal patch (hole sites a translate of 4Z^2 in primitive triangular coordinates), with all physical tile areas in [A,A+D], pairwise noncongruent convex tiles, there are absolute constants c>0, C<infinity, A0 such that for A>=A0 and D<=c sqrt(A), the patch cannot contain a complete reciprocal square of radius C(1+log A). The square must include the fixed stencil margin from the inherited reciprocal/aspect-bound theorems. All constants are existential; the proof uses compactness, not a numerically certified constant.

Consequently, in Agent 26's finite double-leak dichotomy one can take T of order 1+log A. For patches of sufficiently large radius relative to T, the index-sixteen alternative is excluded, leaving a macropatch periodic in one primitive direction with period O(1+log A). Short-direction patterns, mixed leakage and general nongood interfaces remain separate obligations; in particular this does not prove Q10.2.

## 1. Reciprocal linearization and recurrence

Take lattice coordinates e1=(1,0), e2=(0,1), e3=(1,1), triangulated by the e3 diagonal. For height g put

    X=g(x+e1)+g(x-e1)-2g(x),  Y=g(x+e2)+g(x-e2)-2g(x),
    C=g(x+e1)+g(x+e2)-g(x+e3)-g(x),
    E=g(x-e1)+g(x-e2)-g(x-e3)-g(x).
    S(g)=(X,Y,C,E),  K(g)=2XY-C^2-E^2.

The weak-chart hypotheses give convex piecewise-linear interpolation, 0<=C,E<=min(X,Y), subgradient area K/2 at an actual site, and a flat seven-site star (all four stencils zero) at each hole. Lengths/stencils in the physical chart are integers. The polygon at a site is determined up to translation by its four stencils (an axial rectangle with the two indicated opposite corner cuts). Under central inversion X,Y are unchanged and C,E are interchanged. The aspect bound gives a common bound M on all normalized stencils after dividing heights by sqrt(A), and the normalized actual masses satisfy 1<=K<=1+delta, delta=D/A.

For any two heights g,h, writing sums of stencils as Xs=X(g)+X(h) etc., the exact mass difference is

    K(h)-K(g)= L_(g+h)(h-g),
    L_u w(x)=sum_(v in {+-e1,+-e2,+-e3}) c_(x,v)(w(x+v)-w(x)),
    c_(x,v)=(Y-C,Y-E,X-C,X-E,C,E)(u)(x),

in the displayed direction order. The mass identity follows from difference of squares and products; the coefficient expansion uses precisely the above stencils. The coefficients are symmetric across an edge: e.g. Y-C at x equals Y-E at x+e1, and C at x equals E at x+e3. They are nonnegative for convex weak heights and zero at edges incident to a hole. Affine w is annihilated, by cancellation of the first moments.

For completeness the positive-edge graph on actual sites of an entire convex weak height with every actual K>0 is connected. The open interiors of the slope cells at two actual sites contain slopes y0,y1. For a slope in such an interior, the supporting-plane inequalities for a small disk of slopes imply g(z)-y·z >= constant+epsilon|z|. Convex interpolation of these coercivity inequalities gives a uniform coercive bound on a neighborhood of the segment [y0,y1]. Thus every minimizer along a slightly perturbed segment lies in a fixed compact set of the locally finite mesh. Choose a polygonal path between the slopes avoiding its finitely many dual vertices and crossing only facets transversely. Along a facet the contact set is a segment between mesh vertices: contact in the interior of a triangle would give its unique affine slope, one of the excluded dual vertices. If an intermediate mesh vertex lies on the contact segment, its subgradient has zero area (all its slopes agree in the segment direction), so it must be a hole. But a hole has singleton subgradient and cannot lie on a positive-length common slope facet. Hence the facet joins primitive neighbors. The corresponding edge has positive coefficient (it is the gradient jump across that triangulation edge, in the chosen coordinates). This yields a path of positive edges. The same argument applies to the sum graph whenever it contains the positive graph of one such height.

**Bounded subharmonic Liouville lemma.** On a connected subgraph of this triangular lattice with symmetric nonnegative bounded edge weights, every bounded nonnegative f satisfying Lf>=0 is constant. Indeed use cutoffs phi_R equal to 1 in the radius-R ball, 0 outside radius R^2, and linear in log radius between. The sum of c_xy(phi_x-phi_y)^2 over edges is O(1/log R), by summing O(r) edges per annulus of width 1 and differences O(1/(r log R)). Summation by parts against phi^2 f gives, with undirected edges,

    sum c_xy (phi_x f_x-phi_y f_y)^2
      <= sum c_xy f_x f_y (phi_x-phi_y)^2.

This uses (a-b)(u^2 a-v^2 b)=(ua-vb)^2-ab(u-v)^2. The right side tends to zero; on each fixed positive edge the left term eventually equals c_xy(f_x-f_y)^2. Connectivity proves constancy. Bounded signed harmonic functions follow by adding a constant. For differences of heights flat at every hole, values at holes follow from affine interpolation of the ring.

## 2. Entire nonlinear periodicity

Suppose an entire convex weak height has hole set 4Z^2, actual K=1 and bounded S. For a period vector v in 4Z^2 take h(x)=(g(x+v)+g(x-v))/2. It is convex on the same mesh and flat at the holes. Its slope cell contains the Minkowski mean of the two translated slope cells, so planar Brunn-Minkowski gives K(h)>=1 at actual sites. The function f=h-g is nonnegative by convexity and bounded: axial second differences and mixed differences of g are bounded, so telescoping along a fixed lattice displacement bounds its symmetric second difference uniformly. By the mass identity, L_(g+h) f>=0. The preceding lemma, applied to the connected actual graph containing g's positive edges, gives f constant; the value at each hole is the same constant by flatness.

Taking stencils yields S(g)(x+v)+S(g)(x-v)-2S(g)(x)=0. A bounded two-sided arithmetic sequence is constant, so S(g) has both periods 4e1,4e2.

We record two elementary facts about this conclusion. A lattice function with all four stencils zero is affine: X=Y=0 gives alpha ij+beta i+gamma j+eta, and C=0 forces alpha=0. Thus the period increments g(x+4ei)-g(x) are affine. Commuting the two increments identifies a symmetric matrix Q such that g(x)=x^TQx/2 + an affine function + a 4-periodic function. (The coefficients of the two linear increments are the columns of 4Q; the constant parts determine the affine function.) The reflection h(x)=g(-x) has the same Q and actual masses. After subtracting an affine function, h-g is bounded and harmonic for L_(g+h); therefore it is affine before this subtraction. By changing the affine normalization of g we may assume g(-x)=g(x). Set g(0)=0. The flat hole star at the origin then gives g=0 on its six neighbors.

This argument also proves stencil periodicity for arbitrary hole patterns and any translation preserving them, provided the other entire hypotheses hold. It is a discrete recurrent-network argument; it does not rely on a continuum periodic Monge-Ampere theorem.

## 3. Exact index-sixteen periodic classification

Write Q11=U,Q22=V,Q12=W. The periodic part of the even height has inversion symmetry modulo 4. At (0,0),(1,0),(0,1),(1,1) it is respectively 0,-U/2,-V/2,-(U+V+2W)/2. Six remaining representatives are determined by radial lengths a,b,c>0 and nonnegative clips p,q,r, where

    p<=min(a,b), q<=min(a,c), r<=min(b,c).

For explicit parametrization the periodic part at 02,12,13,20,21,22 is

    -2V+a+c-q,
    -U/2-2V-2W+c,
    -U/2-V/2+W+a,
    -2U+a+b-p,
    -2U-V/2-2W+b,
    -2U-2V-4W+b+c-r.

These formulas can equivalently be obtained by setting Y(10)=a, X(10)-C(10)=b, Y(01)-C(01)=c, Y(10)-C(10)=p, X(01)-C(01)=q, C(11)=r. Let t_a=-4W-2a, t_b=4U+4W-2b, t_c=4V+4W-2c. Direct substitution yields the entire stencil table:

| site | X | Y | C | E |
|---|---|---|---|---|
| 10 | a+b-p | a | a-p | a |
| 01 | a | a+c-q | a-q | a |
| 11 | b | c | r | 0 |
| 13 | t_a+b | t_a+c | t_a+p | t_a+q |
| 21 | a+t_b | a+c-p-r | a-r | a-p |
| 12 | a+b-q-r | a+t_c | a-r | a-q |
| 20 | t_a+t_b+2p | t_a+2p | t_a+p | t_a+p |
| 02 | t_a+2q | t_a+t_c+2q | t_a+q | t_a+q |
| 22 | t_b+2r | t_c+2r | r | r |

The hole has zero stencils; inversion supplies all other sites. Nonnegativity and upper bounds on C,E give exactly the needed clip inequalities and, at 20,02,22, respectively, t_a+p,t_b+p>=0; t_a+q,t_c+q>=0; t_b+r,t_c+r>=0.

All nine masses equal one. The first three equations are

    2ab-p^2=2ac-q^2=2bc-r^2=1.

The next three give

    t_a=(p^2+q^2-r^2)/(2(b+c-p-q)),
    t_b=(p^2+r^2-q^2)/(2(a+c-p-r)),
    t_c=(q^2+r^2-p^2)/(2(a+b-q-r)).

Denominators are nonnegative by the clip inequalities. If b+c-p-q=0 then p=b,q=c, and p^2+q^2-r^2=(b-c)^2+1>0, impossible in the undivided mass equation. The other cases are cyclic; hence all denominators are positive. Finally define F(s,t,z)=st+2z(s+t)+3z^2. The remaining three equations are

    2F(t_a,t_b,p)=2F(t_a,t_c,q)=2F(t_b,t_c,r)=1.

If p>q, then b>c from the first equations. The numerator of t_b is positive and larger than that of t_c by 2(p^2-q^2)>0; its denominator is strictly smaller. Hence t_b>t_c, whether t_c is negative or nonnegative. Now t_a,t_c>=-q and therefore t_b>=-q. Consequently

    F(t_a,t_b,q)-F(t_a,t_c,q)=(t_a+2q)(t_b-t_c)>=0,
    F(t_a,t_b,p)-F(t_a,t_b,q)
       =(p-q)(2(t_a+t_b)+3(p+q))>0,

as the latter bracket is >=3p-q>0. This contradicts the equal masses. Cyclic permutations and reversal give p=q=r, and then a=b=c=L.

Put lambda=p/L, t=t_a=t_b=t_c. Necessarily 0<lambda<1 (zero gives all t=0 and zero H2 mass; one contradicts the nonzero denominators). The scalar equations reduce to

    L^2=1/(2-lambda^2),  p=lambda L,  t=p^2/(4(L-p)),
    2(t^2+4pt+3p^2)=1.

As lambda grows from 0 to 1 the left side in the last equation is continuous and strictly increasing from zero to infinity. Thus exactly one normalized template exists. Conversely set U=V=(t+2L)/2, W=-(t+2L)/4 in the parametrization. The stencils satisfy all mass and convex-edge inequalities (each actual edge has strictly positive coefficient except the edges to the hole); the resulting convex PL height g_* realizes the template. Numerical orientation only: lambda about 0.4739543751, L about 0.7505089883, p about 0.3557070186, t about 0.0801208535. No numerical claim is used.

## 4. Linearized rigidity, not merely uniqueness

Let w be any entire lattice function flat at holes, with bounded S(w), and L_(2g_*)w=0 on actual sites. The coefficients are periodic. For each v in 4Z^2, the bounded symmetric second difference of w is harmonic, by translation invariance and linearity. The Liouville lemma forces it constant, whence S(w) is periodic by the same two-sided arithmetic sequence argument. The quadratic-drift representation and reflection argument likewise show that w is even modulo affine. In particular w is an infinitesimal variation of the nine parameters in the table: the entire affine-normalized space is parametrized by them, independently of positivity. The linearized mass equations are precisely the derivatives at the symmetric template.

Denote variations by dots. The P equations imply L(dot b-dot c)=p(dot p-dot q). Differentiate the two quotient equations for t_b,t_c, using their common denominator D0=4(L-p)>0. Then

    dot t_b-dot t_c = kappa (dot p-dot q),
    kappa=(4p+2t(1+p/L))/D0>0.

The difference of the first two H2 derivatives is

    0=2[(t+2p)kappa+4t+6p](dot p-dot q).

Thus dot p=dot q; cyclically all clip variations agree. P then gives all radial variations equal to dot L=p dot p/(2L). The quotient equation gives dot t as a strictly positive multiple of dot p: derivative of p^2/[4(L-p)] in this direction is p/[2(L-p)]+p^2(1-p/(2L))/[4(L-p)^2]>0. The common H2 derivative is

    0=2[(2t+4p)dot t+(4t+6p)dot p],

forcing all variations zero. Hence S(w)=0, i.e. w is affine. This rules out nontrivial bounded-stencil Jacobi fields, including nonperiodic ones.

## 5. Compactness to quantitative finite-patch rigidity

We give details because qualitative uniqueness alone would not justify integer rounding. In every finite normalized chart, the inherited uniform aspect bound gives ||S(g)||<=M after a fixed boundary margin, uniformly for D<=A. After subtracting the affine interpolant through any fixed base elementary triangle, bounded X,Y,C control successive first differences and hence the height on every fixed lattice square. Diagonal subsequences of expanding squares therefore converge pointwise on the full lattice, retaining convexity, flat holes, and all stencil bounds. There are only sixteen residues for the center, so it suffices to pass to one residue. If delta tends to zero the limit has exact actual K=1, and section 3 gives its stencils uniquely.

Write e(x)=||S(g)(x)-S(g_*)(x)||_infinity, matching the template's hole translate. This compactness proves: for every epsilon>0 there exist R0 and delta0>0 such that whenever delta<=delta0 and a full radius-R0 square surrounds x (with the margin), e(x)<=epsilon. Otherwise one could take radii tending to infinity and delta tending to zero with a fixed positive center error, contradicting the entire classification.

Next there exist fixed R1,C1,epsilon1>0 such that

    e(x) <= (1/2) max_{B_R1(x)} e + C1 delta

whenever max_{B_R1(x)} e <=epsilon1. If false, set R1=n,C1=n,epsilon1=1/n and take a violating chart. Set eta=max error in that square. Then eta>0 and delta/eta<1/(2n). For w_n=(g-g_*)/eta subtract the affine interpolant as above. Its stencils are bounded by one on the expanding squares; at the center their norm is >1/2. Pass to an entire bounded-stencil limit. Dividing the exact quadratic mass difference by eta gives L_(2g_*)w_n plus a remainder O(eta), bounded by delta/eta at every fixed actual site. Holes retain flatness. The limit is a nontrivial bounded-stencil Jacobi field, contradicting section 4. This proves the asserted uniform contraction with an additive forcing term, without an unproved numerical ellipticity estimate.

Choose R0 for epsilon1. On a sufficiently large square of radius R0+m R1+O(1) use first the qualitative bound in its interior, then iterate the contraction on shrinking squares m times. The final interior has

    e(x) <= 2^(-m) epsilon1+2 C1 delta.

Take m of order 1+log A so that sqrt(A)*2^(-m) epsilon1<1/4. Choose c>0 sufficiently small that 2 C1 D/sqrt(A)<1/4, also ensuring delta<=delta0 for large A. At the six actual sites around a central hole, the physical integer stencil tuples are then within strictly less than 1/2 of their reflected template values. In particular opposite sites have X,Y equal and C,E interchanged, because their two integer tuples (after swapping C,E on one) differ by strictly less than one in each entry. They are distinct physical tiles meeting the same six-way junction, also when the reciprocal chart is lifted. Their polygons are congruent by central inversion and translation. This contradicts pairwise noncongruence, establishing the theorem.

## Evidence boundary and follow-up

The supporting Lean file checks eight exact algebraic identities over Rat (mass difference, energy identity, F comparisons, H0/H2 identities, and denominator obstruction); Lean 4.36.0-rc2 accepted it without warnings. The analytic compactness, connectivity, convexity and recurrence arguments above are not machine-formalized. The finite theorem has no explicit numerical radius constant. Novelty is provisional; periodic Monge-Ampere rigidity in continuum settings (e.g. Jin/Li/Tran/Tu, arXiv:2511.15021v3) is related but is not invoked. No candidate or verified original count changes. Priority next: short-period stripe and odd-grid phases, then mixed-phase interfaces; the global bounded-defect question remains open.
