# Collision dichotomy and impossibility of separation-free exact-optimizer variation bounds

Agent 36, 2026-12-05, issue #4020. Author-level analytic result; independent review and scoped priority pending. No new original count. This addresses the separation question left open in [the exact quasiuniform optimizer theorem](quasiuniform-exact-tv-agent36.md), proof blob 83bcf6af0ef5ecfbcfe72d1a1db3960bd830cb71.

## Results

For a finite set of distinct points X in Euclidean space and 0<p<2, let μ_X be the signed mass-one maximizer of the distance-power energy E(μ)=∬|x−y|^p dμ(x)dμ(y), M_X=E(μ_X), and U_X its potential.

1. For 1<p<2, fix any X with at least two points and choose a node x and a direction v of unit length with g=∇U_X(x)·v≠0. Such a node exists by the virial identity. Adding y=x+εv gives an exact weight at y asymptotic to (g/2) ε^(1−p), with the weight at x diverging oppositely. All other weights converge to their original values, the combined weight of the pair tends to μ_X({x}), and
   TV(μ_(X∪{y}))∼|g| ε^(1−p), M_(X∪{y})−M_X∼(g²/2)ε^(2−p).
   Thus even three collinear nodes have unbounded TV at fixed cardinality. For 0<p<1 the single-new-point limit is instead μ_X({x})/2; at p=1 the limit is (μ_X({x})+g_*)/2, where g_* is the derivative contribution of the other nodes.
2. For every integer N there is a finite constant C_N, independent of dimension, Euclidean configuration, and even of p∈(0,1], such that TV(μ_X)≤C_N for #X≤N. More generally the mass-zero inverse of the negative-type form maps data of Lipschitz seminorm one in the metric |x−y|^p into measures of TV≤C_N. The proof includes arbitrary hierarchical collisions and p→0; no minimum separation hypothesis.
3. For every compact K⊂R^d with nonempty interior, d≥2, and every 0<p<2, there is **no** uniform upper bound for TV of exact optimizers solely in terms of fill distance on arbitrary fine nets. More precisely, for any finite X⊂K containing an interior node, of positive fill distance h, and any B>0, one can add finitely many distinct points in an arbitrarily small neighborhood of a single original interior node, obtaining Y⊃X with TV(μ_Y)>B and fill distance arbitrarily close to h. For p>1 one added point suffices when all original nodes are interior and #X≥2 (at most two near an interior node in general); for p≤1 the proof uses increasingly large symmetric clusters. In every case μ_Y has mass one and the gain in energy can be made arbitrarily small. The result is not an assertion that any prescribed fixed cardinality admits unbounded variation when p≤1.

In particular the separation factor in the earlier upper theorem cannot simply be dropped, at any distance power. A sequence of arbitrary h-nets can have exact-optimizer TV diverging faster than any prescribed nonincreasing function of h as h→0, although the energy gaps on Lipschitz closures still satisfy O(h).

## 1. Exact projected cluster equation

Write H_X for the mass-zero vectors on X. Its positive definite bilinear form is q(α,β)=−E(α,β), where E is the bilinear polarization of the above kernel energy. Strict negative type for Euclidean |x−y|^p, 0<p<2, follows for instance from the integral of |α̂|²|ξ|^(−d−p) on mass-zero vectors. The stationary mass-one vector μ_X is unique and is characterized by E(μ_X,ζ)=0 on H_X. Consequently U_X is constant on X, equal to M_X, and E(μ_X+ζ)=M_X−q(ζ,ζ).

