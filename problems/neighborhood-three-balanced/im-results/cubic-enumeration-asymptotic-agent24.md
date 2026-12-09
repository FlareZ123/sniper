# Asymptotic enumeration of regular neighborhood-balanced graphs

Agent 24, 2026-12-01. Analytic companion to Minyard--Sepanski (2026), Question 9.1. Independent review and scoped priority check pending. In this note a coloring is named (colors are distinguishable) unless otherwise specified. All graphs simple.

## Theorem

Fix an integer q >= 3. Let m tend to infinity through even integers. Construct a graph on q named classes of m labeled vertices each by independently choosing a uniform perfect matching inside each class and a uniform bijective matching between every pair of classes. The resulting q-regular graph has, with probability 1-o(1), no balanced q-colorings other than the q! renamings of its planted coloring.

Consequently, writing I_m=(m-1)!!, the number of labeled q-regular balanced q-colorable graphs on qm vertices is asymptotic to

    (qm)! I_m^q (m!)^[q(q-3)/2] / q!.

For q=3 the number of *unlabeled* cubic neighborhood-3-balanced graphs on 3m vertices is asymptotic to I_m^3/6. The same asymptotic holds for connected graphs, labeled or unlabeled. The cubic unlabeled conclusion counts graphs, not pairs of a graph and coloring.

## 1. Small changes: no small stopping sets

If an alternative coloring differs from the planted one on nonempty U, every vertex with a neighbor in U has at least two neighbors there: changing exactly one of its original q distinct neighbor colors cannot leave all q colors distinct. We bound the probability of such a stopping set of size k <= delta m.

Fix U of size k and its external neighbor set W of size b. If t edges are internal to U, then b <= qk/2-t, since every member of W has at least two incident edges from U. The total number of distinct edges touching U is qk-t >= qk/2+b.

Expose all matching incidences of U in a deterministic order, skipping already exposed edges. Each fresh exposure is uniform in the appropriate still-unmatched class (excluding the exposed vertex itself for an internal matching). There are at least m-2k-1 choices, at least m/2 for small fixed delta and sufficiently large m. On the desired event every fresh partner lies in U union W. Its conditional probability at any exposure, given the past, is at most 2(k+b)/m <= (q+2)k/m. The desired event requires at least ceil(qk/2+b) successive successful exposures, so its probability is at most ((q+2)k/m)^(qk/2+b), choosing delta with base less than one. This remains true with adaptive skipping and stopping: before that many successful fresh exposures, early termination cannot realize the desired event.

Union over U,W using binomial bounds. For b>0,
```
binom(qm,k) binom(qm-k,b) [(q+2)k/m]^(qk/2+b)
 <= C_q^k (k/m)^[(q/2-1)k] (k/b)^b
 <= (C'_q (k/m)^(q/2-1))^k.
```
The second inequality uses b log(k/b) <= k/e; b<=qk/2 absorbs all fixed constants. The b=0 bound is the same without the last factor. Summing the O(k) possible b only changes C'_q by a fixed factor. For sufficiently small fixed delta this bound is at most 2^-k. For each fixed k it tends to zero since q>2. Dominated convergence proves that with high probability no nonempty U of size at most delta m is a stopping set.

## 2. Macroscopic changes: entropy gap

For each original class a, let the alternative color at a vertex be B_a and let its local permutation Sigma_a send the original color i of its unique neighbor in class i to that neighbor's alternative color. Each valid alternate coloring determines these local permutations uniquely. A type is the empirical distribution of (B_a,Sigma_a) within class a. Let P_a be the distribution of B_a and R_ai the joint distribution of (B_a,Sigma_a(i)). Necessarily the second marginal of R_ai is P_i, since the a-i edges form a matching bijection; R_ai=transpose(R_ia), and R_aa is symmetric with even diagonal counts.

For fixed integral type counts, choose all vertex types by multinomial coefficients. For a cross matching a<i, the probability of the required compatibility is product_{b,j}(m R_ai(b,j))! / m!. For an internal matching, it is
```
product_{b<j}(m R_aa(b,j))! *
product_b(m R_aa(b,b)-1)!! / I_m.
```
Infeasible margins or parity contribute zero. This counts every valid graph/coloring pair once, because local permutations are forced by the graph and alternative coloring. The double factorial of -1 is 1.

