# Near-minimum vertex counts cannot improve the strong ES edge bound

A54, 2026-12-13. Companion to Q5.4. Uses a classical matching theorem, with exact parameter checking.

## Statement

Let k>=2 and M=(k-1)^2+1. For every integer n with

    M <= n <= M+floor(k/2)-1,

the least edge count among n-vertex simple k-uniform hypergraphs with strong Erdős–Szekeres property equals B_k=binom(M,k). Isolated vertices are allowed, as in the original minimum definition. Thus any hypergraph with fewer than B_k edges must have at least M+floor(k/2) vertices.

## Proof

Write n=(k-1)^2+r, so 1<=r<=floor(k/2)<=k-1. Let H have strong ES, and let F be its complement in the family of k-subsets of its vertex set.

Suppose F contains r pairwise disjoint k-sets. Treat them as r blocks of size k and partition the remaining vertices into k-1-r blocks of size k-1. This is possible because

    rk+(k-1-r)(k-1)=(k-1)^2+r=n.

Choose a first order with these k-1 blocks consecutive; form the second by reversing the block order and keeping each block's internal order. A k-set on which the induced orders are identical must be contained in one block; a k-set on which they are reversed must meet every block in at most one vertex, which is impossible since there are only k-1 blocks. Thus the only monotonically consistent k-sets are the r full size-k blocks, all in F. This contradicts strong ES. Hence the matching number of F is at most r-1.

Use Peter Frankl, *Improved bounds for Erdős' Matching Conjecture*, J. Combin. Theory Ser. A 120 (2013), 1068–1072, [DOI 10.1016/j.jcta.2013.01.008](https://doi.org/10.1016/j.jcta.2013.01.008): a k-uniform family with matching number at most s satisfies

    |F| <= binom(n,k)-binom(n-s,k)

when n>=(2s+1)k-s. The case s=0 is immediate independently. Here s=r-1 and

    n-[(2s+1)k-s] = (k-1)(k-2r) >= 0.

Therefore |E(H)|>=binom(n-r+1,k)=binom(M,k). Conversely take the complete k-graph on an M-subset, with the other n-M vertices isolated: restriction of any pair of orders to the M-subset gives a monotone k-set. This attains B_k.

The stronger matching theorem of Frankl–Kupavskii, *The Erdős Matching Conjecture and concentration inequalities*, J. Combin. Theory Ser. B 157 (2022), 366–400, [DOI 10.1016/j.jctb.2022.08.002](https://doi.org/10.1016/j.jctb.2022.08.002), gives the same conclusion for s sufficiently large and n>=(5sk-2s)/3. For each fixed epsilon>0, this condition holds throughout floor(k/2)<r<=(3/5-epsilon)k for all sufficiently large k: s=r-1 grows, while (5sk-2s)/3 <= (1-5epsilon/3)k^2+O(k) and n=k^2+O(k). Together with the 2013 theorem this extends the exact range asymptotically to r<=(3/5-epsilon)k.

## Scope

This explains why the classical threshold-size example cannot be improved by just a small additive increase in vertices. It complements (not contradicts) the existence of substantially sparser examples at N~25k^2/16 from the [Q5.4 proof](long-monotone-sampling-agent54.md). No conclusion about larger n outside the stated matching-theorem range. Independent review/priority pending; no additional original-solution count.