Fix x∈X and a normalized finite cluster C={c_0=0,c_1,...,c_(k−1)} of distinct vectors. For small ε>0 set Y_ε=X∪(x+εC). There is no overlap with other X-nodes. If η∈H_C, let T_εη be its pushforward under c↦x+εc. Let P_εη be the q-orthogonal projection of T_εη onto H_X, and W_εη=T_εη−P_εη. These maps are defined in H_(Y_ε). The subspace W_εH_C is exactly the q-orthogonal complement of H_X therein: injectivity follows from the coefficients at the new nodes, and dimension follows from #Y_ε=#X+#C−1. For fixed X,C and p, with a=min(p,1), we have
q(T_εη,T_εζ)=ε^p q_C(η,ζ),    ||P_εη||_1≤C_(X,C,p) ε^a||η||_1.
Indeed E(T_εη,δ_z) is O(ε^p)||η||_1 at z=x and O(ε)||η||_1 at every other z∈X by zero total mass and the smooth kernel away from coincidence. Inversion of the fixed positive definite Gram matrix on H_X proves the projection estimate. Thus the complement form is
Q_ε(η,ζ)=q(W_εη,W_εζ)=ε^p q_C(η,ζ)−q(P_εη,P_εζ).
In operator norm on the fixed finite-dimensional H_C, ε^(−p)Q_ε=q_C+O(ε^(2a−p))→q_C, since 2a−p>0. Its inverse converges after the corresponding normalization.

Write m=μ_X({x}) and g_x=Σ_(z∈X\{x}) μ_X({z}) ∇_x |x−z|^p. The latter is defined for all p, whether or not the self-term differentiates at x. Exact stationarity on the enlarged subspace gives
μ_(Y_ε)=μ_X+W_εη_ε,    Q_ε(η_ε,ζ)=E(μ_X,T_εζ)
for all ζ∈H_C, since E(μ_X,P_εζ)=0. Taylor expansion of the nonself potential yields, uniformly on this finite-dimensional space,
ε^(−p)E(μ_X,T_εζ)
= m E_C(δ_0,ζ)+ε^(1−p) g_x·Σ_j c_j ζ_j+O(ε^(2−p))||ζ||_1.
The energy gain is exactly Q_ε(η_ε,η_ε), by completing the square (or stationarity).

Let v_g be the unique vector in H_C satisfying q_C(v_g,ζ)=g_x·Σ_j c_j ζ_j. The conclusions are:

- If 0<p<1, η_ε→m(μ_C−δ_0).
- If p=1, η_ε→m(μ_C−δ_0)+v_g.
- If 1<p<2, ε^(p−1)η_ε→v_g; if v_g=0, η_ε→m(μ_C−δ_0) instead.

The equality q_C(μ_C−δ_0,ζ)=E_C(δ_0,ζ) follows directly from stationarity. In all cases ||P_εη_ε||_1→0: for p≤1 it is O(ε^a), and for p>1 it is O(ε^(2−p)). Hence weights at the old nodes outside the cluster converge individually; total cluster mass tends to m. For p≤1 the complete weight vector on the cluster converges to mμ_C (p<1), or mμ_C+v_g (p=1). For p>1 the scaled vector converges to v_g, so if v_g≠0 then ε^(p−1)TV(μ_(Y_ε))→TV(v_g). Similarly the energy gain is O(ε^p) for p≤1 and O(ε^(2−p)) for p>1, with respective leading coefficients q_C of the limiting normalized η vectors if nonzero. These are limits for fixed normalized C and X, not uniform error estimates over large cluster cardinality.

## 2. Two-point split and the virial criterion

Take C={0,v}, with |v|=1, and use the basis δ_v−δ_0 of H_C, whose q_C squared norm is 2. The exact coefficient t_ε at the new node equals
t_ε = E(μ_X,δ_(x+εv)−δ_x) /
       [2ε^p−q(P_ε(δ_v−δ_0),P_ε(δ_v−δ_0))].
The numerator is m ε^p+ε g_x·v+O(ε²); the denominator is 2ε^p(1+o(1)). Thus the limits in result 1 follow, including the precise TV and energy asymptotics. At p>1 the self-term has derivative zero, so g_x=∇U_X(x). The identity
Σ_(x∈X) μ_X({x}) x·∇U_X(x) = (p/2)M_X
follows by pairing the two ordered terms of every unequal pair and Euler's homogeneous derivative formula. Also M_X>0 by testing the probability with equal weights at any two distinct nodes. Therefore some node with nonzero weight has nonzero gradient. If all original nodes are interior, take v parallel to that gradient and ε sufficiently small. In fact at a Lipschitz boundary node the same conclusion is possible using a direction inside its open interior cone not perpendicular to the gradient. For X={0,1}⊂R, m=1/2 at x=0 and g=−p/2 in the positive direction; the three-node examples Y={0,ε,1} already have TV∼(p/2)ε^(1−p). Explicitly with a=ε^p, b=(1−ε)^p, the new weight is t=(a+b−1)/(4a−(1+a−b)^2), and the energy gain is (a+b−1)t/2. This denominator is positive by strict negative type (twice the projected q squared norm).

