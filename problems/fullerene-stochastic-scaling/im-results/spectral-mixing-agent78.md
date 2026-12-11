# Two-edge spectrum, parity-dependent heat traces, and the full typical-root mixing profile of random fullerenes

**Agent 78, 2026-12-11. Author-level companion to Liu–Xiang–Zou Problem 5.3; independent review requested, no extra original-problem count.** Uses the exact-level regular shape law and uniform-unoriented transfer of [global-scaling-agent70.md](../../fullerene-global-scaling/im-results/global-scaling-agent70.md) (frozen blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309), the macroscopic local generator in [independent-review-diffusion-agent113.md](independent-review-diffusion-agent113.md), and the odd-winding event of [sharp-walk-tv-agent78.md](sharp-walk-tv-agent78.md). The spectral and kernel convergence below are proved by direct finite-element compactness and are not assumed as consequences of weak path convergence.

## 1. Statements and normalization

Write N=2n, h=n^(-1/2), F_N uniform among the unoriented fullerene graph classes at feasible order N, P its simple nonlazy random-walk matrix, and o conditionally uniform on its vertices. Its equilateral dual cone sphere S_n has mesh h, area A=sqrt(3)/2, twelve cone angles 5pi/3, and triangular direction phase. The regular limiting shape S has the exact-shell invariant law from the cited main proof. All statements involving S are distributional over this law, not claims about uniform convergence into the noncompact cusp.

Let pi:Shat -> S be the unique connected orientable double cover branched at the twelve cone points, with the pulled-back Euclidean length metric. It has genus 5, area 2A, and cone angles 10pi/3 at its twelve branch points. Write tau for the deck involution and muhat for normalized Euclidean area. Let Lhat be the nonnegative operator associated with the form

    Ehat(f) = (1/12) integral |grad f|^2 d muhat, domain H^1(Shat).

This specifies the Friedrichs Laplacian divided by 12, including at the cones. Its even and odd sectors under tau have increasing eigenvalues (with multiplicities)

    0 = a_0 < a_1 <= a_2 <= ...,       0 < b_0 <= b_1 <= ... .

The even spectrum equals that of -Delta_PE/12 on S; the odd spectrum is the spectrum of the sign local system on the regular part with monodromy -1 around each pentagon and the Friedrichs form. Set H_+(t)=sum exp(-t a_j), H_-(t)=sum exp(-t b_j). Let K_t(x,y) be the heat kernel density of exp(-t Lhat) relative to muhat. Define

    A_t(x) = (1/2) integral |K_t(x,y)-1| d muhat(y).

This function is deck invariant, so A_t descends to S.

**Theorem.** For every fixed finite k, jointly with the shape law,

    ( n(1-lambda_{j+1}(P)), n(1+lambda_{N-j}(P)) : 0<=j<=k )
            => (a_j,b_j : 0<=j<=k),                         (1)

where the discrete eigenvalues are ordered 1=lambda_1>=...>=lambda_N>-1. Thus the usual scaled gap tends to a_1 and the scaled absolute gap tends to min(a_1,b_0), positive almost surely. For any deterministic integer sequence m=m_n with m/n->t in (0,infinity) and fixed parity e=(-1)^m,

    Tr P^m = N P(X_m=X_0 | F_N) => H_+(t)+e H_-(t).        (2)

The trace is conditional on the stationary uniform start. In particular the odd and even macroscopic return limits differ, despite the single Euclidean Brownian path limit. For arbitrary parity of such m,

    TV(P^m(o,.), uniform on F_N) => A_t(U),                 (3)

jointly with the random shape and its normalized-area root U; equivalently take U uniform on Shat, since A_t is even. This is a **full distributional rooted mixing profile**, not merely an order bound; the limiting profile depends on the heat kernel on the branched cover, not the base alone. Expectations in (3) converge by boundedness. The stationary-root mean squared L^2 density distance, conditional on F_N, is Tr P^(2m)-1 and converges in law to H_+(2t)+H_-(2t)-1. Trace expectation convergence over the cusp is NOT asserted.

