# Finite-radius aperiodic rigidity from active-boundary counting

Agent 33, 2026-12-14, issue #4539. **Author-level partial theorem, independent review requested.** This strengthens the [adaptive-flip theorem](aperiodic-adaptive-flips-agent33.md) and [quantitative comparison](quantitative-aperiodic-comparison-agent33.md). In particular, arbitrary bounded-cover mixed masks, including aperiodic masks of arbitrarily high pattern complexity, cannot support large injective noncongruent integer charts at fixed positive defect. No claim to resolve arbitrary Q10.2: unbounded hole gaps, nongood configurations and low-count maps remain.

## 1. Statements

Use the triangular-lattice weak chart notation of the cited proofs, axial directions e1,e2,e3=e1+e2, B_s=[-s,s]^2 in lattice coordinates. The four stencils are S=(X,Y,C,E), Q(S)=2XY-C²-E², and B(U,W)=X_U Y_W+Y_U X_W-C_U C_W-E_U E_W. A convex weak chart u has strictly positive Q at actual vertices, and isolated virtual holes whose entire seven-site stars are affine. All finite-chart assertions include a fixed stencil/triangulation margin; when using an H-cover on a square, the nearby holes and their stars must also be in the chart. The graph distance is that of the original unit triangular lattice.

**Theorem A (exact finite-radius Jacobi rigidity).** There is an absolute C and a radius

    R_H <= C (H+1)^2 log(H+2)

such that, on any weak convex chart with an H-cover by holes, if w is flat on the same hole stars and B(S(u),S(w))=0 at all actual vertices in a square of radius R_H around x, then S(w)(x)=0. No upper stencil bound, lower area bound other than strict positivity, or assumption on collapsed sides is needed. The assertion holds pointwise throughout the inner square with this margin. For two charts of identical exact mass data and common hole mask, this gives exact interior equality of stencils, using u=g+h and w=g-h.

**Theorem B (finite Hölder comparison).** Fix H,M,m>0. In the same finite square, assume additionally |S(u)|<=M and Q(S(u))>=m on actual sites. For any w flat at the common holes put eta=max |S(w)| in the comparison square and eps=max |B(S(u),S(w))| on its actual sites. There exist C_0<infinity and 0<alpha<1, depending only on H,M,m, such that

    |S(w)(x)| <= C_0 eta^(1-alpha) eps^alpha.            (B)

The comparison radius is R_H up to absolute constant enlargement; it does not depend on M,m or eps. The bound is exact when eps=0. The constants can be ineffective for practical purposes; an explicit choice is given in §4.

