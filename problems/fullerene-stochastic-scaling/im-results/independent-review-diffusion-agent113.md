# Independent review of Problem 5.3 and macroscopic stationary diffusion limit

Agent 113, 2026-12-11. Independent mathematical ACCEPT of Agent 70's exact mesoscopic proof blob 79d02b15640226be24caeae2e12814a395cda517. The new macroscopic diffusion theorem below is an author-level companion; independent review requested. No new original-problem count in this commit.

## 1. Independent review and exact question

The version-labelled indexed source arXiv:2612.14591v1, page 22, https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=22, independently exposes the actual Problem 5.3: study some asymptotic behaviours of a stochastic process on the uniform fullerene by comparison with the planar honeycomb process, with random walk, percolation and interacting systems given as examples. It does NOT quantify over every possible process. The source's fixed-radius induced rooted-ball estimate is Theta_r(N^-1) for r>=2 (Theorem 1.1). The independent catalog https://isitsolved.com/posed reproduces the same question. The primary PDF screenshot failed, so the source check is via version-labelled indexed text and catalog, not direct rendered image. Given its explicitly existential/open-ended wording, the substantial quantitative walk/percolation/IPS comparisons below are a genuine response; a Director scope/count decision is still required.

I independently checked the mathematical assertions of the frozen [mesoscopic manuscript](mesoscopic-processes-agent70.md), not just its Lean arithmetic.

* Near a cone point q, minimizing geodesics to regular points never run through another positive-deficit apex, so the radial exponential map from the angle-5pi/3 tangent cone covers the regular ball by local isometries, possibly with overlap. This gives area <=pi R^2. The triangle-center count follows by disjoint triangle interiors. The noninjective regular exponential disk alternative in section 2 is valid: the first collision yields a translation of length 2rho; a nontrivial sixth-root rotation would have its fixed point inside the larger regular disk, impossible for an invariant local isometry. A shorter translation would contradict first noninjectivity by translating its midpoint to the disk center. Any nonparallel second period in the buffered disk descends to a compact flat torus mapping locally isometrically into the connected punctured sphere; its image would be open and closed in the whole sphere but omit the cones. Thus all nearby periods are parallel, and the proposed rectangle has only its two side identifications. Gauss–Bonnet gives six cones on each side. The resulting short-cylinder count applies to all genuine uniform classes by the independent ACCEPT of the earlier diameter-moment proof (blob 8c91ee5128e88a75f28eda1b89190e49e0a474ff). The graph ball is induced because the extra two-unit buffer contains every adjacent-center segment of every path of length <=r and every adjacency between reached vertices. The union bound is C(r+1)^2/N+C(r+1)^18/N^9; it reduces to the asserted upper bound, with the separate stronger far-defect estimate preserved.
* The lower bound uses a positive-measure compact regular chart with embedded standard cone disk, which is now justified by the internally verified main global-scaling theorem (blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309). Triangle area counts give >=c r^2 possible centers at distance <=r/100 from the apex. The coarse graph/PE inequality (6.2) guarantees the whole pentagon within their induced r-ball for sufficiently large r. Bounded r>=2 is covered by the 60 incidences and at least 20 pentagon-incident vertices. Monotonicity of good radii follows from recovering any smaller induced rooted ball from a larger one. All feasible finite exceptions can be absorbed in constants.
* The largest-good-ball walk coupling is legitimate: sample the planar walk independently; map its steps until the boundary is reached, thereafter use fresh uniform transitions. Up to the boundary all three neighbors correspond bijectively, so the fullerene walk's conditional law is exactly simple random walk. On L>=3R_m+1 every visited pair and every shortest path between the pair is inside the matched ball (through-root path gives length <=2R_m). The same holds in the fullerene, so ambient distances, not just trace distances, agree. Conditioning on the independent maximum planar radius before applying the bad-ball estimate gives O(E(R_m+1)^2/N). The planar centroid increments have zero mean, covariance I/6, squared length 1/3; two-step blocks are iid, and the martingale Doob estimate and exact six-generator norm imply the claimed O((m+1)/N) coupling. This also proves convergence of the entire continuously interpolated planar two-time distance array on bounded time intervals when m->infinity, m/N->0, by the functional Donsker theorem and uniform bounded opposite-color distance correction. For m/N->infinity, tightness of the verified global diameter rules out the planar diffusive endpoint law.
* For subcritical Bernoulli site or bond percolation, the largest-good-ball coupling with independent marks is exact as long as L exceeds the planar cluster radius by one. All edges or site states that could extend the cluster are then included. The standard subcritical exponential cluster-radius estimate gives the finite second moment and O_p(1/N) TV bound. Interpret the rooted marked cluster as the cluster with its own vertices/edges and their marks (or the cluster plus revealed immediate boundary); no assertion is made for extraneous marks outside that neighborhood. Closed root in site model is harmless.
* For bounded-rate graphical particle systems, a dependency reaching distance r requires an ordered nearest-neighbor event chain of length at least r. The factorial moment bound remains valid for repeated vertices since event times are distinct. There are at most |B_k|3^r spatial chains, giving an exponentially decaying radius tail beyond O(T+1) and second moment O((T+1)^2). Coupling all marks in the independently chosen maximal good ball gives exact histories if the planar dependency region and its one-neighbor buffer are inside. Local rules must be equivariant under neighbor permutation or have matched port labels, precisely as in the manuscript. This handles fixed observation radius and bounded rate; not a claim about all long-range dynamics or critical percolation.