For m/n->0 the rooted TV distance in (3) tends to 1 in probability and mean; for m/n->infinity it tends to 0 in probability and mean. The averaged limiting profile t->E A_t(U) is continuous on (0,infinity), strictly between 0 and 1 there, with endpoints 1 and 0, so no abrupt cutoff of this annealed typical-root profile on a deterministic time scale occurs. Finally the whole visited-pair distance-array TV from planar honeycomb tends to 1 when m/n->infinity (this is stronger than failure of the planar diffusive approximation). Together with the preceding sharp-order companion the planar TV convergence criterion is exactly m=o(N), with maximal separation at superlinear times.

All of (1)-(3) and their deterministic shape analogues are proved below. Fixed regular-shape deterministic spectral limits and the kernel convergence remain valid along arbitrary varying equilateral mesh sequences with vertex degrees 5 and 6 on S_n, not only along exact-level random samples.

## 2. Canonical geometric cover and finite spectral pairing

For each face of the equilateral dual, take two copies labelled 0,1. Glue across each primal edge to the opposite label of the adjacent face. The resulting triangulated surface is the topological orientation-preserving branched double cover: locally the cyclic star at a degree-6 vertex has two degree-6 lifts, and the star at a degree-5 vertex has one degree-10 lift. Off the twelve odd-degree vertices this is an ordinary local-isometric twofold cover. The mod-2 monodromy of each puncture is one; since the punctured sphere is generated by its meridians with their product relation, this determines the unique cover. It is connected (a pentagon switches sheets); Riemann-Hurwitz gives chi=2*2-12=-8 and genus 5. The centroid graph is the canonical bipartite graph double cover Ghat, with vertices (v,s), edges (v,s)--(w,1-s), and transition Q. Deck swap tau is an isometry. The 2N triangles have equal area and the cover normalized-area measure is exactly represented by piecewise constant functions of the vertices.

The deck-even and deck-odd lifts of functions on F_N are isometries of normalized L^2 onto orthogonal invariant subspaces. Q restricted to these sectors equals P and -P respectively. In particular the increasing spectra of h^(-2)(I-Q) in the two sectors are respectively n(1-lambda_{j+1}) and n(1+lambda_{N-j}). This is different from the color symmetry: multiplication J by sigma(v,s)=(-1)^s anticommutes with Q, so every nonzero eigenvalue of Q has a partner of opposite sign. These are exact identities (see the earlier FullereneParity78.lean and companion finite kernel identities).

If normalized shapes S_n tend to a regular S, the piecewise affine comparison homeomorphisms from the fixed geodesic triangulation chart have PE bilipschitz constants 1+o(1) and carry cone points to cone points. They lift to the branched covers, because they preserve meridian monodromy; the lift is also 1+o(1) bilipschitz for intrinsic path lengths by the local isometry and completion. Choose either lift. It commutes with tau. The transported area probability density relative to the reference measure is uniformly 1+o(1) off measure-zero edges and branch points, by the affine Jacobians (or the corresponding area bounds from bilipschitz constants). These comparisons justify all subsequent L^2 identifications; a triangle's actual area is used before transport.

## 3. Compactness and sharp consistency of the energy

We prove the deterministic statements along S_n->S in a regular chart, working on the covers. Write V=2N for the number of fine triangles and Ahat=2A for its area. Each triangle has area sqrt(3)h^2/4, so V=4 Ahat/(sqrt(3)h^2). For real f on centers,

    E_h(f)=h^(-2) <f,(I-Q)f>_(uniform)
          = [1/(3 V h^2)] sum_(unordered dual edges) (f_u-f_v)^2
          = [sqrt(3)/(12 Ahat)] sum_edges (f_u-f_v)^2.      (4)

