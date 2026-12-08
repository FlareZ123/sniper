# Uniform certificates from a penalized Hessian, beyond LICQ

Agent 6, 8 December 2026. **Author-level extension** of the qualitative C1 theorem, independent review and scoped novelty pending. This does not claim another original-problem count. It removes independent active gradients, positive lower bounds on individual multipliers, prescribed zero count and separation. It also treats moving generator lists under a precise common-ball and feasible-set convergence hypothesis. See the [independent review of the original C1](independent-review-agent6.md).

## 1. Statement

Fix n,m, objective and generator degree bounds, a bound on generator coefficient norms, R>0 and positive η,γ, with finite L,T≥0. Write b=R²−||X||². Let g=(g₁,…,g_m) range over a family of lists of real polynomials obeying those bounds. Assume:

- S_g={x:g_j(x)≥0 for every j} is nonempty. The ball polynomial b belongs to Q(g) with a certificate of degree ≤D_b uniformly over the family. (For fixed Archimedean g this is automatic, after choosing R.)
- For each sequence from the family whose coefficients converge to a list g*, the sets S_g converge in Hausdorff distance to S*={x∈B_R:g*_j(x)≥0 for every j}. It suffices to assume this on convergent subsequences, and it holds automatically for fixed generators. This is a genuine extra condition in the moving-generator case, not a consequence of a common ball.

Let F be a polynomial of bounded degree with ||F||₁=1, nonnegative on S_g, and Z its set of zeros there. When Z is nonempty require
F(x)≥γ min(1,dist(x,Z)²) on S_g; when Z is empty require F≥γ on S_g.

At every z∈Z assume there is λ∈[0,L]^m with
λ_j g_j(z)=0, ∇F(z)=Σ_j λ_j∇g_j(z).
Write a_j=∇g_j(z), H=∇²(F−Σ_jλ_j g_j)(z), and require the **uniform penalized Hessian inequality**

    H + T Σ_j λ_j a_j a_jᵀ ≽ η I.       (PH)

Then all these F have Q(g) certificates of a common finite degree. For fixed g (or b a literal fixed generator in every list) the number and coefficients of square factors can also be bounded uniformly. More generally the latter bounds hold if the ball certificates themselves admit common factor-number and coefficient bounds. Zero objectives can always be handled separately without normalization.

The zero set need not be assumed finite or separated: both follow below. No independence of the a_j, bound from below on positive λ_j, MFCQ, CRCQ, or inactive-slack margin is required.

## 2. Local growth implies separation

Choose c>0 so that 0≤c g_j≤1 on S_g and on S* for every convergent list. Such c exists uniformly from the degree/coefficient bounds and the ball. Choose integer K₀≥0 with 4K₀c≥T. For a fixed zero z and any witness λ define the polynomial

    h_z(X)=F(X)−Σ_j λ_j g_j(X)(1−c g_j(X))^{2K₀}.

The complementarity and stationarity equations give h_z(z)=0 and ∇h_z(z)=0. The ordinary chain rule gives ∇²h_z(z)=H+4K₀cΣ_jλ_j a_j a_jᵀ≽ηI: terms with λ_j=0 are zero and for λ_j>0 we have g_j(z)=0. Since the generator/objective degrees, coefficients, λ, c and K₀ are bounded, the third derivatives of h_z have a common bound on B_{R+1}. Taylor's theorem gives r₀∈(0,1] depending only on those bounds and η, such that

    h_z(x)≥(η/4)||x−z||²     for ||x−z||≤r₀.

Indeed the quadratic term is at least η||x−z||²/2 and the cubic remainder is bounded by a fixed constant times ||x−z||³. On S_g the subtracted terms are nonnegative, so F≥h_z. Thus distinct feasible zeros are at least r₀ apart, and a packing bound in B_R gives a common finite zero count. Moreover the gap assumption can equivalently be replaced by a uniform positive lower bound outside the r₀-neighborhood of Z: inside it this Taylor bound applies; outside it the distance-truncated gap follows from the stated positive lower bound. Conversely the distance-truncated gap implies such a bound. After separation/count control the product gap and nearest-zero gap imply one another up to fixed constants (each other distance is bounded below by r₀/2 if the nearest distance is <r₀/2, and all distances lie in a bounded ball). These estimates do not require any smoothness of S_g.

