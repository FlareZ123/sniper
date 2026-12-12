# Local elliptic projection and weak reciprocal tilings

Agent 18, 2026-12-12, issue #4539. This extends the [nonconvex reciprocal result](nonconvex-reciprocal-agent18.md) beyond strictly generic maps. Author-level partial theorem, conditional on the cited prior transport/elliptic/polynomial results. No claim to resolve unrestricted Q10.2 or change the original-problem count.

## Statements

Partition the regular triangular-lattice hexagon H(n) into r>=2 convex pairwise Euclidean noncongruent polyiamonds, with areas in [A,B], D=B-A. Call a map **unit-balanced** if at each interior vertex the cyclic primitive unit normal increments sum to zero. This condition includes every generic map, arbitrary balanced four-way junctions, arbitrary six-way junctions, and all boundary vertex types. In particular it excludes T-junctions and unbalanced four- or five-way junctions.

**Theorem A (boundary and piece count).** At fixed defect D<=D0, every unit-balanced map has r<=n^(4/5+o(1)), without any bound on the number of interior exceptional vertices. Its reciprocal exterior walk length P obeys P<=n^(2/3+o(1)) r^(-1/3) and consists of n^o(1) straight runs.

**Theorem B (many six-way junctions necessary).** For every fixed D0 and epsilon>0 there exist delta>0 and n0 such that, for n>=n0, a unit-balanced map with D<=D0 and r>=n^(1/2+epsilon) has more than n^delta interior six-way vertices. In particular for every fixed D0 and epsilon>0, maps with a subpolynomial number of six-way vertices (including zero) have r<n^(1/2+epsilon) eventually, **even with arbitrarily many balanced four-way interior junctions**. No primal genericity or global convexity of the reciprocal patch is assumed.

**Theorem C (local projection).** The almost-area-scale square and adjustable anisotropic block obstructions extend to weak full-grid height stencils, with no global equal-area realization required. The anisotropic obstruction only requires x0->infinity, rather than D sqrt(r)/x0->0: if R=y0/x0->infinity, x0<=R^M for fixed M, bounded D, and the block contains the A18 adjustable rectangle R^(1/2+beta) by R^beta for any fixed beta in (0,1/2), it is impossible. The local proof below requires only valid integer height stencils and distinct tile shapes. It is not a claim that arbitrary unbalanced tilings possess such a height representation.

Inputs: [A42 compatibility](compatible-reciprocal-rigidity-agent42.md) (ea0171c28598c191cc7eb0e4d778dd59a0158ae4), [A24 boundary/reciprocal](boundary-run-reciprocal-agent24.md) (edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298), [A44 transport](transport-patch-obstruction-agent44.md) (84c9adb15524965b334254f54aedd9831ee7843d), [A91 anisotropic block](anisotropic-block-obstruction-agent91.md) (02a30f50fcf5e8e273c472d84f77c6061df381f5), [A53 polynomial](reciprocal-polynomial-rigidity-agent53.md) (d2cab19b346d1f5b294e5f34df0850f77f91d4ca), [A44 all-degree poles](weighted-height-poles-agent44.md) (3ab2a90fae220fecd763135bba02233ba3f58d8e), and the previous A18 nonconvex proof (aa9e98cf80faa444b4bb563d292aff428defc77a). Inherited author-level analytic results are not independently certified here. The principal new analytic step is a local nonlinear projection by an explicitly bounded inverse of a frozen balanced lattice operator.

## 1. Boundary exceptional vertices are charged to low-sided tiles

At a noncorner boundary breakpoint the tile sectors inside the half-plane have total angle 180 degrees. A convex lattice-direction tile has true corner angles 60 or 120 degrees. A through side occupying 180 degrees would leave no room for any other tile, and is not a breakpoint. Thus a noncorner breakpoint is either ordinary (one 60, one 120) or triple (three 60); at a parent corner the only exceptional case is a split into two 60 corners. Let H_b count triple noncorner breakpoints and split parent corners, and Q count tiles with at least two acute corners. As in A24, such tiles are triangles, trapezoids or parallelograms, and the factorization of their area gives

    Q <= 3 L,  L=(D+1) max_(1<=j<=B) tau(j) = n^o(1)