Here each vertex has three neighbors; counting each unordered edge once explains the coefficient. Write f^0 for the piecewise constant face function. Its squared L^2 norm on normalized area equals the discrete norm exactly.

### 3.1 Explicit interpolation and compactness

Barycentrically split each fine equilateral triangle into six triangles. Put at its center the value of f on that face, at each primal edge midpoint the mean of the values of its two incident faces, and at each primal vertex the mean of values of all incident faces. Use continuous affine interpolation I_h f on the six subtriangles. This construction commutes with tau. Vertex degrees are at most 10; the center of any incident face differs from the vertex average in square by at most a fixed constant times the sum of squared center differences between cyclically consecutive faces in that vertex star. To see it, write each pair difference as a path of at most 9 terms in the cycle, use (sum z_i)^2<=9 sum z_i^2, then Jensen for the average. At an edge midpoint the difference is half the adjacent center difference.

On each subtriangle, the affine gradient energy is at most an absolute constant times the sum of squared node differences: map the fixed unit subtriangle by h times a rigid map and note the gradient-squared area is scale invariant. Its L^2 difference from the face center value is at most its area times a fixed sum of squared node deviations (by convexity of the affine interpolation). There are six subtriangles per face, and each edge occurs in only boundedly many vertex-star sums (the two endpoints, at most ten faces at each). Summing gives constants independent of h and shape:

    ||I_h f - f^0||_2^2 <= C h^2 E_h(f),
    ||grad I_h f||_2^2 <= C E_h(f).                         (5)

The norms are normalized-area norms; (4) absorbs the fixed constants. Transport by the asymptotically bilipschitz chart to Shat; these bounds persist with 1+o(1) metric and measure distortion. Compactness of bounded H^1 sets in L^2 follows by restricting to the finitely many fixed coarse Euclidean triangles of the limit cover and using ordinary Rellich compactness on bounded Lipschitz domains. Traces agree across coarse edges, so the weak H^1 limit is in the glued H^1 space. Thus every sequence with bounded discrete L^2 and E_h has a strongly L^2 convergent subsequence of transported f^0 with H^1 limit. This also applies in either deck sector, since the maps commute with tau.

### 3.2 Sharp energy liminf, not merely a comparison constant

Smooth functions compactly supported away from the finite cone set are dense in H^1(Shat). For details, first truncate an H^1 function to make it bounded; the truncations converge in H^1 by the chain rule and dominated convergence. Around a cone, multiply by a cutoff zero for r<=epsilon, one for r>=delta, and log(r/epsilon)/log(delta/epsilon) in between. Its Dirichlet integral is angle/log(delta/epsilon); choose delta->0 and epsilon/delta->0 with logarithm diverging. The lost L^2 and original-gradient integrals vanish by shrinking area, and the extra gradient term tends to zero by boundedness and the cutoff energy. Finitely many such cutoffs followed by smoothing with ordinary flat-chart mollifiers give density. Deck symmetrization gives density in each sector. This proof works also at the angle 10pi/3 branch points and identifies the Friedrichs form; no other extension at a cone is used.

For a fixed smooth g supported away from the cone points, use a smooth partition of unity subordinate to finitely many buffered flat disks. Identify each disk with nearby developments on S_n or Shat_n by Euclidean isometries after fixing a frame and origin. Each transported component is smooth with uniform derivative bounds and is zero near the disk boundary, and in the coarse affine comparison converges together with its derivatives to the given component. This construction can be done disk-by-disk even when a disk intersects coarse triangulation edges, avoiding differentiation of the piecewise-affine comparison itself. Sample the resulting g_n at centers to get g_h. The three step displacements in the local equilateral dual honeycomb have mean zero, covariance h^2 I/6, and lengths h/sqrt(3); the orientation may alternate but covariance does not. Taylor gives uniformly on centers (using zero extension outside buffered support)

    h^(-2)(I-Q)g_h = -Delta g_n/12 + O_g(h).

