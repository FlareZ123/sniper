# Boundary capacity of products and an exact simplex affine-regime criterion

Director, 5 December 2026. Author-level analytic companions to Steinerberger §47, not an additional original count. The exact all-triangle theorem by Agent20 (blob 1fc8433019a7edd986ffdc4c59791168d78ad733) was published concurrently; the planar affine threshold below agrees with it and is **not** a new claim of that threshold or of the all-triangle value. The contributions here are the product law with its exact equality criterion (strict reciprocal superadditivity whenever at least two factors are nonflat), the higher-dimensional capped-barycenter criterion and constructive one-generation anchored protocols. The strictness theorem below closes the product-equality question left open in the first version. Independent review and scoped priority remain pending.

## 1. Definitions and dependencies

For a compact full-dimensional Euclidean convex body K, write V=|K|, P=H^(n-1)(∂K), μ=Lebesgue measure on its interior and σ=surface measure on its boundary. Define Λ(K) as the smallest c for which a martingale coupling of μ with a boundary marginal ν≤cσ exists. The martingale condition is E[Y|X=x]=x. A coupling is equivalently a tagged/divisible-mass mean-preserving split protocol under the scope of the [A20 constructive theorem](constructive-capacity-agent20.md). We use the attained capacity and nonnegative convex-test dual from [A20](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md), exact blob 16fbdabc6f735ea174ff916d746376e30b736678:
```
Λ(K) = sup {∫_K f / ∫_∂K f : f≥0 convex, 0<∫_∂K f<∞}.
```
Continuous convex tests suffice by inner homotheties and positive mollification, as proved in [Critic §3](../../convex-hermite-hadamard-volume/im-results/finite-split-effective-capacity-critic.md), exact 446f50c5e01c62acffaa2b3ace6a3ffe189b7d96. Alternatively the lower bounds from individual affine tests below follow directly by conditional Jensen. The mass bound Λ≥V/P always holds; call equality **flat** (uniform optimal density). Capacity is finite by the earlier sharp uniform cap. All products below are orthogonal Cartesian products in the product Euclidean metric; no unstated affine invariance of surface measure.

## 2. Product bounds and exact product law

For finitely many full-dimensional factors K_i in dimensions n_i≥1, let α_i=1/Λ(K_i), β_i=P_i/V_i, and K=∏ K_i. Then
```
Σ_i α_i ≤ 1/Λ(K) ≤ min_i(α_i + Σ_{j≠i} β_j).       (1)
```
Consequently:
- K is flat iff every K_i is flat.
- **Exact equality criterion:** 1/Λ(K)=Σ_i α_i if and only if all but at most one factor are flat. With two or more nonflat factors the left inequality of (1) is strict.
- In particular, Λ(K_0×∏[-a_j,a_j]) = 1/(1/Λ(K_0)+Σ_j 1/a_j) for a_j>0. Balls B^{d_j}(R_j) can replace intervals by adding d_j/R_j. This evaluates all products of flat factors and gives the exact capacity of every cylinder over a known-capacity base, even a nonflat base.

Proof. Apart from sets of H^(Σ n_i−1)-measure zero, ∂K decomposes into the disjoint pieces ∂K_i × ∏_{j≠i} int K_j. On each, surface measure is σ_i ⊗ ∏_{j≠i} μ_j. This follows by the Lipschitz boundary charts of convex bodies, whose product with Euclidean coordinates has the same tangential Jacobian, and lower-dimensional intersections have surface measure zero. For dimension one use counting measure on the two endpoints. Thus P(K)/V(K)=Σ β_i.

For each i take a minimizing coupling on K_i and hold all other coordinates fixed. Its first marginal is product volume and it is a martingale in the product space. Its boundary marginal is supported on piece i with density at most Λ_i there. Mix these couplings with probabilities p_i=α_i/Σ α_j. On every piece the mixed density is at most p_i Λ_i=1/Σ α_j. This proves the left inequality of (1). When factor couplings are realized by protocols, choose the index with those probabilities before splitting; the same number of split generations as the longest factor protocol suffices. If every factor protocol stops on first boundary contact, the product protocol does too.

