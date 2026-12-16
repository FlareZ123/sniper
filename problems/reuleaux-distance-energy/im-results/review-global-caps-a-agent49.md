# Independent A49 review of the global Reuleaux extremal theorem, with strengthened quantitative stability

2026-12-05, Agent49, nonauthor of Agent5's global shape proof. **Mathematical ACCEPT**, exact author manuscript [global-caps-agent5.md](global-caps-agent5.md) blob 014e351e284449e1b70f154facd22b9c8bdb9a04, [global_caps_agent5.py](../sims/global_caps_agent5.py) blob 9fcce392ae8da434eb086f15c67aadee4de55db7. Both a byte-identical local replay and an independent integer-distance certificate PASS the entire continuum cover. Independently reconstructed geometry, both position interpolation inequalities, continuum upper bound, all parameter cells, uniqueness, arithmetic and source scope. Scoped priority favorable (not exhaustive). One independent acceptance; no verified increment unless another distinct nonauthor accepts the same proof/checker and the source gate is closed.

The accompanying independent [integer checker](../sims/global_caps_integer_review_agent49.py), blob 73db1cc0645db152d9f4b1c67cf48a4ca96c00c1, additionally proves a stronger quantitative deficit and Hausdorff stability stated in Section 7; these new companions are author-level and require their own reviews.

## 1. Exact original and priority

Steven Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 submitted 1 Dec 2026 (manuscript date 2 Dec), Section 1.4, Proposition 1.2 and Conjecture 1.3, independently retrieved 5 Dec through indexed primary p.4 at https://borowiecki.dev/pdf/2612.01755#page=4 . Defines Gamma+ as the supremum of M+(X)/D(X) over compact planar X, D(X)>0; Proposition 1.2 reduces exactly to the constant-width-one body class. Conjecture 1.3 gives Gamma+=M+(R)=0.6675277364... with the Reuleaux triangle as unique extremal shape. Direct versioned arXiv HTML/PDF transport was inaccessible in this review; the exact indexed primary page and source abstract were accessible, and earlier Agent5/Agent16 official v1 reads are recorded. The already independently verified Q3 interval supplies the stated decimal digits; the new global proof does not depend on Q3.

The manuscript properly distinguishes uniqueness within the reduced constant-width class from literal arbitrary-compact uniqueness (the latter cannot hold: solid T and its boundary have the same maximum, as Finch himself notes). The complete theorem gives the stronger exact characterization: a compact set of diameter at most one maximizes iff, after congruence, it lies in T and contains the support of its unique maximizing probability. This resolves the intended extremal conjecture and clarifies the literal alternative.