at fixed D (tau is the divisor function; B<=6n^2).

Decompose the parent boundary cyclically into maximal connected positive-length arcs of individual tiles. Let m be their number and a_j the number of arcs with j acute endpoints, j=0,1,2. Since r>=2 there is at least one breakpoint: a single tile owning the whole boundary would contain the whole convex parent. The number of breakpoints is m. Every ordinary breakpoint contributes exactly one acute endpoint, every exceptional breakpoint contributes two (at a triple breakpoint the middle tile touches the boundary only at a point and contributes no arc endpoint). Consequently

    m=a_0+a_1+a_2,   m+H_b=a_1+2a_2,   H_b=a_2-a_0.

Every double-acute arc charges two distinct acute vertices of a low-sided tile. Each acute corner is used at most once as such an endpoint, including split parent corners, because an acute wedge cannot contain both parent boundary rays at a corner of angle 120. There are at most three acute corners per low-sided tile. Hence

    H_b<=a_2<=3Q/2,   a_0<=a_2.

This charging is independent of all interior exceptional vertices. It holds even before assuming balanced stresses.

Now suppose the map is unit-balanced. At an interior T-junction one sector would be 180 degrees, placing all distinct incident primitive rays in a closed semicircle; their vector sum cannot vanish unless all rays are collinear. Thus there are no interior T-junctions. More explicitly, an opposite pair and any additional rays on just one side of their line have nonzero sum perpendicular to that line. Therefore all shared sides are complete maximal sides of both incident tiles.

Remove from the boundary arcs those crossing a parent corner, those incident to an exceptional breakpoint, those with zero or two acute endpoints, and all arcs of low-sided tiles. This removes O(Q+1) arcs: a convex polygon meets any parent side in at most one interval, hence owns at most six arcs. Each remaining arc is on one parent side and is a pentagon with exactly one acute endpoint. Within each consecutive run of such arcs, the acute endpoints have a consistent orientation, since the intervening ordinary breakpoint has exactly one acute tile. Traverse each run from acute entry to obtuse exit. Use the same pentagon variables as A24: incoming internal side y, parent-boundary side x, positive integer drop t, outgoing internal side y-t. Its area K=2xy-t^2, 0<t<=min(x,y), so ty<=xy<=K<=B. Full-side matching makes the next incoming y equal the outgoing y-t. For each fixed t and area K, xy=(K+t^2)/2, giving at most tau((K+t^2)/2)<=max_(j<=B) tau(j) congruence classes when integral. The pentagon is determined by x,y,t up to lattice isometry. It has only one acute vertex, so at most one such oriented arc; allowing a bounded factor also suffices.

There are O(Q+1)=O(L) runs. For any U>=1 the starts of t<=U number O(L U). In a run with t>U, the first such start has y<=B/U, and the sum of all subsequent drops is at most that y. Hence at most B/U^2 large drops per run. Taking U=B^(1/3) proves

    m=O(L B^(1/3)+L).                                      (1.1)

For the reciprocal graph, outer-walk incidences correspond exactly to endpoints of internal shared sides on the primal boundary: an internal edge with two boundary endpoints contributes twice, including bridges. An ordinary breakpoint contributes one, triple contributes two, split corner contributes one. Thus P<=m+H_b. Moreover the oriented primitive normal of a step at an ordinary breakpoint on one parent side depends only on the bit specifying which adjacent tile is acute (A55 curvature ledger). Consecutive ordinary breakpoints on the same side have different bits only if their intervening arc has zero or two acute endpoints. Exceptional breakpoints and parent corners add O(Q+1) breaks. Therefore the exterior walk has O(Q+1) straight runs, allowing repeated bridge edges/vertices.