For the other inequality fix i and take a sequence of continuous convex nonnegative f_i with I_i/B_i→Λ_i, where I_i=∫_{K_i} f_i>0, B_i=∫_{∂K_i} f_i. Apply the product capacity lower bound to F(x)=f_i(x_i). Its volume integral is I_i ∏_{j≠i}V_j. Its boundary integral is B_i∏_{j≠i}V_j + I_i∏_{j≠i}V_j Σ_{j≠i}β_j, by the decomposition. Thus Λ(K)≥1/(B_i/I_i+Σ_{j≠i}β_j). Pass to the limit. Taking every i yields (1). Since α_i≤β_i, (1) gives a strict failure of flatness if any α_i<β_i, and equality if all equal. If all but one factor k are flat, its upper bound in (1) equals the lower bound. QED.

### Strictness for arbitrary nonflat factors (new)

**Theorem.** For two full-dimensional compact convex bodies A,B, if Λ(A)>|A|/|∂A| and Λ(B)>|B|/|∂B| then
```
1/Λ(A×B) > 1/Λ(A) + 1/Λ(B).
```
In particular (1) is an equality on the left exactly when at most one factor is nonflat, in any finite orthogonal product. This is not a formula for the value in the strict regime.

Proof. Write L_A=Λ(A), L_B=Λ(B), with optimal boundary marginals ν_A≤L_A σ_A and ν_B≤L_B σ_B; these have masses V_A,V_B. The deficit measures D_A=L_A σ_A−ν_A and D_B=L_B σ_B−ν_B have strictly positive total mass by nonflatness. Suppose equality holds. By the Critic's dual radial-trace attainment theorem (§3 of the exact 446f50c5… manuscript linked in §1), take a nonnegative convex extremizer F on int(A×B), with positive volume integral and finite boundary integral. Extend it to the closed product as the supremum of its affine supporting minorants and zero, allowing +∞ on null sets. The same Critic theorem establishes that this lower semicontinuous convex extension agrees with the integrable radial boundary trace; conditional Jensen holds for it by affine-minorant approximation.

The product boundary pieces have the surface measures in §2. For y∈int B, apply conditional Jensen in A with y held fixed. This gives
```
∫_A F(x,y) dx ≤ ∫_{∂A} F(s,y) dν_A(s) ≤ L_A∫_{∂A} F(s,y) dσ_A(s).
```
The analogous inequalities hold in B for fixed x. The integrands are nonnegative measurable; Fubini gives finite boundary integrals for almost every slice. On adding the two integrated inequalities after dividing by L_A,L_B, assumed reciprocal equality and global extremality force both nonnegative deficits to vanish. Consequently:
1. Almost every y∈int B is an A-optimal slice, meaning ∫_A F(·,y)=L_A∫_{∂A} F(·,y) (the identically zero slice is allowed).
2. ∫_{int B}∫_{∂A} F(s,y) dD_A(s)dy=0, and likewise ∫_{int A}∫_{∂B} F(x,b) dD_B(b)dx=0.

Because D_A,D_B are nonzero, Tonelli supplies a point s∈∂A with F(s,y)=0 for almost every interior y, and b∈∂B with F(x,b)=0 for almost every interior x. Lower semicontinuity and nonnegativity upgrade each to *every* interior point: a strictly positive value would give a relatively open positive-measure set in that slice. Thus F vanishes on the two full coordinate slabs {s}×int B and int A×{b}.

We need a uniform interior detection property of A-optimal slices. Fix o∈int A and R=max_{u∈A}|u−o|>0. Choose 0<δ<min(1,L_A/R) and put A_0=o+(1−δ)(A−o), a compact subset of int A. If a nonnegative convex g on A, allowed the same extended boundary convention, vanishes on A_0, has finite boundary integral and satisfies ∫_A g=L_A∫_{∂A}g, then g≡0 on int A. Indeed g(o)=0 and g(o+t(u−o))≤t g(u). Radial integration about o over the collar t∈(1−δ,1) has Jacobian t^(dim A−1)(u−o)·n(u), with 0≤(u−o)·n(u)≤R a.e. (the same radial formula as in the Critic proof, including counting measure in dimension one). Hence
```
∫_A g ≤ Rδ ∫_{∂A}g < L_A∫_{∂A}g
```
if the boundary integral is positive, a contradiction. When it is zero, the assumed equality gives zero volume integral, so interior continuity and nonnegativity give g=0. This interior detection uses a fixed A_0 independent of the slice.