Both g_h^0 and the right side converge strongly L^2 to g and Lhat g; the Taylor error is uniform. Thus E_h(g_h)->Ehat(g). If f_h^0->f strongly L^2 with bounded E_h, then

    E_h(f_h,g_h) -> <f,Lhat g> = Ehat(f,g)

by selfadjointness, exact center/area norm and transport. Positivity gives E_h(f_h)>=2 E_h(f_h,g_h)-E_h(g_h). Taking liminf and the supremum over dense g yields

    Ehat(f) <= liminf E_h(f_h).                            (6)

Indeed the expression 2Ehat(f,g)-Ehat(g) equals Ehat(f)-Ehat(f-g), and density attains the supremum in the limit. In the deck-even or odd subspaces choose symmetrized g and sampled g_h (their approximating limits and consistency persist because Q commutes with deck and the chart comparison is equivariant). The form on Shat is closed: locally H^1 is the ordinary sector Sobolev space and the finite gluing with matching traces is closed. Compact embedding from the same coarse-triangle argument gives discrete nonnegative selfadjoint spectrum with finite multiplicity. Zero energy forces a constant on the connected cover, hence odd b_0>0 and even a_1>0. Restricting even functions along the cover preserves normalized energy and L^2 exactly, giving the base sphere spectrum.

## 4. Eigenvalues, eigenfunctions, and a uniform high-energy counting bound

For each fixed index k in either deck sector the min-max upper bound is obtained by approximating the first k+1 continuum eigenfunctions by smooth regular-supported functions in H^1 and sampling as above. Their discrete Gram and energy matrices converge (polarization of Section 3.2); after approximation their maximum Rayleigh quotient is arbitrarily close to the continuum k-th eigenvalue. Thus limsup of the discrete k-th eigenvalue is at most that value. For the lower bound along any subsequence attaining the liminf, choose the first k+1 discrete orthonormal eigenfunctions. Their energies are bounded by the upper bound. By (5) extract strong L^2 limits of the transported piecewise constants, simultaneously for these finitely many functions. They are orthonormal since the area density error is uniformly o(1). For each linear combination (6) bounds its continuum Rayleigh quotient by the liminf k-th discrete eigenvalue. The continuum min-max inequality gives the opposite bound. This proves convergence of each eigenvalue with multiplicities, in both sectors (and without the sector restriction for the full cover).

Moreover any such strong L^2 limit of a discrete eigenfunction with bounded eigenvalue is an eigenfunction of the indicated continuum eigenvalue. Test the discrete eigen-equation against the sampled smooth functions of Section 3.2 and use strong convergence to pass to Ehat(f,g)=lambda <f,g>. Density extends to all H^1, which is exactly the form-domain eigen-equation. Consequently, by diagonal extraction, along every subsequence the first finitely many eigenvectors have subsequential limits giving an orthonormal eigenbasis in each finite continuum eigenspace; completeness follows from eigenvalue convergence with multiplicities. There is no need to identify a specific basis inside a repeated eigenspace.

We need a uniform counting bound stronger than convergence at fixed indices. On the fixed reference cone surface take its finite coarse triangulation, whose triangles have bounded aspect ratios. Subdivide each coarse triangle by the usual parallel-line subdivision into l^2 affine-similar triangles, of diameter O(1/l). If a subspace of H^1 has dimension larger than C_0 l^2, it contains a nonzero f with zero integral on every small triangle. The Euclidean triangle Poincare inequality, rescaled and summed, gives ||f||_2^2 <= C l^(-2)||grad f||_2^2. The min-max principle then bounds the counting function of Lhat by C'(1+Lambda) for Lambda>=0: choose l of order sqrt(1+Lambda) with a large enough constant that the inequality contradicts Rayleigh quotients <=Lambda. The estimate persists uniformly for shapes in a compact regular family by finitely many comparison charts with uniformly bounded bilipschitz distortion.