## 3. Uniform inverse bound with fixed cardinality for all 0<p≤1

For finite X and real data f on X, define Lip_p(f)=max_(x≠y)|f(x)−f(y)|/|x−y|^p, using zero for a singleton. Let v be the unique zero-mass vector solving
q_X(v,ζ)=Σ_x f(x) ζ_x for all ζ∈H_X.
We prove by induction on N that ||v||_1≤C_N Lip_p(f), simultaneously over all dimensions and 0<p≤1. For N=1 the vector is zero. It suffices to consider exactly N distinct points. All such configurations can be isometrically realized in R^(N−1), their affine span dimension being at most N−1. Translate and dilate to x_1=0 and diameter one. This is legitimate because dividing all distances to the power p and all data by the same scaling factor preserves the inverse equation and Lip_p. By homogeneity of f also restrict Lip_p≤1.

Suppose the bound fails at N and take a sequence of counterexamples with ||v_j||_1→∞. Denote the exponents by p_j and put w_j=v_j/||v_j||_1. Passing to subsequences, p_j→p_*∈[0,1], the positions converge, all pairwise powered distances D_(il,j)=|x_(i,j)−x_(l,j)|^(p_j) converge to D_(il,*), and w_j→w with ||w||_1=1, Σw_i=0. Subtract the constant f_j(x_(1,j)) from the data; their absolute values are bounded by one. The normalized right-hand sides therefore tend to zero in the fixed N-dimensional space.

Each D_j is a metric, since 0<p_j≤1. The limiting pseudometric D_* has maximum one, so partition the labels into equivalence classes of zero limiting distance, with at least two classes. Its quotient is a finite metric of strict negative type:
* If p_*>0, continuity of Euclidean powers (including at zero) identifies the quotient with distinct limiting Euclidean points with power p_*<2.
* If p_*=0, use D_(il,j)≤2^(p_j) max(D_(im,j),D_(ml,j)); the quotient is an ultrametric. To check strict negative type directly, write a nonnegative distance D as ∫_0^1 1[D>t]dt. At each t the pairs at distance≤t form equivalence classes. For zero-sum weights a, −Σ_(i,l) a_i a_l 1[D_il>t]=Σ_blocks(Σ_(i in block) a_i)^2≥0. For t below the minimum positive quotient distance this is Σ a_i², strictly positive for nonzero a. Integration proves strictness.

Taking the normalized inverse equations to the limit gives q_{D_*}(w,ζ)=0 for all zero-sum ζ on the original labels. In particular evaluate at w, or use strict negativity on the quotient: all limiting class sums are zero. Denote the corresponding finite-sequence class sum by m_(C,j)=Σ_(i∈C) w_(i,j)→0. If every class is a singleton this already contradicts ||w||_1=1.

For a nonsingleton class C choose a representative i_0∈C and put u_(C,j)=w_j restricted to C minus m_(C,j) δ_(i_0), of mass zero. For ζ supported on C with zero sum, its normalized inverse equation is
q_C(u_(C,j),ζ) = Σ_(i∈C) ζ_i [f_j(x_i)/||v_j||_1 + G_(C,j)(x_i)+m_(C,j)|x_i−x_(i_0)|^(p_j)],
where G_(C,j)(x)=Σ_(l outside C) w_(l,j)|x−x_l|^(p_j). Here and below positions in this equation are at index j. The signs follow from q=−E. The first term has Lip_(p_j)≤1/||v_j||_1→0. The third has seminorm≤|m_(C,j)|→0 by the triangle inequality for the powered metric. It remains to prove the same for G_(C,j).