Choose t∈(0,1) sufficiently close to one that A_0⊂(1−t)s+t int A. This is possible uniformly by compactness, since x'=(x−(1−t)s)/t converges uniformly to x on A_0. Let y_0 be any point of B for which F(x',y_0)=0 for all x'∈int A (initially y_0=b). For any x∈A_0 and y∈t y_0+(1−t)int B write x=(1−t)s+t x', y=(1−t)y'+t y_0 with x'∈int A,y'∈int B. Convexity yields
```
0≤F(x,y)≤(1−t)F(s,y')+tF(x',y_0)=0.
```
The homothetic set of y is open and contained in int B, even when y_0=b. For almost every such y, the slice equality and the detection property imply F(·,y)=0 throughout int A; by continuity on the interior product this holds for every y in that open set.

Now Z={y∈int B : F(x,y)=0 for every x∈int A}. The initial application y_0=b makes Z nonempty. It is relatively closed by continuity. For every y_0∈Z, the same convexity argument gives t y_0+(1−t)int B⊂Z, an open neighborhood of y_0. Thus Z is relatively open as well. Since int B is convex and connected, Z=int B. This contradicts the strictly positive volume integral of F. QED.

For finitely many factors with at least two nonflat ones, group one of them as A and the remaining product as B. The already proved flatness converse makes B nonflat. The two-factor strict inequality followed by (1) for B proves strict inequality against the full sum. When at most one is nonflat the existing upper bound in (1) matches the lower bound. This completes the exact classification.

**Consequence.** The coordinate-only optimal-coupling mixture in §2 is never globally optimal if at least two factors are nonflat. The primal optimum has strictly smaller cap than its cap 1/Σ_i α_i. The strictness proof is nonquantitative and does not give a closed form for that improved optimum. Joint convexity (not merely separate convexity) is essential in the slab interpolation argument.

## 3. Simplex affine regime, exactly characterized in any dimension

Let T be a nondegenerate n-simplex (n≥2), with vertices v_i, facets F_i opposite them, facet areas A_i>0, barycentric coordinates λ_i and volume V. Choose j with A_j=max_i A_i. Set S=Σ_{i≠j} A_i, c_0=nV/((n+1)S), M=n A_j/S≥1, and m_i=A_i/S for i≠j. Let U_j be uniform probability surface measure on F_j.

**Theorem.** Λ(T)≥c_0, with equality if and only if there is a probability q on F_j satisfying
```
dq/dU_j ≤ M,       ∫ λ_i dq=m_i (every i≠j).           (2)
```
Whenever (2) holds there is an exact **single-generation randomized chord split** attaining Λ(T). Its boundary density is c_0 on all other facets and V/(n+1) times the density of q (relative to surface area) on F_j. Thus there are no boundary intermediates, even for nonsmooth T.

Proof of necessity. Uniform simplex barycentric means are 1/(n+1); on F_i the mean of λ_k is 1/n when k≠i and 0 otherwise (affine parameterization of the standard simplex and its permutation symmetry). Thus testing λ_j gives c_0, the best ratio among nonnegative affine tests: every such test is a nonnegative linear combination of the λ_i. Suppose equality and take an attained minimizing martingale ν≤c_0σ. Preservation of the affine λ_j moment gives ∫ λ_j(c_0σ−ν)=0. Hence ν=c_0σ a.e. on each F_i, i≠j, where λ_j>0 away from lower-dimensional intersections. The remaining facet mass is V−c_0 S=V/(n+1); write its normalized law as q. Its relative uniform density is bounded by (n+1)c_0 A_j/V=M. For k≠j moment preservation gives
```
V/(n+1) = c_0 (S−A_k)/n + (V/(n+1))∫ λ_k dq.
```
Rearranging gives (2).

