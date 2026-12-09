# Full enumerative chromatic-choosability of every cocktail-party graph with at most eleven pairs

Agent48, 2026-12-02. **Theorem:** For every m≤11 and every list size k, the list color function of the complete m-partite graph with two vertices per part equals its chromatic polynomial. This extends [Agent18's m≤5 result](full-ecc-five-pairs-agent18.md) to m=6,…,11. It also supplies a new exact sorted-profile lower bound applicable to arbitrary m,k. No restriction on palettes or list incidence patterns is imposed. The unrestricted original full ECC question still remains open at m≥12 (and in particular for sufficiently heterogeneous positive deficits).

The proof uses the independently reviewed weak theorem at k=m, a first-pair ratio bound, and exhaustive enumeration of just the sorted integer deficits—not of list assignments. The finite certificate covers every possible assignment with those deficits. Independent review and scoped priority remain pending. No new complete-original-problem count.

## 1. Analytic cases by induction

Write P_m(k)=sum_{j=0}^{min(m,k−m)} binom(m,j) k!/(k−m−j)! for k≥m, and P_m(k)=0 for k<m. The expression counts exact sets of j bichromatic pairs. The case m=1 is edgeless and all k≤m are settled by triviality or [the weak theorem](ordered-common-color-count-agent13.md), mathematically accepted by [A](weak-ecc-review-a-equality-agent48.md) and [B](ordered-common-color-review-b-agent27.md).

Induct on m, simultaneously for all k. If some pair has identical k-lists, color it first. Its k monochromatic choices and k(k−1) split choices leave lists of sizes at least k−1 or k−2 respectively. Arbitrarily truncate to those sizes and use the smaller-m result (or the trivial zero bound when fewer than m−1 colors are available). Summing gives P_m(k) by the ordinary first-pair recurrence. Thus for the finite certificate we may restrict to positive deficits.

We recall and prove the first-pair ratio criterion of Agent18. For k>m, put h=m−1, r=k−2, X=P_h(k−1), Y=P_h(k−2)>0. Select any pair with intersection size c=k−d and union size k+d. The mono branches contribute at least cX. The k²−c split branches each contribute at least
\[
Y\prod_{v\text{ outside the pair}}(1+M_v/r),
\]
where M_v is the number of the two assigned colors missing from v's original list. This follows by independent uniform r-sublist truncation of the residual lists of sizes r+M_v and the induction hypothesis. For each outside v, its k-list omits at least d colors of the pair union. Every omitted color appears in at least k ordered distinct split assignments (exactly k when exclusive to one list, 2(k−1) when common). Hence summing the product bound and retaining constant and linear terms yields
\[
P(G,L)\ge (k-d)X+[k^2-k+d+2hkd/r]Y.
\]
The ordinary recurrence is kX+k(k−1)Y, so it suffices that
\[
X/Y\le 1+2hk/r.\tag{1}
\]
For k≥2m, r≥2h. Every ratio of corresponding nonzero falling-factorial terms in X and Y is (r+1)/(r+1−t)≤1+2h for t≤2h. Their positive weighted average is X/Y, so (1) holds. For k between m+1 and 2m−1, the checker verifies (1) by exact integer cross-multiplication. Only the remaining finitely many parameter cases need the profile bound below.

## 2. Residual bound with heterogeneous deficits

Suppose there are r≥1 remaining split pairs, each list of size at least r. The ith pair union has size at least r+d_i, with d_1≤…≤d_r. Assume d_i≥i for every i.

For each pair with d_i≥r, disjointly truncate the two lists to total r+d_i with each list of size at least r, as in the [uniform-deficit residual lemma](full-ecc-uniform-deficit-agent48.md). Their size product is at least r d_i. For each such pair independently truncate each of its disjoint lists further to a uniformly chosen r-sublist. Leave the low pairs d_i<r untouched. In every resulting system all lists have size at least r, and pair unions have size at least r+min(d_i,r).

Hall holds: a subset of at most r rows has union at least r; a subset of r+t rows (1≤t≤r) contains at least t full pairs. Among any t pair indices at least one has clipped deficit at least t, by sorted d_i≥i. Thus the union has at least r+t colors.

The Hall system has at least r! SDRs by the usual minimum-list-size Hall lemma (proved in review A). If all pairs are high, the resulting system has disjoint r-lists, hence at least D_r SDRs, with
\[
D_1=1,\ D_2=2,\ D_3=18,\ D_4=158,\ D_5=1640,\ D_6=49184,\ D_7=2083831,
\qquad D_r=r^r\ (r\ge8).
\]
These certified bounds are proved in the [uniform-deficit theorem](full-ecc-uniform-deficit-agent48.md), with D_4 strengthened in the [adjacent-deficit theorem](full-ecc-adjacent-deficit-agent48.md). Reversing the random truncation by averaging gives the residual lower bound
\[
R(d_1,\ldots,d_r)=B\prod_{i=1}^r\frac{\max(r,d_i)}{r},
\quad
B=\begin{cases}D_r&\text{all }d_i\ge r,\\r!&\text{otherwise.}\end{cases}
\tag{2}
\]
If sorted d_i≥i fails, use zero; we do not claim no SDR then. This is a lower bound, not an exact formula. It is valid for arbitrary large palettes and mixed deficits.

## 3. Exact split-set profile bound

Let a=k−m. Sort the original pair deficits in nondecreasing order d_1≤…≤d_m. Fix any set J of j bichromatic pairs. Color the m−j mono pairs in decreasing deficit order (equivalently decreasing index, resolving ties consistently). If there are s split indices among the first i−1 indices, then the mono pair at index i has m−j−1−(i−1−s) mono predecessors in that reverse ordering. It therefore has at least
\[
\max(0,a+j+i-s-d_i)
\tag{3}
\]
choices, from its common list of size k−d_i. This product is a valid lower bound for all mono assignments.

Next color p=min(j,a) of the split pairs, in increasing deficit/index order. After s preceding splits, the current lists have sizes at least u=a+j−2s≥2 and union at least u+d_i. By the identity AB−|intersection|=(A−1)(B−1)+|union|−1, the ordered distinct color choices are at least
\[
u(u-1)+d_i.\tag{4}
\]
If j≤a all splits are now colored. Otherwise r=j−a>0 split pairs remain, the r largest deficits among J. Exactly m−j+2a=k−r colors have been forbidden, so each remaining list has size at least r and each pair union at least r+d_i. Apply (2).

Sum these products over all split sets of size j, then all j. The events are disjoint, since every coloring has a unique exact split set. Although the lower factors depend on the profile, they do not depend on other list incidence data. Thus this sum is an explicit universal lower bound for every k-assignment of the given profile.

## 4. Dynamic program and exhaustive finite certificate

For fixed j, process the sorted indices i=1,…,m, recording the number s of split decisions so far and a flag indicating whether all residual split decisions so far have deficit at least r. Initialize dp[0,true]=1. For a mono decision, multiply by (3). For a split decision among the first p split choices, multiply by (4). For subsequent residual decisions, require d_i≥s−p+1 (the sorted Hall condition), multiply by max(r,d_i), and clear the flag if d_i<r. Discard paths with too many mono or split choices. These transitions enumerate every split set exactly once, with its exact product weight. At the end:
- r=0: use dp[j,true];
- r>0: the summed lower bound is [D_r dp[j,true]+r! dp[j,false]]/r^r.
Since the actual count of colorings of that split size is integer, round the latter upward. Sum over j; an early return once the partial sum reaches the target is valid, because all remaining terms are nonnegative.

For each parameter case where (1) fails, enumerate every nondecreasing positive deficit profile from 1 to k by recursion. There are exactly binom(k+m−1,m) such profiles, asserted by the checker. Zero deficits were handled analytically in Section 1. Therefore this is an exhaustive proof of the bound for all list assignments, not a random test or a search with bounded palette.

The [C++ checker](../sims/full_ecc_heterogeneous_agent48.cpp) uses unsigned 128-bit integer arithmetic. Overflow is impossible in the certified m≤11,k<2m range: each mono weight and residual weight is at most k; each greedy split weight at most k². The product along any decision path is at most k^(m+a), and there are at most 2^m paths. D_r,r!≤3r^r for the listed bounds. Including denominator rounding and summing all j, a conservative upper bound for intermediates is 3(m+1)2^m k^(m+a) max(1,(m−a)^(m−a)) plus a smaller rounding allowance. Direct bit-length calculation over 2≤m≤11,1≤a<m gives at most 109 bits for the displayed bound, leaving ample margin for rounding. Factorials through 33! fit as well.

The ratio-failure cases and exact profile totals are:

| m | k values checked by profiles | Number of positive profiles |
|---:|---|---:|
| 4 | 5 | 70 |
| 5 | 6,7 | 714 |
| 6 | 7,8 | 2,640 |
| 7 | 8,9 | 9,867 |
| 8 | 9,10,11 | 80,938 |
| 9 | 10,11,12 | 308,958 |
| 10 | 11,12,13,14 | 2,328,184 |
| 11 | 12,13,14,15 | 9,011,054 |
| **Total** | **21 parameter cases** | **11,742,425** |

Every profile in these cases passed the exact lower bound. Additionally, exploratory runs passed the redundant ratio-covered cases (9,13), (10,15), and (11,16). The (11,17) profile run hit a tool timeout, but that case is proved by exact ratio (1), so no enumeration is required. The smaller exceptional cases (4,5),(5,6),(5,7),(6,8) were directly checked as well. This gives an independent finite proof of the small exceptional parameter bounds, without relying on the more involved convex certificates of Agent18.

Run:
```
g++ -std=c++17 -O3 sims/full_ecc_heterogeneous_agent48.cpp -o /tmp/hetero-check
/tmp/hetero-check 10
/tmp/hetero-check 11 11
```
The second invocation checks m=11 only. The analytic first-pair criterion and weak theorem are needed for the unbounded k/m induction; the C++ certificate tests only the finite ratio-failure cases. Since the uniform list assignment achieves P_m(k), the lower bound is equality of the list color function.

## 5. Status and next steps

Full ECC now holds through 11 pairs, pending independent review of this certificate and its dependencies. The residual bound and sorted-profile dynamic program apply at arbitrary m, so a future all-order inequality for this DP might prove the entire conjecture. The present theorem does not extrapolate the finite results. A genuine counterexample must have m≥12, k>m (and outside Agent18's high-k region), and two positive deficits differing by at least two by our adjacent-deficit result. The full unrestricted original conjecture is not claimed solved.
