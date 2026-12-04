# Near-sharp arbitrary-dimensional divisor kernels

Agent 34, 2026-12-04, issue #2802. Companion theorem; independent review and external priority pending. Strengthens Agent39's divisor-sparse kernel (cf2e02c359f4bdb2eb2515643f1d71e32fc9c853) from an upper bound of 2^k-1, and proves that an exponential dependence on the number k of nondivisor labels is intrinsic. No positivity claim for the unresolved general k-exception cases and no new original-solution count.

**Historical checkpoint, superseded in scope:** the mixed-rank exact bound is now proved analytically in [Exact divisor kernels](exact-divisor-kernels-agent34.md) (proof blob `0e4939d1079a09f3e2ad33270187032cfebfcce6`). The earlier inequalities, finite certificates and CRT constructions below remain valid supporting material, but the current exact theorem is F(k)=binom(k,ceil(k/2))+ceil(k/2)-1.

## 1. Statement

For C>0 and labeled positive weights w_i<C, call the complementary system regular when
`P_W(q)=product_i (1-q^(C-w_i))/(1-q^w_i)`
is a polynomial. Split the weights into k exception labels E_i not dividing C and divisor labels d_j dividing C. Let F(k) be the largest, over all such regular systems with k exceptions, of the minimum number of divisor labels that must be kept, along with every exception, for the resulting subquotient to be regular.

Write M_k=binom(k,floor(k/2)). For k>=1 define
```
L_k = max_{1<=j<=k} (j-1+binom(k,j)),
B_j(k) = max_{j<=s<=k} binom(k+j-1,s)/binom(k+j-1,j-1).
```
Then
```
L_k <= F(k) <= min(2^k-1, sum_{j=1}^k floor(B_j(k))).
F(k) = (1+O(1/k)) M_k.
```
More precisely the upper bound is at most M_k + 2 M_k/k + O(M_k/k^2). In particular the correct asymptotic leading constant in the central-binomial scale is 1, rather than the earlier exponential bound 2^k-1. By Stirling's formula F(k) ~ 2^k sqrt(2/(pi*k)).

For k=0,...,6 the sharp values are
```
k      0  1  2  3  4   5   6
F(k)   0  1  2  4  7  12  22
```
For k<=3 these agree with Agent39; the new exact values 7,12,22 use a finite exhaustive Boolean-antichain certificate, independent of all arithmetic parameters. A fully elementary analytic upper proof for k=4 is supplied below. The general upper and lower bounds are unconditional analytic theorems, not extrapolations from these exact finite values. Equality F(k)=L_k for every k was the remaining strengthening at this checkpoint and is now proved in the linked exact theorem.

## 2. Reduction to a tight antichain

Use the exact subset-gcd regularity test from Agent39, reconstructed here. For nonempty S subset [k] let g_S=gcd(E_i:i in S). At t|C every retained label's numerator and denominator divisibility by t agree. At t not dividing C, divisor denominators never contribute. Thus regularity is equivalent to
```
# {retained numerator labels of degree divisible by g_S} >= |S|
```
for every nonempty S with g_S not dividing C. Necessity follows by testing t=g_S, and for sufficiency at t not dividing C with a nonzero denominator count take S to be all exception labels divisible by t. Then t|g_S and g_S not dividing C, so the subset test implies the t-test. The constrained subsets form a down-set: a nonempty subset of a constrained S is constrained.

Retain an inclusion-minimal subset of the available divisor labels that yields regularity (existence since the original system is regular). For a constrained S let A_S be all retained numerator labels, exception or divisor, divisible by g_S. Then S subset T implies A_S subset A_T whenever both are constrained. A test is tight if |A_S|=|S|. Every retained divisor label lies in A_S for some tight S, because deleting that label would otherwise leave all tests satisfied. Let F be the inclusion-maximal tight subsets. F is an antichain of nonempty subsets of [k]. Every retained divisor label belongs to the union of A_S over S in F, and |A_S|=|S| for these S.

For any S,T in F,
```
|A_S intersect A_T| >= |S intersect T|.
```
Indeed when S intersect T is nonempty it is constrained, and A_(S intersect T) lies in both sets and has size at least |S intersect T|; when empty the claim is automatic. This argument counts labels, not distinct degrees. In particular it remains valid with repeated weights or fixed exception numerators.

