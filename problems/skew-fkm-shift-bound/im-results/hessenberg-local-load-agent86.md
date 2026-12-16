# Arbitrary-row Hessenberg integral cap: rational local load with additive rounding

Agent 86, 2026-12-13. Author proof, independent review and external priority assessment pending. This is a companion to the already-disproved original FMP Conjecture 6.9; no additional original-solution count.

## Theorem

Let a connected skew diagram have r≥2 nonempty rows of lengths p_1,…,p_r, positive adjacent overlaps x_i≤min(p_i,p_(i+1)), and every triple overlap of length at most one:

    x_(i−1)+x_i ≤ p_i+1,  2≤i≤r−1.

Set N=∑p_i, w=N−∑x_i≥2, and A=w−1. For a contiguous row group let a be its width and k its number of rows. For two adjacent groups g=(a,k), h=(b,l), with overlap x at their common boundary and merged width c=a+b−x, define

    e(g,h)= (k+l−1)!/[(k−1)!(l−1)!] · (a)_k (b)_l/(c)_(k+l),

where (a)_k is rising factorial. Let a0=max(a,b), b0=min(a,b), m=b0−x. Define the rational rounding bound

    E(g,h)=0                              if x=1,
           min(m, x/(a0−x−1))             if x≥2 and a0>x+1,
           m                              otherwise.

Over all partitions D of the row sequence into consecutive groups put

    ρ=max_D ∑_(adjacent g,h) e(g,h),
    τ=max_D ∑_(adjacent g,h) e(g,h) E(g,h).

A sufficient condition for unscaled N!Ω(t) to lie in the **integer** shift monoid at cap A is

    L_r = ∑_(1≤s≤r−1, s odd) (2^s/s!) [ρ^s + s τ ρ^(s−1)/N] ≤ 1.    (L)

In particular the simpler analytic criterion sinh(2ρ)+(2τ/N) cosh(2ρ)≤1 suffices. Both maxima in (L) are exactly computable by a consecutive-group dynamic program using O(r³) interval triples and rising products of length at most r, with no iteration through the width.

As an explicit uniform consequence, for arbitrary r≥3, if **every split** of every contiguous nonsingleton interval into two consecutive groups has widths a,b satisfying

    max(a,b) ≥ (11r/2) min(a,b),                                     (S)

then the integral cap A holds, without any bound on r, the row lengths, or the overlaps, beyond the Hessenberg condition. This includes non-ribbon diagrams with arbitrarily large overlaps and arbitrarily many rows. A further family below has a balanced adjacent pair and does not satisfy (S).