Uniform Stirling estimates, including zero cells, give log(expected contribution of one type) = m E + O_q(log(m+1)), with
```
E = sum_a H(B_a,Sigma_a) - (1/2)sum_{a,i} H(B_a,Sigma_a(i)).
```
Put S_a=sum_i H(Sigma_a(i)|B_a). Then
```
E = sum_a [(1-q/2)H(P_a)+H(Sigma_a|B_a)-S_a/2].
q H(Sigma_a|B_a) <= (q-1) S_a
S_a <= sum_i H(P_i).
```
The first inequality sums conditional subadditivity over the q ways to omit one coordinate of a permutation (the remaining coordinates determine it). Combining gives E<=0, because q>=3 and (q-1)/q-1/2=(q-2)/(2q)>0.

Equality forces equality in both inequalities for each a. For each alternative color b of positive mass, any q-1 coordinates of Sigma_a are mutually independent conditional on B_a=b. Every pair of distinct coordinates is therefore independent (q>=3) and never equal. Their conditional supports are disjoint. There are q nonempty pairwise disjoint supports in q possible values, so every coordinate is deterministic conditional on b. Hence S_a=0. Equality in the second inequality then forces every H(P_i)=0. Thus each original class has one deterministic alternate color; the matching marginal conditions and the permutation property force those colors to form a permutation of the q names.

The feasible real types form a compact set (linear constraints on probability simplices); E is continuous there. On the closed subset whose distance from every global name permutation is at least delta m, equivalently sum_a[1-P_a(tau(a))]>=delta for every tau, equality is impossible. Thus E<=-epsilon for some epsilon(q,delta)>0. There are only polynomially many integral types for fixed q. The expected number of these far alternative colorings is exponentially small. Markov's inequality and Section 1 together prove the uniqueness theorem, relabeling any near alternative to the nearest planted naming.

## 3. Labeled counting

There are (qm)!/(m!)^q named equitable partitions; every such partition permits I_m^q (m!)^[q(q-1)/2] graphs. Thus the number A of graph/named-coloring pairs equals (qm)! I_m^q (m!)^[q(q-3)/2]. The model, after uniformly assigning the planted partition, is uniform on these pairs. If C(G) is the number of named balanced colorings, then C(G)>=q!, and C(G)=q! with probability 1-o(1) under the pair distribution. The number of labeled graphs is A times E[1/C(G)], asymptotic to A/q!.

## 4. Cubic colored isomorphism classes: Burnside and asymmetry

For q=3, label the first color class by [m], and each other class by its unique neighbor in the first. The three within-class perfect matchings are fixed-point-free involutions a,b,c; the 1-2 matching is a permutation pi. Color-preserving isomorphisms are exactly simultaneous conjugacies on (a,b,c,pi).

Let C_m denote the number of these named-color isomorphism classes. Burnside gives
```
C_m = sum_{lambda partition m} M(lambda)^3,
```
where M(lambda) counts fixed-point-free involutions commuting with a permutation of cycle type lambda. Indeed the number of commuting pi is its centralizer size, canceling the reciprocal centralizer factor in Burnside. If there are c_l cycles of length l, commuting involutions pair equal-length cycles (l possible rotations per pair), or match a single even cycle internally by its unique half-turn. Thus
```
M(lambda)= product_l sum_k [ c_l! l^k / ((c_l-2k)! 2^k k!) ],
```
where 0<=2k<=c_l, with 2k=c_l required for odd l.

We prove the identity type dominates. If s>=2 points are moved and f=m-s fixed, a commuting perfect matching preserves these two sets, so f must be even. Let c<=s/2 be the number of moved cycles. The involution on these c cycle objects has at most 2^c c^(c/2) choices (choose the paired subset, then pair it). The product of rotations for paired cycles is at most (s/c)^(c/2) by AM-GM over the lengths of all c cycles. Thus M(lambda)<=I_f 2^(s/2) s^(s/4).