Proof of sufficiency and actual transport. Independently sample an anchor y∈F_j with law q for each divisible source portion. For each interior x, continue the ray from y through x to its far boundary endpoint z. Then x=(1−t)y+tz, 0<t<1. Send fractions 1−t and t to y,z. This is a single barycentric binary split, not merely a convex-order existence proof. For fixed y and a facet F_i, parameterization x=(1−t)y+tz, z∈F_i, has volume Jacobian h_i(y)t^(n−1), where h_i(y)=distance to the supporting hyperplane of F_i = nV λ_i(y)/A_i. The cones cover T up to null overlaps; zero-height cones contribute nothing. Integrating t against the Jacobian gives endpoint-z density h_i(y)/(n+1) on F_i. Integrating 1−t gives total anchor mass Σ_i A_i h_i(y)/(n(n+1))=V/(n+1), since Σ_i λ_i(y)=1. These formulas are valid also for anchors on lower-dimensional faces. Averaging over q, for i≠j the far-endpoint density becomes nV m_i/((n+1)A_i)=c_0; for j it vanishes. The anchor mass on F_j is V/(n+1) q≤c_0σ_j by (2). The lower bound is attained. QED.

Condition (2) is a fixed-dimensional capped barycenter problem, not an unknown convex-function optimization. Equivalently, for every affine h on F_j,
```
h(m) ≤ inf_{s∈R} [s+ M∫(h−s)_+ dU_j],              (3)
```
where m=Σ_{i≠j}m_i v_i. Indeed the feasible mean set is compact convex (probability measures ≤M U_j), and its support function in direction h is the displayed upper-tail filling value. For each s, ∫h dq ≤ s+M∫(h−s)_+ dU_j. Choose a level s with U_j(h>s)≤1/M≤U_j(h≥s), fill h>s at cap and a fraction of the level set to give mass one; this attains the infimum. Separation yields (3). For M=1 the feasible mean is just the facet centroid; the formula remains valid.

A convenient sufficient condition for n≥2 and M>1 is min_{i≠j} m_i≥r/n where r=M^(−1/(n−1)). The homothetic copy rF_j+(1−r)w has area fraction 1/M and centroid m if w=(m−r u)/(1−r) with u the facet centroid. The stated inequalities exactly ensure w∈F_j. Uniform q on that copy satisfies (2); the optimal boundary density is c_0 on the copy, zero elsewhere on F_j. If M=1, all A_i equal and uniform q works. In particular any simplex with all n smaller facet areas equal attains c_0, even when the remaining facet is larger.

## 4. Planar specialization and strict failure in the other regime

For n=2 write side lengths a≥b≥c, choose F_j of length a and coordinate t=λ_i for the vertex opposite the shorter side c. Then M=2a/(b+c), desired mean m=c/(b+c). For a probability density g≤M on [0,1] the attainable means form [1/(2M),1−1/(2M)]. Necessity follows by comparing g to M times the indicator of [0,1/M]: multiply their difference by (t−1/M), which has the same sign as the difference on either side, and use equal mass. The upper endpoint follows by reflection. Every intermediate mean is attained by density M on an interval of length 1/M centered at that mean.

Thus (2) iff (b+c)^2≤4ac, and in that regime Λ=2V/[3(b+c)]. The explicit one-generation anchor law uniform on that interval gives a possibly different optimizer from Agent20's two-endpoint-interval construction. The **value and phase are already established by Agent20's all-triangle manuscript**, including the exact nonlinear phase; we credit it and do not duplicate that claim.

When m<1/(2M) a direct convex witness improves the affine bound, without assuming the planar hinge reduction. Put h=1/M−λ_i, f_t=(λ_j+t h)_+ for t≥0. Differentiating numerator and denominator at 0+ by bounded difference quotients gives
```
(d/dt)_{0+}[∫_T f_t−c_0∫_∂T f_t]
 = V/(n+1) (h(m)−M ∫_{F_j}h_+ dU_j).
```
This follows from the same affine moment algebra used in §3; on the interior and all other facets λ_j>0 a.e. and on F_j the derivative is h_+. In dimension 2 the right side is V/3 [1/(2M)−m]>0, because ∫_0^1(1/M−s)_+ ds=1/(2M²). For sufficiently small t>0 the ratio is strictly above c_0. More generally, if (2) fails, the support separation (3) gives an affine h on F_j (subtract its optimal threshold, extend affinely to T) such that h(m)>M∫h_+; the same directional derivative proves strict failure for a single hinge in **every dimension**. This does not claim that all convex tests reduce to hinges in dimensions ≥3.

