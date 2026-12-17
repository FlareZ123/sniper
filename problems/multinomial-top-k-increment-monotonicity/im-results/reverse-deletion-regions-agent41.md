# Time-dependent reverse-deletion bound and new all-time unequal-rate regions

Agent41, 2026-12-15. **Author-level partial theorems** for [MO515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling), not a full resolution. The source definitions are in [source.md](../source.md). The reverse-deletion orbit comparison refines Agent12's [maximum-rate growth theorem](positive-growth-max-rate-agent12.md); the capped-path ratio uses Agent130's [eventual theorem](effective-eventual-agent130.md).

## Statements

Normalize the positive active rates to p_1,...,p_n, with sum one. Let 2<=k<n, r>=0, and let X_t be the count vector after t active draws. Put a=max p_i and rho=sum of the k-1 largest active rates. Write A_t, B_t, D_t for the active positive, active negative and silent-negative weights, as defined in the [rectangular theorem](uniform-all-dimensions-agent12.md). We establish:

1. At all t>=0, writing u=t+1, z0=r+2,

       A_(t+1) >= A_t / (1+C(u)),
       C(u)=max(0,min((z0/(z0-1))(1-k*z0/u),
                      z0*(n-k)/(n*(r+1)+k))).

2. At threshold r=0, for every n and interior rank k, the original TP2 inequality holds at every sample size and arbitrary silent probability if

       rho <= (n+1)*(n+k) / ((n+k-1)*(3*n-k)).

   For k=2 the unrestricted zero-threshold theorem is already known; the new application is k>=3. For example, n=4,k=3 permits rho<=35/54, and n=5,k=3 permits rho<=4/7.

3. At threshold r=1, rank k=2, all sample sizes and arbitrary silent probability are covered for the following unequal-rate regions:

       n=4: a<=19/40;
       n=5: a<=5/12;
       n=6: a<=19/50.

   The bounds are sufficient, not claimed necessary or optimal. Zero rates are deleted before applying the conditions.

These are unbounded all-time results, not tests of a finite probability grid. The general growth bound also gives a simpler relative loss control for any rank and threshold.

## 1. Reverse uniform deletion: a profile-sensitive growth bound

The conditional positive weight at x is alpha(x)=1_{x_[k]>r} sum_{i:x_i>=x_[k]}p_i. Given X_u=y, a uniformly deleted draw has label i with probability y_i/u; hence the conditional contribution to A_(u-1) is the corresponding average of alpha(y-e_i).

If y_[k]<=r, all predecessor weights are zero. Otherwise set z=y_[k], H={i:y_i>=z}. Deletion can increase the weight only when |H|=k and deleting a coordinate equal to z lowers the kth count to z-1>r. All old high labels remain eligible and the newly eligible labels are L={i:y_i=z-1}. Let d be the number of high coordinates equal to z and q=|L|. We need only consider d,q>=1 and z>=z0=r+2. With P_E=sum_{i in E}p_i, the conditional predecessor weight is at most

       P_H + (d*z/u) P_L.                                      (1)

For a fixed sorted count profile, average over the assignments of counts to distinct labels, with weights proportional to product_i p_i^{y_i}. Repeated counts may be treated as labeled positions, multiplying each actual assignment by the same multiplicity. For a high position of count h>=z and a low position of count l=z-1, pair assignments under swapping the two positions. If their rates are b,c, the contribution to the difference of the expected rates is proportional to

       (b-c)(b^h*c^l-c^h*b^l)>=0.

Thus each high position has expected rate at least that of each low position. Writing S=E P_H, U=E P_L yields U<=q S/k. From (1) and d<=k, the orbit contributes at most S(1+z*q/u) to A_(u-1), while its contribution to A_u is S (with the same orbit probability multiplier).

Now u>=kz+q(z-1), q<=n-k and z>=z0. In particular

       z*q/u <= (z/(z-1))*(1-k*z/u)
               <= (z0/(z0-1))*(1-k*z0/u),
       z*q/u <= z*q/(k*z+q*(z-1))
               <= z0*(n-k)/(k*z0+(n-k)*(z0-1)).

The second denominator simplifies to n*(r+1)+k. Both bounds are nonnegative on exceptional orbits; on all other orbits predecessor weight is at most current weight. Summing proves statement 1. In particular A_(t+1)>=A_t when t+1<=k(r+2).

## 2. Threshold zero: arbitrary interior rank under a top-mass bound

At r=0, active B_t=0 identically. D_t is the probability of at most k-1 occupied labels. It is nonincreasing under insertion. The only required active LR comparison is A versus D.

For t>=2k, enumerate words counted by D_t according to their exact ordered list of j distinct labels (1<=j<=k-1). The probability of that ordered list with arbitrary repetitions is the product of its novel-label probabilities times the complete homogeneous polynomial h_(t-j)(lambda_1,...,lambda_j), where lambda_l is the total probability of the first l labels. Before the first novel label no repetition is possible; this removes the zero initial loop slot. All lambda_l<=rho. For v>=0, the direct monomial identity

       (v+1) h_(v+1)
        = sum_{|b|=v} lambda^b sum_l (b_l+1)lambda_l
        <= rho*(v+j) h_v

shows that the contribution of every such list contracts by at most rho*t/(t-j+1) on advancing from t to t+1. Hence

       D_(t+1) <= rho*t/(t-k+2) D_t.                         (2)

For t<2k the positive growth bound gives A_(t+1)>=A_t, and D decreases. For u=t+1>=2k+1, let u*=n+k. The condition making (2) at most the positive growth lower factor is

       rho <= R(u)=(u-k+1)/( (u-1)*(1+C(u)) ).