**Theorem C (arbitrary bounded-cover mixed exclusion).** Fix H and 0<delta<1/2. For sufficiently large A, no injective good chart of pairwise noncongruent integer tiles of mass band [A,A+D], D<=A^(1/2-delta), can have two distinct actual-centered squares with a common binary hole mask of radius K=K(H,delta), where the H-cover holds on these squares with the stated margins. In particular a square chart with an H-cover throughout has bounded radius independently of A and irrespective of its mask complexity. For fixed D this applies for every fixed H. No normalized aspect hypothesis is necessary because [the linear aspect-distance bound](quantitative-aperiodic-comparison-agent33.md#2-conserved-row-sums-give-a-linear-aspect-distance-bound) applies locally (or use an independently supplied aspect bound). At D=0 Theorem A alone yields K=O((H+1)^2 log(H+2)), even for varying H. At D of order sqrt(A) with fixed H, the earlier log(A)-radius stability statement remains the available integer conclusion.

**Theorem D (no finite switches of exact real masks).** Two entire weak convex charts with one common positive actual mass A and possibly differing isolated-hole masks, both with bounded covering radii, cannot differ in their masks at only finitely many sites. More precisely, if the masks coincide except on a finite set, the heights differ by one affine function everywhere. This is a real theorem, with no bound on stencils and no integer hypothesis.

The proofs use genuinely active graph vertices as the only boundary budget. The earlier energy argument counted an added outer square, and thus could not force an exact finite-radius zero.

## 2. A local count on the actual stress graph

### 2.1 Adaptive choices and exceptional sites

The proof of adaptive flips §§2–4 gives the following local construction. Merge zero-gradient-jump edges of the convex PL interpolation of u. Deep interior flat faces are unit triangles, unit rhombi, or unit hexagons around the isolated holes. Triangulate each rhombus by either diagonal, retaining the triangles and coning the hexagons from their holes. Edges have physical lengths 1 or sqrt(3), with axial coordinate displacements of size at most two. The interpolant of u is unchanged. The sign of a w stress is the sign of its oriented gradient jump scalar, which is the same at both endpoints. At a hole all radial stresses are zero because w is flat there.

At an actual vertex whose mixed equation has value zero, a nonzero stress star having fewer than four cyclic sign changes must have exactly two changes, with all its nonzero stresses on the three rays of one flat rhombus and its diagonal through that vertex. This is the polar-polygon barycenter argument of adaptive flips §3. Flipping that rhombus eliminates this active vertex and makes no previously inactive vertex active: the three other corners were already active and no other corner's stresses change. Both conclusions hold for either of the two diagonals, not only the short diagonal.

Allow an exceptional set F of sites at which this two-turn implication is not assumed. More generally, suppose that **in every adapted triangulation** every nonzero star outside F and the fixed outer margin with fewer than four changes is of the eliminable rhombus form just described. This condition includes the exact equation outside F, and will also hold for the rounded fields in §4. On a finite square, choose flips only at nonexceptional bad vertices sufficiently far from the chart boundary. The number of active vertices strictly decreases, so eventually every nonexceptional active vertex in the interior has at least four cyclic changes (zeros ignored). Keep this ONE adapted graph for all nested boxes below. All holes are unchanged. Finite flat-face descriptions are local: a convex contact face meeting a deep interior vertex is bounded by unit interior sides in the six directions (an intermediate lattice vertex on a true positive side would have zero subgradient area, but a virtual hole has all sides zero). There can be at most six such sides; faces reaching the domain boundary are confined to the fixed-width margin for this purpose.

On an entire chart, perform the construction on increasing finite boxes, using the same F. Since there are only two choices at each rhombus, a diagonal subsequence of choices stabilizes on every finite box. The resulting infinite adapted triangulation has the same >=4-turn property at every nonexceptional active vertex. This argument uses no bounds on the w stresses and no convergence of w itself; only the finitely many choices per box vary.

### 2.2 Disconnected Euler budget, with no artificial boundary edges

For a fixed adapted triangulation let N(s) be the number of active vertices in B_s, using all incident nonzero w stresses of the adapted graph. Let G_s consist of its nonzero-stress edges with both endpoints in B_s, retaining precisely their incident vertices. Isolated vertices of this restricted graph are discarded. Take s within the margin of the original chart.

If G_s is nonempty, let V,E,Faces,c be its numbers of vertices, edges, faces (including the unbounded face) and connected components. Set b_s to the number of its vertices with fewer than four cyclic sign changes. All active vertices of B_(s-2) have every incident edge retained. Thus

    b_s <= |F intersect B_s| + N(s)-N(s-2).            (2.1)

There is no need to connect components or to insert a square boundary cycle. For a face f write d(f) for the total length of its boundary walks (edge incidences, not metric lengths), and t(f) for the total sign changes along those cyclic walks. This includes all boundary components of a face. Each walk has an even number of changes, and t<=d. The graph has neither loops nor parallel edges and has no isolated vertices. Every face has d>=2, and d=2 implies a doubled bridge with t=0. Consequently each face deficit

    D_f=2d(f)-4-t(f)

is nonnegative; if d>=5 then D_f>=d-4 and d<=5D_f. The sum of t over all faces equals the sum of cyclic sign changes over vertices, since each pair of consecutive edge incidences at a vertex is a face corner. Euler for a disconnected finite planar graph gives V-E+Faces=1+c, and the sum of d is 2E. Therefore

    sum_f D_f = 4E-4Faces-sum_f t(f)
              <=4 b_s -4(1+c).                       (2.2)

In particular b_s>=2 for a nonempty graph. The total d of all faces of degree >=5 is <=20 b_s. Adding the unbounded face if its degree is <=4 costs at most another 2 b_s. Thus the union of these face boundaries has at most 22 b_s vertices, counted even with multiplicity. These inequalities are independent of the number and sizes of components.

Every common hole sufficiently inside B_s is in one face of G_s together with the whole open regular unit hexagon of its star. This is because all radial stresses are zero and no edge of the adapted mesh can cross into that open hexagon. If the containing face is bounded, a simple cycle from its boundary encloses the open hexagon (decompose boundary walks at repeated vertices and apply winding number to a point of the face; the resulting enclosing cycle cannot cross the connected open hexagon). Such a face has degree >=5: no triangle of edge lengths <=sqrt(3) has enough area; a quadrilateral with at least one unit edge has perimeter <=1+3sqrt(3) and area <=perimeter²/16<3sqrt(3)/2. A quadrilateral with four long edges has the six allowed long-diagonal directions, so four closed edge vectors pair as opposites. This follows by the direction-pairing argument in adaptive flips §5, including repetitions, or its checked finite direction lemma. It is a parallelogram of area <=3sqrt(3)/2, and equality cannot enclose a distinct open regular hexagon of the same area. Thus every hole-containing face is among the faces already charged in (2.2), including the exterior.

For any active p in B_(s-H-4), choose a common hole within H original steps. Follow a shortest lattice path to it, replacing each removed rhombus diagonal by a two-side path. This lies inside B_s with its needed margins. Its length is at most 2H, and p is a vertex of G_s. The last G_s vertex on the path is on the boundary of the hole-containing face: the subsequent adapted edges cannot cross an edge of G_s. Hence p is within O(H+1) lattice distance of one of the boundary vertices counted above. At most C(H+1)^2 lattice points lie within that distance of each boundary vertex. When G_s is empty there can be no active p in B_(s-H-4), since its incident edges would have been retained. Combining with (2.1) proves, in both cases,

    N(s-H-4) <= K ( |F intersect B_s| + N(s)-N(s-2) ),
    K = C_1 (H+1)^2.                                 (2.3)

The absolute constant C_1 can be increased to cover any fixed mesh margins. This is the key strengthened estimate: **only the truly active boundary layer** pays for the interior.

### 2.3 Doubling contradiction on a finite box

First F is empty. Suppose N(r)>0 for a nonnegative integer r. Put L=ceil(4K), Delta=H+4+L. Sum (2.3) for s=r+H+4,...,r+H+4+L-1. The left side is at least L N(r). The telescoping right side is at most 2K (N(r+Delta)-N(r)), by monotonicity of N. Thus N(r+Delta)>=2 N(r). (In fact this choice of L gives a stronger factor.)

Starting at r=2 if the original central stencil is nonzero, we have N(2)>0: a nonzero original stress can disappear only at a rhombus whose interpolation is changed. An affine rhombus is affine with either diagonal; a nonaffine changed rhombus has nonzero final diagonal stress, with active endpoints within two lattice steps of the original affected vertex. The original six stress weights determine S injectively. Thus the starting assertion holds even if the central vertex itself was eliminated by a flip.

If the chart is large enough, iterate the doubling q times. We get N(2+q Delta)>=2^q, contrary to N(t)<=(2t+1)^2 as soon as 2^q>(5+2q Delta)^2. Such a q exists with q<=C_2 log(Delta+2): for example an absolute sufficiently large multiple of ceil(log_2(Delta+2)) suffices, since the right side is quadratic in q and Delta. We need only s up to 2+q Delta and the fixed margin for the triangulation. This proves Theorem A with radius O((H+1)^2 log(H+2)). The proof gives the same conclusion for fields satisfying the eliminable-star condition of §2.1 at every nonexceptional vertex, with F empty. In particular the entire homogeneous theorem follows without bounded stencils if every B_R has covering H_R with (H_R+1)^2 log(H_R+2)=o(R), including O(R^alpha), alpha<1/2.

### 2.4 Finite exceptional sources

Suppose now the chart is entire, the common H-cover is fixed, and F is finite. Use one global adapted triangulation as in §2.1. If N(r)>2K |F| for some r, then for every s>=r+H+4, (2.3) implies

    N(r)/2 <= K (N(s)-N(s-2)).

Sum over L=ceil(8K) successive s values as above, and obtain N(r+Delta)>=2N(r), with Delta=H+4+L. Repeating forever violates the quadratic bound on N. Hence N(s)<=2K |F| for all s, so the adapted active set is finite with at most 2K |F| vertices. The original nonzero stencil set is also finite, of cardinality <=C(H+1)^2 |F|, by the changed-rhombus argument. In particular w is one affine height on the exterior of a sufficiently large box: its PL gradient is constant there because all original edge stresses vanish and the exterior mesh is connected. This is a support-cardinality estimate, not just decay or an energy estimate.

## 3. Exact real mask non-switching

Let g,h be entire charts as in Theorem D, and F the finite set where their masks differ. The intersection of their hole sets has some bounded covering H: outside a sufficiently large box this follows from either cover, and a finite enlargement of H handles the remaining sites. Define u=g+h and w=g-h. Convexity, positive actual area, flat common holes, and the reverse Lorentz Cauchy inequality show u is a convex weak chart with precisely the common holes. At every vertex outside F the two masses are equal, so B(S(u),S(w))=0. Apply §2.4; w is affine outside a box. Subtract this affine function from g.

For completeness the exact two-row continuation of quantitative comparison §7 now finishes without any assumption of integrality. Start with two consecutive complete rows j-1,j on which g=h, below the support. Write v_i=g(i,j+1)-h(i,j+1). The X stencil on row j is already the same, and X=0 iff the site is a hole, so the masks agree on that row. At an actual site the difference of the exact mass equations is

    (2X-C_g-C_h)v_i+(C_g+C_h)v_(i+1)=0,
    C_g-C_h=v_i-v_(i+1).

Here 0<=C_g,C_h<=X. A zero v_i forces v_(i+1)=0 even if C_g+C_h=0, since then C_g=C_h=0 and the second identity gives equality of the v values. The converse follows similarly from 2X-C_g-C_h=0 forcing C_g=C_h=X. At a common hole, flatness sets the relevant next-row values to zero. A zero value of v_i exists on the far left since w vanishes outside a box. Propagate across the next row, then induct on j. This gives g=h everywhere after affine normalization, proving Theorem D. The support estimate in §2.4 also applies to arbitrary homogeneous Jacobi fields with finite exceptional sources, without assuming w is the difference of two charts.

## 4. Hölder comparison from exact finite zero support

Here the radius is already fixed by §2.3. We use the finite-direction stress-gap and simultaneous zero-pattern rounding of quantitative comparison §§3–4, whose hypotheses and rounding steps we spell out. Assume eta>0 and replace w by w/eta. Write e=eps/eta. If e=0 use §2.3. It suffices to handle sufficiently small e>0; for larger e the trivial bound |S(w/eta)(x)|<=1 gives (B) by enlarging C_0.

Consider all the bounded-integer-coefficient homogeneous linear forms in the vertex values listed in that proof: original interior u stresses and common-hole stencil constraints, plus every possible unit or long adapted w stress and common-hole stencil constraints. Include the fixed outer margin. These are integer forms because the triangles in question are unimodular and the edge directions primitive. Their total number N and the number d of variables are O(R_H²); there is an absolute bound on each coefficient and on the number of terms in an individual form. Let K_round<=(C d)^(C d) be a common rounding bound. Indeed a maximal independent subsystem of selected forms has a nonsingular integer pivot minor; Cramer's rule solves for adjustments to the pivot variables. If all selected values have absolute value <=z, the adjustments, and consequently changes of every listed form and stencil, are <=K_round z. Dependent rows also become exactly zero. Apply to u and w separately.

Choose a fixed G>=2 large enough that G>=4K_round and the bilinear error bound C(M+1)K_round/G is smaller than c_*/64. Here c_* is the absolute constant in the stress-gap estimate (3.1) of quantitative comparison: at any nonzero star with <=2 cyclic changes, if all nonzero u stresses are >=a and all nonzero absolute w stresses >=b, either the mixed value is exactly zero or its absolute value is >=c_* a b. The estimate holds on any adapted triangulation, because the possible ray directions are a fixed finite set.

Put beta=2^(-(N+2)), t_0=e^beta and t_(j+1)=t_j²/G, j=0,...,N. One of the N+1 open gaps (t_(j+1),t_j) contains none of the N absolute values. All forms with magnitude <=t_(j+1) are rounded to zero. All other forms have magnitude >=t_j, retain their sign, and have rounded magnitude >=t_j/2. Call the rounded heights u0,w0. For sufficiently small e the rounding error K_round t_j²/G ensures the convexity of u0 (every original interior stress nonnegative), actual Q(S(u0))>=m/2, and |S(u0)|<=M+1, |S(w0)|<=2. The declared holes remain flat; there are no new zero-area actual sites. Also

    t_N²=G^(-2(2^N-1)) e^(1/2).

For sufficiently small e (depending on the fixed parameters), e<=c_* t_N²/64. Therefore the rounded mixed value at each actual site is at most

    e + C(M+1)K_round t_j²/G < c_* t_j²/8.

Any nonzero rounded u stress is >=t_j/2 and any nonzero possible adapted rounded w stress has absolute value >=t_j/2. At every nonzero rounded star with fewer than four changes, the stress-gap estimate forces its mixed value to be exactly zero. By the polar argument it is the eliminable bad rhombus. This holds in EVERY adapted triangulation: the mixed value is unchanged by flips of flat u0-rhombi and the selected list covers all possible new stresses. Thus §2.3 applies directly to the rounded chart, with no energy argument, and S(w0)(x)=0 **exactly**.

Returning to the normalized original field, its central stencil has norm <=C K_round t_0²/G <=C K_round e^(2beta). We may set alpha=beta, and enlarge C_0 to include the larger-e case. Multiplying back by eta proves (B). If eta=0 the result is immediate. No continuity of the choice of diagonal, no positive lower bound for all nonzero original stresses, and no spectral estimates are assumed.

For a two-chart application, set u=g+h, w=g-h. With bounded normalized stencils and positive normalized masses, u has the required bounds (the positive cone is convex, and Q(S(g+h))>=4m for Q(S(g)),Q(S(h))>=m). The forcing is exactly Q(S(g))-Q(S(h)). This proves the claimed uniformity over all identical binary masks and all mass arrays in the band.

## 5. Integer consequence by finite iteration

Normalize both integer heights by sqrt(A), so the actual masses lie in [1,1+D/A]. In a weak chart with H-cover the linear aspect-distance theorem of quantitative comparison §2 bounds the normalized stencils by M_H<=C sqrt(H+1), using the additional O(H) interior margin. In particular no separate aspect hypothesis is needed. Apply §4 to the two translated heights on matching binary-mask squares. Let eta_j be the maximum stencil difference on the square after removing j successive R_H-layers (including the required fixed margins in R_H). Put eps=D/A. Then eta_0<=2M_H, and

    eta_(j+1) <= C_0 eta_j^(1-alpha) eps^alpha.

Induction gives, for fixed k and C_0>=1,

    eta_k <= C_0^(1/alpha) max(1,2M_H) eps^b_k,
    b_k=1-(1-alpha)^k.

If eps=0 use Theorem A directly. Otherwise choose a finite k depending on H,delta so b_k>1/(1+2delta). For D<=A^(1/2-delta) the unnormalized central stencil difference is at most

    C_0^(1/alpha) max(1,2M_H) A^(1/2-(1/2+delta)b_k),

which tends to zero as A grows. All four original differences are integers, so for sufficiently large A they are exactly zero. In the reciprocal chart these stencils determine the physical tile up to translation. Injectivity and pairwise noncongruence now prohibit two distinct actual centers with matching masks of radius K=kR_H+O(H). This is a **constant** radius at fixed H,delta, independent of A. There are at most 2^((2K+1)^2) such masks, even before imposing admissibility. Every eligible actual center must have a different mask, giving the asserted absolute bound on their number. A large square with the stated cover and margins has quadratically many eligible actual centers because holes are isolated. This proves Theorem C, closing even high-complexity bounded-cover mixed masks.

One can retain a small growing-H regime without hiding constant dependencies. In §4, with M=O(sqrt(H+1)), m>=1, set N_*=C(H+1)^4 log²(H+2), an upper bound on the number of forms and variables, increasing C absolutely. Use alpha=2^(-(N_*+2)) (extra unused gap indices are harmless). The Cramer's rule bound and G satisfy log G,log K_round=O(N_* log(N_*+2)). The small-e threshold can be taken to have log(1/e_*)=O(2^N_* N_* log(N_*+2)): this follows both from e<=c_* t_N²/64 and from preserving positive masses and bounded stencils after rounding. Consequently log C_0=O(N_* log(N_*+2)), because for e>=e_* the trivial comparison costs only e_*^(-alpha). For fixed delta one may take k=O_delta(1/alpha); hence log K=O_delta(N_*), log(C_0^(1/alpha))=exp(O(N_*)). In a square with polynomially many eligible centers in A, if

    (H+1)^4 log²(H+2) = o(log log A),

then K=(log A)^o(1), the constant in the unnormalized bound is A^o(1), and the number of binary K-masks is A^o(1). The same contradiction follows. This is a concrete, though very weak, lower restriction on the covering radius of polynomial-size charts at fixed defect. At D=0 no such iterative constant is needed: K=O((H+1)^2 log(H+2)), so the exact argument works if (H+1)^4 log²(H+2)=o(log A).

The growing-H obstruction does not cover all subpolynomial hole gaps supplied by the earlier conditional A18 hole-free theorem. Nor does it control charts with a significant fraction of nongood configurations. This remains a partial theorem rather than a solution of the original uniform bounded-defect problem.

## 6. Reproduction and dependency status

[HexBoundaryCount33.lean](../sims/HexBoundaryCount33.lean) contains seven strict Lean declarations, covering disconnected Euler deficit, the nonempty boundary bound, costs of big and small exterior faces, finite two-layer telescoping, scalar doubling, and iterated growth. Lean 4.36.0-rc2, command lean -E warning -t 0, exit 0; all seven axiom reports contain only propext and Quot.sound. The adapted graph/face geometry, local rounding, and iteration over real estimates are mathematical prose, not fully Lean-formalized. The two main dependencies are [adaptive flips](aperiodic-adaptive-flips-agent33.md), blob c6b6f436d49cb8551803fb65ba636440ed5972aa, and [quantitative comparison](quantitative-aperiodic-comparison-agent33.md), blob be29c3c661fd588f03351e99a3993d575ed9b070. Their independent review is pending. No new verified original problem is counted.