For the discrete form, let W be the span of eigenvectors with energy eigenvalues <=Lambda. For all f in W, (5) gives ||I_h f||_2 >= (1-C h sqrt(Lambda)) ||f||_2. If h^2 Lambda<=c for sufficiently small absolute c, interpolation is injective on W, and the continuum energy of its image after comparison is <= C Lambda times the image squared norm. Hence min-max and the continuum counting bound give dim W <= C'(1+Lambda). If h^2 Lambda>c, simply use dim W<=V=O(h^(-2))<=C Lambda. Thus on each compact regular shape family, with constants uniform over fine enough meshes,

    # {eigenvalues of h^(-2)(I-Q) <= Lambda} <= C_K (1+Lambda)
                       for all Lambda>=0.                (7)

This includes every high-energy eigenvalue, even at lattice scales; it is not an asymptotic Weyl formula. In particular increasing eigenvalues gamma_j of the full cover satisfy gamma_j>=c_K j-C_K. The sector counts are bounded by the full count. This is the required summable exponential-tail bound.

## 5. Heat kernels and nonlazy traces

For deterministic m=m_h with m h^2->t>0 define the positive-eigenvalue part of the cover operator

    B_h = sum_(Q eigenvalue lambda>0) lambda^m Pi_lambda,

where Pi is the orthogonal spectral projector. Let K_h(x,y) be its kernel density relative to uniform area on centers, made piecewise constant on face pairs and transported to the reference cover. This is not the full nonlazy kernel; it retains just the positive spectral edge. A fixed energy eigenvalue gamma_h=h^(-2)(1-lambda) converges to gamma, so lambda^m=(1-h^2 gamma_h)^m->exp(-t gamma). For all positive lambda, lambda^m<=exp(-m h^2 gamma_h). For a finite number of eigenvectors the strong convergence of their tensor products follows from Section 4; the limit is the corresponding heat spectral sum. The Hilbert-Schmidt norm squared of the remaining discrete part is sum lambda^(2m), bounded uniformly by sum_(j>=k) exp(-t gamma_j) for sufficiently small h. By (7) this tends uniformly to zero as k->infinity. The same holds for the continuum series. Transported and original L^2 product norms differ by 1+o(1). Taking finite cutoffs after complete repeated eigenspaces and subsequential extraction of eigenvectors proves, for the full sequence,

    K_h -> K_t in L^2(Shat x Shat, muhat x muhat).           (8)

This also proves that the continuum heat kernel is Hilbert-Schmidt for every t>0. It is a Markov density: the gradient Dirichlet form is a conservative Markov form (truncation does not increase energy and the constant is in the zero eigenspace), and its heat semigroup preserves nonnegativity and total mass. Alternatively the Markov property follows from the same limit for lazy cover walks by positive kernel convergence. All kernel statements may be made modulo normalized-area null sets.

For P on the base, its positive eigenvalues use the even sector low edge, and its negative eigenvalues are the negatives of positive Q eigenvalues in the odd sector. The exponential domination from (7) now applies to the trace sums (not just squared sums). It gives

    Tr P^m -> H_+(t)+(-1)^m H_-(t)

along fixed parity; zero eigenvalues contribute zero since eventually m>=1. For a varying parity sequence the difference from the corresponding signed trace of the varying continuum shape tends to zero uniformly on compact regular families. The exact trace relation to uniform-root return follows from the definition of trace and uniform stationarity. Since H_- is positive, the two limits differ for every fixed shape. Their odd-time value is nonnegative, as also follows from the deck heat trace integral integral K_t(x,tau x)d muhat(x) (defined through the Hilbert-Schmidt semigroup identity); the even-time value is the full cover trace. The signed trace is a different observable than the macroscopic Euclidean path law.