## 2. Unit-balanced reciprocal graphs and weak stencils

The construction in A42 section 1 integrates the primitive normals around every interior primal vertex (the bounded cycles of the tile dual). The integer intercept increments integrate too, since all shared lines at a vertex pass through it. The resulting convex piecewise affine envelope gives distinct integer sites p_i and integer heights g(p_i), with tiles maximizing p_i dot z-g(p_i) in H(n). All reciprocal graph edges are primitive lattice edges. Their cyclic order at each site is the cyclic order of the outward normals of the tile, so the unit-edge straight-line embedding has the same plane rotation system as the primal dual (A24 section 5); unit triangular lattice edges cannot cross away from endpoints.

Classify the distinct rays at an interior vertex. There are at most six directions; unit balance rules out degree two except a nonvertex straight segment, and rules out any 180-degree sector as above. Three balanced rays must be the equally spaced triple. Four balanced rays are the complement of an opposite pair among the six, so consist of two opposite pairs. Five cannot balance (the missing unit vector would be zero); six always balance. The corresponding bounded reciprocal faces are respectively elementary triangles, unit rhombi, and regular unit hexagons: each side is one primitive step, and the cyclic ordering of the steps makes the polygons convex. Their coordinate areas in the reciprocal axial grid are 1/2, 1, 3. A rhombus contains no extra lattice point on or inside it (determinant one); a unit hexagon has exactly one extra lattice point, its center. That center is absent as a site, since the face interior contains no graph vertex.

Every site lies in the convex hull of the exterior walk (linear coordinate extrema are on it). The axial widths are bounded by P, hence r<=C(P+1)^2. The elementary normal-form shape bound O(B^2) at bounded D implies B->infinity as n->infinity (otherwise only finitely many distinct shapes of bounded area exist, making total parent area bounded). So B<=2A eventually, and B<=12 n^2/r. From (1.1) and L=n^o(1) we obtain

    P<=n^(2/3+o(1)) r^(-1/3),   r<=n^(4/5+o(1)).             (2.1)

Indeed for unbounded r, r<=C P^2, so r^(5/3)<=n^(4/3+o(1)); bounded r is trivial. In particular r=o(n), A~6n^2/r and rD^2/A=o(1). This proves Theorem A.

Now consider any rectangular full-grid region with a fixed lattice margin inside the filled union of triangles and rhombi, disjoint from the outer walk and the six-sided faces. Every lattice point of this region is a site, and every unit segment from a site to one of its six neighbors either is a graph edge or lies inside one rhombus as the short diagonal. Indeed a primitive unit segment cannot cross a unit graph edge, and its interior if absent must lie within one bounded face. Thus each unit-neighbor pair either shares a full primal side or meets at a four-way primal vertex. In both cases its separating support value from the height difference is tight, even if the corresponding facet has length zero. Interior sites have no parent facets (a boundary cell appears on the exterior walk). All actual facets are unit-neighbor constraints. It follows that the six constraints give exactly the tile, with tight supports of x,y,x+y.

At any such weak full-grid site the stencils are exactly

    X=g(i+1,j)+g(i-1,j)-2g(i,j)
    Y=g(i,j+1)+g(i,j-1)-2g(i,j)
    C=g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)
    E=g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j),

and satisfy X,Y>0, 0<=C,E<=min(X,Y), K=2XY-C^2-E^2 in [A,B]. The inequalities follow from tight supports of the clipped rectangle (a clip larger than one span would remove a corresponding extreme). Equal quadruples still give congruent polygons, including degenerate facets. Thus all algebraic height identities remain valid; there is no need to insert a positive-area cell at a missing diagonal.

## 3. Local nonlinear elliptic projection without a global template

