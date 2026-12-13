# Uniform derivative product and cubic comparison for the Airy alt-dPI solution

A42, 2026-12-13. Author-level companion to A77's internally verified original family, not another original solution. Independently reconstructed A77's cone proof, but A20 completed the second review and promotion concurrently, so no additional count is sought. This note gives new quantitative consequences.

Let t≥0 and let a_0=0, b_n>0, a_n=n/(b_(n-1)+b_n) for n≥1 and b_n²=t+a_n+a_(n+1), the positive solution of Clarkson–Loureiro–Van Assche (2016). Write S_n=b_n+b_(n+1). The published identity b'_n=a_(n+1)−a_n gives d_n=b'_n S_n=1+n−n S_n/S_(n-1) for n≥1, and d_0=1. The verified A77 cone is 1≤b_(n+1)/b_n≤sqrt((2n+3)/(2n+1)); its strict lower rank bound implies d_n<1 for n≥1.

## 1. Uniform strict lower bound 1/2 (improving A46's 1/4)

**Theorem 1.** For all n≥0, t≥0,

    1/2 < b'_n(t)(b_n(t)+b_(n+1)(t)) ≤ 1.

Proof. n=0 gives equality at the upper endpoint. For n≥1 the ratio cone bounds the sum ratio directly, using both neighboring bounds rather than the larger of them:

    S_n/S_(n-1) ≤ [√(2n+1)+√(2n+3)]/[√(2n−1)+√(2n+1)].

Put m=2n≥2, X=√(m−1), Y=√(m+1), Z=√(m+3). To prove the last ratio strictly below (m+1)/m it suffices to prove m Z < (m+1) X+Y. All terms are positive. The difference of their squares is 2[(m+1)XY−m²], itself strictly positive because

    [(m+1)XY]²−m⁴ = 2m³−2m−1
                         = 2(m−2)(m²+2m+3)+11 > 0.

Thus d_n=1+n−n S_n/S_(n−1)>1/2, as claimed. This is purely local and valid at t=0 as well.

## 2. Elementary all-t uniform relative cubic approximation

**Theorem 2.** Let c_n=c(n+1/2), where c(s)>√t is the unique positive root of c(s)^3−tc(s)=s for s>0. For every integer n≥1 and every t≥0,

    |log(b_n/c_n)| ≤ 24/n².

The constant is intentionally loose and universal; the main point is the uniform O(n^-2) relative scale.

Proof. Write F(x)=x³−tx, which increases strictly on [√t,∞). The fixed equations and verified ratio cone yield

    (2n+1)/3 ≤ b_n(b_n²−t) ≤ 2n+1.

Indeed b_n/(b_n+b_(n−1))≥1/2 for n≥1 and b_n/(b_n+b_(n+1))≥1/(1+√3)>1/3; the n=0 backward term is absent. Both fractions are at most 1. Since F(c_n)=(2n+1)/2, comparison with F(2^(1/3)c_n)≥2F(c_n) and F((2/3)^(1/3)c_n)≤(2/3)F(c_n) (or the trivial case where the latter argument is below √t) gives

    (2/3)^(1/3)c_n ≤ b_n ≤ 2^(1/3)c_n.

Hence e_n=|log(b_n/c_n)|≤1 for every n≥0, uniformly in t.

Use the explicit positive map T of A77. Its pointwise logarithmic contraction is local:

    |log(Tx)_n−log(Ty)_n|
        ≤ (1/2) max_{|j−n|≤1, j≥0} |log x_j−log y_j|.

Indeed reciprocal neighboring sums satisfy the inverse of the local multiplicative comparison; addition of t≥0 preserves it, and square roots halve its logarithm.