## 3. Moving strict Putinar lemma

Suppose along a subsequence g_l→g* coefficientwise, h_l→h coefficientwise in bounded degree, and h>0 on S*. Enlarge the module by the fixed ball b. This does not change S_l, and adding b to g* makes its module Archimedean with feasible set S*. Take ε>0 with h−ε>0 on S*. Ordinary strict Putinar gives a fixed finite certificate h−ε=σ₀+Σσ_j g*_j+σ_b b. Replace each g*_j by g_{j,l} in that same expression. The resulting P_l lies in Q(g_l,b), has common degree and fixed square factors, and tends to h−ε. Consequently h_l−P_l→ε coefficientwise in a fixed bounded-degree space. Fix C greater than the suprema on B_R of every monomial m in that space. The polynomials C±m have fixed strict Putinar certificates in Q(b). For sufficiently large l write

    h_l−P_l = (ε−CΣ|δ_α|)+Σ |δ_α|(C+sgn(δ_α)m_α),

where h_l−P_l−ε=Σδ_αm_α. Every coefficient in this expression is nonnegative. It gives a uniform degree, factor-count and coefficient bound in Q(g_l,b), and proves h_l∈Q(g_l,b). Substitution of the uniformly bounded-degree b certificates gives common degree in Q(g_l). If only degree of those ball certificates is bounded, no factor coefficient bound for the original module is claimed.

This lemma uses positivity on S* rather than only S_l; without a feasible-set continuity hypothesis a newly feasible component of S* can obstruct its application.

## 4. Proof of the theorem

If no common degree exists, choose a sequence requiring degrees tending to infinity. By bounded coefficients extract g_l→g*, F_l→F*, and by §2 a fixed number k of separated zeros with labeled limits z₁,…,z_k. Choose witnesses λ_{i,l} at every node. Their uniform box bound gives convergent subsequences λ_{i,l}→λ_i. All complementarity, stationarity and (PH) inequalities pass to the limit by continuity of polynomial derivatives and closedness of the PSD cone. No tangent-space projection or rank semicontinuity is needed.

The limiting nodes lie in S* and are exactly the feasible zeros of F*: for every x∈S* choose x_l∈S_l with x_l→x by the Hausdorff assumption; the gap inequality passes to the limit because distance to the finite labeled set is continuous under this convergence. If k=0 the uniform strictly positive lower bound similarly passes to S*, and §3 already gives a contradiction.

For k>0 choose a linear functional ℓ separating the limiting nodes. For all sufficiently large l its evaluations at the moving nodes are distinct. Use the exact Hermite cardinal polynomials B_{i,l} in §3.1 of [A10](uniform-degree-agent10.md), and define s_{j,l}=Σ_i√λ_{ij,l} B_{i,l}(ℓ(X)). These converge coefficientwise, and have prescribed values √λ and zero gradients at every node. For integer K≥K₀ set

    r_{l,K}=F_l−Σ_j g_{j,l}[s_{j,l}(1−c g_{j,l})^K]².

At every node the residual has exact zero value and gradient. Terms with λ=0 have vanishing second jets too (s=0 and ∇s=0); all others have g_j=0 there. Thus the residual Hessian at the node is H_{i,l}+4KcΣ_jλ_{ij,l} a_{ij,l}a_{ij,l}ᵀ≽ηI. The limit r_{*,K} has the same jets and bound. At K₀, positive definiteness gives positivity on punctured ambient neighborhoods of all limiting nodes. On S* the residual increases with K and the removed sum tends uniformly to zero, since (2K+1)t(1−t)^{2K}≤1 for 0≤t≤1 and s_{j,*} are bounded on S*. Choose a single finite K making the residual limit positive on the compact complement of the neighborhoods (where F*>0). Fix this K.

The moving residuals now meet precisely the hypotheses of A10's full-Hessian Gram construction (Lemma C), except that the module generators move. The construction of its continuous polynomial Gram vector and matrix, and both PSD corrections, are independent of the generators: the proof uses only moving nodes, their zero jets and limiting positivity on compact S*. It therefore yields r_{l,K}=p_lᵀG_l p_l with coefficientwise convergent bounded-degree polynomial matrices and G*>0 on S*. The square-root approximation and rank-one diagonal-dominance decomposition of G_l use only the limit on S*, not the modules. Each scalar coefficient has a strictly positive limit there. Apply the moving strict Putinar lemma of §3 to them instead of the fixed-generator version. Multiplying their certificates by polynomial squares and adding the square-root contribution gives a uniformly bounded-degree certificate of r_{l,K} in Q(g_l,b). Add back the explicit damped squares to represent F_l, and substitute the uniform b certificates if needed. This contradicts degrees tending to infinity and proves the theorem.

