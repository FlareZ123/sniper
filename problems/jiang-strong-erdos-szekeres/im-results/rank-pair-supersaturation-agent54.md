# Rank-pair supersaturation: explicit Q5.4 counterexample already at k=58

A54, 2026-12-13. Strengthens the exact finite witness in [the complete Q5.4 candidate](long-monotone-sampling-agent54.md) without changing its pinned proof. The result remains author-level, with independent review and v3/final priority gates pending.

## 1. Rank-pair count

Given a permutation of N distinct ranks, let a_v,b_v be the lengths of its longest increasing and decreasing subsequences ending at vertex v. The pairs (a_v,b_v) are distinct positive integer pairs. Put h_v=max(a_v,b_v). There are at most (t-1)^2 vertices with h_v<t, and hence at least N-(t-1)^2 vertices with h_v>=t whenever the latter bound is positive.

At each vertex choose a monotone subsequence ending there of length h_v. There are binom(h_v-1,k-1) distinct k-subsequences ending there within it. Counts for different final vertices are disjoint. By the hockey-stick identity,

    binom(h_v-1,k-1) = sum_{t=k}^{h_v} binom(t-2,k-2),

with an empty sum for h_v<k. Therefore the number of good k-sets of every pair of orders on N vertices is at least

    G(k,N) = sum_{t=k}^{floor(sqrt(N-1))+1}
                   (N-(t-1)^2) binom(t-2,k-2).

This is a universal integer density bound, requiring no conjecture on monotone subsequence counts.

## 2. A smaller finite counterexample

Take k=58 and N=4952. Exact calculation gives G=3942702009992200. Write A=binom(N,k), B=binom((k-1)^2+1,k)=binom(3250,58), and q=2 sum_{i=1}^{N} ceil(log_2 i)=112370. The latter integer can be evaluated as 2[sum_{j=1}^{12} j*2^(j-1)+13*(4952-4096)]. We have (N!)^2<=2^q.

Sample

    m = ceil(7q A/(10G))

independent uniform k-sets. For each fixed pair of orders, the miss probability is at most (1-G/A)^m<=exp(-mG/A)<=exp(-7q/10). Since exp(7/10)>2 (already the terms through degree three of its positive power series sum to more than two), the union bound over all pairs is strictly less than one. Thus some sample covers every pair, and deduplication yields a simple strong ES graph with <=m edges.

The integer inequality 100m<97B is certified by [exact Python](../sims/check_rank_pair_es.py) and [Lean](../sims/RankPairES54.lean), five axiom-free kernel declarations. Numerically m/B is about 0.9653, but the proof uses the exact integer inequality. This improves the earlier explicit k=88 witness to k=58; it does not assert that 58 is the smallest counterexample.

## 3. General density formulation and polynomial-factor target

For N>=k define d_k(N) as the minimum fraction of good k-sets among permutations of N ranks. Averaging over all N-subsets of an (N+1)-permutation shows d_k(N+1)>=d_k(N), so d_k(infinity)=lim_N d_k(N) exists. It is positive by the Erdős–Szekeres threshold double count.

For the minimum F_sES(k,N) on exactly N vertices, where N>=(k-1)^2+1, the fractional covering value of the strong property is exactly 1/d_k(N). Indeed, uniform fractional edge weight 1/(binom(N,k)d_k(N)) covers every pair. Conversely average the constraint for a worst pair over all vertex relabelings: each fixed k-set is good with probability d_k(N), so total fractional weight must be >=1/d_k(N). Consequently

    1/d_k(N) <= F_sES(k,N) <= ceil((2 log(N!)+1)/d_k(N)).

The upper bound follows by the same uniform independent sampling and union bound. In particular unrestricted f_sES(k)>=1/d_k(infinity), with upper bound the infimum of the displayed upper bounds over N.

For any finite N with d=d_k(N)>0, [the linear greedy construction](linear-strong-es-separation-agent54.md) works with d replacing its particular p: choose n=ceil(16 A_0/d log(A_0/d)), A_0=k(k-1)N(N-1), and m=floor(n(n-1)/A_0), for large parameters. Each remaining N-set contributes >=d binom(N,k) good choices and at least half the N-sets remain; hence each step conditionally hits a fixed pair with probability >=d/2. Union bound gives

    n'_sES(k) = O(A_0 log(A_0/d)/d),
    f'_sES(k) = O(A_0 log^2(A_0/d)/d^2).

Thus a sufficient new monotone-density target for polynomial-factor strong ES asymptotics is simply d_k(k^3)>=(k-1)^(1-k)/poly(k). In particular Myers' conjecture on minimum monotone subsequences, if verified just at N=k^3 for all sufficiently large k, suffices: the proposed balanced (k-1)-block construction has density Theta((k-1)^(1-k)) at this N, by the binomial product formula (each block length is Theta(k^2), so without-replacement loss is bounded by an absolute factor). With our chromatic lower bounds this would give f_sES(k)=(k-1)^(k-1) up to polynomial factors, n'_sES(k)=(k-1)^(k-1) up to polynomial factors, and f'_sES(k)=(k-1)^(2k-2) up to polynomial factors. This would resolve the two strong quantities in Q5.3, but not the weak quantities. This is a sufficient reduction, not a proof of Myers' conjecture.

Reference for the conjecture: J. S. Myers, *The minimum number of monotone subsequences*, Electron. J. Combin. 9(2) (2002), R4, DOI [10.37236/1676](https://doi.org/10.37236/1676). The present proof does not depend on its truth.