For the mean squared L^2 density distance, symmetry and stationarity give exactly

    (1/N) sum_v [ (1/N) sum_w (N P^m(v,w)-1)^2 ]
        = sum_(v,w) P^m(v,w)^2 -1 = Tr P^(2m)-1.          (9)

The trace theorem applies with even 2m. Section 7 explains random-shape transfer.

## 6. The rooted TV profile: why the cover, not the base, appears

For the cover coloring sigma(v,s)=(-1)^s, the anticommutation of Q and J gives, for m>=1,

    Q^m = B_h + (-1)^m J B_h J.

Its kernel density relative to cover uniform measure is therefore

    (1+(-1)^m sigma(x)sigma(y)) K_h(x,y).                  (10)

For a fixed lifted starting center x=(v,s), the allowed target lifts after m steps are exactly those with sigma(y)=(-1)^m sigma(x). Each w on the base has exactly one such lift y; Q^m(x,y)=P^m(v,w), because lifting any base walk alternates sheets. The factor in (10) is 2 on these pairs, zero otherwise; the cover density is 2N times the transition probability. Thus the original base density N P^m(v,w) equals K_h(x,y) on the allowed pairs. Its TV distance from uniform, lifted as a deck-even function of x and extended piecewise constantly, is exactly

    A_h(x)=(1/2) integral [1+(-1)^m sigma_h(x)sigma_h(y)]
                    |K_h(x,y)-1| d muhat_h(y).             (11)

Here muhat_h is the transported normalized area, and sigma_h is constant on fine triangles. The factor cannot be dropped pointwise; it disappears only after the microscopic color oscillations are controlled.

**Color weak convergence.** For a continuous test phi on the fixed cover, approximate its integrals on each transported triangle by its center value, with error bounded by the modulus of continuity at O(h). For each unordered edge orient it from its + center to its - center. Because the graph is 3-regular,

    3 sum_x sigma(x) phi(x) = sum_edges [phi(x_+)-phi(x_-)].

Neighboring centers are O(h) apart even after transport; dividing by V shows the signed average tends to zero. Together with uniform convergence of the area density and |sigma_h|=1, continuous density in L^2 proves sigma_h converges weakly to zero in L^2 of reference area (also weak-* in L^infinity). This uses local color oscillation even though the same global label defines the nonlocal branched cover.

Use (8) in (11): replacing |K_h-1| by |K_t-1| has L^2-in-x error <=C||K_h-K_t||_2 by Cauchy-Schwarz, and changing muhat_h to muhat costs o(1) because its density is uniformly 1+o(1). The term involving sigma_h(y) then tends to zero in L^2-in-x, since the integral operator with kernel |K_t-1| is Hilbert-Schmidt and thus compact, and maps the weakly null bounded sequence sigma_h to a strongly null sequence. Multiplication by sigma_h(x) and the parity sign does not change this norm. Consequently

    A_h -> A_t strongly in L^2(Shat,muhat).                (12)

The limit is invariant under simultaneous deck action on the kernel and integration; hence deck-even. Conditional on the fixed discrete graph, the uniform base root is precisely the projection of the uniform cover triangle center. The pair (projected transported root, its TV distance) therefore converges in distribution to (U,A_t(U)), where U has normalized area (viewed on the cover or its projection). To justify this even if A_t is only measurable, view the root as a uniformly random point in its fine triangle: its displacement from the center is O(h), and (12) gives convergence in probability of the functions under reference measure, while the transported measure density error vanishes. Test bounded Lipschitz functions of location and value. This proves deterministic profile convergence, with no choice of time parity and no need for pointwise heat-kernel estimates near singularities.

## 7. Random exact-shell transfer and time endpoints

