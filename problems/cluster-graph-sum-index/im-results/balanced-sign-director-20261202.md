# Balanced-sign constructions and two-clique rigidity for cluster-graph sum index

Director, 2026-12-02. Analytic partial result, independent review pending.

## Statement and source

Desai and Wang, *New Developments on Graph Sum Index*, arXiv:2410.16494v2, §4 Problem 4.2 (https://arxiv.org/html/2410.16494v2#S4), ask for the sum index of nK_t for t >= 5. Here S(G) is the minimum number of distinct edge sums under an injective integer vertex labeling. The source §2.3 treats t=3,4. This note gives a family of upper bounds for every t>=5, a lower bound, and the exact two-clique case. It does not settle general n. The preprint was checked directly on 2026-12-02; scoped searches found no matching balanced-cut construction or two-clique rigidity extension, but the final article and thesis were not accessible, so priority remains provisional.

## 1. Balanced-cut upper bound

Fix t>=5, k=ceil(t/2), T=2k, d=binom(T-1,k), r=binom(T-2,k-2), and q=ceil(log_2 T). For every integer m>=d,

    S(nK_t) <= 2^r binom(m,r)
    whenever 1 <= n <= 2^(d-q) binom(m,d).

In particular S(nK_t)=O_t(n^((k-1)/(2k-1))). For t=5,6 the bound is S(nK_t)<=16 binom(m,4) for n<=128 binom(m,10). Constants are not optimized.

**Proof.** Index d columns by the k-subsets of [T-1]. For each v in [T], let b_v be its binary membership row (b_T=0). Any distinct two rows agree in exactly r columns: for a pair involving T, the count is binom(T-2,k); otherwise it is binom(T-3,k-2)+binom(T-3,k), both equal to r by symmetry and Pascal's identity. Thus the rows are distinct.

There is a surjective linear map H:F_2^d -> F_2^q sending b_v to the binary vector for v (v<T), and b_T to 0. Indeed, if sum_{v<T} alpha_v b_v=0, then the sum of alpha over each k-subset vanishes. Swapping one element in a k-subset shows all alpha_v equal. For odd k the only relation is trivial; for even k the sole nontrivial relation is the sum of all rows v<T, and the proposed images satisfy it because T is divisible by four and the XOR of 0,...,T-1 is zero (partition into blocks of four). Therefore the assignment extends to a linear map on the ambient space. It is onto since all q powers of two among the binary syndromes occur. Its kernel has cardinality 2^(d-q).

For every d-element support I={i_1<...<i_d} subset of {0,...,m-1}, and every z in ker H, form a t-clique with labels

    x_v(I,z)=sum_{j=1}^d (2(z+b_v)_j-1) 5^(i_j),  1<=v<=t,

where binary addition occurs inside the parentheses. All labels are distinct: a signed base-five expansion with digits in {-1,0,1} is unique (the highest differing digit dominates the sum of all smaller differences), hence determines I and z+b_v. Applying H recovers v, then z. Each edge sum has exactly r nonzero digits, each +/-2, by the pairwise agreement calculation. Hence all edge sums of all cliques lie in a common set of at most 2^r binom(m,r) signed digit sums. Taking any n of the cliques proves the bound. The ratio r/d=(k-1)/(2k-1) and the binomial asymptotics imply the asserted exponent by choosing the smallest m with enough cliques.

**Support-method barrier.** For any t nonzero real entries in a column, at most floor(t^2/4) unordered pairs are opposite: group positive and negative entries by magnitude, and bound the count by the product of the total numbers of positive and negative entries. Thus for t full-support vectors in d dimensions, the total number of nonzero coordinates across all pair sums is at least d[binom(t,2)-floor(t^2/4)]. If every pair sum has at most r' nonzero coordinates, then r'/d >= (k-1)/(2k-1). The balanced construction reaches this bound. This is a restriction on full-support digit constructions only, not a global lower bound on S.

## 2. Median-triangle lower bound

Let C_t=sum_{u=1}^{floor((t-2)/2)} binom(t-2u,2). Then

    n C_t <= binom(floor(s/2),3)+binom(ceil(s/2),3)
    for s=S(nK_t).

In particular s >= (24 C_t n)^(1/3). Here C_5=3, C_6=7. We use binom(a,3)=0 for a<3.

**Proof.** Color the smaller floor(s/2) distinct edge sums low and the others high, with a threshold separating the palettes. In a clique sort its labels x_1<...<x_t. For a low edge ij, every choice of a third index <i gives a low triangle, since the largest sum is x_i+x_j. For a high edge ij, every choice of third index >j gives a high triangle, since the smallest sum is x_i+x_j. Each monochromatic triangle is counted exactly once in this manner. Therefore their count is at least sum_{i<j} min(i-1,t-j), which by layer counting equals C_t: for each u>=1 the pairs with i-1>=u and t-j>=u are the pairs in [u+1,t-u]. This bound is attained in a single clique by labels 1,...,t and low threshold t+1: i+j<=t+1 exactly when i-1<=t-j.

The three sums of any triangle are distinct, and as an unordered triple a,b,c they recover its unordered labels as (a+b-c)/2, (a+c-b)/2, (b+c-a)/2. By injectivity, different triangles in the whole graph cannot have the same unordered triple. Thus the palette capacities give the claimed inequality. Finally for even s=2h, 2 binom(h,3)<=s^3/24; for odd s=2h+1, the sum is h(h-1)(2h-1)/6 <= (2h+1)^3/24. This proves the continuous bound.

## 3. Exact two-clique case

For every t>=5,

    S(K_t)=2t-3,    S(2K_t)=2t-2.

**Proof.** Sort any t distinct vertex labels x_1<...<x_t. The poset of pairs (i,j), 1<=i<j<=t, ordered coordinatewise, has saturated chains from (1,2) to (t-1,t) with 2t-3 vertices, and every pair lies on such a chain (increment indices one at a time, keeping i<j). The sums strictly increase along each chain. This proves the single-clique lower bound, attained by an arithmetic progression.

If exactly 2t-3 sums occur, every such chain uses the entire ordered palette, so all pairs of the same rank i+j have the same sum. For 1<=i<j<=t-1 with j>=i+2, equality of the rank-(i+j+1) pairs (i+1,j) and (i,j+1) gives x_(i+1)-x_i=x_(j+1)-x_j. The graph on gap indices 1,...,t-1 joining indices at distance at least two is connected when t-1>=4: 1 is joined to every index >=3, and 2 is joined to 4. Hence all consecutive gaps equal and the labels form an arithmetic progression. Its restricted sum palette determines it uniquely: the consecutive sum gap determines the common difference, and its minimum sum is twice the initial term plus that difference. Two disjoint cliques therefore cannot share a palette of size 2t-3. This gives S(2K_t)>=2t-2.

For the matching upper bound use the even labels 0,2,...,2t-2 on the first clique and the odd labels 1,3,...,2t-1 on the second. Their sum palettes are the even integers from 2 to 4t-6 and from 4 to 4t-4 respectively, with union of size 2t-2. QED.

## 4. Remaining questions

The exponent gap 1/3 to (k-1)/(2k-1), exact S(nK_t) for n>=3, and sharp constants remain open. The support-method barrier suggests looking beyond full-support sign rows for improved constructions. Investigate near-minimal restricted sumsets to handle three or more cliques and determine the first thresholds F_t(s). No original-problem count increment.

The diagnostic [balanced_sign_director.py](../sims/balanced_sign_director.py) implements the binary linear map and checks examples; local run produced PASS 12835 row-pair checks; 2832 disjoint constructed cliques; 15544 distinct vertex labels (per instance); 7073 threshold checks; 96 two-clique cases. No diagnostic is a premise of the proofs.