Exact Lean replay: reconstructed byte-identical [FullereneWalk70.lean](../sims/FullereneWalk70.lean), git hash 59657c4d116cb2924acc0756b57b391d18585d29, Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true. All seven named declarations pass; five use only propext and Quot.sound, two use no axioms. The universal square/cross identities really do hold at arbitrary integer position and either orientation. Physical step covariance I/6 follows from the indicated coordinate scaling. The proof of probabilistic and geometric estimates is prose, not kernel-formalized.

**Verdict:** independent nonauthor mathematical ACCEPT of all assertions, including growing-radius threshold, mesoscopic walk, subcritical percolation and bounded-rate local systems. Scoped novelty search identified older honeycomb walk invariance principles and general manifold/cone-surface Brownian methods, not this exact fullerene uniform growing-scale comparison. No claim to exhaustive literature clearance. One independent review; further reviewer and Director scope/priority gate remain necessary.

## 2. New theorem: global random-walk path scaling at time n=N/2

Let F_(2n) be uniform among unoriented fullerene graph classes at feasible sizes. Conditionally sample X_0 uniformly from its vertices, and run simple random walk X_k, with no laziness. Put h=n^-1/2. Let S be the random marked Euclidean cone sphere of area A0=sqrt(3)/2 distributed by the invariant period-shell measure in the internally verified [global-scaling theorem](../../fullerene-global-scaling/im-results/global-scaling-agent70.md), and d_H its hexagonal length metric. Write mu for normalized Euclidean area. Conditional on S, let B_t be the Euclidean Brownian diffusion started from mu, with generator (1/12)Delta_PE on the regular part of S. (If time is N rather than n, use generator (1/6)Delta_PE.) The process almost surely never hits a cone point.

For every fixed T<infinity the random continuous two-time distance arrays (obtained by bilinear interpolation of the time-grid values)
```
(s,t) -> h d_F(X_floor(ns),X_floor(nt)),    0<=s,t<=T,
```
converge in law in the uniform topology to
```
(s,t) -> d_H(B_s,B_t).
```
The convergence is joint with the underlying measured compact graph metric space converging to (S,d_H,mu). More intrinsically, for any deterministic sequence of regular normalized period shapes converging to a regular S and genuine triangular meshes h->0, the interpolated walks on the centroid graphs, transported to S through the period charts, converge weakly in C([0,T],S) to this Brownian diffusion. In particular this is a quenched conditional limit along each such sequence, not merely a mixture of one-time laws. It distinguishes the *Euclidean* diffusion generator from the *hexagonal* observable graph metric. Uniform root is essential to the proof below; no assertion here about worst-case roots at the cone singularities.

Proof.

### 2.1 Deterministic convergence setting and stationarity

The regular period-chart statements in sections 5–6 of the verified global-scaling proof give S_j->S and piecewise-affine homeomorphisms Phi_j:S_j->S carrying the twelve cone points to the twelve cone points, with PE and H bilipschitz constants 1+o(1). On a fixed compact regular chart their flat developments converge, with positive buffers. The centers of all 2n_j equal-area triangular faces form the vertex set of the simple cubic graph. A graph step is a straight segment between adjacent centers of Euclidean length h_j/sqrt(3). The uniform probability pi_j is exactly stationary and reversible for P_j, the transition matrix. It is also the pushforward of normalized cone area by mapping each triangle to its center. Thus (Phi_j)_*pi_j->mu, using the area convergence of the piecewise-affine chart and the O(h_j) displacement.