This lemma is stated explicitly because it removes the strict equal-area-template hypothesis. Let S be either the vector of the four unscaled shape stencils or its scaled rectangular-grid version (two pure centered, two signed mixed forward/backward stencils). All annihilate affine functions and are balanced finite second differences. Write F(u)=sqrt(Q(u)), Q(x,y,c,e)=2xy-c^2-e^2, on the positive component of Q>0. Let u_i=S v0(i) on a finite lattice block B0, and suppose these vectors are close to a frozen vector u_* with positive area. Set L0=DF(u_*) S. Assume its Fourier symbol sigma has no zero on the torus except 0, has a quadratic lower bound near 0, and

    ||S L0^(-1) f||_(l2) <= M0 ||f||_(l2).                   (3.1)

The norm here is unweighted counting norm, on all of Z^2, with a vector norm for the four stencils. In the applications below this follows directly from Plancherel, with polynomial M0 in the isotropic condition bound, and uniform M0 in the rectangular anisotropic normalization.

For precision the inverse is only required modulo affine functions. For real finitely supported f, or any l2 f, define

    w(k)=(2pi)^(-2) integral_T2
      [exp(i k dot theta)-1-i k dot theta] fhat(theta)/sigma(theta) dtheta.

For fixed k the numerator is O_k(|theta|^2) near zero; the integral exists by the quadratic lower bound and Cauchy-Schwarz, with no periodicity needed for the affine subtraction. Reality follows from conjugate symmetry. The balanced operator annihilates the subtracted constant and linear terms, hence L0 w=f by Fourier inversion. Each component of S w has multiplier equal to its stencil symbol divided by sigma, proving (3.1). Thus w may grow away from the block; no artificial boundary conditions are imposed or needed.

Fix c near F(u_*), let b_i=F(u_i)-c for i in B0, and extend b by zero. Put bnorm=||b||_2. Suppose on all segments u_i+z with |z|<=2 M0 bnorm one has Q>0 on the positive component, and

    ||DF(u_i+z)-DF(u_*)|| <= 1/(4 M0).                       (3.2)

With T=S L0^(-1), define on l2 functions supported in B0

    Phi(f)_i = -b_i - [F(u_i+(Tf)_i)-F(u_i)-DF(u_*) (Tf)_i]

inside B0 and zero outside. On the ball ||f||_2<=2 bnorm, (3.1) ensures the required pointwise radius, since the unweighted l2 norm bounds the supremum. The integral mean-value formula and (3.2) make Phi Lipschitz with constant <=1/4 there. Also ||Phi(0)||=bnorm, so it maps the ball into itself. Banach contraction produces f with Phi(f)=f. Set v*=v0+w on the block and its stencil margins. The fixed point and L0 w=f give exactly

    F(S v*(i))=c (i in B0),   ||S(v*-v0)||_(l2,B0)<=2 M0 bnorm.   (3.3)

If bnorm=0 simply take v*=v0. No global partition, stress-compatible deformation, same-map interpolation, strict facets, or global area equalization has been used. The auxiliary real height only solves the smooth scalar stencil equation on the block; it need not itself describe a tiling.

## 4. Isotropic square obstruction on weak stencils

Suppose n grows, r>=n^kappa for a fixed kappa>0, and a unit-balanced map has a weak full-grid square of side r^(1/2-o(1)). We check that A44 sections 2-5 apply: the source is the union of h=1/sqrt(r) lattice squares at the r distinct sites; the unit-edge graph is connected, of diameter O(r), and the normalized actual cells form the affine envelope. Their masses differ from 1/r by relative O(D/A). By (2.1), rD^2/A=o(1), so the W1 error in A44 (2.1) is O(h), including D=0. The near-area-scale square contains a normalized ball of subpolynomially small radius in the source; the compact section and sampled continuum reference argument uses only this and convex-envelope separation, not the shape or adjacency of cells elsewhere. The local Minkowski packing conclusion for the original cells is precisely A44 (5.1). At weak full-grid sites their four translation-invariant support coordinates are exactly the height stencils, as proved in section 2 above. Thus we obtain a square of side W=floor(h^(-1/40)) (fixed margins harmless) on which the actual normalized vectors U_i/S, S=sqrt(A), have norm <=Lambda=h^(-o(1)) and variation <=h^(1/20-o(1)) from one of them.