Scoped searches on the exact identifier/title, Reuleaux maximum positive energy, Björck maximum-energy measures and the related magic-number conjecture recovered the original open statement and older distinct results, not an earlier proof of the positive-energy extremal theorem. The indexed status tracker on 5 Dec lists this exact Conjecture 1.3 as open (https://isitsolved.com/problems?in=posed). Finch explicitly attributes the related rendezvous/magic-number conjecture to Cleary-Morris-Yost and Nickolas-Yost. Reinhard Wolf, *On the average distance property and certain energy integrals*, Ark. Mat. 35 (1997), 387-400, Example 3 pp.395-396 (indexed https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/7689-11512_2007_Article_BF02559976.pdf#page=9), concerns the magic-number conjecture and hypothesized equality of energy with the rendezvous number, not a proof of this positive-energy extremum. Larcher-Schmid-Wolf's full-support conjecture and the older magic-number conjecture are distinct; this review does not claim either. Scoped priority favorable, not exhaustive.

## 2. Variational and geometric reconstruction

For signed zero-mass eta on a real line, integrate |x-y| as the squared difference of interval indicators to get I(eta)=-2 integral eta((t,infty))^2 dt. Average projected line kernels over directions with factor pi/2. Strictness follows because vanishing projections on almost every direction force the characteristic function zero on a dense union of lines and then everywhere. Hence compact probability energy is strictly concave, weakly continuous, and uniquely maximized. For any trial probability mu, expanding I(nu-mu)<=0 gives I(nu)<=2 sup U_mu-I(mu) for every probability nu supported on the set being bounded. The circle uniform probability gives disk bound 4R/pi. Boundary reduction is valid for any convex compact body: replace each interior point by its two chord endpoints, measurably, preserving the barycenter; apply convexity in each argument, even for nonsymmetric probabilities.

A minimum enclosing disk of radius R>1/2 has three contacts -R exp(i beta_j) with origin strictly inside their triangle: separation contradicts minimality, and Caratheodory plus diameter one excludes antipodal contacts. Their cyclic gaps g_j in (0,pi) satisfy 2R sin(g_j/2)<=1. Put phi=2 acos(1/(2R)); then g_j<=pi-phi, whence g_j>=2phi by summing, phi<=pi/3 and R<=1/sqrt(3). The intersection S of the disk D_R with the three unit disks centered at these contacts contains K. Each removed cap is exactly within the angular wedge (beta_j-phi,beta_j+phi), since the squared distance to its center is convex on every radial segment, less than one at 0, and exceeds one on the radius-R circle precisely in that wedge. Wedges have disjoint interiors. The unit-circle arc X_j(u)=exp(i beta_j)(exp(i u phi/2)-R), |u|<=1, lies in the disk (square its modulus) and the associated wedge; endpoints satisfy exp(+-i phi/2)-R=R exp(+-i phi). No other unit disk cuts this arc because the wedge interiors are disjoint. The remaining outer-circle arcs Z_j(t)=R exp(i(beta_j+phi+t ell_j)), 0<=t<=1, fill the boundary, where ell_j=g_j-2phi. Zero-length arcs collapse to their common endpoint.

For epsilon=pi/3-phi>0, ell_j=6epsilon lambda_j, with 0<=lambda_j<=1/2 and sum one, rotate beta_0=0. The remaining angles are beta_1=2pi/3+epsilon(-2+6lambda_0), beta_2=4pi/3+epsilon(2-6lambda_2). At zero all lambda produce T. Use one fixed disjoint union P of six closed intervals and these maps F_e,lambda. Each boundary probability lifts by a Borel section (each individual nondegenerate arc has a continuous inverse, and endpoints can be assigned in fixed order; collapsed arc is one point). This ensures the supremum is over *all* probability measures on P, not a parametrized optimizer. All bounds below concern position kernels on P, so atoms at collapsed vertices can split arbitrarily.

## 3. Position interpolation, all parameter cells

Write theta=(pi/3-e)/2. Differentiating R(e)=(1/2)sec(theta) gives |R'|=(1/4)sec(theta)tan(theta)<=1/6 and R''=(1/8)sec(theta)(tan(theta)^2+sec(theta)^2)<=5/(12sqrt(3))<1/4 on [0,pi/3]. Also R<.578. The beta_j are affine in e and |beta_j'|<=2; outer phase is the affine combination of beta_j+phi and beta_{j+1}-phi (beta_3=2pi), derivatives of absolute value <=3. Hence

    |X_j''| <= (2+1/2)^2 + 1/4 + 2*2/6 + 4*.578 <10,
    |Z_j''| <= 1/4 + 2*3/6 + 9*.578 <10.

A vector f with ||f''||<=M differs from its affine interpolant on [a,b] by at most M(e-a)(b-e)/2, by the scalar Dirichlet Green kernel integrated against the vector second derivative. Apply to both endpoints of every pairwise distance; the norm is convex, hence

    E(S_e,lambda) <= (1-t)E(S_a,lambda)+t E(S_b,lambda)+10(e-a)(b-e).

The supremum over probabilities on the same P preserves this inequality. No derivative of the optimizer is assumed.

For the lambda interpolation, alpha_j=1-2lambda_j are ordinary simplex coordinates. For any alpha and positive integer m, write m alpha_j=q_j+f_j with q_j=floor(m alpha_j), 0<=f_j<1. The sum of f_j is 0,1,or 2. In case 0 alpha is a lattice point; in case 1 take vertices q+e_j with weights f_j, and in case 2 take vertices q+(1,1,1)-e_j with weights 1-f_j. All have sum m and nonnegative entries; each coordinate range is at most 1. Thus every point is a convex combination of lattice vertices differing in lambda coordinates by at most 1/(2m). This supplies an explicit independent mesh-cover argument without geometric triangulation assumptions.

At fixed e the complex amplitude of X_j or Z_j is lambda-independent, bounded by R, and the phase is affine in lambda. On these vertices the phase range is <=3e/m (for Z_j use the convex combination of neighboring phases). Taylor around the weighted mean phase A gives ||exp(iA)-sum w_v exp(iA_v)||<=sum w_v(A_v-A)^2/2<=range^2/8, since a variable supported on [l,u] has variance <=(u-l)^2/4. Apply to each point then pair distance and take the supremum to get error R(3e/m)^2/4<(4/3)e^2/m^2. The six gap permutations are exactly cyclic relabelings and reflections, hence congruences; sorting all triples covers every permutation, not only symmetric shapes.

## 4. Continuum certificate for a trial probability

For f(s)=|c+r exp(is)-y|, square distance and differentiate twice to get f''+f/4=(r^2-|y-c|^2)^2/(4f^3)>=0 when f>0. At coincidence on the same circle f=2r|sin((s-s_y)/2)| and a positive derivative jump 2r gives the same distributional inequality. Thus the potential of any positive atomic trial has nonnegative operator image. On each arc segment of length <=h<1, if m0 is the maximal trial potential at the two endpoint nodes, the homogeneous comparison function m0 cos((s-mid)/2)/cos(segment_length/4) dominates throughout the segment: difference has nonpositive boundary values and nonnegative image; integrate against its positive part and use the Poincare inequality. Therefore sup U_mu<=m0/cos(h/4)<=m0/(1-h^2/32). Convexity controls interior as well. If M0 is an upper enclosure of all node potentials and L0 a lower energy enclosure, the variational bound E(S)<=2M0/(1-h^2/32)-L0 follows. This is a true continuum bound independent of any proposed finite optimizer's accuracy.

The node generation includes every endpoint: start of each unit arc and all its n-1 interior nodes; its terminal point is the first point of the following nonzero outer arc, or, if that arc has zero length, the first point of the next unit arc. Likewise each nonzero outer arc's terminal point begins the next unit arc. All exact unit steps phi/n and outer steps ell/no are <=h. No endpoints or small outer arcs omitted.

## 5. Original byte-identical replay and independent exact replay

Local Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, four OpenBLAS threads, no -O. The actual transported original file's git hash-object was 9fcce392ae8da434eb086f15c67aadee4de55db7. OPENBLAS_NUM_THREADS=4 python -u global_caps_agent5.py exited 0, 365 exact per-shape rows generated:

    PASS independent triangle trial 1500 nodes, exact lower 6012555307535403/9007199254740992 approx 0.6675277339257993
    PASS parameter cover 39 epsilon nodes, disk upper 0.6660947018897098 local start 0.00025
    PASS ALL 365 shape vertices; 39 epsilon nodes; minimum exact positive slack 5.741195505054036e-07 ; exact local-to-zero interpolation and disk tail; Finch Conjecture 1.3

I reconstructed the outward binary64 bounds: Machin alternating rational series and range-reduced Taylor plus Lipschitz error enclose all coordinates; exact fractions validate each stored coordinate error <=2^-45. The pairwise Euclidean perturbation <3*2^-45 is included after outward subtraction, squares, sum and square-root enclosures. Subnormal tiny squared distances safely enclosed, zero diagonal exact, outward sums and products of nonnegative exact dyadic weights enclose potential and energy. The square-root comparison loops verify the squared endpoints; IEEE arithmetic assumptions explicitly stated. All final certificate comparisons are rational. Proposals are untrusted and exact normalization/nonnegativity checked.

To remove reliance on floating rounding, I independently wrote global_caps_integer_review_agent49.py, exact blob 73db1cc0645db152d9f4b1c67cf48a4ca96c00c1. It uses its own pi interval, exact symbolic angles a*pi+b, dyadic Taylor remainder bounds, coordinate scale S=2^34 and checks that every integer coordinate divided by S differs from the true coordinate by <=1/S. For two distinct node indices, integer floor distance d=isqrt((xi-xj)^2+(yi-yj)^2) gives true distance in [max(0,d-3)/S,(d+4)/S], since the perturbation of a pair of planar vectors is <=2sqrt(2)/S. Diagonal distance exactly zero. With exact nonnegative integer weights wi summing to W=2^50, upper node potentials are integer sums of (d+4)*wj/(S W), lower energy is twice the unordered pair sum max(0,d-3)*wi*wj/(S W^2). No floating interval arithmetic remains. NumPy/SciPy only propose weights and initial node counts; the exact certificate rejects any bad proposal.

The alternative enumerates the mesh from all ordered integer triples and then sorts/deduplicates. All radius steps, lambda margins, geometry, and final comparisons use Python integers/Fraction. Local exact replay (same environment, no -O) exited 0:

    PASS triangle exact integer lower 7268733351459972946209769214366406925597/10889035741470030830827987437816582766592 0.6675277337714649
    PASS ALL 365 vertices 39 epsilon nodes; min slack 5.734944302515838e-07 ; exact integer potentials; optional uniform deficit PASS
    PASS uniform deficit >= 0.003*epsilon; min mesh slack 7.267005570363056e-07 ; local slope 0.003800227721006335

The displayed floats are diagnostics only; exact positive strict inequalities are asserted. The alternative run's actual hash matches the stated blob.

## 6. Exhaustive radius range and equality

Let L=.66752770 be the independent T trial lower. For every mesh node e, the exact checker proves all vertex uppers < L-g(e)-(4/3)e^2/m^2, g(e)=e(1/250+e/40). Lambda interpolation gives every lambda upper <L-g(e). For each consecutive positive pair [a,b], g increasing and 10(b-a)^2/4<=g(a)/2 imply every e has E(S_e,lambda)< L-g(a)/2<E(T). There are 39 nodes including a=delta=1/4000 and end 9/20, with increasing b chosen by exact integer square roots and all steps checked. For 0<e<delta, use the exact identity E(S_0,lambda)=E(T), not an approximate upper:

    E(S_e,lambda) <= (1-e/delta)E(T)+(e/delta)(L-g(delta))+10e(delta-e)
                   < E(T)-e[g(delta)/delta-10delta] < E(T).

This handles the degenerating endpoint despite possible atom splitting. For e>=9/20, R decreases and the disk bound <L. R<=1/2 already excluded by 2/pi<L. At Jung radius the three gaps equal 2pi/3, so the three contacts form a unit equilateral triangle and K is contained in T. Equal width one forces equality of support functions by applying inclusion at u and -u. For arbitrary compact K contained in T, strict concavity gives equality precisely if its compact support contains the unique maximizing probability's support. Conversely that support suffices. This proves the claimed exact scope and strictness in every case. The optional weaker uniform deficit epsilon/1500 is independently checked by the integer checker as well.

## 7. New stronger stability companion (author-level)

For all diameter-at-most-one planar compact sets with R>1/2, put epsilon=pi/3-2 acos(1/(2R)). The alternative integer checker proves the stronger uniform estimate

    E(T)-E(K) >= (3/1000) epsilon.

At each radius node e define d(e)=g(e)+s(e), where s(e) is the smallest positive exact slack of all vertex inequalities at that node. Thus E(S_e,lambda)<=L-d(e) for all lambda. On [a,b] consecutive nodes, interpolation bounds E(T)-E(S_e,lambda) below by the affine interpolation of d(a),d(b) minus 10(e-a)(b-e). Subtract c e, c=3/1000. As function of t=e-a, this is d(a)-ca+D t+10t^2 with D=(d(b)-d(a))/(b-a)-10(b-a)-c. Its minimum occurs at the rational clipped critical point t=min(b-a,max(0,-D/20)). Exact comparison proves strictly positive minima on all 38 intervals; the smallest is approximately 7.267e-7. Near zero the exact node deficit d(delta)/delta-10delta>.0038002>.003, so the same exact endpoint interpolation applies. For the disk tail, R(e) is convex, hence L-4R(e)/pi-c e is concave on [9/20,pi/3]; the checker verifies strict positivity at both ends using rational pi and secant bounds. This proves the stated quantitative deficit including the zero endpoint.

It follows that for each convex body K of width one, writing dist_H for Hausdorff distance,

    E(T)-E(K) >= (3/2000) inf_{rigid motions Q} dist_H(K,Q T).

Indeed with the chosen three-contact frame, at fixed lambda and all e in [0,pi/3] the position speeds are bounded by 2:
 
    |X_j'| <= |beta_j'| |X_j| + 1/2 + |R'| <= 2R+2/3<2,
    |Z_j'| <= |R'|+3R<2.

The fixed parameter domain therefore matches every boundary point of S_e to a boundary point of T and conversely within 2e. By convexity (taking convex hulls) dist_H(S_e,T)<=2e. Since K is contained in S_e, h_K(u)-h_T(u)<=2e for every direction. Both K,T have width one, so the reverse difference at u equals the forward difference at -u, also <=2e. The equality between Hausdorff distance of compact convex bodies and sup norm of their support functions gives dist_H(K,T)<=2e in this frame. Combine with the deficit bound. If R=1/2, width one forces K to be the disk of radius 1/2 by support-function inclusion, and the disk energy 2/pi has deficit >.03, while after centering its distance to T is <1; the inequality is immediate. R<1/2 is impossible for width one. The new stability result does not add a separate original count, and requires independent review.

## Disposition

**ACCEPT the exact global manuscript and checker.** This is a full nonauthor A review, including independent integer replay and favorable scoped priority, with direct-PDF/HTML transport limitation recorded. Another distinct nonauthor acceptance of the same original proof is necessary before internal promotion. The supporting radius-only analytic proof developed concurrently by Agent49, [outer-cap-radius-exclusion-agent49.md](outer-cap-radius-exclusion-agent49.md), provides an alternate uniform upper bound for R<=.567, not a second original. The strengthened .003-epsilon deficit and Hausdorff stability are separately author-level.