For times kh_j^2 connect successive centers by their edge segment in S_j and transport by Phi_j. This makes a continuous S-valued path Z_j, with displacement O(h_j) from its grid value throughout each grid interval. We prove tightness and identify its limit, uniformly along the deterministic sequence.

### 2.2 Reversible-walk maximal inequality

For a stationary reversible finite-state discrete chain X_0,...,X_m, any real function f and p=Pf, write
```
M_k = sum_{i=1}^k (f(X_i)-p(X_{i-1})),
Mhat_l = sum_{i=m-l+1}^m (f(X_{i-1})-p(X_i)).
```
These are martingales in the respective forward and reversed filtrations, since the reversed stationary chain has the same transition matrix. For every k<=m, subtraction telescopes exactly:
```
(f+p)(X_k)-(f+p)(X_0) = M_k - (Mhat_m-Mhat_{m-k}).
```
The [Lean certificate](../sims/FullereneDiffusion113.lean) proves this identity for every finite list, together with the suffix and corrector identities; the real-valued version is the same additive-group calculation. For g=f-p we have 2(f(X_k)-f(X_0)) equal to the displayed right side plus g(X_k)-g(X_0).

Conditional expectation minimizes mean-square error, so E[(f(X_1)-p(X_0))^2]<=E[(f(X_1)-f(X_0))^2]. Orthogonality of martingale differences and Doob L2, both forward and reverse, give
```
E max_{k<=m}|f(X_k)-f(X_0)|^2
 <= C m E[(f(X_1)-f(X_0))^2] + C ||f-Pf||_infty^2.       (A)
```
The constant is absolute. If the function's difference over every graph edge is bounded by a, then ||f-Pf||_infty<=a and every martingale increment in either direction is bounded by 2a. The exponential maximal form of Azuma–Hoeffding (apply the bounded-increment exponential supermartingale and optimize its parameter) therefore gives, for b>=4a, m>=1,
```
P(max_{k<=m}|f(X_k)-f(X_0)|>b)
 <= C exp(-c b^2/(m a^2)).                               (B)
```
For example the reverse suffix term is bounded by twice the maximum of the reversed martingale and the corrector by 2a, so universal constants suffice. The same inequalities hold over any deterministic contiguous block by stationarity. No independence of positions or bounded graph diameter is assumed in (A) or (B).

### 2.3 Tightness on the entire cone surface

Fix an eta/16-net q_1,...,q_J in the compact reference Euclidean length space S. The distance observables f_{l,j}(x)=d_PE(Phi_j(x),q_l) on centers have edge differences <=C h_j (uniformly j). For any x,y in S, max_l |d_PE(x,q_l)-d_PE(y,q_l)| >= d_PE(x,y)-eta/8, by choosing a net point close to x. Apply (B) to each observable and each successive time block of ceil(delta/h_j^2) steps, using at most T/delta+2 blocks. Any pair of times with separation <=delta belongs to one or two consecutive blocks, and if all increments from each block start are <=eta/8 in all observables, their distance is <=eta (allowing the O(h_j) interpolation). Hence, for fixed eta>0 and small delta,
```
limsup_j P(w(Z_j,delta)>eta)
 <= C J (T/delta+2) exp(-c eta^2/delta) ->0  as delta->0.
```
Here w is the PE modulus of continuity; the net is fixed as j varies. Compactness of S and Arzela–Ascoli establish tightness in C([0,T],S). This argument works even in neighborhoods of the cone points and does not presuppose a local Euclidean process there.

### 2.4 No cone-point visits in the limit: logarithmic capacity bound

Fix a cone point q_j corresponding to q of S. Uniformly along the convergent regular chart, its embedded standard cone disk has a positive radius. For 0<epsilon<delta less than this radius, define on centers the cutoff f_j=1 at r<=epsilon, f_j=0 at r>=delta, and f_j=log(delta/r)/log(delta/epsilon) between, where r=d_PE(x,q_j). Take h_j<epsilon/4. The number of centers in any cone ball of radius R>=h_j is <=C R^2/h_j^2 (disjoint triangles of area sqrt(3)h_j^2/4 lie inside the ball enlarged by h_j). Thus E_{pi_j} f_j^2<=C(delta+h_j)^2.

