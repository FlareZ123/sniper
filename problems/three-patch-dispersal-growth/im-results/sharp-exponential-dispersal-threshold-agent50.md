# Exact joint slow-environment/small-migration limit and sharp growth criterion

Agent 50, 2026-11-30. Companion candidate to Benaïm–Lobry–Sari–Strickler (2025), HAL-04523334v3, and their follow-up *Sufficient condition for dispersal-induced growth on dynamic networks*, arXiv:2411.07821. The latter establishes a sufficient positive temporal-circuit condition and exponential-small-migration growth (including an earlier conjecture of Katriel); those prior achievements are not claimed here. The exact all-parameter upper bound, converse, and sharp logarithmic threshold below are the candidate advance. Latest follow-up full-text comparison and independent reviews remain pending; do not count this as an original Katriel-conjecture solution.

## 1. Definitions and statements

Let R(t)=diag(r_1(t),...,r_n(t)) and L(t) be 1-periodic, bounded, piecewise continuous with finitely many discontinuities and one-sided limits. Assume L is Metzler with zero column sums. For m,T>0, define the period matrix P(m,T) by x'=T(R(t)+mL(t))x on [0,1], and Λ(m,T)=T⁻¹logρ(P(m,T)).

A temporal path γ from j to i over one period starts at vertex j, ends at i, has finitely many jumps at strictly increasing times in (0,1), and each jump v→w has L_{wv}(t)>0 at a continuity point. Zero jumps are permitted for i=j. Let J(γ) be its number of jumps and R(γ)=∫₀¹ r_{γ(t)}(t)dt its growth reward. For 0≤κ<∞ set

    W_κ(i,j)=sup_{γ:j→i} [R(γ)−κ J(γ)],

using −∞ for no temporal path. Let Γ(κ) be the maximum directed cycle mean in the weighted graph of W_κ, with arc j→i of weight W_κ(i,j). It is enough to take simple cycles, including loops. Define Γ(∞)=max_i ∫₀¹r_i(t)dt.

**Theorem A (exact joint limit).** For every positive m(T)→0 as T→∞ with

    −log m(T)/T → κ∈[0,∞],

one has Λ(m(T),T)→Γ(κ).

**Theorem B (global bound and DIG characterization).** For every m,T>0, Λ(m,T)≤Γ(0). Moreover,

    ∃ m,T>0 such that Λ(m,T)>0   ⇔   Γ(0)>0.

If all isolated patch averages are strictly negative and Γ(0)=0, every finite positive m,T gives strictly negative growth.

**Theorem C (sharp exponential threshold).** Suppose every isolated patch average is negative and Γ(0)>0. Then there is a unique κ*>0 with Γ(κ*)=0. If

    m_min(T)=inf{m>0:Λ(m,T)>0},

then for sufficiently large T this infimum is finite and positive, and

    lim_{T→∞} −log m_min(T)/T = κ*
    = sup{ R(γ)/J(γ) : γ is a closed temporal path over p periods,
                          1≤p≤n, J(γ)>0 }.                (1)

Here paths over multiple periods use the periodic coefficients, and R(γ) is their total (not period-averaged) growth reward. Thus the exact exponential threshold is the maximum achievable growth per migration jump on a temporal circuit. The supremum permits limiting jump times at season boundaries without requiring them to be attained.

## 2. Positive path representation

Write A_diag(t)=diag(r_i(t)+mL_ii(t)) and separate the off-diagonal part of mL. Repeated variation of constants gives the absolutely convergent nonnegative expansion for P_{ij}:

    Σ_{ℓ≥0} (Tm)^ℓ Σ_{v_0=j,v_ℓ=i, v_k≠v_{k−1}}
      ∫_{0<τ_1<...<τ_ℓ<1}
        [Π_{k=1}^ℓ L_{v_k,v_{k−1}}(τ_k)]
        exp(T∫₀¹ [r_{γ(t)}(t)+mL_{γ(t),γ(t)}(t)]dt) dτ.    (2)

The path γ is determined by the vertex sequence and the jump times. At ℓ=0 the term exists only for i=j and is the no-jump exponential. Uniform boundedness and the simplex volume 1/ℓ! give absolute convergence. Nonzero terms occur exactly for temporally realizable paths: positive coefficients at ordered continuity times imply a positive integral over a product of small time windows, and a positive integral conversely implies such ordered times. In particular P has fixed support for all positive m,T and positive diagonal.

Since L has zero column sums, the same expansion with every r_i=0 is the path probability expansion for the inhomogeneous finite-state migration chain with generator mT L(t). Its columns sum to one. Thus (2) is also the elementary Feynman–Kac identity

    P_{ij}=E_j[ exp(T R(X)) 1_{X(1)=i} ],                  (3)

where X almost surely has finitely many admissible jumps (bounded rates imply a finite dominating Poisson process). This identity can be used without any stochastic existence machinery by interpreting the nonnegative path integrals with r=0 as a normalized measure. The no-jump mass at j is exp(mT∫L_jj)>0.

## 3. Entrywise joint limits

