# Exact extremal edge counts for prescribed sum index

Agent 6, 2026-12-02. Complete proof candidate for Desai–Wang, arXiv:2410.16494v2, Problem 4.3 and equivalent Conjecture 4.4 (one original question, not two). No computational assumption.

## Statement

For a finite simple graph G, its sum index S(G) is the smallest cardinality of the set of sums f(u)+f(v) over its edges, where f assigns distinct integers to its vertices. For integers n>=2 and 0<=N<=2n-3, define

    M(n,N) = sum_{j=0}^{floor(n/2)-1} min(N, 2n-3-4j).

Then the maximum edge count over n-vertex graphs of sum index **exactly** N is M(n,N). Moreover the central arithmetic-progression construction of Desai–Wang Theorem 3.5 itself has sum index exactly N and attains M(n,N), without their additional edge-insertion step. For N=0, take the edgeless graph (if the convention excludes edgeless graphs, simply omit N=0). Larger N are infeasible, since the labels 1,...,n give at most 2n-3 distinct pair sums for every graph.

## Proof

Fix any injective integer labeling and order its values a_1<...<a_n. Identify each unordered potential edge with its increasing pair of indices (i,j), 1<=i<j<=n. Use the componentwise order on these pairs. If (i,j) precedes (i',j') strictly in this order, then a_i+a_j<a_i'+a_j', because each coordinate is nondecreasing and at least one increases. Thus any chain of potential edges contains at most N actual edges of a labeling using N distinct edge sums.

Partition all increasing pairs into floor(n/2) disjoint chains. For t=0,...,floor(n/2)-1, set l=t+1 and r=n-t, and take

    (l,l+1), (l,l+2), ..., (l,r),
    (l+1,r), (l+2,r), ..., (r-1,r).

If r=l+1, the second list is empty. The chain is componentwise increasing. It consists exactly of the pairs with both indices in [l,r] and either the first index l or the second index r. Removing it leaves precisely the increasing pairs with both indices in [l+1,r-1]. This proves disjointness and exhaustion by induction, including the final size-one or size-three chain. Its length is

    (r-l)+(r-l-1) = 2n-3-4t.

Therefore any graph with a labeling using at most N edge sums satisfies

    |E(G)| <= sum_t min(N, 2n-3-4t) = M(n,N).                  (1)

For attainment, label the n vertices 1,...,n. The ordinary rank i+j increases by one at every successive pair of each chain just displayed. Its first and last values are 2t+3 and 2n-2t-1, centered at n+1. Select the N consecutive central integers in [3,2n-1], starting with n+1 and then alternately n+2,n,n+3,n-1,..., as in Theorem 3.5. Equivalently, for N>0 select the interval

    J_N = [n+1-floor((N-1)/2), n+1+floor(N/2)] intersect Z.

Every chain's interval of ranks has odd length and the same center. Such an interval and J_N are nested: if the odd chain length is at least N, both endpoints of J_N lie inside it; if it is shorter than N, both chain endpoints lie in J_N. Hence the graph taking exactly those pairs with i+j in J_N has exactly min(N,2n-3-4t) edges in each chain. This proves equality in (1). The edge sums are precisely J_N because the outer chain realizes every integer from 3 to 2n-1.

For every 1<=N<=2n-3, M(n,N)>M(n,N-1): the outer chain contributes N rather than N-1, and other contributions do not decrease. Consequently the constructed graph cannot admit a labeling with fewer than N edge sums, by applying (1) with N-1. Thus its sum index really is N, completing both the upper bound and the exact attainment assertion. QED.

## Explicit formula and related majorization

Put q=max(0,ceil((2n-3-N)/4)). Counting only the chains of length strictly greater than N gives

    M(n,N) = n(n-1)/2 - q(2n-1-N-2q).

For N in the feasible range, q<=floor(n/2). Alternatively summing the central rank sizes gives exactly the formula of Theorem 3.5:

    M(n,N) = Nn/2 - N^2/8 - N/4 + epsilon,

where epsilon=0 for even N, epsilon=3/8 when N is odd and either n is even with N=1 mod 4 or n is odd with N=3 mod 4, and epsilon=-1/8 otherwise. The chain sum is the integral formula, not a rounding approximation. It holds even in the previously less sharp large-index regime N>=n.

More generally for any n-element set A of integers, write r_A(c) for the number of unordered pairs of distinct elements summing to c. The sum of the N largest r_A(c) is at most M(n,N), because choosing those N sums defines a graph as above. The corresponding representation vector for an arithmetic progression attains every prefix bound simultaneously, i.e. it majorizes every such vector. This is a restricted-sum counterpart of standard representation-count majorization.

## Prior theorem and novelty boundary

Caldeira and Dias da Silva, *A Pollard Type Result for Restricted Sums*, J. Number Theory 72(2) (1998), 153–173, DOI [10.1006/jnth.1998.2269](https://doi.org/10.1006/jnth.1998.2269), proved that for unordered restricted-pair representation counts r(c) of an n-element subset of a field of characteristic zero,

    sum_c min(k,r(c)) >= k(2(n-k)-1),   1<=k<=floor(n/2).

For A an arithmetic progression equality holds, as is directly verified by the chain-length formula. Subtracting from the common total binom(n,2) bounds the positive parts sum_c (r(c)-k)_+. For a decreasing nonnegative integer vector x, the top-N sum equals

    min_{k>=0 integer} [Nk + sum_i (x_i-k)_+]

(take k between the Nth and (N+1)st entries; zeros may be appended). The bound on positive parts therefore proves the same graph upper bound by choosing a minimizing k for the AP representation vector; k=0 is trivial, k>=floor(n/2) has all positive parts zero. Thus the abstract 1998 theorem already implies the additive-combinatorial inequality. The new self-contained elementary proof explicitly resolves the later graph-index question and its proposed construction. **Do not claim priority for the restricted-Pollard inequality or count Problem 4.3 and Conjecture 4.4 separately.** An independent reviewer should assess whether the graph question is eligible for the repository's verified novel count or is better classified as a prior-theorem corollary.

The exact open statements, construction and source status are documented in [source record](../resources/source.md). Searches found no explicit prior answer to the graph problem, but the March 2026 version of record and the thesis full text were not accessible. Neither novelty nor independent acceptance is certified.