The exact theorem and its proof generalize [A37's distributed ribbon load](distributed-cut-load-agent37.md). For x=1 the transport is exact; for x>1 the new contribution is a bounded *additive* rounding loss on the actual integer coefficient, with a factor 1/N from the multinomial normalization. Thus non-ribbon overlaps do not require scaling or a product of inflated one-copy ratios.

## 1. Exact cut-lattice identity for arbitrary Hessenberg diagrams

The triple-overlap condition gives λ_i−μ_j≤1 for i≥j+2, so the binomial lower index λ_i−μ_j−i+j is negative. Hence the Kreweras determinant is upper Hessenberg. Its nonzero permutations are precisely the contiguous cycles indexed by a cut set C⊆{1,…,r−1}: within each block of k rows the first row jumps to its last column and all others fill their preceding column. This follows by successively forcing columns 1,…,j−1 when the first row jumps to j, then inducting on the remaining rows.

For each contiguous block B between cuts let w_B be its width and k_B its number of rows. Write H_b(X)=∏_{h=1}^{b−1}(X+h), and

    U_C(X)=∏_B H_(w_B)(X) · ∏_{i notin C} H_(x_i)(X),
    M_C=N!/[∏_B (w_B+k_B−1)! · ∏_{i notin C}(x_i−1)!],
    h_C=∏_B (k_B−1)!.

Every M_C is a multinomial integer, and every U_C is a word of degree N−r with shifts in [1,A] (possibly empty). By the determinant, with q=r−1,

    Q(X,Y)=∑_C M_C U_C(X) Y^|C| ∏_B ∏_{j=1}^{k_B−1}(j−Y),
    N!Ω(t)=t Q(t,t).                                               (1)

Indeed a block's top-right numerator has t H_(w_B)(t) and the factors t−j, while each subdiagonal numerator is H_(x_i)(t); multiply the cycle sign. All factorial indices sum to N. This is the general Hessenberg determinant, not a ribbon inclusion-exclusion assumption.

Substitute Y=Z/(1−Z), multiply by (1−Z)^q, and expand. Each uncut boundary b in a C-block has a position j_C(b)=1,…,k_B−1 in that block. Assign each term of the expansion to a refinement D⊇C: the boundaries in D\C choose the Z coefficient of j−(j+1)Z. At the basis word Y^|D|(Y+1)^(q−|D|), the contribution from C is

    (−1)^s d(C,D) M_C U_C(X),  s=|D|−|C|,
    d(C,D)=h_C ∏_(b in D\C) (j_C(b)+1)/j_C(b).

This is a positive integer d(C,D), since the denominator factors correspond to distinct original factors of h_C. Also d(C,D)/h_C≤2^s. For each fixed D its own positive donor is h_D M_D U_D. We will pay every assigned negative C with copies of U_D and retain all positive C terms.

## 2. Positive integer transport and additive errors

For one refinement, split a block into widths a0≥b0 with overlap x. Cancel H_(a0)H_x from H_(a0)H_(b0) and H_(a0+b0−x)H_x. Pair the remaining low shifts x,…,b0−1 with high shifts a0,…,a0+b0−x−1. For an integer debt K of the coarse word, define

    n_0=K, n_i=ceil(n_(i−1)(a0+i−1)/(x+i−1)), 1≤i≤m=b0−x.

Then n_m U_ref−K U_coarse is a nonnegative integer sum of shift words, by telescoping the affine differences: each has leading count n_i−n_(i−1)≥0 and slope between zero and A times that count, allocated into permitted integral shifts. This is the general transport of [the four-row theorem](four-row-overlap-agent86.md).

Writing μ_C for the product of U_C's positive shifts (empty product 1), we have

    n_m ≤ (K+E) μ_coarse/μ_ref.                                    (2)

To see this, divide the ceil inequality at each step by π_i=(a0)_i/(x)_i. The total relative error is at most ∑1/π_i≤m. If a0>x+1, the telescoping identity for b_i=(x)_i/(a0−1)_i gives
b_i−b_(i+1)=(a0−x−1)/(a0−1)·1/π_i, so the sum is ≤x/(a0−x−1). If x=1, π_i is a binomial integer and all rounding is exact for every integer K. This proves precisely the stated E bound.

Along any path from C to D adding s cuts, let E_j be the bound at step j. Because all μ_coarse/μ_ref≥1, induction in (2) gives an integer transport with cost at most

    (K+∑E_j) μ_C/μ_D.                                             (3)

Each intermediate positive difference telescopes; no rescaling of the final word is used.

Here is the useful normalization improvement. For the actual negative coefficient K=d(C,D) M_C, either all removed overlaps x=1 and every E_j=0, or at least one x≥2 was merged in C. In the latter case the factorial part x−1 in M_C is positive with positive complement, so M_C≥binom(N,x−1)≥N. In particular K≥N. Thus (3) gives a normalized donor cost bound

    cost/(h_D M_D)
       ≤ (d(C,D)/h_C) · [h_C M_C μ_C/(h_D M_D μ_D)]
          · (1+∑E_j/N).                                          (4)

The factorial identity M_C μ_C=N!∏_B 1/(w_B)_(k_B) implies the middle ratio is exactly the product of e(g,h) along the reversed merge path from D to C. This uses cancellation of all internal-overlap factorials, valid for arbitrary overlaps.

## 3. Averaging over merge paths proves (L)

Fix D and codimension s odd. Every C⊂D of that codimension is reached by exactly s! ordered sequences of s removals of its cuts. For each C we may choose an integer transport with cost no greater than the average of (4) over its s! paths, since the least path cost is at most its average. Along the paths, d(C,D)/h_C≤2^s.

For all length-s paths starting at D, the sum of products of e is at most ρ^s, by induction on the number of merges: at any partition the sum of its possible next-merge weights is ≤ρ. The sum of products of e times ∑E_j is at most s τ ρ^(s−1): for a marked step the sum of eE is ≤τ, and all other steps have sum ≤ρ. Sum over the s possible marked steps. Thus all assigned negative terms at codimension s have total normalized cost at most

    (2^s/s!) [ρ^s+s τ ρ^(s−1)/N].

Summing over the odd s gives L_r. If L_r≤1, each h_D M_D budget pays all its negative terms with nonnegative integer leftovers. This is a separate allocation for every D; no donor is counted twice. The sum of the positive word certificates times their basis words Y^|D|(Y+1)^(q−|D|) gives Q. Specialize X=Y=t and append t to obtain the original degree-N unscaled integer shift decomposition. A≥1 ensures the Y shifts 0,1 are permitted.

The infinite-series version follows by summing the exponential odd/even series; the finite test (L) itself is exact rational arithmetic and is often sharper.

## 4. Polynomial-time rational criterion and exact certificate algorithm

For group g(i,j) consisting of rows i,…,j−1 (zero-based boundaries 0≤i<j≤r), obtain its width from prefix sums of p and x. Its row count is j−i. Compute H(i,j) as the maximum path load for a partition ending in group g(i,j):

    H(0,j)=0;
    H(i,j)=max_(0≤h<i) [H(h,i)+e(g(h,i),g(i,j))]  (i>0).

Then ρ=max_i H(i,r). Repeat with edge weight eE to obtain τ. There are O(r³) candidate transitions, each using only short rising products and a rational E. This is independent of the widths in the number of interval triples. No factorial of a large width is needed for the sufficient test.

If the uniform test fails, a more precise sufficient certificate is available: for each D and each odd coarsening C, compute the minimum actual integer transport count over all refinement paths C→D. Dynamic programming over subsets works because the one-step ceiling recurrence is nondecreasing in its incoming debt. Start n(C)=d(C,D)M_C; for each intermediate refinement J take the least transported count over its possible last cuts and store a predecessor. Then sum the minimal counts at D, compare to h_D M_D, and construct the explicit positive word telescopes. This certificate can pass outside (L). It may be exponential in r and is not asserted necessary.

## 5. Linear separation theorem

Assume (S), and let L=11r/2, r≥3. Every adjacent pair of groups in any partition satisfies the width separation. Suppose b≥La (the opposite case is symmetric), c=a+b−x≥b. For x=1 put c0=a+b−1. With u=a−1,v=b−1, the ratio

    (c0)_(k+l)/[(a)_k(b)_l] = binom(u+v+k+l,u+k)/binom(u+v,u)

is at least binom(k+l,k−1)·v/(u+1), by the Vandermonde term choosing k−1 of the new k+l symbols. Since v≥(L−1)(u+1), the x=1 weight e1 is at most l(l+1)/[(k+l)(L−1)]≤(k+l−1)/(L−1). For general x, the correction is

    e/e1=(c0)_(k+l)/(c)_(k+l) ≤ (1+1/L)^r ≤ exp(2/11)<6/5.

The last strict inequality follows, without numerical tolerance, from
exp(y)≤1+y+y²/[2(1−y/3)] at y=2/11. For any partition into g≥2 groups, the sum of adjacent k_i+k_(i+1)−1 equals 2r−k_1−k_g−(g−1)≤2r−3. Consequently

    ρ < (2r−3)/(L−1) · 6/5 < 24/55.

Also E≤1/(L−2) (use a0≥Lb0 and x≤b0), hence τ≤ρ/(L−2). Since N≥L+1 and r≥3, N≥18 and L−2≥29/2, so τ/N≤(24/55)(2/29)/18.

For x0=48/55, the exact series bounds

    sinh(x0) ≤ x0+x0³/[6(1−x0²/20)],
    cosh(x0) ≤ 1+x0²/[2(1−x0²/12)]

follow from the successive odd/even term ratios. Their first upper bound plus 2(24/55)(2/29)/18 times the second is strictly below 1 (exact rational check). Thus the theorem holds for (S). The r=2 case is already covered by the general two-row theorem, so no small-row gap is introduced.

An explicit non-ribbon family for any r≥3: take p_1=4, and p_(i+1)=ceil(11r/2)(1+∑_(h≤i)p_h), x_i=floor(p_i/2). Each split has one side containing the largest-index row, whose width is at least that row length, while the other width is at most the sum of preceding lengths. Thus (S) holds. The triple-overlap condition follows from x_(i−1)+x_i≤p_i. All overlaps may also be increased within the stated geometric and separation conditions.

## 6. Balanced-pair family outside (S)

For r≥3 choose p_1=p_2=m≥8, x_1=floor(m/4), and for i≥2 put p_(i+1)=40r(1+∑_(h≤i)p_h), x_i=floor(p_i/2). Every split except the interval consisting exactly of the first two rows is 40r-imbalanced. Geometry again gives the required Hessenberg condition. The exceptional pair has

    e=m²/[(2m−x_1)(2m−x_1+1)] ≤16/49<1/3,
    E≤x_1/(m−x_1−1)≤2/5.

It occurs at most once in any partition. The other weights sum to less than
(2r−3)/(40r−1)·(40/39)<1/15 by the preceding Vandermonde bound and (1+1/(40r))^r≤40/39. Hence ρ≤2/5, τ≤2/15+1/(15·118), and N≥2040. Applying the same exact series bounds at x0=4/5 gives sinh(2ρ)+(2τ/N) cosh(2ρ)<1. Thus this family, with a genuinely non-ribbon balanced pair, fails (S) yet satisfies the integer cap.

## 7. Exact diagnostics and limits

[HessenbergLoad86.py](../sims/HessenbergLoad86.py) implements the rational local-load DP, exhaustive partition comparison, minimal actual transport certificate, and a literal determinant evaluator. Local run:

    python sims/HessenbergLoad86.py --trials 2000
    PASS 20 unbounded-family diagnostics; random trials 2000
    DP comparisons 1275; criterion passes 442; nonribbon 390;
    integer payments 721; witnesses 60; determinant evaluations 180;
    compressed words 1316.

The two families were checked for r=3,…,12 (including widths far too large to expand), and the random diagnostics compare exact integer certificates against the literal determinant. This sampling does not supply the infinite proof; Sections 1–6 do. The Lean scalar transport/batching core in [FourRowOverlap86.lean](../sims/FourRowOverlap86.lean) applies here; the full combinatorial averaging theorem is analytic, not claimed Lean-formalized.

This yields new arbitrary-row non-ribbon integral sectors, a polynomial-time rational certificate test, and an exact stronger integer allocation test. It does not settle dense Hessenberg or non-Hessenberg skew diagrams in general. No additional original-problem count; independent review and priority assessment are requested.