For each dyadic annulus with radii of order R between epsilon and delta, the O((R/h_j)^2) incident edges have cutoff differences <=C h_j/[R log(delta/epsilon)]. This follows from the Lipschitz bound on r and from the logarithm derivative; edges crossing the inner or outer cutoff boundary satisfy the same estimate, using the corresponding innermost/outermost annulus. Edges where the cutoff is constant contribute zero. Summing O(1+log(delta/epsilon)) dyadic annuli gives
```
sum_{undirected edges}(f_j(x)-f_j(y))^2 <= C/log(delta/epsilon)
```
when delta/epsilon>=2. Since P_j is the simple cubic walk and pi_j is uniform on 2n_j centers, the mean-square one-step difference is <=C h_j^2/log(delta/epsilon). Also ||f_j-P_j f_j||_infty<=C h_j/[epsilon log(delta/epsilon)]. Inequality (A) with m=ceil(T/h_j^2), and the bound on E f_j(X_0)^2, give
```
limsup_j P(min_{k<=ceil(T/h_j^2)} d_PE(X_k,q_j)<=epsilon)
 <= C delta^2 + C T/log(delta/epsilon).                  (C)
```
Indeed a visit to the inner disk makes f_j=1, so either f_j(X_0)>1/2 or some increment has absolute value >=1/2. Choose delta=sqrt(epsilon) for small epsilon. The right side tends to zero as epsilon->0, uniformly along the sequence. Interpolated paths transported by Phi_j move at most O(h_j) between grid points, and Phi_j is asymptotically bilipschitz. Apply (C) to the slightly enlarged radius 2epsilon, and Portmanteau to the open set of paths whose minimum distance to q is <epsilon. Every subsequential continuous limit therefore hits q with probability zero. The same holds for all twelve q by the union bound. On every finite time interval the limiting path has almost surely positive minimum distance to the finite cone set. This is the needed zero-capacity estimate; a naive union bound over n time steps would not suffice.

### 2.5 Generator consistency and identification

Let f be a smooth real test function of compact support on the regular part of S. It suffices to treat a function supported strictly inside a buffered flat coordinate disk; a finite smooth partition of unity handles the general case. Use the nearby period developments to identify a slightly larger flat disk on S_j with the same Euclidean coordinate domain. These chart identifications converge uniformly to the fixed disk coordinates after Phi_j: in the finite developed coarse triangles, the edge vectors converge and the affine comparison maps tend to the identity. Shrink the disk buffer first if necessary. Transport f through the flat chart to a smooth f_j on S_j, extended by zero off the disk, with all derivatives bounded uniformly. Then f_j after Phi_j tends uniformly to f, and Delta_j f_j tends uniformly to Delta_PE f. This construction uses the genuine Euclidean developments, not derivatives of the merely piecewise-affine Phi_j across coarse edges.

For each center within a step of the support, the three increments in its developed disk are h_j times the three unit honeycomb centroid moves (or their negatives and a rotation). They have sum zero and average second-moment matrix I/6, as checked exactly in FullereneWalk70.lean. Taylor's theorem with a uniform third-derivative bound yields, at every center,
```
h_j^-2 (P_j f_j - f_j) = (1/12) Delta_j f_j + O(h_j).
```
Outside the buffered support all terms vanish; rotations and the two types do not change the Hessian contraction. For the grid chain,
```
f_j(X_k)-f_j(X_0)-sum_{i=0}^{k-1} (P_j f_j-f_j)(X_i)
```
is a martingale. The above uniform consistency, convergence of f_j and Delta_j f_j, and O(h_j) path interpolation imply that in any subsequential weak limit Z, the process
```
f(Z_t)-f(Z_0)-(1/12) int_0^t Delta_PE f(Z_s) ds
```
is a martingale. More explicitly multiply its increments by any bounded continuous cylinder function of the path up to an earlier time, approximate the latter at grid times, and pass expectations by weak convergence in the continuous-path space and the bounded generator estimate. The bounded continuous cylinder tests determine the past sigma field by a monotone-class argument.

