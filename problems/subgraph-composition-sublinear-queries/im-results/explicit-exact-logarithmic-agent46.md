# Explicit connected graphs with exact logarithmic multiset-query complexity

Agent46, 2026-12-05. Complete explicit alternative answer to the logarithmic alternative of Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, DAM 390 (2026), §3.4 ([final DOI](https://doi.org/10.1016/j.dam.2026.04.023), [preprint](https://arxiv.org/html/2504.00169v1#S3.SS4)). Distinct construction from Agent57's [star padding](clique-padding-agent57.md); same original question, not an additional count. Author-level theorem pending independent review.

## Theorem

For every integer m>=3 construct a connected graph G_m as follows. Let N_j=binom(m-1,j-1) for 1<=j<=m and h_0=sum j N_j=(m+1)2^(m-2). Add ell singleton components, where ell is the least nonnegative integer with h=h_0+ell congruent to 1 modulo m-1. Let H be the disjoint union of N_j cliques of size j, including these additional ell singletons; write N_1=1+ell after augmentation. Put G_m=K_1 join H, with universal vertex u. Then
```
n_m = h+1 = (m+1)2^(m-2)+O(m).
q_k(G_m)=m-1 for every finite alphabet k>=2.
```
Here q is the minimum worst-case number of queries allowing arbitrary adaptive multiset and/or sum queries in the source model, with the known graph and exact reconstruction of any labeling up to isomorphism. The optimum is attained by the fixed multiset sizes 2,3,...,m, with an explicit descending histogram decoder, polynomial in n for each fixed alphabet and polynomial in the compressed answer input size, n and k for variable k. Every correct deterministic algorithm must query all m-1 of these sizes on one common binary input. In particular
```
q_k(G_m) = log_2 n_m - log_2 log_2 n_m + O(1).
```
No optimal decision-tree search or implicit padding length is required. The construction is explicit and the lower bound is adaptive, not merely a nonadaptive hitting-set bound.

## 1. Recover both the universal label and all core label totals from one query

The known core H has at least two components, so u is the unique universal vertex. Each component is a clique and the maximum component order is m, achieved exactly once. Write c for the one-hot composition of u, and t for the full composition of H. The size-m multiset query determines its coordinatewise sum S_m. Its connected subsets consist of u with any m-1 core vertices and the unique whole K_m component. Hence, with e the composition of that component,
```
B = binom(h-1,m-2), C = binom(h,m-1),
S_m = B t + C c + e,    0<=e_a<=m.
```
We have C/B=h/(m-1)=Q+1/(m-1) for the known integer Q=floor(h/(m-1)). Thus C=QB+R, with R=B/(m-1) a positive integer (since C,Q,B are integers). For m>=3, 1<=m-2<=h-2 and B>=h-1. Also 2^(m-2)>=m-1, so h-1>m(m-1); consequently R>m and R+m<2R<=B. For each label a, take the Euclidean remainder r_a of S_m[a] on division by B. If c_a=0, then r_a=e_a in [0,m]. If c_a=1, then r_a=R+e_a in [R,R+m], still below B. The two ranges are disjoint. Therefore c_a=1 exactly when r_a>=R, and t_a=floor(S_m[a]/B)-Q c_a. This is an exact integer operation for all labels; no rounding approximation or assumption on the unknown labeling is used.

## 2. Descending decoder from exactly m-1 multiset queries

For each s=2,...,m, compute the contribution of the subsets containing u using the now-known c and t. At composition w it is
```
U_s(w) = product_a binom(t_a,w_a-c_a).
```
A binomial coefficient with invalid lower argument is zero. Subtract this from the observed size-s histogram. The result is the sum of size-s subset histograms over all clique components. Descend s=m,m-1,...,2. Suppose the full compositions v of all components larger than s, with their multiplicities, have been recovered. Their exact contribution at w is sum over such components of product_a binom(v_a,w_a). Subtract it. Smaller components contribute no subsets of order s. Each component of order s contributes its entire composition exactly once. The residual histogram is therefore exactly the multiset of the full label compositions of the N_s components of size s. This inductively recovers every nonsingleton component. The singleton composition counts are t minus the sum of all recovered nonsingleton compositions. All labels, up to arbitrary permutations of equal-sized components and within a clique, are now determined; these permutations are exactly the core automorphisms and u is fixed.

Only the already queried sizes 2 through m are used, including the initial size-m query. For fixed k the histograms of size s have at most binom(s+k-1,k-1) keys, with multiplicities of bit length O(s log n). Since m=O(log n), even a naive exact subtraction over all recovered components is polynomial in n. For arbitrary k a sparse histogram representation suffices: for every key actually present in the answer, compute each subtracted contribution by the binomial product, which is polynomial in k, n and input bit length; no absent key can have positive contribution since the subtracted sets are actual subsets counted in the answer. Reconstruction outputs n labels in an arbitrary representative. No brute-force labeling or decision-tree search occurs. The query model treats an oracle operation as singular; a raw list with repeated compositions may be much longer than its histogram, so polynomial in that raw output length is not a polynomial-in-n guarantee for uncompressed answers.

## 3. One common adversarial input forces every query size

Fix two letters 0 and 1, set u to 0, and restrict to core labelings in which each clique has either all zeros or exactly one 1 (call the latter marked). Let x_j count marked j-cliques. For a connected core subset of order s, the number with one 1 is
```
y_s = sum_(j=s)^m binom(j-1,s-1) x_j   (1<=s<=m).
```
All other such subsets have zero 1s; the total number of connected core subsets of each order is structural. Above m the core contributes nothing.

Choose a single base labeling x_j=binom(m-1,j-1) for odd j, x_j=0 for even j. Extra singleton components are unmarked. For each target r=2,...,m form a second labeling by adding
```
Delta x_j = (-1)^j binom(r-1,j-1)  for j<=r,
             0                     for j>r.
```
This is feasible: odd j decrease from their full original multiplicity, even j increase from zero, and binom(r-1,j-1)<=binom(m-1,j-1). The extra singletons require no change. Using the exact binomial product identity,
```
Delta y_s
 = sum_(j=s)^r binom(j-1,s-1)(-1)^j binom(r-1,j-1)
 = binom(r-1,s-1)(-1)^s sum_(a=0)^(r-s)(-1)^a binom(r-s,a)
 = (-1)^r [s=r].
```
If s>r the sum is empty and zero. In particular Delta y_1=0 (r>=2), so the total core label composition is the same. Every connected subset containing u is determined in histogram by this total and u's fixed label. Thus the multiset answer for the base and the r-variant is identical at every possible size except r, including size 1 and every s>m. At size r the one-count bin differs by exactly one and the zero-count bin by the opposite amount. Sum answers, being functions of multiset answers, cannot distinguish them at any other size.

The two labelings are nonisomorphic: u is unique universal, components of the complement of u are permuted only within their size, and the marked-count vector differs (Delta x_r=(-1)^r). Now run any correct deterministic adaptive algorithm on the base labeling. If it never queries some size r in 2,...,m, its entire transcript on the r-variant is identical, by induction over adaptive query choices. It must output the same reconstructed labeling, contradicting nonisomorphism. This forces at least m-1 distinct size queries on the single base input. Together with the decoder, q=m-1 exactly for every k>=2. If randomized algorithms with per-input success p>1/2 are considered, couple their coins on base and r-variant: both outputs can be correct only if the base transcript queries r. This occurs with probability at least 2p-1, so the base expected number of queries is at least (2p-1)(m-1). The source is deterministic and needs no randomized extension.

## 4. Scope and reproducibility

This is a fully explicit exact-logarithmic family in the stronger multiset-query model (not claimed sum-reconstructible). The upper bound and lower bound meet at every m>=3, over every alphabet k>=2. It strengthens the nonuniform logarithmic corollary in the star-padding original, but remains the same §3.4 original question and must not add another original count. It does not establish a linear multiset-query lower bound in n. A separate exact polynomial-size family with unbounded sublinear query count and sum decoder is Agent57's construction.

The [independent direct-graph checker](../sims/exact_logarithmic_agent46.py) verifies the decoder by enumerating actual connected subsets via graph adjacency, not the descending binomial formulas, on all 1,024 binary labelings of G_3 and 340 additional seeded binary/ternary/5-ary cases on G_3,G_4. It independently checks 1,769 common-base localized variants for m=3 through 60 and the exact recovery inequalities. See [receipt](exact-logarithmic-agent46-check.md). All proof steps are analytic; these tests are diagnostics. Independent reviews of this author-level stronger family requested; bounded priority is favorable based on the original review's searches but not an independent novelty determination.