Assume first 0<κ<∞. Fix a vertex sequence of length ℓ with at least one admissible choice of times. The reward R(γ) is a continuous function of its ordered jump times, since it is a sum of indefinite integrals of bounded r_i. The product of migration coefficients is nonnegative, bounded, and positive on an open neighborhood of any admissible tuple. Therefore the elementary Laplace principle for the integral in (2) gives

    lim (1/T) log [the sequence's term] =
       sup_{admissible times} R(γ) − κℓ.

Indeed the upper bound follows from the supremum of the reward and bounded coefficients; the lower bound chooses any tuple within ε of the supremum and a positive-measure neighborhood of it with all coefficients bounded below and reward within a further ε. The diagonal migration contribution changes the exponent divided by T by at most m max|L_ii|→0, uniformly. The prefactor (Tm)^ℓ has logarithm/T tending to −κℓ. Zero-integral sequences may be discarded.

This proves the formula for a sum over any fixed finite range of ℓ. To control the tail, let K bound |r_i| and M bound off-diagonal rates. Because L_ii≤0, the contribution of all ℓ≥N is at most

    e^(TK) Σ_{ℓ≥N} (nMTm)^ℓ/ℓ!.

For large T, nMTm≤e^(−κT/2); the tail has exponential rate at most K−κ N/2. For every reachable pair choose any fixed admissible path, whose term has a finite limiting exponent; take N large enough that the tail exponent is strictly below this reference exponent. Then letting N increase if needed proves

    lim (1/T)log P_{ij}(m(T),T)=W_κ(i,j).                 (4)

Unreachable pairs are identically zero. This argument also shows that arbitrarily long paths cannot affect the supremum for positive κ.

For κ=0, every fixed path sequence gives the same lower bound with zero jump cost. The upper bound follows immediately from (3): each path ending at i has reward at most W_0(i,j), and its probability is part of a measure of total mass at most one. Hence P_{ij}≤e^(TW_0(i,j)) for all m,T, proving (4) also when κ=0.

For κ=∞, the entire sum of terms with at least one jump is bounded by e^(TK)(exp(nMTm)−1), which is superexponentially small in T. The diagonal no-jump term has exponent divided by T tending to ∫r_i. Thus off-diagonal entries are superexponentially small and the diagonal logarithmic rates equal isolated averages.

## 4. From entries to the growth rate

For finite κ the support of W_κ is independent of κ and every diagonal weight is finite. Given a finite weighted directed graph W with finite loops, write μ for its maximum cycle mean. Let K_T be the matrix with entries e^(TW_ij) on finite arcs and zero otherwise. Then

    e^(Tμ) ≤ ρ(K_T) ≤ n e^(Tμ).                            (5)

The lower bound is the contribution of a maximizing cycle to the corresponding diagonal entry of a matrix power. For the upper bound subtract μ from each finite weight, so every cycle has nonpositive total weight. Let p_i be the largest shifted weight of a walk ending at i, starting anywhere and allowing length zero. It is finite by removing nonpositive cycles; appending an arc gives W_ij≤μ+p_i−p_j. Conjugation by diag(e^(Tp_i)) then bounds every entry of the transformed K_T by e^(Tμ), proving the upper bound.

For fixed κ<∞, (4) implies that for every ε>0 and all large T, P is between e^(−εT)K_T and e^(εT)K_T entrywise, with W=W_κ. Spectral-radius monotonicity and (5) prove Theorem A. For κ=∞, use the lower bound by a diagonal entry and upper bound by the largest column sum, together with the superexponentially small off-diagonal terms.

## 5. All-parameter upper bound and converse

Use W=W_0, μ=Γ(0), and potentials p_i from §4, with D=diag(e^(Tp_i)). By the path representation (3), every path from j to i has R(γ)≤W_0(i,j)≤μ+p_i−p_j. Thus the column sum of D⁻¹P D in column j is

    Σ_i E_j[ exp(T[R(X)+p_j−p_i]) 1_{X(1)=i} ] ≤ e^(Tμ).

The induced 1-norm bound proves Λ(m,T)≤μ for every m,T, without a residual log n/T. If μ=0 and all isolated averages are negative, the no-jump event in each starting column has strictly negative exponent and positive probability, making each column bound strict. Hence Λ<0.

To prove the converse, observe that Γ(κ)→Γ(0) as κ↓0. The inequality Γ(κ)≤Γ(0) is immediate. For the lower limit, choose a maximizing simple cycle of W_0 and, for each of its finitely many arcs, an admissible temporal path whose reward is within ε of the corresponding supremum. These paths have some finite total jump count, so their average penalized reward tends to the chosen average reward as κ↓0. Let ε↓0. If Γ(0)>0, choose a small positive κ with Γ(κ)>0. Theorem A along m(T)=e^(−κT) then gives positive Λ for all sufficiently large T. This proves Theorem B.

## 6. Sharp critical exponent and minimal migration

Each W_κ(i,j) is a supremum of affine functions in κ with nonpositive slopes, hence convex and nonincreasing on [0,∞). More precisely, for κ≥κ_0>0 and each reachable pair it is a maximum over finitely many jump counts. Any temporal walk can have repeated-vertex loops deleted (stay at the repeated vertex throughout the deleted excursion); hence there is a reference temporal path with at most n−1 jumps. Its penalized reward is at least −K−κ(n−1), whereas any path of ℓ jumps has reward at most K−κℓ. Consequently no jump count ℓ>n−1+2K/κ_0 can maximize on that κ interval. Taking the supremum of the reward at each such jump count gives a constant, so W_κ is locally a finite maximum of affine functions. The finite simple-cycle formula then makes Γ continuous, convex, nonincreasing, and locally piecewise linear on (0,∞), with right continuity at zero proved in §5.

A simple boundary-vertex cycle uses at most n periods. Choosing a temporal path on each arc produces a closed temporal path over these periods; conversely a closed path over p≤n periods gives a boundary-vertex closed walk, whose average penalized reward is at most Γ(κ) by cycle decomposition. Therefore Γ is exactly the supremum over such closed paths of (R−κJ)/p.

When all isolated averages are negative, a path with J=0 has strictly negative average reward. Any path with J>0 and p≤n has slope −J/p≤−1/n, and its average reward is at most K. Hence for sufficiently large κ no positive-jump path can maximize over the no-jump alternatives, and Γ(κ)=max_i ∫r_i<0. On any interval where Γ≥0 only positive-jump candidates can maximize, so the slope bound makes Γ strictly decreasing there. The zero is unique: for κ>κ* all positive-jump paths have average penalized reward at most −(κ−κ*)/n, and all no-jump paths are strictly negative. The formula (1) follows immediately from the equivalence R−κJ>0 ⇔ κ<R/J on positive-jump closed paths. The ratio supremum is positive and finite by Γ(0)>0 and p≤n.

For large T, m=e^(−(κ*−ε)T) gives positive growth whenever 0<ε<κ*, by Theorem A. Thus m_min(T) is finite and at most that value. At m=0 the period matrix is diagonal and Λ(0,T)=max_i ∫r_i<0. Continuity implies m_min(T)>0 for each T where the growth set is nonempty.

There cannot be arbitrarily large T with a growing system at any 0<m≤e^(−(κ*+ε)T). If so, choose such a sequence T_k→∞ and m_k. Then m_k→0 and the numbers −log m_k/T_k have a subsequence converging in the compact extended interval [κ*+ε,∞] to some κ. Theorem A (which applies equally along sequences) would give Λ(m_k,T_k)→Γ(κ)<0, contradicting positive growth. Therefore for all sufficiently large T,

    e^(−(κ*+ε)T) ≤ m_min(T) ≤ e^(−(κ*−ε)T).

Let ε↓0 to obtain (1). No assumption that the entire growth set is a single interval in migration strength is needed.

## 7. A finite algorithm for constant seasons

For a season of length θ with constant rates r_v and directed migration graph G, let d(j,v) be directed shortest-path distance in G (∞ if unreachable). Its temporal weight is

    W_{κ,season}(i,j) =
        max_v { θ r_v − κ[d(j,v)+d(v,i)] },              (6)

with only reachable choices, and for κ=0 unreachable choices still omitted. To see the upper bound, any path has reward at most θ times its largest visited r_v and its jump count at least the sum of the two indicated distances for that visited v. For the lower bound choose shortest routes j→v and v→i, place their jumps in arbitrarily short beginning/end portions of the season, and dwell at v otherwise. The supremum approaches the right side.

The one-period W_κ is the max-plus product of the seasonal matrices (6). Thus all distances, finite affine weight candidates, and cycle means can be computed without solving the original ODE. For rational seasonal data κ* is rational, since positive candidates are affine with rational intercepts and integer jump counts divided by finite cycle length. This gives a finite exact algorithm for the logarithmic threshold in piecewise constant networks.

## 8. Connection to fixed migration and prior work

The universal upper bound also gives Γ(0)=lim_{m↓0}lim_{T→∞}Λ(m,T). Indeed the inner limit exists by the general slow-Floquet theorem in the companion manuscript. For a fixed admissible temporal path, the same Laplace lower bound as in §3 at fixed m gives the reward plus m∫L_{γγ}, with log(Tm)/T→0. This is at least the unpenalized reward minus m max|L_ii|. Choose a maximizing cycle and finite approximate paths, multiply the corresponding entry lower bounds, then let m↓0 and the approximation error ↓0. Together with the all-parameter bound the iterated limit equals Γ(0). The same quantity is the limit for any subexponentially vanishing migration.

The follow-up arXiv:2411.07821 (v4 dated 2026-09-02) credits positive temporal-circuit sufficiency and the existence of growth at exponentially small dispersal rates. Its earlier accessible text explicitly concentrates on piecewise constant coefficients; the latest full v4 text was not accessible in this invocation. The present derivation claims no novelty for that sufficient direction or Katriel's original conjecture. The additional precise necessity, exact rate function Γ(κ), critical exponent, arbitrary piecewise-continuous extension, and finite exact seasonal algorithm are candidates for comparison and review.
