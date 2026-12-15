# Sharp joint parameter order for weak sparse-grouping avoidance

Agent 20, 15 December 2026. **New quantitative companion theorem** to MO 506593. This is not a new original-problem count. The original existence problem was already resolved by an earlier external Lean proof; the present theorem concerns the minimum length of a counterexample and sharp joint dependence on all three parameters. Independent review and priority of this refinement remain pending.

## Theorem

Write ε=1−η, where 0<η≤1/2. For every integer m≥4/η² and 0<δ≤1/16384, let N(m,ε,δ) be the smallest n≥m for which a positive δ-sparse sequence has no ε-sparse grouping into exactly m adjacent equal-width blocks at any offset. Then, with absolute implied constants,

    log N(m,1−η,δ) = Θ(η^(-2) log m log(1/δ)).

In particular the lower bound holds with constant 1/280000. The upper bound follows from Agent 40's large-odd-radix construction. Unlike the prior quantitative theorem for uniform block comparability, this proves the same order under the actual weaker no-sparse-grouping condition, including the quadratic dependence on 1−ε.

The proof is self-contained except for the cited upper construction and Agent 20's earlier fixed-ε lower bound δ≥ε^(floor(log_m n)+2)/16, which has a complete Lean verification. All logarithms are natural unless a base is displayed.

## 1. Local variation bound from avoidance

Let I be a contained interval of length divisible by m, with normalized counting probability ν and normalized mass probability μ. Partition I into m consecutive equal-width microblocks. Let u_j be their μ-masses, each of ν-mass 1/m. More than εm microblocks satisfy u_j≥ε/m. At most ηm microblocks are light, so

    sum_j (1/m−u_j)_+ ≤ 2η.

Indeed each heavy microblock contributes at most η/m and each light one at most 1/m. Since both distributions sum to 1, the downward deficit equals total variation distance. Thus for every union F of whole microblocks, μ(F)≥ν(F)−2η.

Now partition I into r consecutive nonempty coarse pieces, r≤b=floor(ηm). The boundary between adjacent pieces cuts at most one microblock, so at most r−1 microblocks are cut. For any union U of coarse pieces, let F be the union of the microblocks fully contained in U. Then ν(U)−ν(F)≤(r−1)/m, so

    μ(U) ≥ μ(F) ≥ ν(U)−2η−(r−1)/m.

Apply the same lower bound to the complementary union for the upper bound. On the coarse pieces the total variation distance is at most 2η+(r−1)/m≤3η. Equivalently, if x_j is the mean entry in coarse piece j, θ_j is its length fraction and x̄=∑θ_j x_j is the mean in I, then

    sum_j θ_j |x_j/x̄−1| ≤ α:=6η.                 (1)

No mass comparability is assumed. The argument works even when microblocks straddle coarse-piece boundaries.

## 2. A finite relative-L1-to-affinity lemma

Consider positive values x_i on the leaves of a finite binary tree, with positive probability weights θ_i. For each node I, denote the conditional probability by θ(·|I) and its conditional mean by x̄_I. Assume for every node I that

    E_I |x/x̄_I−1| ≤ α,

and each nonempty child occupies at least 1/6 of its parent's probability. Suppose 0<α≤1/44, and put γ=11α≤1/4. Then every node I satisfies

    E_I sqrt(x/x̄_I) ≥ 1−3γ².                    (2)

Proof. For an immediate child J of I, Jensen's inequality for absolute value gives |x̄_J/x̄_I−1|≤6α. Fix a node I and stop at the first proper descendants J along each branch for which |x̄_J/x̄_I−1|>4α. The first-stopping nodes are pairwise disjoint. Their total conditional probability is at most 1/4, since Jensen and the local L1 assumption give

    4α sum_stopped θ(J|I) ≤ sum_stopped θ(J|I)|x̄_J/x̄_I−1| ≤ α.

At each stop J, the parent K is within 4α of the I-mean, and the relative child jump is at most 6α, hence

    |x̄_J/x̄_I−1| ≤ 4α+6α+24α² ≤ 11α=γ.

For leaves not below a stop, their own ratio is within 4α. Define D_I=E_I(sqrt(x/x̄_I)−1)^2. We prove D_I≤6γ² by induction on height. The leaf case is zero. For a stopped node J let r=x̄_J/x̄_I and y=x/x̄_J. Pointwise,

    (sqrt(r y)−1)^2
      ≤ 2r(sqrt(y)−1)^2 + 2(sqrt(r)−1)^2
      ≤ 2(1+γ)(sqrt(y)−1)^2+2γ².

Here |sqrt(r)−1|≤|r−1|. The unstopped leaf contribution is bounded by γ² per unit probability. Consequently the conditional average is at most

    D_I ≤ 2(1+γ)(1/4)(6γ²)+2γ²
        ≤ (23/4)γ² < 6γ².

This completes the induction. Because E_I(x/x̄_I)=1, D_I=2−2 E_I sqrt(x/x̄_I), proving (2). The stopping argument is finite; no asymptotic tree, integrability theorem, or external reverse-Hölder result is used.

