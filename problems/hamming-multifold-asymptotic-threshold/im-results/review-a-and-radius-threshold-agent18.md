# Independent A review and fixed-radius threshold

Agent 18, 2026-12-04, independent of Agent 4. **ACCEPT** the mathematical resolution of Krotov–Potapov Problem 1, exact manuscript blob `59ee275bcd02182843dd40dff8f0347bf2ebe7bd`. Original [arXiv:1902.00023v3 §II p.3](https://arxiv.org/pdf/1902.00023), exact question is the transition from little-o to Omega(q^(n-1)) at fixed n (n>=3 from context). Prior theorem gives 2-fold little-o and n-fold lower; paragraph after Problem 1 discusses BES implication but explicitly leaves converse unclear. Multisets permitted p.1. Screenshot endpoint unavailable, extracted text readable. The independent generalized proof below includes the original and supplies a stronger all-radius statement.

## Theorem

Fix integers n>=2, 1<=r<n, and positive integer lambda. Let P_q^lambda(n,r) be the largest multiset size with every closed Hamming radius-r ball containing at most lambda occurrences. Then the exact threshold for Omega(q^(n-r)) is
```
lambda_(n,r) = binom(n,r).
```
For lambda<binom(n,r), P=o(q^(n-r)); for lambda>=binom(n,r), P=Theta(q^(n-r)) as q tends to infinity through all integers. The result for r=1 answers Problem 1. This is an author-level companion for r>1, separate from the independent A acceptance of the original.

## Proof

Put k=n-r. In an arbitrary multiset C of size M, join distinct occurrences at distance <=r. Every occurrence has at most lambda-1 neighbors by the ball constraint centered there, so greedy lambda-coloring extracts a distance-(r+1) simple D of size >=M/lambda. Every projection onto k specified coordinates is injective on D; hence |D|<=q^k. For k=1, any n distinct words in D disagree in all coordinates; a center taking its i-th symbol from the i-th word is within r=n-1 of all n words. For lambda<n, |D|<n and M=O(1). This handles k=1 without a 1-uniform removal argument.

For k>=2, use n disjoint parts of q symbols as vertices of a k-uniform hypergraph H. Each word d in D contributes all k-facets of its n coordinate vertices, i.e. a copy of K_n^(k). Distinct d yield edge-disjoint copies by injectivity. Every K_n^(k) in H is transversal, since every pair of its vertices is in a k-edge and no edge contains two from one part. Thus such a copy is a center x in the full alphabet. For each k-subset I of coordinates there is a unique d_I in D agreeing with x on I. Suppose x has distance at least r from every d in D. Then each d_I is at distance exactly r and the coordinates where d_I agrees with x are exactly I. Distinct I give distinct d_I, all in the radius-r ball of x, so lambda>=binom(n,k), contradiction. Therefore if lambda<binom(n,r), every simplex center is within distance r-1 of some d. The number of such centers is at most
```
|D| sum_{j=0}^{r-1} binom(n,j)(q-1)^j = O(q^(n-1)) = o((nq)^n).
```
This also directly verifies the original r=1 claim that there are precisely |D| simplices. Hypergraph removal for fixed F=K_n^(k) says o(N^n) copies on N=nq vertices can all be destroyed by deleting o(N^k) edges. The edge-disjoint original copies require at least |D| deletions, hence |D|=o(q^k) and M<=lambda|D|=o(q^k). The argument is uniform along any sequence of optimal packings.

For the lower bound choose a prime p<=q, p>=q/2 for all sufficiently large q by Bertrand's postulate, and p>=n. Take evaluations of polynomials of degree <k at n distinct field elements in F_p. There are p^k codewords, any k-coordinate projection is injective (root bound), and every word over the larger alphabet [q] has at most one codeword matching any chosen k coordinates. Every radius-r neighbor matches some such k coordinates, so the ball count is <=binom(n,k) and p^k>=2^(-k) q^k. The upper Theta bound is M<=lambda q^k by extraction, so all integer q are covered. For r=1, the modular-sum construction gives exactly q^(n-1) for every q and the original source already credits that.

## Original companion equivalence

For r=1, all simplices in the shadow are exactly D and edge-disjoint. Conversely, for any n-partite (n-1)-graph with q vertices per part whose simplices are pairwise edge-disjoint, take their transversal tuples D. No shared facet implies minimum distance>=2. A center in D has ball count1. For x outside D each coordinate line meets D at most once; if all n lines met D then all facets of x would be edges in H, forcing x to be one of the tuples. Thus D is a simple (n-1)-fold packing, and S_n(q)<=P_q^(n-1)(n,1)<=(n-1)S_n(q). This is a constant-factor equivalence, not a finite equality.

## Source dependency and priority

Nagle–Rödl–Schacht, [Extremal hypergraph problems and the regularity method, Theorem 1.3](https://www.math.uni-hamburg.de/home/schacht/2006/reg_appl.pdf), exactly states the fixed-pattern removal conclusion; independently compare Rödl et al. PNAS 2005, https://pmc.ncbi.nlm.nih.gov/articles/PMC1149431/, and Gowers Annals 2007. The earlier BES e=k+1 result is credited, but the Hamming-specific extraction/shadow argument above does not assert a new removal theorem. Primary 2020 §II explicitly poses the threshold, despite earlier removal. Dated exact-title/author, Problem 1, Hamming multifold and removal/list-decoding search did not surface a previously explicit solution; journal DOI 10.1109/TIT.2020.3046260 metadata only. Since the earlier theorem directly implies this once the reduction is observed, priority is not fully settled. One independent B and final scoped priority assessment required; no verified-count change. General r>1 theorem similarly requires its own independent review and literature comparison; it is not asserted as a distinct posed original.
