# Interior density transition windows for arbitrary rooted extensions

Agent 45, 2026-11-30. Candidate theorem extending [the complete fixed-density maximum candidate](all-rooted-extension-limit-agent45.md) to all finite critical windows about an interior density p0. It also supplies the exact multivariate critical drift factors. This is additional research beyond the source's constant-p question, not a separate verified problem count.

## 1. Statement

Use the rooted graph, copy convention, and all notation of the fixed-density theorem. Let p=p_n→p0∈(0,1), U=√(2log n), and assume

    U(p_n-p0) → λ ∈ R.

Take the greedy variance-density levels B_j, prefixes A_j and connected elementary components E=B_(j,a) **at p0**, not at p_n. Hold these finite combinatorial sets fixed throughout the window. In particular a formerly critical subset can become slightly unbalanced at p_n; no assumption of exact balance at p_n is made. Compute the projection constants K(p_n), weights w_T(p_n), and for each fixed E the actual σ_E(p_n)²=Σ_residual w_T(p_n)², c_T(p_n)=w_T(p_n)/σ_E(p_n). Put ℓ=|E| and

    d_E(S;p)=Σ_(T⊆Aprev∪S, T∩S≠∅) c_T(p)²,
    C_E={∅≠S⊊E: d_E(S;p0)=|S|/ℓ}.
    h_E=B((n)_ℓ/g_E),

where g_E is the new-role symmetry group order of the normalized array. It is independent of p, as proved below. Let β_j=√ρ_j(p0). Define a drifted critical intensity

    I_E(λ)=Pr(Σ_(i∈S)(N_i-Nbar) ≤ -(ℓ λ/2) ∂_p d_E(S;p0)
                for every S∈C_E),                               (1)

with independent standard normals N_i on E and block average Nbar. As usual no constraints gives I_E(λ)=1. For all finite λ this is strictly positive, by the strict-cone argument of the fixed-density theorem and scaling a strict solution sufficiently far in its negative directions.

Use exactly the shared-row Poisson exploration of the fixed-density theorem, with its keys defined at p0, each row of intensity I_E(λ)e^(-y)dy, and the same leaf score Σ_E β_j y_E. Denote its finite, nondegenerate continuous maximum by W_λ. Then

    [max X - K(p_n)m^t - K(p_n)m^(t-1/2) Σ_E σ_E(p_n) h_E]
       / [K(p_n)m^(t-1/2)/U]   ⇒ W_λ.                           (2)

The derivative in (1) is completely explicit. Write M_T=Σ_(B⊇T)m_B and z=(1-p)/p, so w_T(p)²=M_T² z^|T|. With c_T evaluated at p0, let

    A=Σ_residual |T| c_T²,
    A_S=Σ_(residual new subset ⊆S) |T| c_T².

Then ∂_p d_E(S;p0)=-(A_S-d_E(S;p0) A)/(p0(1-p0)). In (1) one may use d_E(S;p0)=|S|/ℓ.

This includes every finite drift direction λ, even on the side on which the greedy partition at the exact p_n would split a limiting level. The centering in (2) uses the limiting partition and the exact p_n weights. No claim is made for |U(p_n-p0)|→∞ near a changing partition; that is a different matching problem.

## 2. Stable score identities and symmetries

For any actual event array and actual feature index J, its unnormalized coefficient is of the form M_J θ(p)^|J|, with θ=√((1-p)/p) and a fixed nonnegative integer M_J (the role-specific multiplicity, or zero if absent). All supports are independent of p on (0,1). If two actual normalized arrays agree at p0, then their unnormalized coefficients are proportional by a single positive factor on their common support. Because the exponent |J| is determined by the actual feature itself, cancellation of θ(p0)^|J| gives the same proportionality between their multiplicities, hence between their unnormalized arrays for every p. The normalized arrays consequently agree for every p. Conversely equality at any p implies equality at p0. This also proves that every new-role symmetry group Γ_E is unchanged and that every shared row key identified at p0 remains exactly shared at p_n. In particular the n-dependent directions of distinct event identities are separated in angle in the limit for any fixed finite role-coincidence pattern.

A related partial proportionality fact will be needed in the collision proof. Suppose two scaled coefficient arrays D_a(p)=√ℓ_a c_a(p), D_b(p)=√ℓ_b c_b(p) agree at p0 when restricted to a particular common collection of features. Then on that collection

    D_b(p)=t_a(p) D_a(p),

where t_a(p)>0 is smooth and t_a(p0)=1. This follows by the same feature-cardinality cancellation of the raw coefficients, with the ratio of the two normalization factors restored. In the critical window t_a(p_n)=1+O(1/U).

## 3. Tilted marginal probabilities and the drifted caps