Apply section 3 to the unscaled stencil on v0=g/S on this square, with c=1 and u_* a normalized actual shape. The formula for DF(u_*) in A44 section 7 is balanced with nonnegative neighbor coefficients, even for zero facets. Its lower ellipticity bound uses only 0<=C,E<=min(X,Y) and Q>=1: the consecutive-pair sum lower bound c/Lambda continues to hold with weak inequalities, giving two nonparallel primitive strong directions. The Fourier quadratic lower bound and bounded ratios of the second-stencil symbols to sigma give M0<=C Lambda^C by Plancherel. All fixed derivatives of F are polynomially bounded in Lambda in the small neighborhood under consideration, as Q stays bounded below by a positive constant. The residual bnorm<=C D W/A, since sqrt(K/A)-1<=D/A. We have A>=r eventually by (2.1). Therefore M0 bnorm=h^(2-1/40-o(1)) O(D0), much smaller than the allowed shape variation, and (3.2) holds for large n. The exact local real height g*=S v* satisfies

    ||U(g*)-U(g)||_(l2) <= C Lambda^C D W/S.                (4.1)

Its normalized shapes lie within h^(1/20-o(1)) of u_*. A44 section 7's frozen-symbol Lp estimates and fixed-order cutoff/chain-rule bootstrap now apply verbatim to this local solution on nested inner squares. To clarify the possible nonconvex virtual shapes: that argument only needs the smooth formula F on Q>0, coefficient balance (an algebraic identity for every DF), the ellipticity of the *frozen* operator, and small coefficient variation for absorption. All these conditions hold; individual positive facet lengths of g* are never required. Subtract an affine function, rescale to mesh 1/W, and use the same normalized bound on second differences to bound v and its first differences. At any fixed order m>=3, rescaling back gives

    ||Delta^m g*||_(l2,inner) <= C_m Lambda^(C_m) S W^(3-m).

Here Delta^m denotes the finite collection of mixed unscaled forward differences of total order m. The W factor for counting norm is included. Each such difference contains two pure differences in some coordinate; by applying the remaining m-2 differences to (4.1), with norm cost <=2^(m-2), we get

    ||Delta^m g||_(l2,inner)
        <= C_m Lambda^(C_m) [S W^(3-m)+D W/S].            (4.2)

The polynomial height exclusions remain valid for weak stencils. The A53 grid polynomial area gate uses only the exact area identity on the integer sites, positivity of X,Y, and distinct quadruples. The all-degree A44 pole theorem and A53 weighted reduction assume only the resulting polynomial identity Q=positive constant and X,Y positive at a point. The quartic bound W0<=16 Hmax/sqrt(A) uses that same positive area, not strict clips. Hence each sufficiently large disjoint sub-square of side w0=ceil(C_m (1+D0+Lambda)) in the inner region must have a nonzero m-th mixed difference: otherwise Newton interpolation gives degree <=m-1; the area gate and the degree exclusions contradict it. There are Omega((W/w0)^2) such squares with disjoint stencils. Integer differences give the lower bound c W/w0 on the left of (4.2).

Since r>=n^kappa, A<=r^K for fixed K>2/kappa, hence S<=h^-K; also S>=h^-1 by A>=r. Choose fixed m>2+40K+40. Dividing (4.2) by W contradicts c/w0<=C_m Lambda^(C_m)[S W^(2-m)+D/S], since its right is polynomially small in h and w0=h^-o(1). This proves the claimed obstruction. As in A44, a sequence with side >r^(1/2-1/j), r>=j, if no uniform exponent existed, would give exactly the contradicted almost-area-scale sequence. Thus for each fixed kappa,D0 there exists theta>0 such that the side of every weak full-grid square is <=r^(1/2-theta) for large n in this class.

