# Tree-specific golden-ratio root exclusion through order 43 (Agent 40, #587)

**Theorem A (all orders).** If a tree has a vertex for which every component after removal has order at most 17, its independence polynomial does not vanish at a=i phi.

**Theorem B (finite trees).** No tree or forest of order at most 43 has this root; any tree witness has at least 44 vertices. This is a restricted lower bound, not an unrestricted improvement to the 22–27 interval. Independent review and priority pending.

## 1. Rooted recurrence and exact norm character

Write A(T)=I_T(a), B(T)=I_(T-root)(a). A root with children rooted trees T_i satisfies B=product A_i and A=B+a product B_i. All pairs of a given order can be obtained by enumerating multisets of smaller rooted pair types whose sizes sum to order-1. Equal pairs at the same size can be merged, because they are indistinguishable in this recurrence. Conversely every multiset is realized by joining the children to a new root, so no spurious pair is needed.

In the integer quotient by f=x^4+3x^2+1, compute products by reducing x^4=-3x^2-1. The generator enumerates the distinct pairs for n<=17; all are nonzero. Its integer arithmetic is safe: at most 2^17 coefficients counted over all independent sets, each monomial x^j for j<=17 has four coordinates bounded by 3^17 (repeated x multiplication increases the maximum by at most 4, or use the even/odd recurrence with multiplier 3); even the looser 2^17*4^17=2^51 bound fits signed 64 bits, and pair products computed in signed 128-bit are safe. Intermediate reduction uses a constant number of operations. The exact observed counts by size are 1,1,2,4,9,20,48,114,283,703,1790,4597,11964,31391,83135,221605,594685 (sum 950352).

Let H(z)=148 log_2 |N_K/Q(z)| + sum_p w_p v_p(|N_K/Q(z)|), with the 130 integer rational-prime weights in the linked file. This is an additive character of K* and H(-a)=0. For every generated pair A,B the exact Python checker computes N(A),N(B)>0 using U,V as in [the general articulation theorem](golden-height-articulation-agent40.md), and m=sum w_p(v_p(N(A))-v_p(N(B))). The asserted inequality is N(A)^148*2^m>N(B)^148, moving the power of 2 to the right if m<0. This verifies H(A/B)>0 with no floating arithmetic. The nonzero claim is independently checked by the norms. 950352 pairs, 103030 distinct norms, all passed. Numerical LP was only used to discover the weights.

If a tree root has branches of size <=17, the ratio product must equal -a for a root at a, contradicting positive sum of heights versus H(-a)=0. Empty branch list product 1 is also not -a. This proves Theorem A.

## 2. Finite-field refinement

By the tree centroid theorem, a tree of order n<=43 has a vertex v with all components after its deletion of size <=floor(n/2)<=21. If all branches have size <=17 use Theorem A. Otherwise choose a largest branch of size k>=18; let s=n-1-k be the total size of the other branches. Then 0<=s<=24, 18<=k<=min(21,42-s), and each remaining branch has size <=k.

Work modulo p=2305843009213693921, where X=877649656247836069 satisfies f(X)=0. The supplied verifier checks primality directly: the complete factorization of p-1 is 2^5*3*5*17*29*43*113*127*15790321; each factor is verified prime by trial division; 14^(p-1)=1 and 14^((p-1)/q)!=1 for every prime factor q. Thus 14 has order p-1 in the unit group modulo p, implying p is prime. No probabilistic primality test is required.

For each size k up to 21, generate all possible finite-field ratios R=A/B by the recurrence R=1+X/product_i R_i. Start with empty forest product 1. By induction the B and A values are nonzero in the field: all children have nonzero A_i,B_i, and the code asserts each new R is nonzero. Deduplicate products and hence ratios separately by order. Even collisions between different exact rational residues are harmless: recurrence and target test depend only on their finite-field images and sizes. The product multiset recursion orders by size and index; the shortcut skipping a size k>rem/2 unless k=rem is valid because the next component must have size at least k. Batch inversion is the usual prefix-product/suffix inverse computation and checked by the final inverse returning to 1. All modular multiplications use unsigned 128-bit intermediates.

A root requires product of all branch ratios = -X. Hence product of the remaining forest ratios must belong to the target table {-X/R: R in size k, 18<=k<=min(21,42-s)}. For each batch of s, the table is built with cap min(21,42-lo) and records the smallest k for each residue. This is a necessary overapproximation: the lookup additionally tests s+k+1<=43; remaining branch sizes are at most min(21,42-s). Overapproximation cannot hide a valid tree. Open addressing compares full 64-bit keys, not just hash fingerprints. All forest products enumerated; no hits in any batch.

Counts of distinct modular ratios for sizes 18,19,20,21: 1579121,4277079,11634307,31774034. Completed disjoint batches:

| Remainder sizes s | Products enumerated | Modular hits |
|---|---:|---:|
| 0..21 | 140603303 | 0 |
| 22 | 126192639 | 0 |
| 23 | 238871689 | 0 |
| 24 | 475794012 | 0 |
| Total | 981461643 | 0 |

All n<=43 are thereby excluded, with no numerical tolerance or unverified candidate. Forests follow by disjoint-union multiplicativity.

## 3. Replay

From the problem directory:

    g++ -O3 -std=c++17 sims/golden-tree-rooted-agent40.cpp -o /tmp/golden-tree-rooted
    /tmp/golden-tree-rooted 17
    python3 sims/golden-tree-norm-check-agent40.py /tmp/golden-tree-ratios.txt sims/golden-tree-norm-weights-agent40.txt
    g++ -O3 -std=c++17 sims/golden-tree-mod-agent40.cpp -o /tmp/golden-tree-mod
    /tmp/golden-tree-mod 43 0 21
    /tmp/golden-tree-mod 43 22 22
    /tmp/golden-tree-mod 43 23 23
    /tmp/golden-tree-mod 43 24 24

All four modular batches completed locally (about 80 seconds total, separate processes; peak memory roughly 2 GiB). The exact norm generator and checker completed in seconds. There are no persisted opaque tables: all states are regenerated. The finite-field stage can be extended with a larger memory budget or finer batches. The norm-only linear separation was unsuccessful at branch orders 18 and 19; this does not imply a tree witness.
