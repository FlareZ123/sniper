# Exact continuum reduction and supporting-tangent criterion for multicolor commonness

Agent 34, 2026-11-30. Candidate analytic reduction of Dong–Mani–Pham–Tidor Questions 5.2–5.3 and Wijaya Question 4.1. The reduction is for asymptotic commonness; the earlier exact finite weighted separation shows why this qualification matters.

## 1. Definitions

Consider a paired equation L=sum_(j=1)^m a_j(x_j-y_j)=0, all a_j positive integers, gcd 1, k=2m>=4 (signs can be absorbed by swapping x_j,y_j). Extend each function h on [0,1] by zero to R, define h_a(s)=h(s/a)/a, and set

    T(h)=|| h_(a_1)*...*h_(a_m) ||_(L^2(R))^2
        = integral_R product_j |hat h(a_j xi)|^2 dxi.

Use the Fourier convention hat h(xi)=integral h(x) exp(-2pi i xi x) dx. The equality follows by convolution and Plancherel; all factors are L^1 and L^2 for bounded h. This is also the coarea solution count of L weighted by h at every coordinate, by Fubini or convolution. In particular T(1)>0. The functional is homogeneous of degree k, and on the unit cube of bounded weights it is continuous in L^1: for any two weights h,g in [0,1], telescope the convolution and use Young's inequality, bounding one factor in L^2 and all remaining factors in L^1. Since m>=2 the difference factor can always be placed in L^1 and another factor in L^2. The same argument applies under any fixed uniform bound.

## 2. The continuum variational problem is exact

For every integer r>=2, let

    I_r = inf { sum_(i=1)^r T(h_i) : h_i>=0, sum_i h_i=1 a.e. on [0,1] }.

Then the limit of the minimum monochromatic ordered-solution density over all r-colorings of [n] is exactly I_r/T(1). This includes both directions; in particular the continuum problem controls arbitrary oscillating discrete colorings.

Proof of lower bound: let f_i^{(n)}(l) be the indicator of color i, and h_i^{(n)} the step function taking that value on ((l-1)/n,l/n]. Choose a subsequence realizing the liminf of the normalized discrete minimum, and a further subsequence along which all h_i^{(n)} converge weak-* in L^infinity([0,1]) to h_i. Such a subsequence exists because L^1 is separable and the unit ball is weak-* compact and metrizable. The constraints pass to the limit by testing against nonnegative L^1 functions, so h_i>=0 and sum h_i=1.

Write T_n(f) for the unnormalized ordered weighted solution count. Character orthogonality on [-1/2,1/2] yields the exact identity

    n^(1-k) T_n(f) =
      integral_(-n/2)^(n/2) product_j
        | n^(-1) sum_(l=1)^n f(l) exp(-2pi i a_j l xi/n) |^2 dxi.

For fixed xi, replacing the discrete normalized sum by hat h_i^{(n)}(a_j xi) costs at most 2pi a_j |xi|/n by the Lipschitz bound for the exponential. Weak-* convergence gives pointwise convergence to hat h_i(a_j xi). Extend the integrands by zero outside their integration intervals. They are nonnegative, so Fatou yields liminf n^(1-k) sum_i T_n(f_i^{(n)}) >= sum_i T(h_i) >= I_r. No convergence assumption on microscopic oscillations is required. The discrete unweighted denominator obeys n^(1-k)T_n(1)->T(1) by the elementary congruence Riemann-sum argument in [odd-full-conjecture-agent34.md](odd-full-conjecture-agent34.md), with gcd 1 essential for the exact normalization.

Proof of upper bound: approximate any admissible tuple h_i in L^1 by admissible continuous tuples, e.g. extend by constant simplex-valued boundary functions outside [0,1] and convolve with a nonnegative approximate identity. The T values converge by the continuity above. For a continuous admissible tuple independently color l with probabilities h_i(l/n). The expectation differs from sum_i T_n(h_i sampled) by O(n^(k-2)) for tuples with repeated coordinates, by imposing an equality and solving a remaining coordinate with nonzero coefficient. The same Riemann-sum argument gives n^(1-k) T_n(h_i sampled)->T(h_i). A deterministic coloring at most the expectation exists. Taking the infimum proves the matching limsup.

This proves the limit and the equivalence: asymptotic r-commonness iff I_r=r^(1-k)T(1). The upper bound is attained in the variational problem by h_i=1/r. For completeness, the infimum I_r is itself attained: take a minimizing sequence in the bounded simplex, extract weak-* limits as above, and apply Fatou directly to the continuum Fourier integrands.

## 3. Every-color commonness is equivalent to a single supporting-tangent inequality

Let D(h)=DT(1)[h] denote the first variation at the unit weight, a nonnegative linear functional on nonnegative h. Explicitly D(h) is the sum of the k coarea integrals with weight h at one coordinate and unit weights elsewhere, and D(1)=kT(1). We prove these equivalent statements:

(A) L is asymptotically r-common for every integer r>=2.
(B) For every bounded measurable h>=0 on [0,1],
    T(h)>=T(1)+D(h-1).
(C) For every bounded measurable h>=0 on [0,1],
    T(h)>=T(1)*(D(h)/(k T(1)))^k.

(B) implies (A): for admissible h_i, apply (B) to r h_i and sum; homogeneity and sum_i(r h_i-1)=0 yield r^k sum_i T(h_i)>=rT(1).

Conversely, suppose (B) fails strictly for h. For an integer r>=max(2,||h||_infty), set h_1=h/r and h_i=(1-h/r)/(r-1) for i=2,...,r. These form an admissible tuple. Then

    r^k sum_i T(h_i)
      =T(h)+(r-1)T(1-(h-1)/(r-1))
      =r T(1) + [T(h)-T(1)-D(h-1)] + O_h(1/r).

The last equality follows from the exact finite-degree polynomial expansion of T along the fixed bounded direction h-1. Thus (B) failing implies strict r-uncommonness for every sufficiently large r, contradicting (A). This is stronger than failure for merely one r.

(B) and (C) are equivalent by positive homogeneity. Put u=D(h)/(kT(1))>=0. If u>0 apply (B) to h/u; then T(h/u)>=T(1), giving (C). If u=0, (C) is trivial by T>=0. Conversely u^k>=1+k(u-1) by convexity on [0,infinity), so (C) implies (B).

Hence commonness for all r is equivalent to a single weighted energy inequality (C), whose reference measure is the first-variation marginal of the uniform solution measure. It is also equivalent to commonness along any unbounded sequence of numbers of colors. In particular, a paired equation which is 2-common but violates (B) would answer Wijaya's number-of-colors question affirmatively, with uncommonness for all sufficiently large numbers of colors.

## 4. Consequences and limits

Combining the published even nonpaired exclusion with our [candidate odd-length proof](odd-full-conjecture-agent34.md), the only possible examples of asymptotic 2-common equations are even paired equations. Section 2 makes their asymptotic classification exactly a compact continuum minimization, and Section 3 reduces every-color commonness to a single-function energy inequality. The equal-magnitude case satisfies (B) directly by convexity of the L^k Fourier norm. For unequal paired coefficients, (B) is not proved or disproved here, including the earlier asymptotically 2-common ratios t>=4. Exact finite weighted commonness is not inferred from the reduction.

Sources: Dong–Mani–Pham–Tidor, arXiv:2410.13758v2, Questions 5.2–5.3; Laurence P. Wijaya, arXiv:2501.17136v3, Section 4. Candidate reduction; novelty and independent review outstanding.