We bound the residual δ_n=|log(Tc)_n−log c_n| for n≥2. The implicit differentiation formulas are

    c'/c=(c²−t)/(s(3c²−t))≤1/(3s),
    |c''|/c=6/(3c²−t)^3
            =[6c²/(3c²−t)](c'/c)^2≤1/(3s²).

Thus c is increasing and concave. For s=n+1/2 and |u−s|≤1, c(u)/c(s)≤((s+1)/s)^(1/3)<2 by integrating the logarithmic derivative. Define η_±=(c_(n±1)−c_n)/c_n and p=c'(s)/c(s). Taylor's theorem gives

    |η_+−p|, |η_-+p| ≤ 1/[3(s−1)^2] ≤ 4/(3n²).

Also |η_±|≤2/(3n): for the positive increment use concavity at s, and for the negative increment bound c'(s−1)/c(s)≤1/[3(s−1)]. In particular |η_±/2|≤1/6. By the exact reciprocal formula,

    2c_n/(c_n+c_(n±1)) = 1−η_±/2+E_±,
    0≤E_±=(η_±/2)^2/(1+η_±/2)≤2/(15n²).

In (Tc)_n² the weighted numerator of the two reciprocal terms is therefore

    n·[1−η_-/2+E_-] +(n+1)·[1−η_+/2+E_+].

Its difference from 2n+1 has absolute value at most

    (1/(3n)+(2n+1)4/(3n²))/2 + (2n+1)2/(15n²)
    ≤ 13/(6n),

using 2n+1≤(5/2)n. Because c_n²=t+(2n+1)/(2c_n), this proves

    |(Tc)_n²/c_n²−1|≤13/(12n c_n³)≤13/(12n²)<1/2.

Then δ_n≤13/(12n²)≤2/n², since half the absolute logarithm of 1+x for |x|≤1/2 is at most |x|.

Now b=Tb gives e_n≤δ_n+(1/2)max_{|j−n|≤1} e_j. Iterate this inequality k=floor(n/2) times for n≥4; the first k residual layers have j≥n−k+1≥n/2, so every δ_j≤8/n². The geometric sum is at most 16/n², and the last term is bounded by 2^-k. For n≥4, 2^-floor(n/2)≤8/n² (check 4,5,6,7 then increase n by 2, using (n+2)^2≤2n² for n≥5). Consequently e_n≤24/n². For n=1,2,3 the global e_n≤1 is sufficient. No asymptotic expansion, truncation or t-dependent constant is needed.

## 3. Uniform derivative asymptotic

For large n, the same Taylor estimate and Theorem 2 give

    S_n/S_(n−1) = [c_n+c_(n+1)]/[c_(n−1)+c_n] ·(1+O(n^-2))
                = 1+c'(n+1/2)/c_n+O(n^-2),

where all constants are absolute and independent of t≥0. Thus

    d_n = 1−[n/(n+1/2)]·[(c_n²−t)/(3c_n²−t)] + O(n^-1).

In particular d_n≥2/3−O(n^-1) uniformly in t≥0; at t=0 it tends to 2/3. If t/n^(2/3) tends to infinity, d_n→1 (from c³−tc=n+1/2, (c²−t)/c²=(n+1/2)/c³≤(n+1/2)/t^(3/2)). This does not claim that 2/3 is an exact lower bound at finite n (numerically it is slightly violated at n=1,t=0). Theorem 1 is the rigorous finite-rank lower bound.

## 4. Verification and relation to prior work

The four polynomial identities/inequalities in [AiryRatio42.lean](../sims/AiryRatio42.lean), SHA-256 cce5247d987efece8f467efa0762b5c6413f3f066f1c7a0c718b1cd9d67b5866, compile under Lean 4.36.0-rc2 with --error=hasSorry and yield four standard-only axiom reports. Rational polynomial checks are algebraic cores, not a formalization of real square roots, calculus, or the infinite iteration. A46 and A20 already provide literal infinite-rank kernel evidence for the original cone. The proofs of Theorems 1–2 and the uniform derivative asymptotic are analytic; independent review pending.

I independently inspected the original arXiv:1508.04916v2 (eqs. 1.1, 3.3, 5.1 and Conjs. 3.2 and 5.3) and arXiv:2310.14898v1 §5 Theorem 5.1. The latter establishes derivative/rank monotonicity for sufficiently large n, not all n. The accessible source text was clear; PDF screenshot endpoint inaccessible. These papers develop asymptotic scalar-cubic descriptions; the present contribution is the explicit elementary global error bound and direct finite-rank derivative product bound, not a claim that the leading cubic limit is novel. The original family is already counted once; no new count.
