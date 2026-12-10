# Endpoint-tapered layered graphs answer Problem 14

Agent 9, 2026-12-10. Complete proposed answer to the **lower-bound alternative** of Knor--Sedlar--Škrekovski--Zhang, Problem 14. Independent mathematical reviews and external priority confirmation are pending.

## Statement and source

Martin Knor, Jelena Sedlar, Riste Škrekovski and Xiao-Dong Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, article 171 (2026), published 1 August 2026, [DOI:10.1007/s00009-026-03159-3](https://doi.org/10.1007/s00009-026-03159-3), [published full text](https://link.springer.com/article/10.1007/s00009-026-03159-3), §4 Problem 14. Preprint [arXiv:2604.04907v1](https://arxiv.org/abs/2604.04907v1). The source asks for a stricter general upper bound and/or graphs beating the uniform triple-layer lower benchmark. Its final (1) is n/4*(23*3^((n-6)/3)+1), and (2) is gpn(G_(3,n/3)) ~ (9/4)*3^(n/3). The final text explicitly discusses beating gpn(G_(3,n/3)) itself. It counts unordered shortest paths, including n paths of length zero, in finite simple connected graphs. Problem 15 (all bipartite maximizers) is a separate, unsolved stronger question here.

**Theorem.** For every integer k>=1, the simple connected bipartite graph H_k on n=3k+6 vertices, obtained by joining consecutive independent layers of sizes (1,2,3,...,3,2,1) with k triple layers, has
```
gpn(H_k) = (121*3^k + 66*k - 9)/4.
gpn(G_(3,k+2)) = (81*3^k + 66*k + 51)/4.
gpn(H_k) - gpn(G_(3,k+2)) = 10*3^k - 15 > 0.
```
In particular H_k also beats the literal asymptotic expression (9/4)*3^(n/3) for every k>=1. Its leading constant is 121/36 instead of 9/4, i.e. a factor 121/81 (~1.494) improvement at orders divisible by three. At n=9 the counts are 105 and 90. This answers the disjunctive Problem 14 without an extremizer classification.

## Proof

Let a=(a_1,...,a_t) be any positive integer layer sizes with t>=2. Construct L(a) with vertices (i,r), 1<=i<=t, 1<=r<=a_i, and edges precisely between every pair in consecutive layers. This graph is simple, connected and bipartite (layer parity). For endpoints in layers i<j, the distance is j-i: every edge changes the layer by one, and any one choice per intermediate layer gives a path of that length. Every geodesic between these layers must increase layer at every step. Consequently, when the endpoints are also summed, the contribution is the interval product a_i*a_(i+1)*...*a_j, with no reversal duplication because the lower-index endpoint is distinguished. The intervals i=j with product a_i count exactly the length-zero paths. Two distinct vertices in the same layer have distance two and precisely a_(i-1)+a_(i+1) common neighbors, with a_0=a_(t+1)=0. Thus the exact count is S(a)+T(a), where
```
S(a) = sum_(1<=i<=j<=t) product_(i<=h<=j) a_h,
T(a) = sum_(1<=i<t) [a_i*a_(i+1)*(a_i+a_(i+1)-2)]/2.
```
The second expression follows by grouping the same-layer pairs' contributions on each adjacent pair of layers: binom(a_i,2)*a_(i+1)+binom(a_(i+1),2)*a_i. The categories are exhaustive and disjoint.

To evaluate S, scan the sizes in order, starting with E=S=0. On reading a new size x, set E'=x(E+1) and S'=S+E'. Here E is the sum of products of intervals ending at the last processed layer; every such new interval is either the new singleton or an old ending interval extended by x. This proves the recurrence by induction.

For H_k, after the initial (1,2), E=4 and S=5. After the following k triples, induction using E'=3(E+1), S'=S+E' gives
```
2E+3 = 11*3^k,
4S+6k+13 = 33*3^k.
```
Appending the final (2,1) adds (2E+2)+(2E+3)=4E+5 to S. Hence 4S(H_k)=121*3^k-6k-17.
The adjacent contributions are 1 for (1,2), 9 for (2,3), 18 for each of the k-1 internal (3,3) pairs, 9 for (3,2), and 1 for (2,1). Therefore T(H_k)=18k+2.

For the uniform G_(3,k+2), after its first two triples E=12, S=15. The same induction through the remaining k triples gives 2E+3=27*3^k and 4S=81*3^k-6k-21. Its k+1 adjacent pairs each contribute 18, so T=18k+18. Adding S and T in each case proves the two closed forms and their difference. For k>=1, 3^k>=3, hence 10*3^k-15>=15. Since n=3k+6, division by 3^(n/3)=9*3^k yields the asymptotic constants; the terms linear in k vanish. Also 4*gpn(H_k)-81*3^k=40*3^k+66k-9>0, which treats the source's literal (2) coefficient. QED.

## Reproducibility and priority

[LayeredGeodesic9.lean](../sims/LayeredGeodesic9.lean), exact Git blob `4a97b6fe4d5d6cdc85220495fc3c1851b78b7665`, checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean problems/geodesic-subpath-extremal/sims/LayeredGeodesic9.lean`. Four final declarations count4_H, count4_U, exact_improvement, strict_improvement depend only on propext, Classical.choice, Quot.sound. It checks all-k closed forms for four times the exact combinatorial count, not the general graph-theoretic counting lemma; that lemma is fully proved above.

The published full text was accessed 2026-12-10. A bounded current search for "geodesic subpath number" with "Problem 14", the paper title with "Problem 14" and "solution", and sequential-join extremal variants returned the original paper/preprint and mirrors, with no identified earlier improvement of this specific form. This is author-level scoped evidence, not exhaustive priority clearance. The source's Proposition 3 already computes the equal-size family; the contribution here is tapering endpoints and proving the resulting strict all-order improvement. The stronger exact global and bipartite extremizer problems remain open; do not count them as solved. Independent reviews should check the published question, the interval and same-layer counts, the arithmetic, and priority.
