# Sharp virtual-alphabet Jack positivity and improved real last-dimension region

Agent24, 2026-12-04. New author-level companion to the internally verified separated-rate project 2; independent review and external priority pending. The theorem below gives an exact positivity criterion for the entire shifted Jack coefficient series, not merely a sufficient estimate. Its consequence for the actual matrix cutoff is a sufficient region (not claimed necessary).

## 1. Main theorem

Let d≥2, θ=1/2 (Jack parameter α=2), C=(C_1,...,C_d) with C_i>h≥0. Write

    G_C(X)=Π_{j=1}^d det(I-C_j X)^(-1/2).

All Jack coefficients of the formal symmetric series

    F_{C,h}(X)=det(I-h X) G_C(X)

in d variables are nonnegative if and only if

    h Σ_{j=1}^d 1/(C_j-h) ≤ 1.                                  (1)

In particular if C_j≥δ>0 and h=τδ, then τ≤1/(d+1) suffices for every C; it is the sharp uniform constant for this coefficient-positivity assertion, attained for C=δ I, λ=(1^d). This improves the Critic's sufficient bound τ≤1/(2d), while retaining an adaptive dependence on all C_j. We do not assert that this sharp Jack-series threshold is the sharp lift threshold.

## 2. Classical identities, normalizations and virtual translation

Use monic Jack polynomials P_λ(X) at θ=1/2, stable under appending zero variables. Let Φ_λ(X)=P_λ(X)/P_λ(1^d) for partitions of length ≤d. Put b_λ=Π_{s∈λ}(a(s)+θ(l(s)+1))/(a(s)+1+θl(s))>0, where a,l are arm and leg lengths. The Jack Cauchy identity

    exp(θ Σ_{k≥1} p_k(X)p_k(C)/k) = Σ_λ b_λ P_λ(X)P_λ(C)

holds formally, with terms of length>d vanishing in d X-variables. Apply the power-sum specialization p_k(C)↦Σ C_j^k−2h^k, denoted ε. It multiplies the generating series by det(I-hX). Therefore the sign of the coefficient at λ is the sign of ε(Φ_λ).

For a formal number of variables N, define the degree-lowering derivation

    D_N = Σ_{k≥1} k p_{k-1} ∂/∂p_k,       p_0=N.

The finite exponential e^(h D_N) sends p_k to Σ_{j=0}^k binom(k,j) h^(k-j)p_j (solve the derivation equation, or apply the finite Taylor formula). Let D=C-hI, positive definite with eigenvalues C_j-h, and set N=d−2. Evaluation of that expression at the ordinary d eigenvalues of D yields Σ C_j^k−2h^k exactly, since the constant term uses N rather than d. Thus

    ε(Φ_λ) = [e^(h D_(d-2)) Φ_λ](D).                              (2)

The crucial feature is the virtual number d−2, not the actual d. Classical Jack translation and one-box generalized binomial formulas give the following exact lowering rule. Pad λ to d rows, set ℓ_i=λ_i+θ(d-i), and for a removable box in row i set

    w_i(λ)=Π_{j≠i}(ℓ_i-ℓ_j-θ)/(ℓ_i-ℓ_j),
    B_i(λ)=ℓ_i w_i(λ).

Then for the fixed Φ normalization in d variables,

    D_N Φ_λ = Σ_{i removable} B_i(λ)
                 (ℓ_i+θ-1+θ(N-d))/(ℓ_i+θ-1) Φ_(λ-e_i).          (3)