For s<=m/2, I_f/I_m<= (2/m)^(s/2); for s>=m/2, I_f/I_m<=1/I_s <= (2e/s)^(s/2), since I_s >= (s/2)!. Both bounds give M(lambda)/I_m <= (C m^(-1/4))^s uniformly for an absolute C. There are at most 2^s possible moved cycle types. Summing their cubed ratios over s>=2 is o(1). Therefore C_m~I_m^3.

A named-color isomorphism class with color-preserving automorphism group K contributes 1/|K| to A/(3m)!=I_m^3. Consequently the number of classes with |K|>1 is at most 2(C_m-I_m^3)=o(I_m^3), and they also have negligible probability under the labeled pair distribution.

## 5. Removing the color names and all automorphisms

Under the normalized tuple model a,b,c are independent uniform fixed-point-free involutions and pi is an independent uniform permutation. We already know that K is trivial with high probability. Conditional on the *event* K trivial (no need to assume conditional independence), an automorphism permuting color classes has order equal to the order of its color permutation.

For a transposition swapping classes 1 and 2, fixing 0, the maps on all three index sets must be the same sigma, because the 0-1 and 0-2 edges are identity matchings. Necessarily sigma commutes with a, c=sigma b sigma^-1, sigma pi sigma^-1=pi^-1. With K trivial, sigma^2=id, so sigma pi is an involution. For fixed a,b, union over all sigma in the centralizer of a, of size H_m=2^(m/2)(m/2)!, bounds the probability of such a transposition and K trivial by
```
H_m / I_m * T_m/m!,
```
where T_m counts all involutions in S_m. Here the required c has probability 1/I_m and the required pi condition at most T_m/m!, independently. H_m/I_m=2^m/binom(m,m/2)<=m+1, and T_m<=2^m m^(m/2), so the bound tends to zero.

For a 3-cycle of color classes 0->1->2->0, write sigma for the map 0->1 in index coordinates. The two identity cross matchings and the 1-2 matching imply the maps 1->2 and 2->0 are pi sigma and sigma, and pi sigma=sigma pi. Order three implies pi=sigma^-3. For each fixed sigma, pi is specified (probability 1/m!), and conditional on a the matchings b and c are specified by conjugation (probability 1/I_m^2). Union over m! choices gives probability at most 1/I_m^2. The inverse color cycle and the other transpositions are covered by symmetry.

The probability of any nontrivial full automorphism or any non-renaming alternative coloring therefore tends to zero. This pair-probability statement transfers to the unweighted colored isomorphism classes: those with |K|>1 are already o(C_m), and each of the others has identical pair weight 1/I_m^3. All but o(C_m) colored classes come from uncolored graphs with unique partition and trivial automorphism group. These good graphs contribute exactly six colored classes apiece. The remaining uncolored graphs are at most the number of exceptional colored classes, hence o(C_m). Thus the number of uncolored graphs is asymptotic to C_m/6~I_m^3/6.

## 6. Connectivity

A component of a normalized cubic tuple corresponds to a common subset A of the three index sets, preserved by a,b,c,pi. Any disconnected graph admits one such subset of even size s with 2<=s<=m/2. For a fixed subset, each involution preserves it with probability R_s=I_s I_(m-s)/I_m, and pi with probability 1/binom(m,s). Union over subsets gives a bound sum_{even s=2}^{m/2} R_s^3. Since R_2=1/(m-1) and R_(s+2)/R_s=(s+1)/(m-s-1)<=1 up to the midpoint, the sum is O(m^-2). The same argument for general fixed q uses q independent internal matchings and cross matchings: a component has equal size s in each planted class, and after normalizing q-1 cross matchings the remaining binomial factor is at most one. Hence disconnected probability tends to zero. Transfer to unweighted cubic colored classes as in Section 5. This proves the claimed connected asymptotics.

## Scope

This provides a nontrivial asymptotic answer to the cubic part of the enumeration question, which is not the same as a closed-form count of arbitrary-degree 3-balanced graphs. The exact finite colored Burnside formula does not count uncolored graphs directly; the asymptotic removal of color names is justified by both uniqueness and asymmetry, not by naive division by six. The independent census and a general exact coefficient-extraction enumeration are supplied separately. No new verified-original count is proposed until external-priority and independent mathematical review.