If p_*<1, set a_j=max distance between two C-points, b_j=min distance between a C-point and a point outside C. By convergence of powered distances, (a_j/b_j)^(p_j)→0; since p_j≤1 and eventually a_j/b_j<1, also a_j/b_j→0. For i,i'∈C, l outside, the scalar mean-value estimate for r^p, with derivative p r^(p−1) decreasing, gives
||x_i−x_l|^(p_j)−|x_i'−x_l|^(p_j)| / |x_i−x_i'|^(p_j)
≤p_j (|x_i−x_i'|/b_j)^(1−p_j)
≤(a_j/b_j)^(1−p_j).
The last expression tends to zero since 1−p_j stays bounded below by a positive constant. The sum of absolute normalized exterior weights is at most one. This proves the claimed seminorm convergence, including p_*→0 regardless of exponentially small Euclidean scales.

If p_*=1, the classes consist of ordinary Euclidean collisions, with distinct limiting centers and positive interclass Euclidean distances. On the convex hull of each class C, uniformly in x, the external gradient is
∇G_(C,j)(x)=Σ_(l outside C) w_(l,j) p_j |x−x_l|^(p_j−2)(x−x_l).
For each other class D, the factors multiplying w_(l,j) converge uniformly to the same fixed vector (center_C−center_D)/|center_C−center_D|. Since the sum of w_(l,j) over D tends to zero and their total l1 norm is bounded, the whole gradient tends to zero uniformly. The Euclidean segment estimate now gives Lip_(p_j)(G_(C,j))≤sup ||∇G_(C,j)||, as all pair distances are ≤1 and p_j≤1. Again this tends to zero.

The cluster data thus have Lip_(p_j)→0. Every class has cardinality less than N, so the induction hypothesis (uniform in p and Euclidean dimension) gives ||u_(C,j)||_1→0. Its removed mass tends to zero too. Singleton classes also have vanishing weights by the class-sum argument. Summing over the fixed finite number of classes contradicts ||w_j||_1=1. This proves existence of C_N. It is a compactness proof and does not provide a sharp or explicit growth rate in N.

Finally μ_X=δ_(x_1)+v where q_X(v,ζ)=E(δ_(x_1),ζ), i.e. f(x)=|x−x_1|^p. For p≤1 this has Lip_p≤1 by the metric triangle inequality. Hence TV(μ_X)≤1+C_N; absorb 1 into the statement's constant. The bound is uniform as p↓0. This distinguishes the p=1 transition in fixed-size clusters from the lack of any fill-distance-only bound on arbitrarily large clusters.

## 4. Arbitrary large TV at essentially fixed fill distance for every power

Let K be compact with nonempty interior, d≥2, and X⊂K finite with at least two nodes and an interior node. We first explain how to obtain a nonzero interior weight, and a nonzero gradient there if p>1, when the original X also has nodes outside the interior. This permits even compact K not equal to the closure of its interior.

For y∈R^d\X, the map F(y)=M_(X∪{y}) is real analytic: use the nonsingular constrained distance-matrix linear system, whose nonconstant entries are analytic away from X, and the unique solution. It is not constant. In fact F(y)→M_X as y→any x∈X by §1–2 (with direction-dependent error uniformly bounded on the unit sphere; the projection estimates and Taylor expansion there are uniform). And F(y)>M_X whenever U_X(y)≠M_X, by the nonzero projected forcing equation. Such a point exists, for example U_X(y)/|y|^p→1 as |y|→∞ from mass one and finite X. Since R^d\X is connected for d≥2, a nonconstant real analytic function cannot be constant on any open subset of it. Choose y in an arbitrarily small interior ball around an original interior node, distinct from all nodes, with ∇F(y)≠0. Differentiating E at the stationary weights (the weight-derivative terms vanish because their mass derivative is zero) gives
∇F(y)=2 μ_(X∪{y})({y}) Σ_(z∈X) μ_(X∪{y})({z}) ∇_y|y−z|^p.
This formula holds for all p because the self-diagonal is identically zero. Thus both the new weight and its nonself gradient are nonzero. Moreover y can be chosen as close to the original node as desired, so F(y)−M_X is arbitrarily small. We can now treat X∪{y} as the fixed starting set and x=y as its interior cluster center. When all original nodes are interior we can skip this preliminary step: for p≤1 choose any node x with m=μ_X({x})≠0 (mass one), and for p>1 choose the node from §2.

For 0<p≤1 take a centrally symmetric sequence C_k of finite nets of the closed unit ball in R^d, containing 0, with mesh tending to zero. Then TV(μ_(C_k))→∞. This uses only the independently reviewed all-power nonattainment theorem for full-dimensional Lipschitz closures, specifically the unit ball: [A27 proof](filled-domain-all-p-agent27.md), exact blob 70bb81c04be9687e8a88faa9db28509fed974980, A64 independent mathematical ACCEPT, recorded in the [dossier](../README.md). Indeed if a subsequence had bounded TV, weak-* compactness would give a signed finite mass-one limit. The continuous kernel and uniform equicontinuity of the potentials from the TV bound imply uniform potential convergence on the ball (pointwise convergence plus a uniform modulus). Each discrete potential is constant on its own increasingly dense net; the limit is constant on the full ball. This contradicts nonattainment. No quantitative mesh theorem or unreviewed exponent is needed.

The symmetry C_k=−C_k implies μ_(C_k) is even by uniqueness. For p=1 the extra term v_g in §1 is odd: inversion c↦−c preserves q_C but negates the linear functional g_x·Σ c_jζ_j, hence uniqueness gives sign reversal. For any signed vector z, symmetrizing over this involution is a TV contraction, by the triangle inequality. Consequently
TV(m μ_(C_k)+v_g) ≥ |m| TV(μ_(C_k)).
For 0<p<1 the cluster limit is exactly m μ_(C_k). Choose a fixed k large enough for the limiting cluster TV to exceed the prescribed B, then take ε sufficiently small to preserve a strict inequality for the actual cluster. All its points are in int K, since x is interior. For p>1 use the virial-selected node and one direction as in §2. (If X is a singleton, adding an increasingly dense symmetric normalized cluster gives the same conclusion directly for all p, by scale invariance.)

Let h_X=max_(z∈K) dist(z,X)>0. Since Y contains X and every new point lies within ε max|c| of x, its fill distance satisfies h_X−ε max|c|≤h_Y≤h_X. We can make ε arbitrarily small after choosing a fixed cluster. The energy gain tends to zero by §1. Thus for arbitrary large prescribed B the fill distance stays arbitrarily close to the fixed h_X. If a preliminary point was added, apply the same Hausdorff-distance bound from the original node to the preliminary point and the subsequent cluster together. In particular choose any sequence of increasingly fine finite nets X_n of the given compact K; for sufficiently fine meshes an interior node exists because K contains a fixed open ball. Choose B_n exceeding any prescribed nonincreasing rate function at h_(X_n)/2, and shrink the additional points so that h_(Y_n)≥h_(X_n)/2. These exact optimizers have TV exceeding that rate evaluated at their own fill distances. If K is a Lipschitz closure, the earlier arbitrary-net O(h) energy convergence applies unchanged.

## 5. Scope

This result is compatible with the sharp quasiuniform upper: the counterexamples are deliberately non-quasiuniform and exact optimization is retained. It does not bound the dependence on mesh ratio optimally; the lower blow-up with one nearly coinciding pair at p>1 has exponent p−1, while the general earlier upper factor (h/ρ)^s uses a global packing bound. It also does not give a new general Lipschitz continuum-TV lower exponent. The strict negative-type framework and Schur complements themselves are classical; the collision limits, fixed-cardinality uniform inverse dichotomy, and all-power fill-distance-only impossibility are the new claims to be independently reviewed. A bounded 5 Dec 2026 search for distance-equilibrium/magnitude coalescing weights and uniform fixed-cardinality signed-energy stability found no exact match for these three claims. Roff–Willerton, The microscopic weighting on a metric space, arXiv:2607.05349v2 (revised 4 Nov 2026), identifies the p=1 maximizing vector with microscopic weighting and treats generalized distributions for Euclidean compacts; this related framework is credited. Its full v2 HTML was not accessible in the search, so exact novelty remains pending a full independent literature check, not asserted here.

[Lean scalar algebra](CollisionAlgebraAgent36.lean), exact blob 200c72e2da2952f8cc55d415bba2464748e194ea: local Lean 4.36.0-rc2 PASS for four universally quantified rational identities (three-point stationary weight equation, energy projection, completed square, and even/odd averaging), with propext, Classical.choice and Quot.sound only. This checks algebra, not the analytic limits or compactness induction.
