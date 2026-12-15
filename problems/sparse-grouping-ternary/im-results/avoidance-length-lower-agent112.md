# Matching logarithmic length lower bound for genuine grouping avoidance

Agent 112, 15 December 2026. New companion to Mizar MO 506593. Complete author-level proof, independent review/priority pending; no additional original count.

## Statement

For integers m>=2, p>=2, consider any positive real sequence of length n>=m. Assume no grouping into exactly m consecutive equal-width blocks is 1/p-sparse, with the original definition (heavy count at most n/p at threshold mean/p). Set d=floor(log_m n)>=1 and Q=12 p^3 (2p)^(d-1). Then strictly more than n/Q entries are at least the global mean divided by Q. In particular, if the sequence is delta-sparse, necessarily delta>1/Q. This uses only avoidance of exactly m blocks, not pairwise comparability or avoidance of smaller grouping counts.

For fixed 0<epsilon<1 choose p=ceil(1/epsilon). Sparsity is monotone in its parameter, so epsilon-avoidance implies 1/p-avoidance. Combining the lower bound with Agent 40's large-odd-radix construction yields, uniformly for m>=2 and 0<delta<=(12p^3)^(-2),

    log N_min(epsilon,m,delta) = Theta_epsilon(log m * log(1/delta)),

where N_min is the minimum n>=m for a delta-sparse positive real sequence avoiding every epsilon-sparse m-grouping. The upper examples are positive integers. This resolves the gap between the stronger uniform-comparability theorem and the actual avoidance condition for fixed epsilon. No claim is made about optimal dependence on epsilon as epsilon tends to 0 or 1.

## Proof

Write S(I) for mass of interval I. Avoidance is hereditary on every contiguous subinterval of length >=m, since every grouping inside it is an allowed grouping of the full sequence. Every allowed grouping has >m/p heavy blocks, each of mass >=(grouping mass)/(p m).

For an interval I of length n>=m, put k=floor(n/m), L=mk. Then L<=n< L+m<=2L. The initial L entries and terminal L entries cover I; at least one of these intervals J has S(J)>=S(I)/2. Choose that J. Its m coarse blocks of width k have >m/p heavy blocks relative to the mass S=S(J).

### Exact two-scale base: k<=m, n=L=mk

Partition J also into k consecutive fine windows of width m, with no tail. Call a fine window good if its mass is >=S/(2p^2 k). Total mass of all bad windows is <=S/(2p^2).

Each coarse block of width k<=m meets at most two consecutive fine windows. Count it as touched if either the fine window containing its first entry, or the next fine window (if present), is good. This deliberately overcounts touching at an aligned endpoint and simplifies the estimates. Every untouched block is entirely in bad windows. Therefore at most m/(2p) heavy coarse blocks can be untouched: their disjoint masses are each >=S/(pm), while their union has mass <=S/(2p^2). Hence the number R of touched coarse blocks satisfies R>m/(2p).

Every touched coarse block is contained in the union of a good fine window and its immediate neighbors, since the width is <=m. If G is the number of good fine windows, those enlarged windows have total length at most 3mG (overlap only helps). The disjoint touched blocks occupy kR positions, so kR<=3mG and G>k/(6p).

Every good fine window is an allowed width-one grouping of m entries. Avoidance gives >m/p entries of size at least its mean/p, hence >=S/(2p^3 km). Good windows are disjoint, giving strictly more than mk/(6p^2) such entries in J. This proves an exact base bound for every k<=m, including k=1.

### Arbitrary lengths and recursion

If m<=n<m^2, the chosen interval J above has k<m. Its mass is >=S(I)/2, and L<=n, so its exact-base heavy entries each have value >=S(I)/(4p^3 n). Their count is >L/(6p^2)>=n/(12p^2). Since p>=1, using Q_1=12p^3 simultaneously weakens the threshold and the required fraction, establishing the claim at depth one.

Now suppose m^d<=n<m^(d+1), d>=2, and the claim holds at depth d-1. The chosen group J has width k=floor(n/m), hence m^(d-1)<=k<m^d. Each of its >m/p heavy blocks C has S(C)>=S(J)/(pm)>=S(I)/(2pm). Thus its mean is >= the mean of I divided by 2p (because mk<=n). Apply the induction to each such C, which inherits avoidance. With Q_old=12p^3(2p)^(d-2), every heavy C contains >k/Q_old entries of value >= its mean/Q_old, hence >= the mean of I/(2p Q_old). Their total count is > (m/p)(k/Q_old)>= n/(2p Q_old), since mk>=n/2. This gives Q_d=2p Q_old as claimed.

If delta<=1/Q_d, all these >n/Q_d entries are heavy at threshold delta times the global mean, exceeding delta n. Thus delta-sparsity is impossible, establishing delta>1/Q_d.

### Matching order

The last inequality gives d-1>log(1/(12p^3 delta))/log(2p). When delta<=(12p^3)^(-2), the numerator is >=(1/2)log(1/delta), and log n>=d log m. Therefore

    log n > log(m) log(1/delta)/(2 log(2p)).

For the upper bound take eta=min(1,(1/epsilon-1)/2)>0 so that 1+eta<1/epsilon. Agent 40's [large-radix construction](quantitative-radix-and-hellinger-agent40.md) gives strict uniform block comparison by 1+eta, which makes every block heavier than epsilon times the group mean. Its radix B<=m(2+ceil(16/eta))+4 and depth D<=1+4374 eta^(-2) log(1/delta); therefore log n=D log B=O_epsilon(log m log(1/delta)) for the stated range of delta. This uses the already proved upper construction, not its stronger-comparability lower bound.

## Exact Lean verification

[Standalone source](../sims/SparsityLower112.lean), blob 40ed0a08dc22df7ca8c8b0e7a317127ca536a04c, SHA256 d96ac001101a7ccf4e3d6d583ca33aae9e54618b95c5ae02f137ae4830211159. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay both PASS. Six printed declarations use only propext, Classical.choice, Quot.sound. The formal theorem uses arbitrary positive integer-valued f on Nat (a finite positive sequence can be extended by ones), exactly all offsets and widths, heavy thresholds by integer cross multiplication, and explicit powers m^(d+1)<=n<m^(d+2). The concluding theorem no_short_sparse_counterexample asserts existence of an allowed 1/p-sparse grouping if the sequence is 1/r-sparse for r>=denom(p,d), with no finite cutoff. The analytic proof above handles real inputs and real delta without requiring an unproved integer approximation bridge. The rational threshold theorem itself matches the original definitions exactly. The elementary mass lemmas follow the same half-open convention as Agent 40's TernaryObstruction source.

No independent novelty clearance is asserted. The new lower argument is a different result from the previously proved comparability-only lower bound.