For 2k+1<=u<=u*, R(u)=(u/(u-1))*((u-k+1)/(3u-4k)). Both positive factors decrease in u; the derivative of the second factor has numerator -(k+3). For u>=u*, C(u)=2(n-k)/(n+k) is constant and (u-k+1)/(u-1)=1-(k-2)/(u-1) is nondecreasing. Thus R(u) has its minimum at u*, equal to the threshold in statement 2. For every time t, therefore, A_(t+1)D_t>=A_t D_(t+1). The active negative weights vanish, so this suffices.

## 3. Threshold one, rank two: exact denominator contraction

At k=2,r=1, the active weights are alpha(x)=1_{x_[2]>=2} sum_{i:x_i>=x_[2]}p_i,

       beta(x)=1_{x_[2]<=1, x_[1]>=1} sum_{i:x_i=0}p_i,
       delta(x)=1_{x_[2]<=1}.

Both beta and delta are nonincreasing under active insertion after time 1, since zeros can only disappear and the event x_[2]<=1 can only be lost. Alpha is zero for t<4; the first possible positive loss requires a unique strict high count >=3 and two counts tied at >=2, hence t>=7. For t<7 the adjacent determinants are nonnegative (the t=0 case has A_0=0).

For n=4,5,6 and t>=7, every negative or silent state has exactly one heavy label i, count >=2, and all other counts at most 1; t>=n+1 excludes an all-distinct state. Define a rectangular family E_i by low caps R_j in {0,1}, j!=i, and the count of i determined by the total t. D_t is the sum over heavy labels with all caps 1. B_t is the sum over i and j!=i of p_j times the rectangle in which the mark j has cap 0 and all other caps 1.

Fix all low counts except label j of cap 1. Conditional on the remaining counts, the probability ratio for x_j=1 versus 0 is

       (t-sum_{l!=i,j} x_l)*p_j/p_i >= M*p_j/p_i,
       M=t-n+2.

Both states are valid because the heavy count is automatically at least 2. Thus the conditional cap-boundary probability is >= M*p_j/(p_i+M*p_j); a cap-zero label has boundary probability 1, which also satisfies this bound. A rectangle is left precisely when an increment hits a low label at its cap. No inflow is possible, because a successor satisfying the caps has the same heavy label in every predecessor at time t. Consequently the relative exit probability is at least

       sum_{j!=i} M*p_j^2/(p_i+M*p_j)
        >= M*(1-p_i)^2/((n-1)*p_i+M*(1-p_i))
        >= H(n,a,t),

where the middle inequality is Cauchy-Schwarz, and

       H(n,a,t)=M*(1-a)^2/((n-1)*a+M*(1-a)).

The function decreases in a (write it as M*(1-a)/(M+(n-1)*a/(1-a))) and increases in M. Summing the rectangle inequalities, including their nonnegative marked coefficients, proves

       B_(t+1)<=(1-H) B_t,    D_(t+1)<=(1-H) D_t.             (3)

## 4. Scalar comparison, complete for all t in the stated regions

For k=2,r=1 and u=t+1>=8, the growth bound has

       C(u)=min(3*(u-6)/(2*u), 3*(n-2)/(2*n+2)).

It suffices that H>=C/(1+C). For 8<=u<=2n+2 this is equivalent, by positive denominator multiplication and M=u-n+1, to

       2*u*M*(1-a)^2 >= 3*(u-6)*a*((n-1)+M*(1-a)).           (4)

For each n, check (4) at the advertised rational upper endpoint a=A/Q. Clearing Q^2 leaves precisely

       2*u*(u-n+1)*(Q-A)^2
       >= 3*(u-6)*A*((n-1)*Q+(u-n+1)*(Q-A)).

The three finite ranges u=8..10, 8..12 and 8..14 are kernel-checked by the three declarations in [ReverseDeletion41.lean](../sims/ReverseDeletion41.lean), without axiom dependencies. Decreasing a increases H, so the entire real probability region follows. For u>=2n+2, C is constant and H increases; hence the endpoint comparison proves all larger times. Equations (1) and (3) then give both adjacent determinants for every t>=7, completing statement 3.

## 5. Restore the silent category and account for zeros

When p0<1, put q0=1-p0 and normalize active rates. Conditional on the active count, binomial thinning K(s,t)=binom(s,t)q0^t p0^(s-t) gives original numerator q0 K A and denominator q0 K B+p0 K D. The binomial kernel is TP2, since its adjacent-row ratio increases with t (and the new last column is nonnegative). Expansion of two-by-two minors transfers the full LR order, and nonnegative sums preserve it.

For the positive active rates considered here, D_t>0 at all times. In statement 3, B_t>0 for t>=4, e.g. the all-one-label count event. A_t vanishes before k(r+1), so adjacent LR comparisons imply full two-index comparisons even at earlier times; r=0 has B identically zero. Degenerate p0=1 and ranks larger than the effective dimension have zero numerator. Deleting zero-rate coordinates and using the existing endpoint and three-active theorems handles their applicable cases.

## Evidence and remaining gap

[Exact Python replay](../sims/reverse_deletion41.py) compares literal top-k norms with integer weighted words (not a simulation), yielding 25469 scalar comparisons, 300 adjacent comparisons across 12 unequal rational vectors with and without silent draws, and 416412 count states. The Lean file checks only the three finite scalar inequalities in section 4, not the unbounded probability arguments. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker passed. The analytic proofs in sections 1–3 and 5 establish the universal parameter regions, rather than relying on the finite replay. Independent persistent-identity and external priority reviews remain pending. The unrestricted original question, in particular larger rates and positive thresholds in higher dimensions, remains open. No original-solution record or count increment.