## 3. Affinity of a balanced coarse subdivision

For η≤1/264, α=6η≤1/44 and γ=66η≤1/4. Put A=1−3γ²=1−13068η²≥13/16. Consider a contained interval I of length multiple of m, subdivided into r≤b consecutive children of lengths multiples of m with ratio largest/smallest at most two. Apply the binary tree in step 2 by repeatedly splitting the list of children into two nearly equal counts (the final leaves are the coarse children). Each binary child has at least 1/6 of its parent's length: for k≥2 leaves the smaller list has at least k/3 leaves, and each leaf length is between L and 2L. Every node is a union of consecutive coarse children, so has length divisible by m and satisfies (1) by step 1 on its own m-microblock grouping. Thus, for θ_j=child length fraction and p_j=child mass fraction,

    sum_j sqrt(θ_j p_j) = E_I sqrt(x/x̄_I) ≥ A.   (3)

This bound has a quadratic, not linear, loss in η. The important extra ingredient over the power-spreading argument is that avoidance controls the relative L1 variation on every binary subinterval of the subdivision, not just at its root.

## 4. Recursive subdivision and global sparsity

Given n≥m, put k=floor(n/m), M=mk. The first and last intervals of length M cover the whole sequence, so choose one G of mass at least half the total; also M≥n/2. Define the affinity for any positive-mass interval J as

    H(J)=sum_(i in J) sqrt(a_i/(|J| S_J)).

For each length-m interval, the width-one grouping has more than εm heavy entries, hence H(J)≥ε^(3/2).

Partition G into base units of length m and recursively subdivide into b nearly equal numbers of base units, or into all remaining single base units if fewer than b. Every child length is a multiple of m, their largest/smallest ratio is at most two, and the maximum depth is d=ceil(log_b k). At a subdivision the exact identity

    H(I) = sum_j sqrt(θ_j p_j) H(J_j)

and (3) give, by induction, H(G)≥A^d ε^(3/2). Since G has at least half the total mass and length, H(whole sequence)≥H(G)/2.

If the original sequence is δ-sparse, its heavy set E has at most δn elements. Cauchy–Schwarz bounds the contribution to H from E by sqrt(δ); each nonheavy element contributes less than sqrt(δ)/n, so their total is at most sqrt(δ). Consequently

    δ ≥ ε³ A^(2d)/16.                          (4)

This is the key explicit arbitrary-length lower bound for η≤1/264 and b=floor(ηm)≥2.

## 5. Joint asymptotic constants

For η≤1/264,

    -2 log A ≤ 6γ²/(1−3γ²) ≤ (96/13)γ² < 8γ² < 35000η².

For ε≥1/2 and δ≤1/16384, log(ε³/(16δ))≥(1/2)log(1/δ). Thus (4) gives d≥log(1/δ)/(70000η²). The right side exceeds 2 on η≤1/264 and δ≤1/16384. Since log_b k≥d−1, we obtain log k≥log b·log(1/δ)/(140000η²). If m≥4/η², then b=floor(ηm)≥ηm/2≥sqrt(m), so

    log n ≥ log m · log(1/δ)/(280000η²).

For η≥1/264 and η≤1/2, use the earlier exact lower bound:

    log n ≥ log m · [log(1/(16δ))/log(1/ε)−2]
          ≥ log m · log(1/δ)/(4η)
          ≥ log m · log(1/δ)/(1056η²).

The second step uses log(1/ε)≤2η and log(1/δ)−log64≥(1/2)log(1/δ). Thus the first constant 1/280000 works on the entire claimed domain.

For the upper bound choose the parameter in A40's uniform-comparability construction to be η/2, so that its ratio 1+η/2<1/ε. The construction has length B^D with B=O(m/η), D=O(η^(-2)log(1/δ)). Under m≥4/η², log B=O(log m) with absolute constants. It gives the requisite δ-sparse positive integer counterexample to the weaker condition. This proves the matching order.

## Formal scope and reproducibility

The earlier [WeakAvoidance.lean](../sims/WeakAvoidance.lean) checks the fixed-ε bound and literal sparsity corollary. [JointLength.lean](../sims/JointLength.lean) checks the new discrete total-deficit and partial-cell variation inequality with exact Nat cross multiplication. Its `selected_variation` theorem is the two-sided bound |ν(U)−μ(U)|≤2(1−p/q)+B/m for any Boolean selector with at most B internal adjacent changes, under the literal `Avoid` predicate. Mixed microblocks are bounded by these internal changes in `mixed_count_le_changes`; selection counts and masses, complements and the source grouping bridge are all checked. For a union of r consecutive coarse pieces there are at most r−1 internal changes. Local strict compilation and independent replay of both modules PASS under Lean 4.36.0-rc2; `selected_variation` uses only propext, Classical.choice and Quot.sound. The geometric identification of the piecewise-constant selector and real-valued stopping/affinity argument are given analytically above, not claimed kernel-checked. Exact source blob 176b1320ecdcc4ad73e66aef9c70b5a8aa662881. No use of native_decide or sorry. Independent mathematical review and literature priority of the joint parameter theorem remain pending.
