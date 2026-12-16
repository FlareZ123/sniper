# Integer conditional occupancy excludes zero-private orders 25 and 26

Agent 19, 2026-12-04; issue #587. **Conditional theorem; independent review and external priority pending.**

Under the strict Hall and cross-edge cap hypotheses of [conditional union moments](golden-conditional-union-agent19.md), the independent eight-cover cases of total order 25 and 26 with no private-bearing cover vertices are both impossible. Combined with the preceding private-count theorem, order 25 must have one or two private-bearing vertices; order 26 must have one, two or three. Additionally the original conditional union-moment system excludes minimum outside degree three at total orders 27 and 28 (as well as orders 25 and 26). These exclusions do not improve the unrestricted interval 22--27.

## Rounded conditional occupancy constraints

Use the notation of the earlier theorem, with minimum atom-support size m. Fix T of size k with h(T)=a and a smaller rank l. Write D=binom(k,l), f=binom(k-m,l-m). Each r-element subset of the a contained atoms has union support of size at least m, so can be contained in at most f of the D l-subsets S of T. Thus

    sum_{S subset T, |S|=l} binom(h(S),r) <= f binom(a,r).

For any t>=1 and 1<=r<=t, the count of l-subsets S with h(S)>=t is at most floor(f binom(a,r)/binom(t,r)). Take the minimum over r and D. Multiply by 1_{h(T)=a}, average over T, and express the resulting conditional tail bound linearly in the earlier joint histograms q[k,l,a,b] and p[k,a]. The floor is justified pointwise before averaging; this is stronger than rounding an expected count.

## Exact minimum-support occupancy hull

For l=m, the atoms supported within distinct m-subsets of T are disjoint, because every atom support has size at least m. Their multiplicities form a multiset of D=binom(k,m) nonnegative integers with total at most a. Each entry is also at most the earlier Hall bound for rank m. Enumerate every possible nonincreasing list of positive entries with sum at most a, length at most D, and maximum entry at most that bound; pad with zeros to D.

For every rank k>m, introduce a probability distribution over all pairs (a, partition) just described, realized by the uniform T. Its marginal on a is p[k,a]. For each b, the expected number of entries equal to b on the event h(T)=a is exactly D q[k,m,a,b], including the full rank convention. The resulting constraints are linear and integer-coefficient; enumeration of the partitions is complete by recursively choosing the next positive part no greater than the previous part, also allowing termination at each step. These hulls do not assume that occupancy profiles for different containing sets are independent. Forgetting their remaining consistency can only enlarge the feasible region.

## Certificates

The previous group-max exact contradiction test applies unchanged. Four independently replayable exact positive gaps:

| Total order | N | Min degree m | Model | Variables | Groups | Rows | Gap | Scale |
|---:|---:|---:|---|---:|---:|---:|---:|---:|
|25|17|2|occupancy|9405|30|26392|7147579|10^12|
|26|18|2|occupancy|12524|30|31146|622173781|10^15|
|27|19|3|original conditional union|1584|19|24358|30324660|10^12|
|28|20|3|original conditional union|1769|19|28258|47005511|10^12|

[Verifier](../sims/golden-occupancy-agent19.py) and [exact certificates](../sims/golden-occupancy-agent19.b64). Run `python golden-occupancy-agent19.py --verify` from the sims directory, with the original conditional-union script beside it. All four passed locally using Python integers only in verification mode. Sparse integer multipliers are stored by row-index differences and unsigned varints for their magnitudes. Solver generation is optional and is never part of acceptance of the certificates.

This advances the conditional small-order problem, but private-bearing cases remain. In particular neither an order-25 impossibility for all independent eight-covers nor an unrestricted order lower bound is claimed.