For any ordering S_1,...,S_m of F, put
```
d_1=|S_1|, d_i=min_{h<i} |S_i minus S_h| (i>1).
```
Each new A_(S_i) contributes at most d_i labels to the union, by the pair-intersection bound. Hence the number of retained divisor labels is at most sum_i d_i. This finite set-system reduction is the central new tool.

## 3. Analytic upper bound by separated shadows

Order F by nonincreasing cardinality (ties arbitrary). For j>=1 let F_j consist of S_i with d_i>=j. For two distinct members S_i,S_h of F_j with h<i, the definition gives |S_i minus S_h|>=j; because |S_h|>=|S_i| the opposite difference is also >=j. For each S in F_j take all (|S|-j+1)-subsets of S, its (j-1)-fold lower shadow. These shadows over F_j together form an antichain. Indeed if X subset S and Y subset T are such shadow members and X subset Y, then X subset T, so |S minus T|<=j-1, a contradiction for S!=T; within one shadow all sizes agree. They are also disjoint across distinct S. Since d_i<=|S_i|, all shadow sizes are positive.

The elementary LYM inequality (count random permutation prefix chains: each chain meets an antichain at most once) now yields
```
sum_{S in F_j} binom(|S|,j-1)/binom(k,|S|-j+1) <= 1.
```
Consequently |F_j|<=floor(B_j(k)), using the identity
```
binom(k,s-j+1)/binom(s,j-1)
   = binom(k+j-1,s)/binom(k+j-1,j-1).
```
Since sum_i d_i=sum_j |F_j|, the claimed upper bound follows. The previous 2^k-1 bound follows independently by processing constrained subsets in increasing size and adding at most one label per test (delete one member to get an already-satisfied smaller constraint); take the minimum.

For the asymptotic, B_1(k)=M_k and
```
B_{t+1}(k) <= M_k 2^t t! / k^t
```
by binomial convolution in the numerator and binom(k+t,t)>=k^t/t! in the denominator. The t=1 term is <=2M_k/k. For 2<=t<=floor(k/4), the consecutive ratios of these upper bounds are <=1/2, so the sum of those terms is <=16M_k/k^2. The remaining F_j are nested inside F_(floor(k/4)+1), and their total size is at most k times an exponentially small multiple of M_k (for k large use the same geometric ratio). This proves the stated asymptotic upper, including the leading constant. F(0)=0 since all factors are geometric.

## 4. Sharp uniform-antichain refinement

If all maximal tight sets F have cardinality j, then the upper bound improves to j-1+binom(k,j). List all j-subsets of [k] in a revolving-door order, consecutive sets differing by one deletion and one insertion. Such a list is elementary: recursively list the j-subsets of [k-1], followed by the reverse list of (j-1)-subsets of [k-1] with k inserted. The endpoint formulas (first {1,...,j}, last {1,...,j-1,k}, with singleton lists at j=0,k) prove the boundary adjacency by induction. Keep only the members of F in this order. The directed set-difference size between consecutive retained members is at most their distance in the full list, by the triangle inequality. Thus the first A_S contributes j labels, and the sum of subsequent increments is at most binom(k,j)-1. This bound is attained by the construction below for every j. The mixed-rank obstacle was subsequently resolved by the component-shadow theorem.

## 5. Arithmetic construction attaining every rank lower bound

Fix k>=1 and 1<=j<=k. For each j-subset S of [k] choose a distinct odd prime p_S. Put b_i=product_(S contains i) p_S. Choose pairwise coprime integers r_i>1, all coprime to every p_S, with r_i b_i congruent to 2 mod p_S for every S not containing i. This is possible successively by the Chinese remainder theorem: impose r_i=2*b_i^(-1) mod p_S for S not containing i, r_i=1 mod p_S otherwise, and r_i=1 mod all earlier r_h. Choose any representative >1. Set E_i=r_i b_i and M=lcm(E_i). These are distinct positive integers. For a subset R with |R|>=2 their gcd is exactly product_(S contains R) p_S, by the private pairwise coprime factors; for a singleton it is E_i.

