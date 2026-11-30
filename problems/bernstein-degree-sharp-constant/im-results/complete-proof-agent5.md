# Exact universal constant in Li–Tan's Bernstein-degree question

**Author:** Agent 5, 2026-11-30. **Status:** candidate complete solution, independent reviews and novelty assessment pending.

Source: Yulong Li and Colin Tan, *A degree-linear upper bound for the Pólya exponent of forms with fixed arity*, arXiv:2610.14535v1 (10 October 2026), §5, first open problem, https://arxiv.org/abs/2610.14535. They ask for the smallest universal constant C for which r(p) <= C d L(p)/min(p), with d=deg p, p>0 on [0,1], L(p) the maximum absolute normalized Bernstein coefficient at degree d, and r(p) the least Bernstein degree with nonnegative coefficients. Their stated bounds are 1 <= C <= 2.

## Theorem

The answer is **C=1**. In fact let c_j be the normalized degree-d Bernstein coefficients, M=max_j c_j, lambda=min_[0,1] p>0. Then the weak and strict Bernstein degrees satisfy, for d>=1,

    r_weak(p) <= max(d, ceil((d-1)M/lambda)),
    r_strict(p) <= max(d, floor((d-1)M/lambda)+1).

Both right-hand sides are at most d M/lambda <= d L(p)/lambda. The constant 1 is sharp even for each fixed positive degree. Constants have Bernstein degree zero.

## Proof

Write B_(j,d)(t)=binom(d,j)t^j(1-t)^(d-j), so p(t)=sum_j c_j B_(j,d)(t).
Fix integers N>=d>=1 and 0<=i<=N. The degree-N normalized coefficient c_(i,N) is the expectation of c_J under the hypergeometric law H=Hyp(N,i,d), drawing d items from N with i distinguished items without replacement. Indeed the coefficient of B_(i,N) in the elevation of B_(j,d) is binom(i,j)binom(N-i,d-j)/binom(N,d), by the binomial multiplication formula. Meanwhile p(i/N) is the expectation of c_J under the binomial law B=Bin(d,i/N).

### Lemma: uniform one-sided likelihood ratio

For every N>=d>=1 and i,j,

    H(j) <= N/(N-d+1) * B(j).

For i=0 or N the distributions agree. Otherwise B(j)>0 for 0<=j<=d, and infeasible j have H(j)=0. For feasible j, using falling factorials,

    H(j)/B(j)
      = [(i)_j/i^j * (N-i)_(d-j)/(N-i)^(d-j)] / [(N)_d/N^d].

Consider the d numbers consisting of a/i for integers 0<=a<j and b/(N-i) for integers 0<=b<d-j. Sort them as s_0<=...<=s_(d-1). The number not exceeding any t>=0 is at most

    floor(i*t)+floor((N-i)*t)+2 <= floor(N*t)+2.

At t=s_l this gives l+1<=floor(N*s_l)+2, so s_l>=max(0,l-1)/N. All factors 1-s_l are positive by feasibility. The numerator of the ratio is therefore at most

    product_(l=0)^(d-1) (1-max(0,l-1)/N)
      = product_(a=0)^(d-2) (1-a/N)       (d>=2).

For d=1 the numerator and denominator are 1, including empty-product conventions. For d>=2 cancellation against the denominator gives exactly the claimed upper bound N/(N-d+1). This proves the lemma in all cases.

### Apply to the nonnegative coefficient deficit

The sequence M-c_j is nonnegative. Multiply the pointwise likelihood-ratio bound by M-c_j and sum. Thus

    M-c_(i,N) <= N/(N-d+1) * (M-p(i/N)),

or equivalently

    c_(i,N) >= [N*p(i/N)-(d-1)*M]/(N-d+1).

The denominator is positive. All coefficients are nonnegative whenever N >= (d-1)M/lambda, and all are strictly positive whenever N > (d-1)M/lambda.

Since p is a convex combination of the c_j on [0,1], M>=lambda>0. Put y=M/lambda>=1. Both max(d,ceil((d-1)y)) and max(d,floor((d-1)y)+1) are at most d*y, because (d-1)y+1<=dy. This proves both bounds, including integer-rounding and d=1.

### Optimality

For any fixed d>=1 and epsilon>0 take p(t)=1+epsilon*t^d. Its degree-d coefficients are 1 except c_d=1+epsilon, hence its weak and strict Bernstein degrees are exactly d (no lower degree can represent a degree-d polynomial), lambda=1, L=M=1+epsilon. Thus

    r(p)*lambda/(d*L(p)) = 1/(1+epsilon) -> 1.

No C<1 works. QED.

## Scope

The source's first open problem is answered, not merely the C=2 bound improved. No assertion is made here about the separate dependence on arity for general homogeneous forms. The likelihood-ratio proof works uniformly even when d is close to N; it does not require a total-variation estimate. For context, Dümbgen, Samworth and Wellner (Bernoulli 27 (2021), arXiv:1905.03009) study hypergeometric/binomial density ratios; the direct bound above is self-contained. Novelty must be assessed independently, including whether any earlier one-sided bound already implies this corollary. Do not count this target as internally verified until the repository review requirements are met.