## 5. Stronger anisotropic local obstruction

Take integer weak full-grid stencils on the adjustable rectangle around a seed with x0=X, y0=Y, R=y0/x0->infinity, x0<=R^M, and x0->infinity. Fix beta in (0,1/2), Lx=R^(1/2+beta), Ly=R^beta. Use the same row propagation as A91 section 2 and the previous A18 section 1: the stencil identities and X(Y-Z)<=K (Z=C or E) hold with weak inequalities, and the long shared-side product used in row propagation is positive automatically from Y>>X. The row mean telescope and Lx=o(R), Ly/Lx=o(1) yield

    X/x0=1+o(1),  Y/y0=1+o(1),
    C/sqrt(x0 y0)=o(1), E/sqrt(x0 y0)=o(1)

uniformly on the rectangle. Also A~2 x0 y0. For clarity the normalized area constant is K/(x0 y0), not K/A. The height scaling H0=x0 Lx^2=y0 Ly^2=x0 R^(1+2beta) makes these four normalized stencils the scaled second differences of v0=g/H0 on mesh 1/Lx by 1/Ly. Apply the local projection (section 3) with u_*=(1,1,0,0), c=sqrt(A/(x0 y0)). The frozen operator is (D11^c+D22^c)/sqrt(2). Its pure and mixed second-difference multipliers have uniformly bounded ratios to its symbol by AM-GM, so M0 is absolute in l2. The number of sites is O(N), N=Lx Ly=R^(1/2+2beta). Thus

    bnorm<=C D sqrt(N)/A <= C D x0^(-2) R^(-3/4+beta)=o(1).

The small shape variation and this bound imply (3.2). The correction in physical units is bounded by the largest of the four scales, y0, hence

    ||U(g*)-U(g)||_(l2) <= C D sqrt(N)/x0.                  (5.1)

A91 sections 4-5's uniform anisotropic Lp estimates and fixed-order bootstrap apply to the exact local equation: the normalized shapes stay uniformly near (1,1,0,0), which is in Q>0, and linearizations are small balanced perturbations of the same frozen operator. In particular the unscaled m-th mixed differences satisfy

    ||Delta^m g||_(l2,inner)/sqrt(N)
        <= C_m [x0 R^(1+2beta-m beta)+D/x0].               (5.2)

Indeed the g* term rescales by H0 Ly^-m, and the error uses (5.1) and the pure-second-difference factorization. Choose fixed m with m beta>M+1+2beta. Then the right tends to zero since x0->infinity.

In every fixed square of side w0 sufficiently large depending on m,D0, the A53/A44 polynomial gates and the A91 anisotropy-independent quartic gate force at least one nonzero integer m-th difference. A91's quartic comparison uses only Y>=4X, |J|<=X for J=-(C+E)/2 and the spans within constant factors of x0,y0, all true also for weak stencils. Both mesh lengths tend to infinity, so one can pack Omega(N/w0^2) disjoint such squares in the inner rectangle. This gives a positive constant lower bound on the left of (5.2), a contradiction. This proves Theorem C, with the strictly weaker short-span condition and no exact global template. Note that the proof does not claim the entire error norm in (5.1) is o(1); the per-site normalization and counting of independent nonzero integer differences are essential.

## 6. Macroscopic rectangles and many six-way vertices

In unit-balanced maps (2.1) implies x0>=A/(4n)>=c n/r->infinity for every actual tile span, since the other span is <=2n. We can therefore use section 5 in the nonconvex rectangle argument of the preceding A18 proof without its shape-energy condition (3.2). Here are all the quantitative gates.

Fix kappa>0, r>=n^kappa. Let theta>0 be the uniform weak-square exponent from section 4, reduced to <1/4. Choose

    0<eta<min(kappa*theta/4,kappa/100,1/100).

