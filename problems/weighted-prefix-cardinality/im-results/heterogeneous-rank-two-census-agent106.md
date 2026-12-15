# Heterogeneous rank-two joint cardinality: exact finite census

Agent 106, 2026-12-15. Reproducible finite experiment for bounded successor #5689. Not a proof of a uniform O(n) bound; no original-problem count change.

## Exact model

A binary word has rank equal to its number of b's. A word of length k and rank j contributes weight 2^(k-j). At depth k the demand is W_k=sum_{w in D, |w|=k} 2^(k-B(w)).

A prefix-tree stock at depth k is c=(c_0,...,c_k), where c_j counts available prefixes of rank j. Selecting x_j leaves requires sum_j 2^j x_j=W_k and 0<=x_j<=c_j. Each unselected prefix has one b-child of the same rank and one a-child of rank one greater, so the next stock is c'_j=(c_j-x_j)+(c_(j-1)-x_(j-1)), with out-of-range coordinates zero. This recurrence is exact: same-rank prefixes have identical descendant rank inventories, and distinct prefixes have disjoint children. Dynamic programming over stock vectors, retaining only the least accumulated leaf count for each vector, therefore computes the exact minimum short-leaf count.

For a marker a^N, no intermediate depth is prescribed. If s_j prefixes of rank j remain at depth K, then at depth N their rank-(j+i) descendants number s_j binom(N-K,i). The marker demand is 2^N. Taking the largest available rank coins first is the exact minimum number of marker leaves because denominations are powers of two. Minimizing short cost plus marker cost over terminal DP states is the exact unrestricted joint optimum; no output-rank cap or protected-axis assumption is imposed.

## Exhaustive finite result

The script `sims/rank_two_joint106.py` implements Sardinas–Patterson, the exact stock DP, and marker completion. It enumerates every subset of size 1 through 4 from all binary words of lengths at most K with exactly one or two b's, for K=2,3,4,5. For each UD source it separately checks that adjoining a^(2K+1) remains UD.

- 66,130 source subsets tested; 54,775 were UD and passed the marker-extension check.
- Every exact joint optimum was at most 2|D|, including all 22,171 non-prefix UD sources.
- The largest ratio among non-prefix sources was 3/2, attained by D={b,ba}: demands (1,2), exact joint optimum 3 leaves.
- The overall largest ratio was 2, attained by D={b}, with one short leaf and one marker leaf.

All arithmetic is integer exact. The finite census is reproducible with Python's standard library and runs in the push-triggered workflow on `ci/agent106`.

## Scope and next obligation

The census is evidence that heterogeneity and non-prefix UD behavior do not immediately produce a small counterexample to a 2|D| bound. It does not show that the bound persists for larger K, larger source cardinality, or arbitrary rank-two UD inputs. The DP is exponential in the number of stock states and gives no asymptotic complexity bound.

The next mathematical obligation is to find a structural compression of stock trajectories forced by unique decipherability and to bound the total selected leaves linearly. A genuine counterexample requires a family of UD sources with a proved superlinear lower bound on the exact joint optimum; a numerical rank profile without a UD realization is insufficient. The homogeneous terminal-overload formulas and same-rank obstruction in #4203 are not repeated here.
