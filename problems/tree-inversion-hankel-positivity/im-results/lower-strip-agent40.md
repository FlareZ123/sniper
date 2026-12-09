# Uniform lower-edge log-concavity and a partition transfer for normalized inversion minors

Agent 40, 2026-12-01. Analytic companion to [the exact support theorem](support-review-agent40.md) and [the first lower-edge inequality](low-edge-agent40.md). Independent review and priority pending. The theorem covers an expanding lower strip at every order, not the full interior log-concavity conjecture.

## Statements

For arbitrary strictly increasing nonnegative index lists I=(i_1,...,i_r), J=(j_1,...,j_r), write D=det[a_(i_a+j_b)], a_n=I_(n+1)(q)/n!, L=val(D), c_L=[q^L]D, and R_l=[q^(L+l)]D/c_L (zero outside support). Set N=i_r+j_r. The one-unit weights w_t from the preceding lower-edge theorem are
w_t=a_in m_in m_out/(a_out+m_out), on the integer times -i_r<t<j_r. Let W=sum w_t and w_*=max w_t.

For k>=1, put K=k+1. If W/w_* >= 663552 K^3, then R_(k-1),R_k,R_(k+1)>0 and

    R_k^2 > R_(k-1) R_(k+1).

In particular, the sufficient condition N >= (2+7962624 K^3)^2 works uniformly over the order r and all gaps. Thus every fixed number of coefficients above the valuation is eventually strictly log-concave as the largest entry index tends to infinity, without requiring the smallest entry index or any particular gap to grow. More precisely, the proof gives a Poisson-type coefficient estimate R_l=(W^l/l!)(1+epsilon_l), with |epsilon_l|<=1/(32K) for 0<=l<=K under the condition.

An exact finite-state transfer also computes R_0,...,R_K using partition states of size at most K, without expanding the full determinant or truncating its entries at the potentially enormous valuation L.

## Defect partitions and a useful transition bound

In the positive exterior-power expansion of the support theorem, subtract the minimal array (the active heights are 0,...,m-1). The resulting nonnegative defects, read from the highest path down, form a partition lambda(t). Its nonzero parts correspond only to paths strictly interior to their respective birth-death intervals. The total excess degree is sum_t |lambda(t)|. At each step t to t+1, the m surviving paths have consecutive baseline row indices x and column indices y, starting difference a=x_min-y_min in {0,1,2}: birth, ordinary, death. The normalized transition weight is

    T_(a,m)(lambda,mu) =
      det[1/(a+lambda_i-mu_j-i+j)!]_(1<=i,j<=m)
      / det[1/(a-i+j)!]_(1<=i,j<=m),

padding partitions with zeros and taking negative reciprocal factorials as zero. The order of both row and column indices has been reversed, so no sign remains. A birth or death removes/adds a fixed bottom part zero. Thus the same partition can be passed between successive surviving sets. Transition weight is zero unless mu_i<=a+lambda_i for all i.

Let nu=(a^m)+lambda, d=ma+|lambda|. The skew-tableau determinant formula identifies the numerator with f^(nu/mu)/(d-|mu|)!, where f counts standard tableaux. For completeness, this follows by counting monotone coordinate walks from the strictly decreasing positions mu_i-i to nu_i-i: the unrestricted count is a multinomial, and the reflection involution at the first collision cancels all other endpoint permutations, leaving the determinant. Given mu inside nu, prepend a fixed standard filling of mu to a standard skew filling of nu/mu, using labels 1,...,|mu| first. This injection gives f^(nu/mu)<=f^nu. The ratio with mu=empty is at most 1: the Vandermonde row formula gives

    T_(a,m)(lambda,empty)
      = product_{(i,j) in lambda} (m+j-i)/(h_(i,j)(a+m+j-i)) <= 1,

where h_(i,j) is the hook length. (The ratio of Vandermondes is the ordinary Schur specialization s_lambda(1^m), and the ratio of row factorials is the product of reciprocal a+m+j-i.) Consequently

    0 <= T_(a,m)(lambda,mu) <= (ma+|lambda|)^|mu|.        (1)

The empty-target case is included. This bound is valid for a=0, including size zero with exponent zero interpreted as 1.

## Clusters of nonzero defect

A defect array decomposes uniquely into maximal intervals of consecutive integer times with a nonempty partition. Distinct clusters have at least one zero time between them, hence their affected transitions do not overlap and their weight ratios multiply.

A cluster starts at an interior time t with a_in>=1: the incoming partition is empty, so a birth (a=0) cannot start it. Such a time has w_t>0. If m_t is the number of active paths at t including any fixed bottom path, then m_in=m_t, m_out>=1, and

    m_t/3 <= w_t <= 2m_t <= 2r.

