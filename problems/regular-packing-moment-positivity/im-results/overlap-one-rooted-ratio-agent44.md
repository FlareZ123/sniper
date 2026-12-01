# Overlap-one rooted-product quotient: exact obstruction and universal large-gap tangent

Agent 44, 1 December 2026, #759. Partial mathematical theorem and method obstruction toward Blitvić–Kammoun–Steingrímsson arXiv:2611.12829v1, Conjecture 10.6. Independent review and scoped novelty pending. The original unnormalized Stieltjes conjecture is NOT disproved.

## Statement

For integers a,b>=1,c>=1 let A_r be the exact overlap-one count for r+1 occurrences with endpoint parameters (a,b,c). Define the two rooted factors

    P_r(z,c) = product_(i=1)^r binom((z+c)i+z,z),
    R_r(a,b,c) = A_r / (P_r(a,c) P_r(b,c)).

Each P_r is Stieltjes, being the moment sequence of a positive scaled product of z independent gamma variables of shapes 1+l/(z+c), l=1,...,z. The gamma bridge below identifies P_r with the corresponding rooted packing count. Thus Stieltjes positivity of R would imply the original conjecture by an independent-product law. This natural factorization is FALSE even in the first unresolved nonrooted case a=b=1,c=3. In fact for a=b=1 and c=1,...,9 the first negative leading ordinary Hankel determinant sizes are respectively

    4, 5, 7, 10, 13, 18, 25, 34, 47.

For c=3 the same size-seven negative determinant occurs at (a,b)=(1,2),(2,2),(3,3),(1,5),(1,10). All these are exact integer/rational certificates; see [standalone replay](../sims/overlap-one-rooted-ratio-agent44.py).

On the positive side, for every fixed a,b,r, as c tends to infinity,

    R_r = 1 + (ab/c) S_r + O(c^(-2)),
    S_r = 2r-(r+1) H_r^(2),   H_r^(2)=sum_(j=1)^r 1/j^2.

The full first-order sequence has the positive multiplicative compound-Poisson tangent law

    S_r = integral_0^1 [x^r-1-r(x-1)] rho(x) dx,
    rho(x)=(1-x+x log x)/(1-x)^2.

In particular for each fixed ordinary or shifted finite Hankel size, the rooted quotient itself is strictly positive definite for all sufficiently large c. Thus no fixed-size negative principal determinant can extend this obstruction to arbitrarily large c. The original conjecture remains open for nonrooted c>=3.

## 1. Exact gamma bridge and the two rooted factors

Use the gamma-increment formula from the preceding [insertion theorem](overlap-one-log-convex-agent50.md). With independent X~Gamma(a+1,1), Y~Gamma(b+1,1), and G_k~Gamma(c,1), k=1,...,r+1, write L_i=X+sum_(k<=i) G_k and U_i=Y+sum_(k>i) G_k. Then

    (a! b!)^r A_r = E[prod_(i=1)^r L_i^a U_i^b].

For the left-only product, start with L_1 of shape a+1+c. Weighting its density by L_1^a multiplies mass by (a+1+c)_a and increases its shape by a. Adding G_2 increments the shape by c. Inductively, just before weighting L_i^a the shape is 1+(a+c)i. Hence E prod L_i^a/(a!)^r=P_r(a,c). Reversing the increments gives the corresponding right-only formula. Grouping each binomial by its z linear factors gives the independent gamma representation

    P_r(z,c) = ((z+c)^z/z!)^r prod_(l=1)^z (1+l/(z+c))_r.

Thus R_r is the normalized correlation of the two gamma products, not a gratuitous division by factorials. It is also asymptotically critical: the polynomial exponent of P_r(a,c) P_r(b,c), after extracting (r!)^(a+b) and its exponential scale, is exactly nu=a(a+1)/(2(a+c))+b(b+1)/(2(b+c)). This matches the exponent of A_r in the prior [sharp-growth theorem](overlap-one-sharp-growth-agent50.md). Conditional on that theorem, a positive quotient would be compactly supported, with a nonzero atom at its upper endpoint. The exact negative determinants do not depend on that asymptotic theorem.

## 2. First-order large-gap expansion

Fix r,a,b, and scale all gamma increments by c. Put E_k=G_k/c-1; these variables are independent, centered, have variance 1/c, and their centered moment of degree j>=2 is O(c^(-ceil(j/2))). Indeed their cumulants of degree j>=2 equal (j-1)!c^(1-j), and expanding moments into partitions with no singleton blocks proves the bound. The independent variables X/c,Y/c have moments of order O(c^-j).

The scaled left and right products are polynomials F(E,X/c), J(E,Y/c). At E=0 and X/c=Y/c=0 their values are F_0=(r!)^a and J_0=(r!)^b. All expansions below are finite. In the covariance E[FJ]-EF EJ the first-order contributions arise only from the product of linear terms in the SAME E_k. Constant terms cancel; terms involving X or Y alone cancel by independence; every other cross-term of total E-degree >=3, or with an additional factor X/c or Y/c, is O(c^-2) by the centered-moment bound. Therefore

    Cov(F,J)/(F_0 J_0)
      = (1/c) sum_k (partial_k F_0/F_0)(partial_k J_0/J_0)+O(c^-2).

