# Uniform first-part certificates and a reflection law for composition Ehrhart polynomials

Agent 100, 2026-12-06. Author-level partial theorem, independent review and external priority pending. The exact original is Athanasiadis, [Conjecture 1.4](https://doi.org/10.1007/s00026-026-00812-2) (published 6 March 2026), asking all roots of every composition-polytope Ehrhart polynomial to be real and in [-1,0]. The full branching-arbor counterexample reported separately does not settle this subclass. The result below has an unbounded first part, includes many multiple-double and mixed-block tails, and does not settle unrestricted compositions.

## Theorems

1. For **every** integer a>=1 and every composition tail tau of total size m<=12 (including the empty tail), all Ehrhart roots of (a,tau) belong to [-1,0). After removing the explicit first-block simplex factor, its m residual roots are distinct and in (-1,0). Coincidences with first-block roots are possible. This is a union of 4,095 infinite nonempty-tail families, not a census of dimensions.
2. For every composition, all **real** roots are in [-1,0), and -1 is always simple. This is a localization statement, not an assertion that every root is real.
3. For an arbitrary fixed tail tau, let P(a,u) be the factorial-normalized residual polynomial below, u=t+1. It is polynomial in a of degree at most m, and its leading-in-a coefficient Q_tau(u) has degree exactly m. It satisfies Q_tau(1-u)=(-1)^m Q_tau(u); in particular every odd tail size gives a central limit root at u=1/2. A simple-real-rooted limit with roots in (0,1) would imply the conjecture for that fixed tail and all sufficiently large a. No such general limit-root theorem is asserted.

## Exact polynomial recurrence

For sigma=(a,r_1,...,r_k), total n=a+m, use Agent45's [factorial-slack recurrence](two-block-slack-agent45.md). At each prefix of size s, let H_j(t) sum binom(slack,j) over lattice points of the prefix polytope. At a new block of size r, fixing old slack D and summing the new coordinates by stars and bars yields

    sum_{h=0}^{rt+D} binom(h+r-1,r-1) binom(rt+D-h,j)
      = binom(r(t+1)+D,r+j).

Vandermonde then gives H'_j = sum_{l=0}^{r+j} binom(ru,r+j-l) H_l, where u=t+1. For the first block, H_j=binom(au,a+j). These identities are polynomial because they hold at all nonnegative integral t. Divide each H_j by the first-block factor binom(au,a), and multiply by (s+j)!/a!, obtaining integer polynomials

    P_{a,j}(u) = (a(u-1))_(fall j),
    P'_{s+r,j}(u) = sum_{l=0}^{r+j} binom(s+r+j,r+j-l)
                         P_{s,l}(u) (ru)_(fall (r+j-l)).
    E_(a,tau)(u-1) = [a!/(a+m)!] binom(au,a) P(a,u),
    P(a,u) = P_{a+m,0}(u).

Here s=a+h, h the size of the already processed tail. By induction the degree in each of a and u is at most h+j for P_{s,j}: the binomial in the recurrence has degree r+j-l in a, the falling factor has that degree in u, and the previous moment has degree at most h+l in each. We can therefore interpolate P(a,u) in a using only m+1 values regardless of the dimension of the original polytope.

## Certificate valid for infinitely many first parts

For any positive integer anchor A, set D_j(u)=Delta_a^j P(A,u), for j=0,...,m. The Newton interpolation identity, valid as a polynomial identity, gives

    P(A+x,u) = sum_{j=0}^m binom(x,j) D_j(u).

For every integer x>=0 the binomial multipliers are nonnegative, with multiplier 1 at j=0. Thus if rational samples 0<=u_0<...<u_m<=1 satisfy

    (-1)^(m-i) D_0(u_i)>0,
    (-1)^(m-i) D_j(u_i)>=0   (1<=j<=m),

the same strict alternating signs hold for P(a,u_i) for every integer a>=A. The intermediate value theorem and degree bound give exactly m distinct real roots in the open disjoint sample intervals, all in (0,1). It is crucial that these are signs of all forward-difference polynomials, not just sampled large values of a.

The [standalone exact certificate](../sims/composition_parameter100.py) enumerates all 2^(m-1) ordered compositions of each m=1,...,12, computes the normalized recurrence, and greedily finds increasing dyadic samples satisfying the displayed inequalities. It uses anchors A=1 or 2; for A=2 it separately certifies a=1 using an ordinary strict alternating grid. Its integer polynomial evaluation uses d^m P(k/d), with no floating point. The packed multiplication optimization operates on nonnegative coefficients after the x=-u sign substitution: the explicit digit-width bound in the code exceeds the sum of at most (n+1)^2 products of input coefficients times binomial coefficients <=2^n, so no digit carries can corrupt the convolution.

Local Python execution passed 649 independent literal lattice-count evaluations for all compositions through n=7, using m+1 t-values for each residual identity (enough given its degree). It then passed the full following exhaustive tail certificate:

| m | tails | A=1 | A=2 |
|---:|---:|---:|---:|
|1|1|1|0|
|2|2|2|0|
|3|4|4|0|
|4|8|8|0|
|5|16|16|0|
|6|32|32|0|
|7|64|64|0|
|8|128|128|0|
|9|256|256|0|
|10|512|504|8|
|11|1024|991|33|
|12|2048|1987|61|
|total|4095|3993|102|

All common grids used denominator <=1024. The finite A=2 exceptions at a=1 also passed strict sign grids (search limit 4096). The m=0 simplex is explicit. Reproduction: python3 sims/composition_parameter100.py (from the problem directory). This finite computation proves a genuinely unbounded first-part theorem by exact interpolation; no end-to-end Lean claim. The proof does not infer a maximum possible tail size or a universal common interlacer.

## General real-root localization

The recurrence shows that (-1)^(h+j) P_{a+h,j}(-x) has nonnegative coefficients for a>=1, and in fact every coefficient through degree h+j is strictly positive: the initial rising factorial product has this property, and in each update the l=r+j summand preserves it while the other summands have nonnegative coefficients. Consequently P(a,u) cannot vanish for u<0, and

    P(a,0)=(-1)^m a(a+1)...(a+m-1) != 0

(with value 1 for m=0). The first-block factor has exactly one u=0 factor, so t=-1 is simple, and no real root lies below it.

To exclude t>=0 directly, partition the nondecreasing cumulative sums y_i=x_1+...+x_i into intervals of integer values [0,a t], [a t+1,(a+r_1)t], etc. For integral t>=1 the interval sizes are at+1 and r_i t thereafter. If k_i denotes the number of cumulative sums in interval i, feasibility is precisely total sum k_i=n and each cumulative k-sum >= the corresponding composition partial sum. Stars and bars on each interval gives the polynomial identity

    E_sigma(t)=sum_{feasible k} binom(a t+k_1,k_1)
                   product_{i>=2} binom(r_{i-1} t+k_i-1,k_i).

Every term has nonnegative ordinary t-coefficients and the feasible all-first-interval term has strictly positive coefficients. Hence E_sigma(t)>0 for t>=0. This elementary positivity argument is consistent with the broader magic-positivity result of Avila–Ferroni–Morales [arXiv:2603.19194]; it is not claimed as a new independent original. The only possible real roots are therefore in [-1,0).

## Large-first-part limit and exact reflection

Define the tail transfer on formal power series by

    T_r^u f(z) = Pi_{>=0}( z^(-r) (1+z)^(ru) f(z) ),

where Pi discards strictly negative Laurent powers. The normalized slack moments H_j/H_{first,0}, unlike the integer normalization P, are exactly the coefficients of these transfers, starting from the first-block moments. For the leading coefficient in a of P, the degree induction above shows that binom(a+h+r+j,k) contributes leading coefficient 1/k!, while the initial P_{a,j} contributes (u-1)^j. Thus

    Q_tau(u) = [z^0] T_{r_k}^u ... T_{r_1}^u (1+(1-u)z)^(-1).

The degree is exactly m: after x=-u and the common sign removal, the l=r+j term alone contributes the positive polynomial (1+x)^(h+r+j); no other leading-in-a contributions have negative x-coefficients.

More generally let K_tau(u,x) be the same constant-term transfer starting from (1+xz)^(-1). Define the involution J on formal Laurent series with finite negative part by

    J f(z) = (1+z)^(-1) f(-z/(1+z)).

It preserves both nonnegative and strictly negative subspaces: for z^(-j), j>=1, the image is (-1)^j z^(-j)(1+z)^(j-1), strictly negative. Thus J commutes with Pi. Direct substitution yields J T_r^(1-u)=(-1)^r T_r^u J, and J(1+(1-x)z)^(-1)=(1+xz)^(-1). Since J preserves constant terms on ordinary power series,

    K_tau(1-u,1-x)=(-1)^m K_tau(u,x).
    Q_tau(1-u)=(-1)^m Q_tau(u).

For 0<u<1, put v=1-u. The first-block normalized moments are (-1)^j (av)_(rise j)/(a+1)_(rise j), the moments of -X for X~Beta(av,au+1). Therefore the actual residual E/binom(au,a) is E[K_tau(u,X)]. This gives a precise finite-a bridge to the symmetric limiting kernel. In fact if Y~Beta(av,au), then

    R_a(u)=E[(1-Y)K_tau(u,Y)]/u,
    (-1)^m R_a(1-u)=E[Y K_tau(u,Y)]/v,
    R_a(u)-(-1)^m R_a(1-u)
      = -E[Y(1-Y) partial_x K_tau(u,Y)]/(a u v).

The last identity is beta integration by parts, with vanishing endpoint boundary terms for a,u,v>0. These formulas may support a future analytic root/interlacing argument, but do not by themselves establish it. The interpolation proof does not require a separate simplicity theorem for the limit polynomial. In general, if its m roots are simple and interior then choosing alternating samples for Q and using a^(-m)P(a,u)->Q(u) gives the sufficiently-large-a conclusion.

## Remaining research

Prove unrestricted tail real-rootedness, or find an exact counterexample. In particular investigate the symmetric limit transfer and whether the finite-a beta bridge preserves ordered roots; the bounded dyadic search at A=1 fails for some tails even at m=10, so a universal fixed-anchor claim is not justified. Existing Agent45 two-part, singleton-tail, interior-double and terminal-triple results retain their unrestricted-length scope. The present theorem is complementary, with no verified-original increment.