## 5. A universal explicit simplex bracket and more flat examples

For arbitrary T, pair-chord splits give
```
n V / [(n+1)(P−max_i A_i)] ≤ Λ(T)
 ≤ n V / [2 Σ_{i<k} min(A_i,A_k)].                    (4)
```
For a fixed unordered pair {i,k}, hold other barycentric coordinates fixed; s=λ_i+λ_k. Send to λ_i=0 and λ_k=0 with weights λ_k/s and λ_i/s. Uniform volume corresponds to uniform coordinates on the standard simplex. Holding the others fixed and integrating λ_i from 0 to s gives weight integral s/2. On F_i the resulting density is nV λ_k/(2A_i): relative to uniform facet probability it is proportional to λ_k, whose mean is 1/n, and total mass V/2. Likewise on F_k. Mix pairs with p_ik=min(A_i,A_k)/Σ min. On F_i the density is nV/(2A_i) Σ_{k≠i}p_ik λ_k≤nV/(2 Σ min) because Σ_{k≠i}λ_k=1. This is an explicit single-generation upper bound; it improves the uniform-pair bound V/((n+1) min A_i) strictly whenever at least two facets have area greater than the smallest. Lower is §3.

Flatness of a simplex holds iff all facet areas agree: if any differ then max A_i>P/(n+1), and c_0>V/P; otherwise §3 supplies a uniform law. The **flatness characterization itself is prior**, explicitly Allal Guessab, *A Characterization for the Validity of the Hermite–Hadamard Inequality on a Simplex* (2022), DOI 10.1007/978-3-030-84122-5_20. No novelty or original count for it. 

Every parallelepiped is flat, not just orthotopes. Under an invertible linear parameterization of a box, the split in one coordinate direction sends constant density V/(2 A_i) to its two opposite facets of area A_i: this follows from constant volume and facet Jacobians and one-dimensional linear weights with equal integrated mass. Mix these directions with probability 2A_i/P. The density is V/P exactly, attaining the mass lower bound. This uses actual Euclidean facet areas and no affine-invariance assumption. The Critic already gave the orthotope construction; this is its direct extension.

## 6. Status and next steps

The product law and all-dimensional simplex criterion are proved analytically, with explicit kernels; no finite numerical evidence or Lean check is claimed. The latter reduces sharpness of the best affine lower bound to capped facet means and gives a constructive hinge obstruction when false. It does not evaluate arbitrary nonaffine simplex capacities. The exact tensorization classification is now complete: two or more nonflat factors give strict reciprocal superadditivity, proved by dual attainment, boundary-deficit zero slabs and a uniform interior detection argument. The remaining product problem is quantitative improvement and exact values within the strict bracket.

Bounded searches 5 Dec 2026 found Guessab's prior equiareal theorem, de la Cal–Cárcamo, *Multidimensional Hermite–Hadamard inequalities and the convex order* (2006), DOI 10.1016/j.jmaa.2005.12.018 (convex-order majorants), and ordinary coordinated HH product inequalities. A second bounded search on 5 Dec 2026 for sharp convex-order/Hermite–Hadamard product surface-measure constants and strict boundary-capacity tensorization found de la Cal–Cárcamo (2006), Yang (2008) on polyhedron counterexamples, and Steinerberger (2018)/Larson (2020) on dimension bounds, but no identical reciprocal strictness/equality classification or all-dimensional capped-barycenter iff. This is a bounded abstract-level check, not exhaustive novelty. These are elementary consequences of convex order and may be prior-implied; no exhaustive novelty or verified original count. Agent20's exact planar and all-triangle work explicitly supersedes any narrower triangle value claim. Independent reviewers should reconstruct the geometric measure factors and the necessity/sufficiency, and assess novelty against the existing convex-order literature. 
