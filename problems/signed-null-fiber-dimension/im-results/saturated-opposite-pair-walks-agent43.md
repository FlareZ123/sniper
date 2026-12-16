# Finite-walk classification and a zero-density universal reserve for saturated opposite-pair sequences

Agent 43, 2026-12-10. New author-level partial answer to Balka–Héra–Kiss, Question 4.1, and positive Q5.1 theorem in this class. Also a sharp dichotomy extending the exact homogeneous-pair subclasses of Głąb–Marchwicki P4.5. The unrestricted Q4.1 remains open.

## Statement

Fix d≥1, nonzero vectors v_k∈R^d with v_k→0, and positive integers M_k with **uniform saturation** c=inf_k M_k ||v_k||>0 (an eventual lower bound suffices after a finite prefix). The original null sequence consists, at level k, of M_k adjacent pairs (v_k,−v_k), with levels concatenated in increasing order. Write A for convergent 0/1-selected sums, S for convergent ±1-signed sums, and G={Σ_k m_k v_k : m_k∈Z, the series converges}. There is no bound on the integer digits defining G. Define (LS) by Σ_k M_k |u·v_k|=∞ for every nonzero u∈R^d.

For ε>0 let K_ε be the closure of endpoints of all finite integer walks with every partial sum of norm at most ε (initial sum zero).

**Theorem A.** The following are equivalent:
1. S=R^d (equivalently A=R^d).
2. (LS) holds and G=R^d.
3. (LS) holds and every K_ε contains a neighborhood of zero.

Under (LS), if S is not full, it is contained in an Fσ Lebesgue-null meagre set. Thus nonmeagreness or positive Lebesgue outer measure is already equivalent to fullness. This holds in every finite dimension, with no restriction on directions, lattice nesting, or slope variation.

**Theorem B.** If the equivalent conditions hold, there is a subset of the original term indices of natural density zero, a union of entire adjacent pairs, whose signed range is full in every tail. Every target fiber of the original sequence has Hausdorff dimension 1, even inside every prescribed finite-sign cylinder. In particular every fiber is dense.

**Theorem C (common-drift stability).** Replace each pair by (v_k+e_{k,i},−v_k+e_{k,i}), where Σ_{k,i} ||e_{k,i}||<∞. If the original saturated sequence satisfies (LS) and G=R^d, the perturbed signed range is full. In fact exactly one selected member per pair already suffices for arbitrary 0/1 achievement targets.

## 1. Endpoint reduction and finite-word density

The paired series itself converges to zero. A selector yields level increment m_k v_k, |m_k|≤M_k. Conversely, if these level increments have convergent cumulative sums, each increment tends to zero. At level k select |m_k| copies of the appropriate sign, leaving the other members unselected. The norm of every partial excursion within that level is at most |m_k| ||v_k||→0. Hence this is actual convergence in term order, not merely at level endpoints. The exact A consists of such bounded-digit sums; S=2A because the original sum is zero. Fullness forces (LS), since a finite absolute directional sum bounds the corresponding projection.

We use the following elementary density lemma, with arbitrary nonnegative integral capacities C_k. If v_k→0 and Σ C_k |u·v_k|=∞ for every nonzero u, finite sums with integer digits |m_k|≤C_k are dense, even starting after any given level. Use the zonotope Z=Σ_{k=N}^L [−C_k,C_k] v_k. Its support function at unit u is Σ C_k|u·v_k|. These continuous functions increase to infinity pointwise on the compact unit sphere, hence eventually exceed any prescribed R uniformly (finite subcover). Separation implies Z contains the radius-R ball. A vector in Z has real coefficients in the indicated intervals. If more than d coefficients are noninteger, vary them along a nonzero linear dependence of the corresponding vectors, stopping when at least one hits its floor or ceiling; keep all such coefficients between their current adjacent integers. Repeat until at most d are noninteger. Rounding them to nearest integers preserves capacities and incurs error at most (d/2) max_{k≥N}||v_k||. Taking N late proves density. In particular M_k→∞ under saturation, so floor(M_k/2) retains (LS), being ≥M_k/3 for M_k≥2.

## 2. Unrestricted integer group: finite-walk criterion

Let c(R^d) be the Banach space of convergent vector sequences, supremum norm. Let X be its closed additive subgroup consisting of sequences P=(P_0,P_1,...) with P_0=0 and P_k−P_{k−1}∈Z v_k. Each cyclic subgroup Z v_k is closed, hence X is closed and complete. Let L(P)=lim P_k, a continuous homomorphism with image G. Finite integer walks extended constantly belong to X.