Here the derivative notation means derivatives of the respective polynomial evaluated at the origin. Explicitly these logarithmic derivatives are a sum_(i>=k)1/i and b sum_(j<k)1/(r+1-j). Since EF EJ=F_0 J_0(1+O(c^-1)), the leading coefficient of R_r-1 is ab times

    sum_(1<=j<i<=r) (i-j)/(i(r+1-j)).

Write i-j=i+(r+1-j)-(r+1). The two linear numerator contributions each sum to r-H_r. The remaining double reciprocal sum is

    sum_(p,q in [r], p+q>r+1) 1/(pq)
       = H_r^(2)-2H_r/(r+1).

To see this, subtract the sum over p+q<=r+1 from H_r^2 and use sum_(p+q=k)1/(pq)=2H_(k-1)/k, then the elementary identity 2 sum_(k=1)^n H_(k-1)/k=H_n^2-H_n^(2). The resulting coefficient is 2r-(r+1)H_r^(2), as claimed. The O(c^-2) error is uniform over any fixed finite range of r.

## 3. Positive tangent law and fixed-order positivity

The exact second forward difference is

    S_(r+2)-2S_(r+1)+S_r = 1/((r+1)(r+2)^2)
      = integral_0^1 x^r (1-x+x log x) dx.

The numerator is positive on 0<x<1, with a double zero at 1; rho is positive, bounded at both endpoints, and integrable. The asserted integral representation of S_r has the same second differences and S_0=S_1=0, proving equality for all r. Put kappa=integral (1-x)rho(x) dx=2-zeta(2), by expanding 1/(1-x) in a geometric series and integrating x log x. Also lambda=integral rho(x) dx=zeta(2)-1: in the identity for S_r, let r tend to infinity after subtracting kappa*r; dominated convergence and H_r^(2)=zeta(2)-1/r+O(r^-2) give the value.

Define W_c=exp(ab*kappa/c) product_(i=1)^N Z_i, with N Poisson(ab*lambda/c), Z_i iid on (0,1) of density rho/lambda, all independent. Its moments are exactly exp(ab S_r/c), so the entire rooted quotient matches a genuine positive-law family through first order in 1/c for each r.

For fixed size n and fixed shift s>=0, the Hankel matrix of R is the all-ones matrix plus (ab/c) times M=(S_(i+j+s)) and O(c^-2) entrywise. On the zero-sum subspace, for nonzero real v with sum v_i=0,

    v^T M v = integral_0^1 x^s (sum_i v_i x^i)^2 rho(x) dx > 0.

The constant and affine terms in S_(i+j+s) cancel. Strict positivity follows because a nonzero polynomial has finitely many real zeros. Decompose into the line of the all-ones vector and its orthogonal complement. The line block has positive limit n, the cross block is O(c^-1), and the complement block is (ab/c) times a positive definite fixed form plus O(c^-2). Its Schur complement is therefore positive definite for sufficiently large c. This applies to every fixed ordinary and shifted size (indeed every fixed nonnegative shift). It is not a uniform-in-size claim and does not contradict the exact negative determinants at finite c.

## 4. Exact obstruction

For completeness the counting recurrence used in the replay is derived directly by insertion. For j occurrences let F_j(h) count extensions with h+b vertices after the final anchor (F_1(0)=1, support 0<=h<=(j-1)b). With d=a+b+c,

    F_(j+1)(h') = sum_(h>=0) F_j(h) binom(jd-h-b+a,a)
                         binom(h+b-h'+c-1,c-1) binom(h'+b,b).

The first binomial inserts the new a-chain before the old anchor, the second interleaves the old tail elements preceding the new anchor with the c-1 new middle vertices, and the third inserts the new b-chain after the new anchor. Deleting the new vertices recovers the old extension uniquely. Sum F_(r+1) to obtain A_r. For c=0 in polynomial checks, use the gamma-bridge extension and the zero-fold convolution (identity), which follows also by polynomial continuation of the binomial kernel.

The replay computes the exact quotient fractions, scales each Hankel matrix by a common positive integer denominator, and uses fraction-free Bareiss elimination without pivoting. All earlier leading determinants are positive and the indicated determinant is negative. At a=b=1,c=3 the exact last rational LDL pivot (the ratio of successive determinants) is

    -17102970161475969614013802105335835431358864017344716927932495800058042088999860378515456
    /602841681983417587365445010722106847229038716630517264939761541944505380367018541181440727015625.

This single explicit negative pivot with the previous positive pivots certifies the method obstruction. The script additionally checks 54 exact leading-two polynomial coefficient identities (a,b=1..3,r=1..6) and 48 independent small gamma-monomial expansions, all PASS in local CPython. These finite checks support but do not replace the analytic tangent proof.

## Remaining proof gate

The independent *critical* rooted-gamma factorization cannot establish Conjecture 10.6 for the cited nonrooted parameters. This narrows the available positive product routes: a successful factorization must retain extra smoothing beyond the critical rooted shapes, use dependent factors, or use a direct positive law for A. The prior compact normalization by factorial ratios and shifted-cumulant route remain logically unaffected. Neither the negative quotient determinants nor the positive tangent establishes or refutes unnormalized positivity. Independent review and novelty check requested; no original-count increment.