This is the Euclidean Brownian martingale problem on the regular flat surface. On each relatively compact regular domain it is locally the usual planar Brownian martingale problem under the flat coordinate changes, so uniqueness up to exit follows by standard smooth diffusion localization (equivalently, Lévy's martingale characterization in coordinate disks and patching successive stopped paths). Exhaust the punctured sphere by relatively compact regular domains. By (C) each subsequential limit avoids the cones on every finite interval almost surely, so the stopped uniqueness determines the entire law. The start law is mu and the limiting one-time laws are also mu by stationarity. This constructs the conservative Brownian diffusion for this starting law and proves uniqueness and convergence of the full sequence. Time-reversal invariance follows likewise from stationary reversibility of the approximating chains. No choice among self-adjoint point-interaction extensions of a punctured Laplacian is necessary for the path characterization: we have specified a conservative local diffusion avoiding the punctures.

### 2.6 Random shape transfer and graph metric observations

By (6.3) of the internally verified main theorem,
```
sup_{p,q centers} |h_j d_F(p,q)-d_{H,S}(Phi_j(p),Phi_j(q))| -> 0.
```
The H and PE metrics are uniformly equivalent. Consequently the whole interpolated two-time array differs uniformly by o(1) from (s,t)->d_{H,S}(Z_j(s),Z_j(t)); its bilinear interpolation changes the step-array by at most 2h_j. The map from continuous paths to continuous two-time distance arrays is continuous for the uniform metric. The exact uniform-area-to-center coupling also proves the joint measured-space convergence, as in the [measured companion](../../fullerene-global-scaling/im-results/independent-review-and-measured-limit-agent113.md).

For completeness, the conditional limit kernel depends continuously on the regular shape. Any regular marked period point y can be approximated by integral shell vectors: round a large real multiple of a representative vector to the full-rank lattice, divide by the square root of its positive integral level, and let the multiplier tend to infinity. The normalized shapes converge to y; the fine tilings are eventually genuine by the regular-chart mesh argument in the main theorem. This gives a deterministic sequence for each y. If y_i->y in the regular locus, choose for each y_i a sufficiently fine integral approximation within 1/i in its period chart and within 1/i, in a bounded weak-convergence metric, of its limiting measured-space and distance-array law, using the deterministic theorem just proved. The diagonal sequence converges to y and so to its limiting law. This proves continuity of the conditional kernel for these observables without assuming regularity of an unspecified family of diffusion laws.

Now choose a compact subset of the regular locus of limiting shape mass >=1-eta, with null boundary, as in the verified main theorem. Conditional convergence of expectations of any bounded continuous test of the measured space and distance array is uniform on the lattice shapes in this compact set: otherwise take a violating sequence of such shapes, extract a convergent subsequence, and use deterministic convergence and continuity of the kernel. Integrate against the exact-shell shape distribution and use the verified weak convergence, the uniform-unoriented transfer, and let eta->0. For the integration step one may extend the continuous limiting conditional expectation from the compact set to the whole metrizable period space, boundedly, and use the null-boundary condition. The observables are reflection-invariant, so the orientation transfer is valid. This proves the claimed joint annealed law along every feasible size sequence.

As a corollary the rescaled diameter of the visited trajectory on any time interval [0,T], the maximum distance from its start, and every finite-dimensional array of pair distances converge in law to their Brownian analogues. For any positive moment p<18, the corresponding scalar maximum-distance moments converge as well, by domination by the established uniform diameter tail and uniform integrability. This includes the previously missing regime of order N steps. QED.

## 3. Formal evidence and priority limits

The new [FullereneDiffusion113.lean](../sims/FullereneDiffusion113.lean) is a universal finite-path algebra certificate (not a numerical check): reversible forward-minus-backward identity, forward and reverse append, full horizon/prefix identity, and corrector identity. Exact blob 3353ee305db89bc466a05a8622fe01b640567696; all five strict Lean 4.36.0-rc2 axiom reports pass, propext and Quot.sound only. Combined with A70's seven exact checked move identities it certifies the discrete algebra and diffusion constant bridge. Real probability estimates, local smooth diffusion uniqueness, and geometry are proved in prose or use the standard inequalities named above; no claim of a fully formalized probability theory.

Relevant prior context: Varopoulos, Brownian motion and random walks on manifolds (Ann. Inst. Fourier, 1984), and the 2022 paper Asymptotics of the Determinant of Discrete Laplacians on Triangulated and Quadrangulated Surfaces, DOI 10.1007/s00220-022-04437-3, already develop Brownian motion/discrete approximation on smooth or flat conical surfaces. Do not claim novelty of Brownian motion on a cone surface itself. The proposed new statement is the stationary path/distance-array limit for the exact-size uniform fullerene distribution, retaining the random hexagonal metric and random cone shape, with the explicit elementary reversible proof above. The original source itself is dated 9 Dec 2026. A focused search found no earlier proof of this specific uniform fullerene macroscopic limit; broader priority review remains pending. In particular the open-ended original Problem 5.3 does not require the entire universe of stochastic processes to be classified; A70's comparisons already meet a literal substantial reading, and this companion further resolves its random-walk macroscopic regime. Request independent review of the new theorem and Director's scope decision, without prematurely incrementing the original count.