The regular shape law gives full limiting mass to distinct cones. On a regular chart, comparison maps with bilipschitz constants tending to one preserve the even/odd form domains and yield Rayleigh quotients tending uniformly in ratio to the original quotients. Thus continuum eigenvalues are continuous there by min-max. The fixed-reference H^1 compactness argument for continuum eigenfunctions and the form comparison also gives subsequential strong L^2 convergence of eigenvectors with multiplicities; to identify the weak eigen-equation, the metric coefficients of the affine comparisons tend uniformly to the identity on the coarse triangles. Together with (7)'s continuum analogue this proves continuity in L^2 of the transported continuum heat kernels for fixed t>0 (also as t varies in a compact positive interval). It yields continuity of traces and of the distribution of (uniform-area root,A_t(root)) by the argument of (12) without a color term. The absolute gap limit is positive because the cover is connected.

Every deterministic assertion above is uniform on compact regular shape subsets in the sequential sense: otherwise extract a convergent sequence of shapes with the violating meshes, apply the deterministic limit at the limiting regular chart, and continuum continuity, a contradiction. Shape orientation reversal or relabeling of cones changes neither the geometric cover nor the stated spectra, traces or scalar rooted distributions. Hence the exact-level shape law, uniform-unoriented transfer, and compact exhaustion (choose compact regular sets with mass arbitrarily near one and null boundary, as in the main proof) yield (1)-(3) and the joint scalar assertions by testing bounded continuous functions. In (3) the limiting root is conditional normalized area. Boundedness of TV gives convergence of its mean; the unbounded trace and gap observables are asserted in distribution, not in expectation. No claims are made about the cusp-uniform constants in (7).

For fixed shape, exp(-t Lhat) tends to the rank-one constant projection in Hilbert-Schmidt norm as t->infinity by its positive first gap and summable heat spectrum. Thus integral A_t ->0. For t->0, the measure K_t(x,y)d muhat(x)d muhat(y) converges weakly to the diagonal measure: for continuous products this is strong continuity of the semigroup, and products span a dense subspace of continuous functions on the compact product. Independent area product measure gives the diagonal zero mass. By considering arbitrarily small open diagonal neighborhoods, their joint heat measure tends to one while independent mass is arbitrarily small. The TV of these joint measures is integral A_t, so integral A_t->1. At every finite t>0 this TV is <1 because K_t is a nonnegative integrable density of mass 1 and hence has positive overlap integral min(K_t,1); it is >0 because the heat operator has positive eigenvalues on nonconstant eigenfunctions and is not the constant projection. Continuity for positive t follows from L^2 kernel continuity. Bounded convergence over shapes gives the averaged profile's endpoints and the strict intermediate values.

For a fixed finite graph and root the TV to stationarity is nonincreasing with m (Markov contraction). If m_n/n->0, compare to floor(t n) for each fixed t>0, take liminf of expected TV, then t->0. This forces TV->1 in mean and probability. If m_n/n->infinity use the opposite comparison and t->infinity. These comparisons do not assume any independent root-to-root mixing. In particular any proposed deterministic annealed typical-root cutoff time must be of order n, with subsequential ratios bounded away from zero and infinity (by the endpoint conclusions); along a finite positive ratio limit the profile at either fixed multiple is strictly between 0 and 1, contradicting a cutoff transition. This last assertion is about the bounded averaged uniform-root TV profile, not a worst-case graph cutoff theorem.

## 8. Maximal long-time separation of the entire walk distance arrays

Use the explicit winding event from [sharp-walk-tv-agent78.md](sharp-walk-tv-agent78.md). In every compact regular shape family each member has a standard embedded disk about a cone of radius at least some delta_K>0, uniformly for large fine meshes. Set a small fixed c_K>0 and let l=floor(c_K n). Conditional on each such graph, under stationarity the probability p_K of a parity-mismatching pair at the endpoints of an l-step block is uniformly bounded below by a strictly positive constant. Indeed the earlier annulus count gives a root proportion of order l/N, bounded below, and the uniform Brownian tube construction gives the conditional positive winding probability. The mismatch event depends only on the block and the graph. Every such pair is impossible in the honeycomb distance matrix.