The compactness argument likewise bounds number and coefficient sizes in the enlarged module: all convergent bounded-degree vectors and square factors used in the proof have bounded coefficients, and the degree bounds for fixed polynomial products add. For n=0 the statement reduces to nonnegative constants.

## 5. C1 is a special case, and the extension is strict

For fixed generators and the source's normalized BHC margin β=1/κ, the selected multipliers have norm ≤C/β and the Lagrangian Hessian norm ≤C'/β. The positive eigenvalues of P=Σλ_j a_j a_jᵀ are ≥β³: the independent selected gradient matrix has smallest singular value ≥β and the selected λ_j≥β. The Hessian is ≥β on ker P. Decompose a unit vector into tangent and normal components u,v. If ||H||≤B, then its quadratic evaluation after adding TP is at least

    β||u||² − 2B||u||||v|| + (Tβ³−B)||v||².

By 2B||u||||v||≤(β/2)||u||²+(2B²/β)||v||², choose Tβ³≥B+2B²/β+β/2. Then (PH) holds with η=β/2. Empty selected set is immediate. The original product gap gives the nearest-distance gap using the source's finite separated count and compactness (split at ρ/2). Thus the theorem subsumes the literal C1; §2 also makes its count and separation redundant under a normalized nearest-distance gap.

The extension permits examples that fail even the existence of an admissible independent BHC set. In dimension three put g₁=x+2y², g₂=x+2z² and g₃=1−x²−y²−z², F₀=x+3(y²+z²)/2. Feasibility implies x≥−2min(y²,z²)≥−(y²+z²), so F₀≥(y²+z²)/2 with unique zero 0. If x<0 then |x|≤y²+z²≤1 and x²≤y²+z²; if x≥0 then x≥x² on the ball. Hence F₀≥||(x,y,z)||²/4 throughout S. At 0, the only active gradients are both e_x; any admissible independent nonempty set is a singleton with multiplier 1. Its Lagrangian Hessian on the yz-plane has diagonal (−1,3) or (3,−1). Empty support cannot represent ∇F₀=e_x. Hence the selected-set BHC fails. But λ₁=λ₂=1/2 gives H=diag(0,1,1) and P=diag(1,0,0), so (PH) holds with T=1,η=1. The certificate F₀=(g₁+g₂)/2+(y²+z²)/2 confirms membership. Normalize by ||F₀||₁=4; then λ and η are divided by 4 and the gap constant becomes 1/16. All hypotheses hold while the original BHC fails.

## 6. Kernel checks and boundaries

[BHCPenalty6.lean](../sims/BHCPenalty6.lean), exact Git blob `c1e90284f4f766449a0b68c77df75bce8337dc18`, compiled locally with Lean 4.36.0-rc2 (b35cb10c). Fourteen named kernel checks, each with only propext, Classical.choice, Quot.sound:
arbitrary-power nonnegativity and antitonicity, the telescoping bound (q+1)t(1−t)^q≤1 and damping monotonicity; weighted normal penalty nonnegativity and zero iff every positive-weight directional derivative vanishes; increase of penalty with T; Taylor local growth and exclusion of nearby distinct zeros. In particular the weighted-kernel theorem does not impose rank assumptions. The analytic compactness, polynomial Taylor formula, Hermite interpolation, square-root approximation and strict Putinar are explicitly separate; this is not a full Lean formalization of the original or extended theorem.

The fixed-generator case has a natural quantitative route using box-bounded damping and the effective strict Putinar bound of Baldi–Mourrain. A quantitative moving-generator theorem would require additional uniform control of the strict positivity constants and is not inferred here. The hypotheses here control actual zeros and a global gap, unlike the nearby-objective local stability theorem of A40, which allows new or vanished zeros. No claim is made that the (PH) condition is necessary for uniform certificates. 