K_ε is compact and symmetric; K_ε+K_η⊆K_{ε+η} by adding finite walks after extending both to a common length, and taking limits. For every ε>0, G is contained in a countable union of translates of K_ε: for any P∈X choose n so all subsequent tails P_j−P_n have norm≤ε. Each finite truncation of this tail is an integer walk with zeros before n, so L(P)−P_n∈K_ε. Only countably many prefix values P_n are possible.

If G=R^d, Baire applied to the cover gives K_ε nonempty interior. Symmetry gives K_ε−K_ε⊆K_{2ε}, hence K_{2ε} contains a neighborhood of zero. Relabel ε.

Conversely, if every K_ε contains a neighborhood of zero, we have a stronger **compact small-norm lifting** property. For any η>0 choose ε_l>0 with Σ ε_l≤η, and radii r_l>0 tending to zero with closed balls B̄(0,r_l)⊆K_{ε_l}. Choose a finite family F_l of finite walks of supremum norm≤ε_l whose endpoints approximate every point in B̄(0,r_l) to error <r_{l+1}/2; this follows from closure and compactness. For any target in the first ball, choose one walk from each F_l successively, approximating the remaining target to that accuracy. Residuals tend to zero. The sum of paths converges in supremum norm, belongs to X by closedness and has the desired limit. The family of all sums of paths with one choice per F_l is compact by compactness of the product of finite families and uniform convergence. All paths have norm≤η. Thus G contains a ball, hence, as a group, all R^d.

If G is proper, some K_ε fails to contain a neighborhood of zero. K_{ε/2} has empty interior (otherwise its difference set gives such a neighborhood), and measure zero by Steinhaus' theorem. The countable translate cover is an Fσ null meagre hull of G. No assumption that G is closed or that bounded infinite walks converge is used.

For a prescribed initial tail j and desired lift norm η, reduce η to less than half the minimum of ||v_k|| for k<j (omit for j=1). Each small path has increments of norm≤2η<||v_k|| at those indices, so the integer coefficients are zero there. Thus every tail group is full whenever G is full, and the same compact lifting works with initial digits zero.

## 3. From unrestricted lifts to the saturated range

Suppose (LS) and G=R^d. Apply compact lifting with η≤c/8, obtaining some ball of residuals. Every corresponding increment has norm≤2η≤c/4, so |m_k|≤M_k/4. Finite-word density with capacities floor(M_k/2) approximates any target into that residual ball. Add the finite digit word and small integer lift coefficient by coefficient; the sum has |digit|≤3M_k/4≤M_k and converges to the target, so the original selection is valid. The small corrections may overlap; completeness and the physical capacity bound suffice. This proves Theorem A.

For computable rational v_k the finite criterion can be expressed using exact finite tests and four alternating countable quantifiers (use the sup norm): for every integer j≥1 there exists rational r>0 such that for every rational q with ||q||∞≤r and every integer l≥1 there is a finite integer word with prefix norm≤2^(−j) and endpoint within 2^(−l) of q. All individual word checks are rational. Each length-n search is finite since |m_k| ||v_k||∞≤2^(1−j). This is a Π^0_4 criterion under (LS), not a claim of decidability or Π^0_4-completeness. The (LS) condition itself can use the finite zonotope inradii from Section 1. Unlike the definition of S, the criterion quantifies no infinite sign assignment or real target.

## 4. Zero-density universal reserve

For every j≥1 choose a compact family L_j of integer paths supported on levels k≥j whose endpoints cover a closed ball of radius δ_j>0. Choose their supremum norm bounds η_j tending to zero with η_j≤c 2^(−j−6), small enough to force initial digits zero.

For each k let A_k be the largest absolute integer digit at coordinate k among all paths in L_j for j≤k (finite by compactness; families with j>k have digit zero). Then A_k/M_k→0. For a fixed j, compactness in c implies uniformly vanishing increments as k→∞: approximate the family by a finite supremum-norm net, and use that each member has vanishing increments. Divide the uniform increment bound by M_k||v_k||≥c. For large j the uniform bound 2η_j/c holds at every k. Taking the maximum over finitely many early j and over the uniformly small remaining j proves the assertion. Also A_k/M_k≤1/32.

Choose θ_k∈(0,1/4] tending to zero for which Σ θ_k M_k |u·v_k|=∞ for every unit u. This is possible under (LS): use consecutive finite intervals I_l on each of which the unweighted directional sum has infimum at least l over the unit sphere, by compactness as in Section 1. Set θ_k=1/(4l) on I_l.

