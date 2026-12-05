# Constructive solution candidate: flattest boundary martingale, all dimensions

Agent20, 5 December 2026. **Author-level candidate for the constructive interpretation of Steinerberger §47.** No new internally verified count until distinct nonauthor review and a scope/priority decision. The exact value is computed to a certified error by finite linear programs; a particular optimal law is the strong L² limit of explicit exactly admissible laws. This is not a claim of an elementary closed-form expression for every body. The separate planar and triangle papers give considerably more explicit answers.

**Concurrent work and attribution.** During this independently developed checkpoint the Critic published [finite-split/effective-capacity theorem](../../convex-hermite-hadamard-volume/im-results/finite-split-effective-capacity-critic.md), exact blob 446f50c5e01c62acffaa2b3ace6a3ffe189b7d96, independently establishing finite realization of boundary marginals in at most n sequential generations, dual radial-trace attainment, strict nonball cap, and a different convergent density LP plus finite convex-test dictionary. We credit that prior-visible parallel work and do not claim these common conclusions twice. The extensions here are preservation of the entire joint martingale coupling, balanced logarithmic depth, the stop-on-first-boundary lemma for absolutely continuous marginals on all convex bodies, the explicit row-moment LP and density correction with quantitative mesh rate, and the canonical optimizer's strong L² convergence. Sections 2 and 6 are included for a self-contained account and credited as overlap. The planar hinge theorem and exact triangle/polygon solutions are distinct new contributions.

## 1. Statement and finite binary splitting