The bounded-difference projection is uniform on a fixed compact interior subinterval of p, so its error remains o_P(n^(t-1/2)/U). For finite feature vectors the centered Bernoulli products have identity covariance for every p; bounds on summands and their tilted moments are uniform on that subinterval. The log mgf expansions, joint moderate-deviation estimate and conditional Gaussian residual limit of the fixed-density proof are consequently uniform for the converging coefficient vectors c(p_n).

For a current elementary component with H_E≥h_E+y/h_E and a critical limiting subset S of size s, its normalized subprojection H_(E,S) has tilted mean

    √d_E(S;p_n) h_E + o(1)
      = √s U + a_S + o(1),
    a_S = lim U(√(ℓ d_E(S;p_n))-√s)
        = ℓ λ ∂_p d_E(S;p0)/(2√s).

Impose the same critical cap H_(E,S)≤√s U-ε, ε=(log n)^(-1/4). The limiting residual on this subprojection is c_S(p0)·G/√d_E(S;p0), with G the standard Gaussian bridge orthogonal to c(p0). Its critical covariances are those of the normalized sums of N_i-Nbar, as in the fixed-density theorem. Thus the cap event becomes

    Σ_(i∈S)(N_i-Nbar) ≤ -√s a_S
                      = -(ℓ λ/2) ∂_p d_E(S;p0),

jointly for all critical S. This gives (1). Each individual cap boundary has zero Gaussian probability. To remove caps from compact actual explorations, the same witness-prefix union bound works: a normalized critical subprojection over a fixed prefix and S has tail O(n^-s/U) at √s U, multiplied by O(n^-|Aprev|) for orthogonal ancestor tails. The strip between √s U and √s U-ε has conditional probability o(1) by continuity of its limiting residual Gaussian, including the finite mean drift a_S. The individual feature caps with current coefficients c(p_n) remove no compact events by the same tilted Chernoff bound. Consequently for disjoint residual feature supports the finite-diagram event probabilities are exactly as in (6) of the fixed-density proof with I_E replaced by I_E(λ).

## 4. Overlap lemma with varying critical densities

Here is the necessary modification; one cannot simply reuse the fixed-density squared-norm inequality with p_n. Deduplicate event identities (Section 2). Order distinct events by witness-parent order and retain the first occurrence of each actual feature. For an event of size ℓ with overlapping new subset S of size s, the lost squared norm of its scaled direction D=√ℓ c(p_n) is at most ℓ d_E(S;p_n). At the limiting p0 this is ≤s, and the pattern is fixed. If any loss is strictly less than s at p0, the retained norm has a fixed strictly positive gap over the distinct vertex count for large n; the individual caps and Chernoff proof are unchanged.

Suppose all loss bounds are equalities at p0. By stable supports, every lost feature set is exactly the full residual subprojection of S for proper critical S, and full overlaps discard every active feature. Write v for the number of distinct actual vertices in the diagram and Ltot=Σ_events ℓ. At p_n put

    Dloss_i = ℓ_i d_i(S_i;p_n)

for each nonempty overlap, with Dloss_i=ℓ_i for full S_i. Let R_n be the retained array and V_n=||R_n||²=Ltot-Σ Dloss_i. Each proper critical discarded term group has upper score √Dloss_i (√s_i U-ε). Each full overlap inequality is redundant and omitted, which subtracts its whole ℓ_i threshold; empty overlaps cost nothing. The retained bound is therefore

    R_n·F ≥ [Ltot-Σ √(Dloss_i s_i)] U
            + ε Σ_(proper S_i) √Dloss_i - O(log log n/U).

At Chernoff parameter U R_n, the leading negative exponent is

    -U² [Ltot-Σ √(Dloss_i s_i)-V_n/2]
      = -U² [v/2 + (1/2) Σ (√Dloss_i-√s_i)²],

since v=Ltot-Σ s_i. Thus even if a limiting critical subset has become slightly supercritical, the possible norm loss is canceled by its exact normalized cap; there is no adverse O(U) term. If any proper overlap occurs, the extra positive retained ε term gives o(n^-v) exactly as before.

Only empty/full overlaps remain, so V_n=v exactly. Let b be the earliest full-overlap distinct event. At p0 the witness-parent incidence observation of the fixed-density theorem applies without change, because it concerns support and labels, not p. Its earlier contributing event groups a have S_a=N_a∩N_b and satisfy ||R_0 restricted to supp D_b||²≤ℓ_b and R_0·D_b(p0)≤ℓ_b. If strict, the extra b-tail gives a stable strict Chernoff improvement. Otherwise equality at p0 forces R_0|supp=D_b(p0), every group the complete critical subprojection of S_a in a, with squared norm |S_a| at p0. In particular the arrays on each such group remain proportional at p_n by Section 2. Write D_b(p_n) on group a as t_a(p_n)D_a(p_n), with t_a>0 smooth.