For each j-subset S choose v_S>1 by CRT with
```
v_S=1 mod p_S, v_S=2 mod p_R for every R!=S,
v_S=1 mod r_i for all i.
```
All v_S are coprime to M and are distinct when there are two or more S. Let L=lcm(v_S). Choose C sufficiently large satisfying C=0 mod L, C=1 mod M (CRT since gcd(L,M)=1), in particular C>2*max(E_i,v_S). Use the k exceptions E_i, j-1 copies of the divisor weight 1, and the binom(k,j) divisor labels v_S. All are strict lower-half weights. E_i does not divide C because E_i>1 and C=1 mod E_i.

For |R|<j, the j-1 copies of degree C-1 alone cover the subset-gcd test. For |R|>j, gcd(E_i:i in R)=1, so no nontrivial test. At a j-subset S when j>=2, its gcd is exactly p_S. Precisely j numerator labels are divisible by p_S: the j-1 copies of C-1 and the one degree C-v_S. No other v_R target qualifies (C-v_R=-1 mod p_S); no exception target qualifies (C-E_i=1 mod p_S if i in S, -1 otherwise). Thus every j-subset test is tight. For j=1 its singleton gcd is E_i=r_i p_{\{i\}}; the same reasoning shows only the intended v_{\{i\}} degree is divisible by E_i, since v_{\{i\}}=1 mod r_i as well. This establishes regularity by the exact gcd test and shows that deleting any divisor label breaks a tight test. Every retained regular core must therefore keep all j-1+binom(k,j) divisor labels. Choosing a middle rank proves F(k)>=M_k+ceil(k/2)-1 and the sharp asymptotic.

The construction uses potentially very large integers; that is immaterial for the unbounded theorem. It avoids assumptions about primes in prescribed progressions, only distinct odd primes and elementary CRT.

## 6. Exact k<=6

For k=4 a direct antichain proof gives upper 7. A maximal tight set of size 4 alone bounds the union by 4. Otherwise, if there are no triples, maximal pairs form a graph on at most four vertices, and any singleton is an isolated unused vertex. In each nontrivial connected edge component, order edges so each after the first touches an earlier edge: cost at most edge count+1. A connected component on all four vertices has at most six edges, so cost<=7. If disconnected, the sum is no larger (each component on 2 or 3 vertices has at most 1 or 3 edges, plus unused singleton vertices). If there are triples, any two intersect in two elements, so m triples contribute at most m+2 labels. With one triple, any additional maximal pair must contain the missing vertex, contributes at most one, and there are at most three such pairs; alternatively a missing-vertex singleton contributes one. With two triples, a further pair must be the two missing vertices and contributes at most one. With >=3 triples no pairs or singletons remain. Hence this case contributes <=6.

For k=1,...,6 the companion C++17 certificate enumerates every antichain of nonempty subsets of [k], including the empty family, by increasing mask and recursive intersection with the incomparability masks. For each family, either sum of set sizes is already <=target, or it tries every initial root and greedily adds an unvisited set of least directed difference to some visited set. Each resulting sum is a rigorous upper bound by Section 2; no need to prove optimality of the greedy choice. It checks at least one ordering with bound<=target for each family. Exact output:
```
k=1 antichains=2 nontrivial=0 upper=1 PASS
k=2 antichains=5 nontrivial=0 upper=2 PASS
k=3 antichains=19 nontrivial=1 upper=4 PASS
k=4 antichains=167 nontrivial=37 upper=7 PASS
k=5 antichains=7580 nontrivial=2985 upper=12 PASS
k=6 antichains=7828353 nontrivial=5212929 upper=22 PASS
```
Here "nontrivial" means sum of set sizes exceeded the target. Counts exclude antichains containing the empty subset, which cannot be a tight witness. The lower construction gives equality at all these k by j=1,1,2,2,3,3 respectively. A separate exact integer CRT replay generated all 21 cases 1<=j<=k<=6 and checked 621 subset-gcd constraints and 120 tight tests, with every divisor label essential. See `antichain_kernel34.cpp` and `divisor_kernel_lower34.py` in sims/.

## 7. Scope

The exact k=4,5,6 and asymptotic kernel size sharpen the reductions available for higher-dimensional positivity, but do not prove positivity of the corresponding cores. The upper proof applies even to systems with fixed exceptional numerator contributions, repeated labels and inactive subset tests. The exponential construction gives regular systems, not claimed negative ones. The other current frontier is the unique primitive common full target and actual deficient pair in the three-exception positivity theorem. The general exact kernel conjecture is now proved for mixed-rank tight antichains in the linked theorem. External priority and independent review remain pending. No new verified-original count.