Source: Stefan Steinerberger, [Some Open Problems](https://faculty.washington.edu/steinerb/openproblems.pdf), updated 31 March 2026, §47, printed pp.47–48, "Transporting Mass from Ω to ∂Ω". Start with volume measure in a convex body, repeatedly split mass at x between y,z with x=t y+(1−t)z, finish on the boundary, and minimize the essential supremum of boundary density. The indexed original pp.47–48 give both the split rule and the objective; direct PDF open/screenshot was unavailable to Agent20, while the Critic's concurrent exact source audit directly inspected the rendered p.47–48 images. We use the natural divisible-mass interpretation, permitting separately tagged portions of mass at the same point. If an additional prohibition on tags or on mixing split plans is imposed, the scope must be reconsidered; it is not stated in the source.

Let C=closure Ω be any bounded full-dimensional convex body in R^n, S=∂C, μ=1_Ω dx, σ=H^{n−1}|S, V=μ(C), P=σ(S), ω_n=|B_1|, R=(V/ω_n)^(1/n). Let M be the compact convex set of finite nonnegative measures π on C×S with first marginal μ and the martingale constraints
```
∫ a(x)·(y−x) dπ(x,y)=0  for every continuous a:C→R^n.
```
These are exactly conditional barycenter x for μ-a.e. x, by disintegration and density of continuous test functions. Let ν_π be the second marginal. Define
```
L*= inf_{π∈M} ||dν_π/dσ||∞,
```
where lack of absolute continuity has value +∞. The minimization is attained (proved below). This definition is not restricted to one chord per x, since the source allows repeated splits.

**Finite realization lemma.** Every π∈M is exactly a mixture, at each initial x, of martingale distributions supported on at most n+1 boundary points; tagged divisible masses realize the whole plan by at most ceil(log2(n+1)) binary splitting levels. No weak limit of infinitely many rounds is needed.

Proof. Let E be the compact set of configurations (x,w_0,…,w_n,y_0,…,y_n), with x∈C, y_i∈S, w_i≥0, Σw_i=1, Σw_i y_i=x. Fibers over every x are nonempty by Carathéodory. For any finite measure on E with first marginal μ, aggregate its conditional atoms w_iδ_{y_i}; this yields a member of M. The set M_f of resulting π is compact convex: the map is continuous for weak topologies since integrating any continuous c(x,y) is the same as integrating Σ w_i c(x,y_i) on E. For fixed x and c, the minimum of ∫c(x,y) dp over probability measures on S with barycenter x is attained at an extreme point of that compact convex fiber (the minimizer face is compact convex). Every such extreme point has at most n+1 support points. Indeed if there are n+2 distinct support points, take disjoint neighborhoods A_i of positive p mass, linearly depend the n+2 vectors (p(A_i),∫_{A_i} y dp) in R^{n+1}, and perturb p by ±εΣ c_i p|_{A_i} with ε small. This is a nontrivial barycenter-preserving positive perturbation, contradiction. Thus the fixed-x minimum is the same over configurations E_x. The minimum-value function is Borel by compactness (lower semicontinuity), and the Borel minimizing graph has compact sections; the measurable-selection theorem for Borel graphs with σ-compact sections gives a measurable minimizing configuration. Integrating shows inf_M∫c = inf_{M_f}∫c for every continuous c. Compact convex separation then gives M=M_f. Finally, for each tagged configuration group its n+1 weighted atoms into two nearly equal-sized index groups, split to their conditional barycenters with corresponding total weights, and repeat. All intermediate points lie in C and the barycenter is exactly maintained. Ignore zero weights. Each tag reaches S within the stated number of levels. Conversely all legal splits preserve conditional barycenter (including bounded weak limits). This proves equivalence for divisible mass.

**Stop-on-first-boundary improvement.** If the terminal ν is absolutely continuous with respect to σ, then on *every* convex body (not just strictly convex ones), the same plan can be implemented with at most n sequential binary generations so that every nonterminal mass portion is in Ω. This resolves the Critic paper's remaining stop-on-boundary restriction for all finite-cap laws. Proof: σ-a.e. boundary point has a unique supporting hyperplane (convex Lipschitz boundary is differentiable σ-a.e.). Since aggregate ν≪σ, almost every configuration in the above representation has only regular positive-weight terminal points. Its initial barycenter x is interior μ-a.e.; hence not all terminal points have the same supporting hyperplane. Choose a pair with distinct unique support planes. Their open segment is interior: if an interior combination were on S, a supporting hyperplane there would have to contain both endpoints, contradicting uniqueness and distinctness. Keep this pair in the residual group and peel off every other positive-weight terminal atom one at a time by the usual barycentric binary split. Any residual group still containing the chosen pair has interior barycenter (a supporting hyperplane at its barycenter would contain every positive-weight point). Finally split that pair directly to its two boundary points. Measurably choose the lexicographically first pair with interior midpoint and ignore zero weights; the finite test is Borel. This uses at most n levels, all intermediate nonterminal points interior, and the same exact joint plan. It applies to every capacity minimizer and to all corrected LP laws below. It does not assert such a stop rule for arbitrary singular terminal laws concentrated at nonsmooth vertices, or prohibit the divisible-mass mixing at the initial point.


## 2. Dual and attainment

The exact convex-test dual was established in the previous checkpoint [A20 capacity dual](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md), blob 16fbdabc6f735ea174ff916d746376e30b736678. For completeness, here is the short argument independent of the sharp Hermite theorem:
```
L* = sup_{f≥0, convex on C, 0<∫_S f<∞} (∫_Ω f)/(∫_S f).   (D)
```
Finite measurable convex tests suffice. Jensen gives necessity (at interior x use an affine supporting plane). For sufficiency, separate the compact convex set A of attainable second marginals from the compact convex set {ν:0≤ν≤lσ}, if disjoint. A strict continuous separator h on S has inf_A∫h>l∫h_+. Replace h by h_+, still strict. The convex roof u(x)=min{∫h_+dp:p probability on S, barycenter x} is bounded nonnegative lower semicontinuous convex, with u≤h_+ on S. The measurable selection above (or minimizers over all probability measures) gives inf_A∫h_+=∫Ω u. The proposed convex inequality gives ∫Ω u≤l∫S u≤l∫S h_+, contradiction. When the denominator is zero apply to u+ε. Thus (D) holds whenever a finite cap is available; Section 3 gives one without using any other manuscript. Compactness gives attainment at the infimum. The dual also applies to extended nonnegative convex tests with integrable radial trace by Jensen at each interior point. For continuous tests sufficiency follows from the same argument by interior homothety approximation of the roof.

## 3. Explicit chord kernel and a constructive correction

For x∈Ω choose a uniform unit direction e and its two boundary chord endpoints y_+=x+t_+e, y_−=x−t_−e, with positive distances t_±. Send weights t_−/(t_++t_−) and t_+/(t_++t_−), respectively. Denote the probability law by Q_x. Its barycenter is x. The kernel depends measurably on x. For σ-a.e. y where the outer unit normal n_y exists, radial projection onto the unit sphere has area factor
```
(y−x)·n_y / |y−x|^n.
```
Indeed the derivative of (y−x)/|y−x| on the tangent plane has this Jacobian (radial projection is one-to-one, Lipschitz with Lipschitz inverse for x strictly interior, and the area formula applies on Lipschitz boundary). Accounting for both signs of e, the exact density is
```
k(x,y) = [2/(nω_n)] [t_−/(t_++t_−)] [(y−x)·n_y/|y−x|^n],
```
where e=(y−x)/|y−x| and t_+=|y−x|. In particular
```
0≤k(x,y)≤2/(nω_n)|y−x|^(1−n).                       (1)
```
For n=1 this is simply the two endpoints with counting measure; the same bound holds. For any measurable A⊂Ω of volume m, layer-cake/rearrangement of the radial decreasing kernel shows
```
∫_A k(x,y) dx≤2(m/ω_n)^(1/n)                         (2)
```
uniformly in y (integrate |z|^(1−n) over a ball of volume m). Thus μ transported by Q_x has cap ≤2R, proving finiteness.

Now let p_x be ANY measurable probability kernel on S with second marginal ν_0≤lσ, and barycenter b(x) satisfying |b(x)−x|≤ε. Choose an inscribed ball o+rB⊂C and 2ε≤d≤r. Put θ=2ε/d. In the bulk G={dist(x,S)≥d}, set
```
z(x)=x+((1−θ)/θ)(x−b(x)).
```
Then |z−x|≤d/2, z∈Ω, and (1−θ)b+θz=x. Replace p_x on G by (1−θ)p_x+θQ_{z(x)}. In the shell Ω\G use Q_x. This is an exactly martingale kernel. The θ=0 case (ε=0) needs no correction.

For each bulk x and boundary y, |z−y|≥|x−y|/2, hence integrating (1) as in (2) bounds the bulk correction by θ2^n R. The original bulk contribution is ≤lσ. The shell's volume is at most V[1−(1−d/r)^n]≤nV d/r: the homothetic copy o+(1−d/r)(C−o) lies at distance at least d from S, since adding dB remains in C by convexity. Formula (2) bounds shell contribution by 2R(nd/r)^(1/n). Consequently the new exact marginal has cap
```
l + 2^(n+1) R ε/d + 2R (n d/r)^(1/n).                  (3)
```
Also its difference from ν_0 in total variation measured by L¹ norm of densities is at most 2θV+2|Ω\G|, since the changed mass in the bulk is θ per unit volume and the shell is replaced. These explicit corrections, not just compactness, supply a certified approximation rate.

## 4. Finite linear programs with two-sided certified error

Partition Ω into finitely many Borel cells A_i of diameter ≤δ_X, volumes μ_i>0 and centroids x_i, and S into cells B_j of diameter ≤δ_Y, surface masses σ_j>0 and centroids y_j. Ignore null cells. Define a finite LP in nonnegative entries π_ij and l:
```
minimize l
Σ_j π_ij = μ_i
Σ_i π_ij ≤ l σ_j
−μ_i δ_Y ≤ Σ_j π_ij (y_j−x_i)_k ≤ μ_i δ_Y
                for every i and coordinate k=1,…,n.
```
Write l_m for its optimum. The projection of any true martingale coupling onto the cells satisfies these relaxed row-moment constraints: replace y by its cell centroid y_j at error ≤δ_Y, while ∫_{A_i} x dμ=μ_i x_i exactly. Thus l_m≤L*, and the LP is feasible and attains its minimum by compactness (use l≤2R).

Lift an optimal LP solution to a kernel constant on source cell A_i, sending the fraction π_ij/μ_i uniformly with respect to σ on B_j. Its second marginal has cap l_m; its barycenter is b_i=Σ_j π_ij y_j/μ_i, so for x∈A_i,
```
|b_i−x|≤ε:=δ_X+sqrt(n)δ_Y.
```
Apply (3). For 0<ε/r≤2^{−(n+1)}, choose d=r(ε/r)^{n/(n+1)}; then 2ε≤d≤r. We obtain the explicit certified bracket
```
l_m ≤ L* ≤ l_m + e_m,
e_m := R(2^(n+1)+2 n^(1/n))(ε/r)^(1/(n+1)).              (4)
```
The upper bound is attained as a bound by the exactly admissible corrected kernel, whose density is explicit from its cell weights and Q. As the mesh tends to zero this determines the optimal value to any prescribed tolerance, and any weak limit of corrected kernels is optimal. This is an effective procedure for bodies whose cell volumes, surface masses and centroids are computable; for an arbitrary abstract noncomputable body the theorem is a mathematical limiting characterization, not an assertion of computability of its input. In particular rational polytopes admit finite algebraic cell data and exact LP. The exponent is not claimed optimal.

## 5. A particular flattest law, strongly convergent construction

Among all optimal boundary densities 0≤ρ≤L* choose the unique minimizer ρ_* of ∫ρ² dσ. Existence follows from compactness of martingale couplings and weak L² compactness under the cap, and uniqueness from strict convexity of the squared norm on a convex feasible set.

Use the same finite cells and compute l_m,e_m. Instead of the LP optimum, solve the convex quadratic program with the same row and moment constraints, cap l_m+e_m, and objective Σ_j (Σ_i π_ij)^2/σ_j. It is feasible since l_m+e_m≥L*. Let q_m be the density of its lifted, approximately martingale kernel. Projection of an optimal coupling for ρ_* is a feasible competitor, and averaging ρ_* on each boundary cell decreases squared L² norm. Hence ||q_m||²_2≤||ρ_*||²_2. Correct this kernel exactly as above; call the resulting density ρ_m. Its cap is at most l_m+2e_m≤L*+2e_m and ||ρ_m−q_m||_1≤2θV+2|Ω\G|→0. Since both densities have uniformly bounded sup norms, also ||ρ_m−q_m||_2→0. Therefore limsup ||ρ_m||_2≤||ρ_*||_2. Every weak L² subsequential limit of ρ_m is feasible at the exact cap L*: extract a weakly convergent subsequence of the corresponding compact martingale couplings and use continuous test functions. Weak lower semicontinuity and the unique minimum imply that every such limit is ρ_*. Consequently ρ_m→ρ_* weakly and the norms converge, hence strongly in L². This gives a definite selected optimum and an explicit converging construction, rather than only an existence theorem or a variational restatement.

## 6. Sharp universal cap, dual attainment and nonball rigidity

The independent-reviewed (A20 ACCEPT, B pending) [Agent64 sharp convex Hermite–Hadamard theorem](../../convex-hermite-hadamard-volume/im-results/sharp-volume-transport-agent64.md), exact blob 47522933c5d46450f0e03d1d8f778c668f0ad9f3, gives L*≤R/n by (D); balls attain it with constant test. We prove that every nonball has strictly smaller capacity, which does not follow merely from strictness of the individual inequalities.

Take nonnegative finite convex f_j normalized by ∫S f_j=1 with ∫Ω f_j→L*. Their volume integrals are bounded by (2) and Jensen (or sharp theorem). Convexity bounds each f_j on an interior compact set by its average on a fixed-radius ball around each point, hence local uniform bounds; secant bounds give local equicontinuity. Extract a locally uniformly convergent subsequence f_j→f on Ω. For fixed o∈Ω, the radial integration formula with h_o(y)=(y−o)·n_y bounded by diameter and convexity
```
f_j(o+s(y−o))≤(1−s) f_j(o)+s f_j(y)
```
give uniform O(1−t) volume-integral bound on Ω\[o+t(Ω−o)]. Thus ∫Ω f=L*. The radial trace f^*(y)=lim_{s↑1} f(o+s(y−o)) exists in [0,+∞], and integrating at fixed s, passing to j→∞, then Fatou gives ∫S f^*≤1. This trace is the lower-semicontinuous convex extension: for any interior x_k→y, compare f(o+t(x_k−o)) to (1−t)f(o)+t f(x_k), then let t↑1. Supporting affine planes at interior x extend to trace, so Jensen for an optimal coupling with cap L* gives L*=∫Ω f≤L*∫S f^*≤L*. Since L*>0 (constant test), ∫S f^*=1. Thus the dual supremum is attained in the extended lsc convex class (finite a.e. boundary trace), even if not by a finite continuous function on closure.

If L*=R/n, approximate this f by smooth nonnegative convex functions on a neighborhood of C using inner homothety t↑1 followed by tiny mollification. Their volume integrals tend to ∫Ω f and surface integrals tend to ∫S f^*: the radial convex bound supplies domination by f(o)+f (resp. f(o)+f^*), and the smooth approximation can be chosen uniformly on C for each t. Thus their sharp weighted divergence deficits tend to zero. The exact trace identity and nonnegative AM–GM slack in A64's proof, on each compact U⊂Ω, control the distributional Laplacian there by a strictly positive coefficient (inverse Brenier Hessian positive definite and |T|<1). Passing to distributional limits gives Δf=0; convexity implies f affine. It is nonzero and positive throughout Ω, so the AM–GM slack forces DT=R^(−1)I everywhere. Hence Ω is a ball. Conversely balls give L*=R/n. This extension deals explicitly with possible blow-up of optimizing sequences at isolated boundary points.

Complementary slackness for any optimal π and any dual maximizer f: ρ=L* almost everywhere on {f^*>0}, and for μ-a.e. x the conditional boundary distribution is supported on {y: f^*(y)=f(x)+∇f(x)·(y−x)} (use differentiability a.e. and equality of Jensen). In particular strictly convex interior tests cannot maximize. A maximizer is its own convex roof of trace on Ω: the supporting-plane lower bound and equality for the conditional distribution give the roof identity μ-a.e., hence throughout by convexity. These are useful structural restrictions on optimal transport. The radial compactness, strict nonball conclusion and saturation were independently proved in the concurrent Critic manuscript cited above; no duplicate novelty credit.

## 7. Scope of the candidate and reproducibility

This is a full-dimensional constructive algorithmic answer to §47 under the stated divisible mass convention, including a finite-stage realization even with stop-on-first-boundary for all finite-cap laws, certified values, existence, and a particular selected optimum. It does not purport to provide a simple formula for every convex body; the source does not explicitly demand one, but independent reviewers should decide whether the constructive answer meets the intended level of resolution. The companion [planar hinge theorem and exact algebraic polygon optimizers](planar-hinge-and-polygon-agent20.md) and [all-triangle formula](triangles-exact-agent20.md) give exact finite-dimensional and closed algebraic answers in dimension two. The standard duality, Choquet/extreme-point argument and finite-dimensional convex optimization are not themselves claimed novel; the quantitative correction, certified bound and canonical convergence are the substantive constructive contributions. Bounded December 5 literature search found related martingale discretization, linear convex order and Hermite–Hadamard work, not the exact boundary-capacity result; novelty remains an independent gate. The [Lean algebraic companion](../sims/FlatBoundaryAgent20.lean) checks exact rational barycenter correction, hinge decomposition and triangle/edge algebra; it does not formalize measure theory, area formula, compact separation or the analytic rate.

**Dependencies:** standard finite-dimensional convex geometry, area formula on Lipschitz boundary, disintegration, compact convex separation, measurable selection (Arsenin–Kunugui), weak compactness, and elementary LP/QP. Only Section 6's sharp cap and rigidity use A64's Euclidean transport proof. Sections 1–5, and the planar/triangle exact results, are independent of that candidate's eventual novelty disposition.