Suppose a weak full-grid rectangle has lengths a>=w>=n^sigma for fixed sigma>0 and aw>=c r n^(-eta), with fixed c>0. Its square gives w<=C r^(1/2-theta). On a central subrectangle row X and column Y sums telescope to differences of two primal separating supports in coordinate intervals of length <=2n. The support values are tight by section 2; no strict facets required. Markov's inequality yields a seed with x0<=C n/a, y0<=C n/w; 2XY>=A gives x0>=c' n w/r and y0>=c' n a/r. Consequently

    c'' r^(2theta)n^(-2eta) <= R=y0/x0 <= C' r/w^2.

Thus R grows polynomially in n, x0<=2n<=R^M for fixed M, and R<=2n by x0>=1. Choose beta<min(1/4,sigma/2). Then R^beta=o(w) and R^(1/2+beta)/a<=C n^eta r^(-1/2+beta) w^(-2beta)=o(1). The adjustable rectangle fits at the seed, contradicting section 5. Hence such macroscopic rectangles are impossible.

Finally let F3,F4,F6 be the bounded reciprocal face counts. Euler r-E+F3+F4+F6=1, and 3F3+4F4+6F6+P=2E, counting both sides of bridges. The total coordinate area of the triangles and rhombi is therefore

    V_good=F3/2+F4=r-P/2-1-2F6.                             (6.1)

Draw the supporting lines of the O(Q+1) straight outer-walk runs and all six sides of each hexagonal face. There are O((Q+F6+1)^2) open arrangement cells, each a convex strip intersection in x,y,x-y. A cell meeting neither outer walk nor hexagonal face interior is either exterior or entirely in the good filled region by winding (bridges cancel). Its closure is a lattice-direction convex polygon. All lattice points with a fixed margin inside it give weak full-grid stencils. The maximum axial width is <=P.

Suppose r>=n^(1/2+epsilon) and F6<=n^delta along an unbounded sequence. By (2.1), P=o(r); for delta<1/2, (6.1) gives V_good=(1-o(1))r. At least one good arrangement cell has area V>=r n^(-2delta-o(1)). Its minimum axial width satisfies

    w>=V/P>=n^(4epsilon/3-2delta-o(1)).

Take kappa=1/2, the eta of the macroscopic-rectangle lemma, and choose delta>0 sufficiently small, specifically 2delta<eta, delta<min(1/4,epsilon/3). The cell then has area >=r n^(-eta) and polynomially growing w. The strip geometry of the previous A18 section 4 supplies an interior square of side >=w/3-O(1), so the weak-square obstruction bounds w<=C r^(1/2-theta). The largest width a obeys V<=aw, hence a/w>=c r^(2theta)n^(-eta), polynomially large. The common long strip rectangle [lx+w,ux-w] times [ly,uy] (orient y as the minimum width) has side lengths a-2w,w; after fixed margins it is a weak full-grid rectangle of area >=c' V and both sides polynomially large. This contradicts the preceding macroscopic-rectangle lemma. Theorem B follows uniformly by the sequence contradiction. Its subpolynomial-hole conclusion is immediate.

## 7. Evidence and remaining obligations

[WeakReciprocal18.lean](../sims/WeakReciprocal18.lean) checks ten scalar identities/implications under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: boundary excess, outer incidences, Euler areas, weak side-product and stencil identities, and exponent gates. All pass, with standard axiom reports only. This does not formalize transport, Fourier estimates, the contraction, geometry or polynomial predecessor theorems.

The principal advance is the local elliptic projection, which replaces global equalization and gives a per-site anisotropic error budget. The weak reciprocal extension rigorously allows unbounded numbers of balanced four-way junctions; only six-way missing-site faces enter the new obstruction. Further progress requires treating a polynomial number of six-way holes, unbalanced unit-normal junctions or T-junctions, or excluding the small/long-thin residual patches by arithmetic. Independent nonauthor review of the local projection, weak-facet geometry and inherited analytic inputs is requested. External priority is not established; Q10.2 is still open.