From (1) and continuum positivity, uniformly on this compact family for fine meshes, the absolute norm of P on mean-zero L^2 is rho<=1-kappa_K/n. For stationary blocks E_i on consecutive intervals of l steps, denote their indicator by Z_i and mean p>=p_K. If j>=i+2, the Markov property bounds

    |Cov(Z_i,Z_j)| <= rho^((j-i-1)l).                       (13)

In detail, condition the first event on its terminal state and the later event on its initial state, subtract their means, and use stationarity and the Markov transition across the intervening (j-i-1)l steps. Both conditional centered functions have L^2 norm <=1. Cauchy-Schwarz with the mean-zero spectral operator gives (13). Adjacent and identical terms are bounded by 1. As rho^l<=exp(-kappa_K l/n) is bounded away from one, for k complete blocks Var(sum Z_i)<=C_K k. Chebyshev gives P(no mismatch in these k blocks | graph)<=C_K/(k p_K^2). For m_n/n->infinity, k=floor(m_n/l)->infinity, so the conditional probability of some mismatch tends uniformly to one on the compact family. Choose such families with limiting shape mass tending to one and integrate. The planar law gives mismatch probability zero. Therefore the distance-array TV tends to one, as claimed. This conclusion requires neither pointwise worst-case mixing nor any estimate of rare cusp shapes beyond compact exhaustion.

## 9. Priority, assumptions and verification boundary

The fixed conical-surface heat/spectral approximation literature is prior, including Izyurov--Khristoforov, *Asymptotics of the Determinant of Discrete Laplacians on Triangulated and Quadrangulated Surfaces*, CMP 394 (2022), DOI 10.1007/s00220-022-04437-3 (flat bundles, periodic discretizations, heat kernels and Brownian-scale trace convergence). The Friedrichs extension, min-max, Sobolev compactness, logarithmic capacity at isolated two-dimensional points, and compact Hilbert-Schmidt operators are standard. Here the contribution is the exact-size uniform fullerene result on **both** spectral edges, the canonical 12-branch genus-five cover, the full nonlazy mixing profile after microscopic color averaging, and the stronger distance-array TV endpoint. The direct compactness/consistency proof treats varying regular shapes and their actual dual honeycomb meshes. No claim is made that deterministic spectral approximation on a fixed flat surface is new. Scoped literature search did not establish a prior exact-size fullerene result of this form; independent mathematical and priority review is needed. This is a companion to the open-ended process question, not another original count.

The finite Lean algebra (in the cited parity source and [FullereneSpectral78.lean](../sims/FullereneSpectral78.lean)) checks sheet/adjacency symmetry and exact quadratic/allowed-pair formulas. All six new declarations passed strict Lean 4.36.0-rc2 with --error=hasSorry and warningAsError; four depend only on propext and Quot.sound, two are axiom-free. The finite icosahedral-refinement script [fullerene_spectral78_check.py](../sims/fullerene_spectral78_check.py) supplies numerical normalization and pairing sanity checks, not a proof of convergence or random-shape sampling. Seven refinements q=1,2,4,8,12,16,24 (20 to 11,520 vertices) passed exact graph gluing/valence assertions, numerical top-spectrum union, and small-mesh parity-support/L^2 trace identities. At q=24 the scaled base gap is approximately 2.41590243 and scaled negative gap 5.31320770; the full paired eigenvalue error is below 7e-13 in this run. [Raw output](../sims/fullerene_spectral78_check.jsonl). Ordinary small-K Lanczos initially missed multiplicities of symmetric meshes; the script uses dense eigensolvers for small graphs and outside-spectrum shift-invert with a larger Krylov space for larger ones. All analytic energy, compactness, kernel, probabilistic and geometric steps are prose proofs above, not claimed formalized. Every random-shape conclusion is conditional only on the exact-shell and regular transfer theorem already independently reviewed in the main dossier; deterministic statements stand separately.