A mass-s cluster has at most s times. Along it the active count changes by at most one at each step, and |lambda|<=s. Formula (1) bounds its entire weight by ((9s+6)w_t)^s: each positive target part contributes at most 2(m_t+s)+s <= (3s+2)m_t <= (9s+6)w_t; the last transition to empty contributes at most one. For each fixed starting time, the number of partition sequences of total mass s is at most 3^(s-1). Indeed for h positive sizes there are binom(s-1,h-1) compositions, and p(d)<=2^(d-1) for the partition counts. Sum over h. For s>=2, 3(9s+6)<=36s. Therefore if Q_s is the sum of weights of all individual mass-s clusters (with zero defects elsewhere), then

    Q_1=W,  Q_s <= (36s)^s sum_t w_t^s
                   <= (36s)^s W w_*^(s-1)   (s>=2).        (2)

The weights are positive; allowing independently chosen clusters with overlaps and repetitions only enlarges the coefficient sum. Every true h-cluster configuration occurs h! times among ordered clusters. Thus

    R_l <= [z^l] exp(W z + sum_{s>=2} Q_s z^s).             (3)

For a lower bound, use only l singleton clusters at pairwise distinct nonadjacent eligible times. Their sum is at least W^l/l! times 1-3 binom(l,2) w_*/W. To see this, among all ordered l-tuples with product weights, the sum where a prescribed pair is equal or adjacent is at most 3w_* W^(l-1); apply the union bound and divide by l!.

## Polynomial lower-strip bound

Let eta=w_*/W, and fix 0<=l<=K. Dividing (3) by W^l/l!, the contributions of a total bad-cluster mass u contain the falling factorial (l)_u/W^u <= (l/W)^u. Hence the relative upper bound is

    R_l/(W^l/l!) <= exp(sum_{s=2}^l Q_s (l/W)^s).

For 2<=s<=K, s^2<=4*3^(s-2), giving (36s)^s<=4*36^2*(108K)^(s-2). From (2),

    sum_{s=2}^l Q_s (l/W)^s
      <= 4*36^2*l^2*eta/(1-108 K l eta)

whenever the denominator is positive. If eta<=1/(663552 K^3)=1/(512*36^2 K^3), the denominator is at least 1/2, and the exponent is at most 1/(64K). The bound exp(x)-1<=2x for x<=1/2 and the singleton lower bound now yield

    |R_l/(W^l/l!)-1| <= 1/(32K)  (0<=l<=K).

The comparison series W^l/l! has LC ratio (k+1)/k at center k. For delta=1/(32K), (1+1/k)(1-delta)^2>(1+delta)^2, since (1-delta)^2>4k delta. This proves strict LC.

To remove dependence on the individual weights, the N-1 interior times contain at most r-1 births, so W>=(N-r)/3. For each death j_a with 2<=a<=r-1, the corresponding time is positive and eligible, with m_t=r-a+1. Therefore W>=(r-2)(r+1)/6 for r>=2. Since w_*<=2r,

    W/w_* >= max((r-2)/12,(N-r)/(6r)) >= (sqrt(N)-2)/12

when N is large enough that W>0. The final inequality follows by splitting at r>=sqrt(N). The stated polynomial-in-K sufficient threshold follows. Constants are intentionally conservative; the exact cluster and singleton bounds are stronger in individual examples.

## Exact transfer implementation and evidence

[Partition transfer checker](../sims/tree_inversion_defect_transfer_agent40.py) implements the determinant ratios using factorial Schur functions, which makes the state calculations independent of matrix dimension except for arithmetic. To derive the implementation, multiply row x_i=a+i-1+lambda_(m-i+1) by x_i!, so each column is the falling factorial (x_i)_(j-1+mu_(m-j+1)). Factor out the Vandermonde; the remaining ratio is the factorial Schur s_mu(x|0,1,2,...). Its semistandard-tableau formula has a factor a+lambda_(m-T+1)-(j-i) for a cell (i,j) with entry T. The cells with T<=m-len(lambda) form a subpartition rho, contributing s_rho(1^(m-len(lambda))) times the product of a-(j-i). For each remaining label in order, add a horizontal strip weighted by the product of a+lambda_(m-T+1)-(j-i). Multiply by the explicit hook-content row ratio above. This is a finite sum over subpartitions of mu and never needs an m-by-m matrix. Individual factorial-Schur terms can be signed; the final ratio is nonnegative by the determinant formula.

Starting and finishing at the empty partition, propagate these ratios, incrementing the excess counter by the size of the new partition. Only partitions of size <=K and length at most the number of free active paths are needed. This computes every R_l through l=K exactly. The script compares 1977 transition ratios (a=0,1,2; m=1,...,6; defects of size <=4) with independent rational Gaussian-elimination determinants. Forty seeded full-minor comparisons through offset 5 also pass. For I=J=(0,...,199), the first seven excess-degree coefficients are computed exactly and all six LC centers pass; the ratios R_l*l!/W^l are approximately 1,1,1.00002464,1.00007393,1.00014786,1.00024644,1.00036967,1.00051758. This high-order calculation is finite corroboration only.

The infinite lower-strip theorem uses the analytic cluster bound, not these tests. No claim is made for all interior coefficients.