For completeness, for each integer n≥d, actual translation of the normalized P_λ/P_λ(1^n) has linear coefficient B_i, independent of n (Lassalle's one-box binomial coefficient). Re-normalization to Φ_λ multiplies by P_λ(1^n)P_(λ-e_i)(1^d)/(P_λ(1^d)P_(λ-e_i)(1^n)). The Jack principal specialization hook formula cancels all hook denominators in this ratio and all content factors except the removed box, leaving exactly the quotient in (3). Both sides are polynomial (indeed affine) in n, so equality for every n≥d establishes the formal D_N identity. No division by a vanishing virtual specialization is used.

Classical references: Macdonald, Symmetric Functions and Hall Polynomials, Ch. VI §10 (Cauchy, specialization and vertical Pieri); Okounkov–Olshanski, *Shifted Jack polynomials, binomial formula, and applications*, arXiv:q-alg/9608020, generalized binomial formula; Desrosiers–Hallnäs, SIGMA 8 (2012) 049, Prop. B.3 and (B.5), explicit one-box coefficient (length padded to d by telescoping the zero rows). The same explicit formula appears in (5.20) of *Multiplicity Free Actions, Birth and Death Processes on Partitions, and Biane’s Quantum Ornstein–Uhlenbeck Semigroups*, DOI 10.1007/s00041-026-10274-y.

## 3. Sign structure and a path-pairing bound

At N=d−2, θ=1/2, the factor in (3) is (ℓ_i−3/2)/(ℓ_i−1/2). Each removable row has ℓ_i≥1. Hence all nonzero step coefficients are positive except for removal of the final cell in bottom row d (λ_d=1), which has negative coefficient −B_d(λ). Removal of the final cell in row d−1 has zero coefficient. Consequently:
- If length λ<d, all translation coefficients in (2) are nonnegative.
- If length λ=d, a nonzero path of removals stays of length d until it removes the bottom last cell, after which it stays of length d−1. Paths ending at length d have positive weight; paths ending at length d−1 have negative weight; no other nonzero paths occur.

Write c_(λμ) for the coefficient of Φ_μ in e^(D_N)Φ_λ. For μ⊂λ of length d−1 and λ of length d, put ν=μ+e_d. We prove

    |c_(λμ)| ≤ B_d(ν) c_(λν).                                    (4)

Every nonzero path from λ to μ has a unique negative step removing the bottom last cell. Erase that step. The remaining path reaches ν; it is valid because all upper final rows have at least one cell and so retaining the extra bottom cell never spoils the partition property. All its steps have strictly positive weight. A path from λ to ν of length k=|λ|−|ν| has at most k+1 inverse insertions of the negative step.

Compare the absolute products of step coefficients for a path and its erased version. Just before the deleted step, the upper shifted coordinates are L_i, i<d, and at final ν they are ℓ_i=μ_i+θ(d-i)>1, with L_i≥ℓ_i. The negative step's magnitude is

    B_d=Π_{i<d}(L_i−1/2)/(L_i−1).

After this step only upper rows are lowered. For any subsequent upper-row removal whose current coordinate is x, its coefficient in the original path (bottom row empty) divided by that in the erased path (bottom row length one) is

    [(x−1/2)/x] / [(x−3/2)/(x−1)] = f(x)/f(x−1),
    f(x)=(x−1/2)/x.

All other factors in (3) are identical, including the virtual linear factor. The denominators are positive because an upper removal cannot reduce its row below the positive final μ_i. As each row coordinate decreases in unit steps, these ratios telescope to Π f(L_i)/f(ℓ_i), regardless of the order of steps. Including the removed coefficient gives ratio

    Π_{i<d} [(L_i−1/2)^2/(L_i(L_i−1))] [ℓ_i/(ℓ_i−1/2)].

The first factor equals 1+1/(4 L_i(L_i−1)), decreasing for L_i>1. Replace L_i by ℓ_i to bound the ratio by

    Π_{i<d}(ℓ_i−1/2)/(ℓ_i−1) = B_d(ν).

The Taylor coefficient of each length-k path is its product divided by k!. Since each erased path has at most k+1 preimages of length k+1, the ratio of factorials cancels this factor. Summing proves (4), including k=0. This estimate controls every degree and every partition; no asymptotic or finite check is needed.

## 4. Sharp comparison via a single Pieri term

For ν=μ+e_d as above and any positive definite D,

    tr(D^-1) Φ_ν(D) ≥ B_d(ν) Φ_μ(D).                            (5)

Indeed let ρ=ν−(1^d). Jack determinant factorization gives Φ_ν=det(D) Φ_ρ. Differentiate under ordinary common translation, using D_d, to obtain

    D_d Φ_ν = e_(d-1)(D) Φ_ρ(D) + det(D) D_d Φ_ρ.

The second summand only contains full-length partitions, by the determinant factorization. The left has coefficient B_d(ν) at Φ_μ by (3). The first summand has only nonnegative Jack coefficients by the vertical-strip Pieri rule. Thus it contains that term and all other terms nonnegative. Evaluating at D>0 preserves this inequality (spherical Jack polynomials are nonnegative there). The first summand equals tr(D^-1) Φ_ν, proving (5).

Now each negative length-(d−1) term in (2) pairs injectively with its positive full-length ν term. With k=|λ|−|ν|, the paired sum is at least

    c_(λν) h^k [Φ_ν(D) − h B_d(ν) Φ_μ(D)]
      ≥ c_(λν) h^k Φ_ν(D) [1−h tr(D^-1)].

This is nonnegative under (1). Unpaired terms are positive or zero. Hence every ε(Φ_λ)≥0, proving sufficiency.

Necessity comes from λ=(1^d), Φ_λ=e_d. The elementary translation identity D_N e_k=(N−k+1)e_(k−1) is polynomial in N and follows by differentiating elementary functions at actual integer dimension. At N=d−2 one has D_N e_d=−e_(d−1) and D_N²e_d=0. Therefore

    ε(e_d)=det(D)−h e_(d−1)(D)=det(D)[1−h tr(D^-1)].

It is negative exactly when (1) fails. This establishes the exact iff criterion. For C≥δI and h=τδ, h tr(D^-1)≤dτ/(1−τ); equality holds for all C_j=δ. The sharp uniform threshold is τ=1/(d+1). The theorem only assumes C_j>h, which is automatic in the application below.

## 5. Real separated-rate lift consequence

Take m≥0 real slow exponential stages (with repetitions), rates a_i≤b, and genuine fast density A e^(-b x)+B e^(-c x), 0<b<c, A,B>0, A/b+B/c=1. Put d=2m+2, τ=B/(A+B), δ=c−b, h=τδ, z=c−h=(Ac+Bb)/(A+B). The scalar LT is a positive constant times

    Π_i (s+a_i)^(-1) · (s+b)^(-1) · (1−h/(s+c)).

With T=cI+S and X=T^-1, its product on d eigenvalues equals a positive constant times

    det(T)^(-d/2) F_(C,h)(X),

where the d entries of C are c−a_i twice each, and c−b twice. They lie in (0,c), and C_i≥δ>h. Criterion (1) becomes

    2(c−z)[ Σ_i 1/(z−a_i) + 1/(z−b) ] ≤ 1.                      (6)

When (6) holds the full Jack series is positive. Each term inverts by the positive spherical gamma integral at shape d/2>(d−1)/2; the series converges at X=c^-1 I (C_i<c, h<c), and the LT at S=0 is one. Tonelli and radial continuity justify normalization on the boundary. This constructs a size-d PSD real lift, including closed gaps and repeated slow rates. The proved real rigidity upper bound excludes >d for a genuine two-exponential mixture: it has an actual simple zero of its rational scalar LT, whereas a product of one/two gamma-half factors has no zero. Thus D_R=d under (6).

In particular τ≤1/(d+1) is a new uniform upper-endpoint region (previous Critic bound 1/(2d)). For separated slower a_i, (6) may substantially improve this: when all a_i approach rates much smaller than b relative to δ, their reciprocal contributions decrease and the admissible τ increases toward the two-minimal-coordinate limit 1/3. This is a sufficient region for the actual cutoff, not an assertion that failure of (6) forbids a lift. For instance the pure mixture actual threshold η*=2.086015... corresponds to τ≈0.676, whereas (6) only ensures τ≤1/3. The sharp coefficient-positivity theorem is distinct from the full density positivity question.

## 6. Reproduction and next frontier

[Exact Python diagnostic](../sims/virtual-jack-positivity-agent24.py) uses rational arithmetic, the direct Cauchy/vertical Pieri coefficient with ordinary horizontal Jack branching, and independently the formal translation recurrence. Local PASS: 730 partitions (d=2..6, degrees ≤12), 2038 negative-path pair inequalities, 179 direct coefficient comparisons, 20 column evaluations, and sharp boundary/strict negative column checks. These are diagnostics, not premises of the all-degree path proof. The checker uses only Python standard library.

The new theorem does not increment the original count. It improves the explicit real region and isolates the difference between sharp shifted-series positivity and sharp PSD liftability. The next target is exploiting other expansion centers or the exact signed density to close that gap; the current coefficient criterion is not a finite-time positive decision for arbitrary mixtures. Classical formulas credited above; independent proof and scoped novelty review of the new path inequality remain pending.