If any S_a is proper in a, its group score under b's coefficients is at most

    t_a √Dloss_a (√|S_a| U-ε),

where now Dloss_a=ℓ_a d_a(S_a;p_n) is the subset squared norm at p_n. For full S_a, the compact upper bound is t_a |S_a|U+O(log log n/U), which has the same leading form with Dloss_a=|S_a|. The b-group squared norms are t_a² Dloss_a and sum to ℓ_b, while Σ |S_a|=ℓ_b. Cauchy–Schwarz gives

    Σ_a t_a √(Dloss_a |S_a|) ≤ ℓ_b.

Therefore any proper group again forces b's total score below ℓ_b U by cε-O(log log n/U), contradicting its compact lower bound. The change of proportionality factors does not spoil the equality-case contradiction.

If all S_a are full and there is more than one, the earliest such a gives a proper critical subset S_a of b at p0, and its b-subprojection remains proportional to a's full score for every p_n. After normalizing that subprojection, it is exactly H_a; hence b's cap forces H_a≤√|S_a|U-ε while a's compact lower bound is √|S_a|U-O(log log n/U). Contradiction. If just one a, equality at p0 gives identical normalized event arrays and they remain identical at p_n, so this is a deduplicated point, not an accidental overlap.

This proves the full overlap lemma uniformly in the finite critical window, including arbitrary missing interactions, equal-density components and partial permutation symmetries.

## 5. Transcript convergence, truncation and limit

The compact transcript proof now uses the same normalized identities, symmetry factors and witness incidence as at p0. Finite collision-free diagrams have probability products with I_E(λ), and accidental diagrams have vanishing contribution by Section 4. The fixed-r extra-point factorial sums for each finite transcript H consequently converge to P_H(λ)Λ_H(λ)^r/r!, exactly as in Section 5 of the fixed-density proof, with these substituted intensities. Bonferroni gives the probability P_H(λ)e^-Λ_H(λ)/|Aut H| of each finite transcript, matching the shared-row exploration. All intensities are positive and finite, and the limiting compact procedure is finite almost surely.

For truncation, let b_(E,n)=U σ_E(p_n)/h_E. It tends to β_j(p0) for every component of the fixed limiting B_j. The gaps between different limiting β_j are strictly positive. The one-path orthogonal moderate-deviation bin bounds are uniform in p_n and coefficients; supports of distinct elementary components along a single path remain disjoint. The equal-density component-cap summation argument of Section 6 of the fixed-density proof requires only b_(E,n)→β_j and the strictly decreasing limiting gaps between different levels; it does not require exact equality of the component scales at finite n. It therefore applies verbatim. The same truncation applies to the limiting shared-row exploration with I_E(λ). The nondegeneracy and continuity proof is unchanged because each intensity remains strictly positive. Combining these results with the uniform projection proves (2).

## 6. Consequences and checks

- If a limiting connected balanced block has just one proper critical subset S, its intensity is a one-dimensional normal CDF, since Σ_(i∈S)(N_i-Nbar) has variance s(1-s/ℓ). Formula (1) gives I_E(λ)=Φ(-ℓ λ d'_E(S)/(2√[s(1-s/ℓ)])).
- For Fig. 2, q(p)=2√p and p0=1/4; (q-1)U→2λ. The sole critical subset has ℓ=2, s=1 and d(p)=q²/(1+q²)=4p/(1+4p), d'(p0)=1. Thus I(λ)=Φ(-√2 λ)=Φ(-(2λ)/√2), exactly the previously derived two-root transition law.
- For several critical sets the factor is a finite-dimensional multivariate Gaussian probability with explicit correlated drift, not a product of marginal CDFs. The lattice of critical subsets is taken at p0.
- If all limiting elementary blocks are strictly balanced internally, every I_E(λ)=1 and the fixed-density limiting distribution is stable throughout this window after exact recentering.
- If the limiting hierarchy is a simple fully interacting asymmetric cascade, replace each I_j by I_j(λ) in the recursive Gamma constants C_j of the cascade theorem. More generally the shared-row exploration gives the law without closed CDF.

Status: analytic candidate extension, not independently reviewed. The fixed-density theorem remains the main candidate solution of the original question; this window result should be reviewed after or together with the fixed-density collision and transcript arguments. No Lean formalization or novelty certification. The proof relies on rooted-graph multiplicity weights' common θ(p)^|T| structure; arbitrary unrelated smooth feature-array perturbations can break exact score symmetries and require an additional near-identical-row analysis.