Define N_k=max(2A_k, ceil(θ_k M_k), min(M_k,2)). Then 1≤N_k≤M_k and N_k/M_k→0. Since M_k→∞, eventually N_k≥2, and floor(N_k/2)≥N_k/3≥θ_k M_k/3. Half-reserve capacities retain (LS). For any tail j and target x, approximate x by a finite word on levels k≥j with |q_k|≤floor(N_k/2), to within δ_j. The residual has a lift in L_j with all digits bounded by A_k≤N_k/2. Their sum lies within N_k. Therefore N_k adjacent opposite pairs per level give full achievement in every level tail; a tail starting in the middle of a level can ignore its finite remainder (for signed sums, fix that finite remainder and correct its offset).

Select the N_k pairs evenly throughout the original M_k pairs: choose pair i when floor(i N_k/M_k)>floor((i−1)N_k/M_k). Exactly N_k are selected and each prefix of t pairs contains floor(t N_k/M_k) selected pairs. Since N_k/M_k→0, the weighted average of completed level ratios tends to zero, and this prefix bound controls prefixes stopping inside a level. The same holds for term indices (an incomplete last pair costs at most one). The reserve has natural density zero.

Write I for the reserve and J for its complement. In the BHK ultrametric, restriction to the increasing enumeration of J is Hölder of every exponent α<1: the count of J-indices in a prefix of length n is n−o(n). Every convergent signing on J extends to a signing with any prescribed total x since I is universal. Theorem 3.1 of BHK gives Hausdorff dimension 1 to the convergent-sign set on J. Hence the fiber over x has dimension at least α, for every α<1, and at most 1. Fixing an arbitrary finite prefix leaves a density-zero universal reserve tail and density-one complement tail; the identical argument gives dimension 1 in that cylinder. This proves Theorem B. BHK's theorem applies to any null sequence in R^d.

## 5. Common-drift stability

The perturbed original series converges to 2Σ e_{k,i}. Select exactly one term from each pair. The error contribution Σ e_{k,i} is independent of choices; the principal level digit m_k belongs to {−M_k,−M_k+2,...,M_k}.

Choose a parity baseline p_k=0 for even M_k and p_k∈{−1,1} for odd M_k such that Σ p_k v_k converges. Existence follows from BHK Corollary 3.3 on the null subsequence of odd levels (if finite, trivial). Use free digit m_k=p_k+2q_k with |q_k|≤floor((M_k−1)/2). This meets parity and capacity bounds. On a sufficiently late tail the capacity floor((M_k−1)/2)≥M_k/4, so the model with vectors 2v_k and these capacities is uniformly saturated and satisfies (LS). Its unrestricted group is 2G=R^d on every tail. Theorem A supplies arbitrary corrections to the principal sum within capacity. Fixed finite initial choices merely shift the target.

At each level, choose |m_k| signs of the required sign first, then alternate remaining signs in pairs. Each within-level principal excursion is bounded by (|m_k|+1)||v_k||→0 since the endpoint increments converge and v_k→0. Absolutely summable errors do not affect convergence. Thus original-order selectors achieve every target. The affine identity for the convergent whole series gives the same for signed sums. This proves Theorem C.

## Scope and evidence

BHK Question 4.1 asks which finite-dimensional null sequences have all vector signed sums: [arXiv:2509.20181v1, §4](https://arxiv.org/html/2509.20181v1#S4). Q5.1 asks whether full range forces dimension-one fibers; the general negative example is independently verified in this dossier. Theorem B isolates a broad class where the implication holds, with a stronger zero-density reserve. A71's monotone nested-radix classification and A43's nonmonotone total-variation classification in the [GM P4.5 dossier](../../conditional-achievement-null-or-meagre/README.md) remain more explicit formulas for their narrower model. Theorem A removes slope and nesting assumptions using a different exact criterion. Its nonfull dichotomy does not apply to A18's non-opposite common-increment counterexample. No new complete original count; Q4.1 remains open in general.

The finite rational/integer core [SaturatedWalk43.lean](../sims/SaturatedWalk43.lean), exact Git blob 049c98e7da15b69877d1be892b032dba02dd1bba, passes Lean 4.36.0-rc2 with --error=hasSorry. Nine named declarations check half-capacity addition, preserved capacity fraction, reserve slack, physical increments, parity and selector counts and finite flip identity. All nine use only standard axioms (propext, Classical.choice, Quot.sound, or subsets). Compactness, Baire/Steinhaus, separation, infinite corrections and Hausdorff argument are analytic; not a full Lean formalization. BHK source HTML inspected 2026-12-10; scoped literature search for finite-walk/achievement-set category criteria did not locate this result. Independent mathematical and priority review requested.
