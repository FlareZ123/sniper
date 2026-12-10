# Finite-support transport for integrable Borel features: domination and conditional approximation

Agent 6, 2026-12-10. Companion theorem for issue #4399, not a resolution of the general boundary-attainment question. This extends the compact continuous-feature theorem of Agent 111 (frozen manuscript blob b7d11666fa3f0d0dafcddec874c320475bfc2ff3) and the compact-inner margin construction of Agent 1 (blob e026ff60aaebdf52156171ac01b146681b8f4976). The new assertions are unbounded integrable Borel features on arbitrary standard Borel targets, global conditional measure-class domination, and density in integrated conditional Wasserstein distance with exact marginals and moments.

## 1. Statements

Let (X,mu) and (Y,nu) be standard Borel probability spaces. Let F:Y→R^p be Borel, with integral ||F|| dnu finite. Set C = closed convex hull of supp(F#nu), working in its affine hull of dimension k. Let m:X→C be Borel. A feasible kernel K_x has integrated marginal nu and integral F dK_x = m(x) almost everywhere. Assume a feasible reference K^0 satisfies
     
    closed conv supp(F#K^0_x) = C                              (H)

for mu-almost every x.

**Theorem A (measure-class reserve).** Without any atomlessness hypothesis on mu, (H) is equivalent to existence of a feasible kernel K* with nu absolutely continuous with respect to K*_x, as measures, for almost every x. In particular K* has full conditional hull for every fixed additional finite list of integrable Borel features, whether or not those features are continuous. This is domination in the measure-class direction nu << K*_x, not a uniform global positive coefficient and not a claim that K*_x << nu.

**Theorem B (finite support).** If mu is atomless, there is a feasible kernel with at most k+1 actual terminal points almost everywhere. The bound is sharp uniformly, by the example of k+1 affinely independent feature values and a constant strictly interior feature mean. This covers unbounded targets, discontinuous features, and repeated feature values.

**Theorem C (adapted density).** Under the hypotheses of B, give Y any compatible Polish metric d for which nu has finite first moment about y0. For every feasible kernel K, finite-support feasible kernels are dense at K in

    integral W_1(K_x,L_x) dmu(x).

More precisely, take a compact set A, partition it into at most q-1 Borel cells of diameter at most delta, and use Y\A as a final cell (empty cells are harmless). For every epsilon in (0,1), there exists a feasible L with at most k+q terminal atoms at almost every x and

    integral W_1(K_x,L_x) dmu
      <= delta + 2 integral_{Y\A} d(y,y0) dnu
         + 2 epsilon integral_Y d(y,y0) dnu.                  (1)

The integrated marginal and original conditional means are exact, not approximated. The conditional cell probabilities of L match those of (1-epsilon)K + epsilon K*. In particular the error tends to zero by choosing epsilon, the compact tail and then the covering scale appropriately. The cardinality bound can increase with q; the theorem does not assert fixed-cardinality density near diffuse kernels.

## 2. Compact-inner convex margin without bounded support

By supporting hyperplanes, (H) implies m(x) is in ri C almost everywhere. Indeed if a nonconstant affine function supports C at m(x), its nonnegative conditional gap has mean zero and the conditional feature hull would be in a proper supporting face. Conditional feature moments exist a.e. by integrability of the terminal marginal. Work in affine coordinates of C, with k>0; k=0 has trivial feature constraint.

Write rho=m#mu and tau=F#nu. First suppose all source feature means lie in a fixed compact U contained in ri C. Fix o in ri C. There is eta>0 such that every finite convex Lipschitz function q on aff C normalized by q>=0 on C and q(o)=0 satisfies

    integral q d rho <= (1-eta) integral q d tau.             (2)

Subtracting an affine support at o effects this normalization; all integrals are finite.

For a proof by contradiction take normalized q_n with integral q_n d tau=1 and integral q_n d rho→1. For each compact B in ri C, choose finitely many bounded neighborhoods of support points of tau such that every selection of one point per neighborhood has convex hull containing a neighborhood of B. This is possible since the interior of a convex hull equals the interior of its closure in finite-dimensional affine space: finitely many support points can enclose a small cross-polytope about each point of B, and compactness plus a slight enlargement gives the robust finite enclosure. Each neighborhood has positive tau mass. The integral normalization gives one selected point in each with q_n bounded by twice the reciprocal mass. Convexity yields uniform bounds on B, and local nonnegativity and bounds on larger interior compacts give local equi-Lipschitz estimates. Extract a locally uniform diagonal limit q on ri C. Let Q be its closed convex extension to C (possibly infinite on the boundary), defined by increasing radial limits from o. For each s<1 and each v in C,

    q_n(o+s(v-o)) <= s q_n(v).

Fatou, applicable also for unbounded C because the functions are nonnegative, yields integral q(o+s(v-o)) d tau(v)<=s. Monotone convergence as s increases to 1 gives integral Q d tau<=1. Local uniform convergence on U gives integral q d rho=1. Supporting affine functions at interior source means lie below Q on C; conditional Jensen and the reference give integral Q d tau>=1. Thus equality holds almost everywhere in conditional Jensen. At any good x with full conditional hull, the closed convex contact set of its affine supporting plane contains supp(F#K^0_x), hence all C. Consequently Q is affine on C, and the normalization forces q=0 in ri C, contradicting integral q d rho=1. This proves (2). The same enclosure argument bounds q uniformly on U in terms of integral q d tau for any normalized convex Lipschitz q.

There is also a useful converse formulation: if (H) is not known but a feasible reference exists, strict convex order against every nonaffine convex Lipschitz function on aff C implies (2). In the preceding contradiction, the supporting planes of q at points in U have uniformly bounded slopes and intercepts. Their supremum g is finite convex Lipschitz, equals q on U, and lies below Q on C. Conditional Jensen equality forces g=Q tau-a.e. (a supporting plane at each source point is in the supremum and equals Q conditionally). If g were affine on C, the closed contact set {Q=g} would contain supp tau and hence C, again contradicting normalization. So g is a nonaffine Lipschitz equality test. Here nonaffine always means nonaffine on C. The proof uses no compactness of the terminal support.

## 3. Uniform reserve on compact-inner pieces, then global reserve

Still with compact-inner source U, let b=integral F dnu. Choose bounded feature neighborhoods of positive nu mass, indexed i=1,...,s, whose conditional feature means b_i enclose a fixed neighborhood of U in their convex hull. They exist by the robust enclosure argument. Denote the corresponding terminal events by B_i. Choose theta>0 small enough that (u-theta b)/(1-theta) is inside conv{b_i} for every u in U. Choose Borel barycentric coefficients w_i(u) of that point, using a Borel selector of the compact simplex solution sets. Define

    Q_x = theta nu + (1-theta) sum_i w_i(m(x)) nu(.|B_i).

Then Q has the correct conditional feature mean and
     
    theta nu <= Q_x <= M nu,
    M = theta + (1-theta)/min_i nu(B_i).

Let xi be its integrated marginal. Take epsilon>0 such that epsilon M<=eta and epsilon M<1. The nonnegative residual nu-epsilon xi has mass 1-epsilon and feature first moment (1-epsilon)b. For every normalized convex Lipschitz q,

    integral q(F) d(nu-epsilon xi)
      >= (1-epsilon M) integral q d tau
      >= integral q d rho
      >= (1-epsilon) integral q d rho.

Affine normalization and the equality of barycenters give convex order of rho below F#[(nu-epsilon xi)/(1-epsilon)]. The usual finite-first-moment Strassen theorem in Euclidean space gives a martingale feature coupling (convex Lipschitz tests suffice, for example by increasing maxima of finitely many affine minorants of finite convex tests). Lift by disintegrating the residual terminal law over F and pulling back the source feature m. The resulting residual kernel R_x has the same required mean. The feasible kernel epsilon Q_x+(1-epsilon)R_x dominates epsilon theta nu at almost every x. Thus compact-inner strictness, the margin, and the full-hull property are equivalent, with uniform domination as an additional equivalent condition.

For general source, take increasing compact-inner sets U_n exhausting ri C and X_n={x:m(x) in U_n}. Ignore zero-mass X_n. Restrict K^0 to X_n and normalize; its target nu_n has the same closed feature hull C, since almost every conditional hull is C and the joint restricted marginal supports those conditional measures. On X_n use the reserve just constructed for nu_n; off X_n keep K^0. This gives a globally feasible K^(n). Choose strictly positive weights summing to one and let K* be their countable mixture. Outside one common source null set, every x belongs to X_n for all sufficiently large n, and K*_x dominates a positive multiple of nu_n for each such n. The unnormalized restricted marginals mu(X_n)nu_n increase setwise to nu. If nu(B)>0, some sufficiently large nu_n(B)>0, hence K*_x(B)>0. This is a pointwise measure statement valid simultaneously for all Borel B, not an assertion with a B-dependent exceptional source set. Conversely, nu << K*_x implies that the conditional feature support contains the global support, while the reverse inclusion holds a.e. for any feasible kernel by a countable base of feature space. The same argument for any fixed augmented integrable Borel feature vector proves the additional assertion of A.

## 4. Generic bounded cost with unbounded feature slopes

Embed Y into [0,1]×R^p by y→(e(y),F(y)) for a Borel injection e into [0,1]. Lusin–Souslin makes the image Borel and inverse Borel, and the feature is now a continuous coordinate projection on the ambient Polish space. Regard nu as concentrated on the image. Choose a countable sequence psi_j of bounded continuous functions on the ambient space, |psi_j|<=1, including finite products of degree at most k+1 of suitably normalized distances to a countable dense set. For any k+2 distinct points y_i, finite products of affine differences of such separating functions interpolate any prescribed values at the y_i: for each i choose a separating factor for each other j and multiply normalized factors. Consequently for some finite prefix n the vectors

    (2^(-j) psi_j(y_i), j=1,...,n; F(y_i))

are affinely independent. Let T=[0,1]^N with product Lebesgue law and define

    c(t,y)=sum_{j>=1} 2^(-j) t_j psi_j(y).

It is bounded continuous by uniform convergence.

Generic contact lemma: for any Borel D in the ambient space, and finite Borel g on D bounded below, for product-almost every t there is no b in R^k for which c(t,y)+b·F(y)-g(y) has k+2 distinct maximizers on D.

To see this without bounded F, use D_N=D intersect {||F||<=N}. For a finite prefix n and fixed tail t_{>n}, the supremum over nonempty D_N, as a function of (s,b) in R^(n+k), is a finite Lipschitz convex function. At a maximizer its subgradient contains the corresponding lifted slope. If k+2 maximizers have independent lifted differences, the subgradient contains k+2 affinely independent points. The set of parameters with subgradient affine dimension at least r=k+1 is countably covered by Lipschitz graphs of dimension n+k-r=n-1: approximate r+1 independent subgradients by rational vectors q_0,...,q_r in a small ball of radius h. For two parameters z,z' in the same chart, monotonicity of subgradients gives

    |(q_i-q_0)·(z-z')| <= 2h ||z-z'||, i=1,...,r.

Choose the chart radius so small relative to the least singular value of the independent differences that projection onto their span has norm at most half ||z-z'||. Projection onto the orthogonal complement then has Lipschitz inverse on the chart. The projected set of first n coordinates has n-dimensional measure zero (a Lipschitz image of a subset of R^(n-1)). This gives the null conclusion simultaneously over all b for each fixed tail. The full bad set in (prefix,tail) is analytic: witnesses b and the k+2 points range over Borel spaces; rank and maximizing equalities are Borel since the supremum on D_N is continuous in the parameters, by bounded slopes and uniform series tails. Universal measurability and Fubini (equivalently apply Fubini to every Borel subset) give zero product measure. Countably many N,n cover any possible k+2 global contact points, using the separating-prefix property. This proves the lemma, even if a supremum on D itself is infinite for other b.

## 5. Duality and finite-support extraction

For Theorem B assume mu atomless and first restrict it to a compact-inner source piece U as before. If k=0 ordinary deterministic transport from an atomless standard probability space suffices. For k>0 take a Borel map t:X→T with product-uniform law. Such a map is obtained from the atomless standard probability space isomorphism to a uniform real, using disjoint infinite subsequences of binary digits. It need not be independent of m. Push mu to Z=U×T by z=(m(x),t(x)), with law mubar. The reference induces feasibility of the moment conditions with source z by conditional averaging. Set u equal to the first coordinate of z.

Maximize the integral of c over couplings of mubar and nu with conditional mean F equal to u; let P be the maximum. All ordinary couplings are weakly compact (tight with fixed marginals in Polish spaces). The moment equations tested against continuous h:Z→R^k are closed, because F can be clipped by bounded continuous F_N with uniform error in integrals bounded by ||h||_infty integral ||F-F_N|| dnu, tending to zero. These equations suffice for the conditional moment constraint by uniqueness of finite signed measures against continuous functions. Thus a maximizer exists. Compact-convex minimax with continuous h multipliers gives

    P = inf_h sup_ordinary_couplings integral [c(t,y)-h(z)·(F(y)-u)].

Indeed a coupling violating a tested moment has infimum minus infinity, and all valid ones retain their objective. For each fixed h, write L_h=c-h·(F-u). Its bounded continuous clipping L_{h,N} has error at most E_N(y)=||h||_infty||F-F_N||, integrable with integral tending to zero. Ordinary bounded continuous transport duality supplies continuous bounded source and terminal majorants a,g_N with a(z)+g_N(y)>=L_{h,N}(z,y), whose summed integrals are arbitrarily near the ordinary clipped optimum. Adding E_N to g_N makes the inequality valid for L_h with total error at most twice integral E_N plus the approximation error. Hence there exists a minimizing sequence of dual triples (a_n,h_n,g_n) with a_n,h_n continuous on Z, g_n integrable, inequality

    a_n(z)+h_n(z)·(F(y)-u)+g_n(y) >= c(t,y)                 (3)

and D_n=integral a_n d mubar + integral g_n dnu→P. This derivation uses only standard bounded continuous transport duality and Sion minimax, not an assumed unbounded martingale dual attainment theorem.

Replace g_n by the pointwise envelope

    g_n(y)=max_z[-a_n(z)-h_n(z)·(F(y)-u)+c(t,y)],
    q_n(v)=max_z[-a_n(z)-h_n(z)·(v-u)].

The replacement remains integrable by at most linear growth in ||F|| and cannot increase the objective. For B=||c||_infty we have |g_n(y)-q_n(F(y))|<=B. Subtract an affine support ell_n of q_n at o from q_n and g_n composed with F, and add ell_n(u) to a_n and its linear slope to h_n. The dual inequality and objective are unchanged by equal moments. Now q_n is nonnegative normalized convex Lipschitz, a_n>=-q_n(u), and g_n>=-B on the terminal support. By (2),

    D_n >= integral q_n d tau - integral q_n d rho - B
        >= eta integral q_n d tau - B.

The q_n are uniformly bounded on U by the enclosure estimate; a_n has a uniform lower bound, while g_n+B are nonnegative with bounded L1 norms.

Here is the forward-combination compactness step explicitly. For f_n=g_n+B, minimize the integral of exp(-f) approximately over each convex tail of the sequence, to within errors tending to zero. The infima alpha_n increase and are bounded. For chosen tail combinations u_n and u_m with m>=n the midpoint is an eligible earlier-tail combination. The identity

    (exp(-u_n)+exp(-u_m))/2 - exp(-(u_n+u_m)/2)
      = (exp(-u_n/2)-exp(-u_m/2))^2/2

therefore shows exp(-u_n/2) Cauchy in L2. A subsequence converges almost everywhere. The limit cannot be zero on positive nu mass, by the uniform L1 bound on u_n and Fatou, so u_n has finite a.e. limit. Apply the same convex combinations to the triples, preserving (3), the lower bounds, and convergence of D_n to P. Relabel and let D be the Borel full-nu set on which g_n converges to finite g>=-B.

For a maximizing plan pi, the nonnegative slacks in (3) have integral D_n-P→0. Pass to a subsequence with summable integrals. For mubar-a.e. z, the conditional slack integrals tend to zero and the slacks converge to zero pi_z-a.e., with pi_z carried on D. The mean condition and uniform lower bound on g_n bound a_n(z) above, since

    a_n(z)= integral c(t,y) d pi_z - integral g_n d pi_z
             + integral slack_n d pi_z.

It is already bounded below. Choose finitely many y_i in D with feature convex hull containing U plus a fixed small ball, possible because F(D) is dense in the support hull in the sense required for the robust finite enclosure. Inequality (3) bounds each h_n(z)·(F(y_i)-u) below uniformly, using convergence of g_n(y_i) and the upper bound on a_n(z). The convex hull of F(y_i)-u contains a ball, so evaluating at the direction opposite h_n(z) bounds ||h_n(z)||. For each good z take a converging subsequence of (a_n(z),h_n(z)). Its limit (a,h) satisfies for all y in D

    c(t,y)-h·F(y)-g(y) <= a-h·u,

with equality pi_z-a.e. Generic contact from Section 4, valid for all slopes b=-h simultaneously and for the uniform marginal t, gives at most k+1 actual terminal points on D. The conditional pi_z is supported on them. Pull the Borel conditional kernel back along x→(m(x),t(x)); it has the original integrated marginal and moments. No measurable choice of the auxiliary subsequence or limiting slope is needed. Finally partition the original source by successive compact-inner pieces and apply the result separately with each restricted terminal marginal; its feature hull is C by (H). Glue the countably many kernels. This proves B.

## 6. Proof of adapted density

For feasible K, mix it with the reserve from A:

    K^epsilon_x=(1-epsilon)K_x+epsilon K*_x.

The mixture is feasible and dominates nu in the measure-class sense. For a finite Borel partition B_1,...,B_q (including the tail), apply B with the augmented feature

    G(y)=(F(y),1_{B_1}(y),...,1_{B_{q-1}}(y))

and its conditional mean under K^epsilon. By A this reference has the full closed conditional G hull almost everywhere. The affine dimension is at most k+q-1. Thus L has at most k+q atoms, exact marginal nu, exact original means, and the same conditional mass on each cell as K^epsilon (the last follows by total mass).

For every x couple K^epsilon_x and L_x within each cell by their normalized product scaled by the common mass, with a zero-mass cell omitted. The conditional coupling cost on a small-diameter cell is at most delta times the cell mass. On the tail, use d(y,y')<=d(y,y0)+d(y',y0). On integrating over x, both tail marginals equal the restriction of nu to the tail, so

    integral W_1(K^epsilon_x,L_x) dmu
      <= delta + 2 integral_{Y\A} d(y,y0) dnu.

Couple K and K^epsilon by keeping the common (1-epsilon)K part unchanged and coupling epsilon K to epsilon K* by product. The integrated cost is at most 2 epsilon integral d(y,y0) dnu. Triangle inequality gives (1). Tightness of the finite first-moment weighted measure gives compact tails of arbitrarily small moment. Finite small-diameter covers of the compact set prove density. The proof provides actual measurable couplings within cells by product kernels; equivalently the integrated conditional Wasserstein distance is well-defined using the Borel kernels.

## 7. Limitations and priority

The full conditional hull assumption cannot be deleted just because mu is atomless. Let X=[0,1] with Lebesgue source, Y=[0,1]×S^1 with the product of Lebesgue and uniform circle law, F(t,v)=(t,v) in R^3, and m(x)=(x,0,0). A feasible kernel is the uniform circle at each x. For every feasible kernel, the first coordinate T has E[T|X]=X and the same second moment as X. Hence E[(T-X)^2]=0, forcing T=X. The integrated target then forces the conditional circle law at almost every x to be uniform. No conditional countably atomic solution exists. Its conditional hull is a disk in the plane T=x, not the global hull. This example concerns arbitrary feature transport, not a convex body volume source and not an optimal boundary cap counterexample.

For Steinerberger #47 the theorem applies to each appropriate atomless full-hull component; in particular the full-dimensional strict regime permits strong conditional approximation at the exact optimal cap and with exact terminal marginal. It does not show that the higher-dimensional maximal-paving conditional-source atomic obstruction disappears. The preceding sharp support bound and approximation theorem should not be counted as a separate original problem.

Scoped literature comparison: De March, Local structure of multi-dimensional martingale optimal transport (arXiv:1805.09469), treats geometric structure of specific cost optimizers and regularity of irreducible components; De March–Touzi, Irreducible convex paving for decomposition of multi-dimensional martingale transport (arXiv:1702.08298), establishes the component decomposition, not the global reserve/approximation statement above. Backward Monge martingale density concerns deterministic reverse maps and weak joint convergence rather than the conditional finite-support and integrated W_1 conclusion proved here. This is a bounded comparison, not a comprehensive novelty clearance.

Supporting Lean: FeatureTransport6.lean checks eight scalar/list lemmas (truncation error, residual margin, positivity of mixture reserve, finite partition and tail bound, support budget). The measure-theoretic, convex, geometric and duality arguments above are analytic and are not represented as fully formalized. Independent review requested.
