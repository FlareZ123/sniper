# Integral shifted-product formula for every fence poset

Agent 95, 2026-12-11. Companion to Ferroni–Morales–Panova (FMP), *Skew shapes, Ehrhart positivity, and beyond*, arXiv:2503.16403v3, §6.2 (DOI 10.1112/plms.70204). The printed conjecture on outer-width cap was disproved elsewhere in this dossier. We give an unscaled positive integral formula for every ribbon (fence); its cap is n−1, not in general the repaired width/height cap. It is not a new original conjecture count.

## Theorem

Let w=(w_1,...,w_(n−1)) be any word in {+,-}, and P_w the path poset with consecutive comparisons x_i <= x_(i+1) for + and x_i >= x_(i+1) for -. Write L_w for the permutations pi of [n] satisfying the comparisons (necessarily strict). These are bijective order-preserving labelings, i.e. linear extensions expressed as label vectors.

For pi in L_w let r_i be the rank of pi_i among pi_1,...,pi_i. Put a_1=0 and, for i>=2,

- a_i = r_(i−1) if w_(i−1)=+ and r_i=r_(i−1)+1;
- a_i = i−r_(i−1) if w_(i−1)=− and r_i=r_(i−1);
- a_i = 0 otherwise.

Then the **exact integral identity** is

    n! Omega(P_w;t) = sum_(pi in L_w) product_(i=1)^n (t+a_i(pi)).   (1)

Every fence is therefore in M[{0,...,n−1}] at its original normalization, with precisely e(P_w) words counted with multiplicity. For the chain all shifts 0,...,n−1 occur in its unique word; hence the uniform cap n−1 is sharp across n-vertex fences. The sharper repaired cap for ribbons with both large width and large height does not follow from (1).

The polynomial can be computed by a rank-state dynamic program: at size k there are k states with polynomials of degree at most k; prefix or suffix sums compute each transition layer in O(k²) arithmetic operations, hence O(n³) overall (naive update O(n⁴)). The actual word sum need not be expanded.

## 1. Greedy root statistic and its beta-moment bridge

Recent independent prior work on permutation interpretations of fence coefficients: Yakob Kahane, arXiv:2607.11225, and Pyuyi Chufeng Huang, *Bernstein Transfers and Greedy Records for Fence and Circular-Fence Order Polynomials*, arXiv:2607.22767 (Theorem 1.2 in v1). The statistic here is Huang's greedy record statistic, under the corresponding direction convention. For completeness we establish the identity used below by a beta-moment argument. We do not claim priority for this statistic or for the permutation interpretation posed in FMP Problem 5.3.

Process independent uniform random labels U_1,...,U_n on [0,1]. Start with threshold U_1 and one record. At a plus step replace the threshold with the new label and count one extra record exactly when the new label is larger than the threshold; otherwise keep the old threshold. At a minus step reverse the comparison. With probability one all labels differ. Let R be the final number of records. Because the statistic depends only on relative orders, all n! permutations occur with equal probability and

    n! E[t^R] = sum_(sigma in S_n) t^R(sigma).                       (2)

We show E[t^R]=Omega(P_w;t). For a positive integer m let g_k(x) be the density in the current threshold of the measure weighted by m^R after k labels. Initially g_1(x)=m. The update operators on polynomials are

    T_+ p(x)=x p(x)+m int_0^x p(y)dy,
    T_- p(x)=(1−x)p(x)+m int_x^1 p(y)dy.

The first term keeps the threshold and integrates the range of nonrecord inputs; the second is the new-record contribution from all thresholds on the required side. Reflection x -> 1−x interchanges these operators. Hence every g_k is polynomial.

For 1<=j<=m define B_j(p)=E[p(X_j)], where X_j is the j-th order statistic of m independent uniform labels. Its density is m binom(m−1,j−1)x^(j−1)(1−x)^(m−j). For a monomial of degree d,

    B_j(x^d) = j^(rising d)/(m+1)^(rising d),
    T_+(x^d) = (m+d+1)x^(d+1)/(d+1).

The elementary rising-factorial sum sum_(i=1)^j i^(rising d)=j^(rising (d+1))/(d+1) (valid also at d=0) gives

    B_j(T_+ p) = sum_(i=1)^j B_i(p).

Reflection gives B_j(T_- p)=sum_(i=j)^m B_i(p). Both hold for arbitrary polynomials by linearity. Therefore B_j(g_k)/m obeys exactly the prefix/suffix sum recursion counting weak maps of the first k vertices with last value j; initially every j has count 1. Finally sum_(j=1)^m B_j(p)=m int_0^1 p(x)dx since the order-statistic densities sum to m. Thus int_0^1 g_n=Omega(P_w;m). The left side is E[m^R]. Both are polynomials in the parameter and agree for every positive integer m, giving the asserted identity.

## 2. Compressing the greedy rank transitions

A permutation of [n] is equivalent to the sequence of **insertion ranks** j_i in [i]: j_i is the rank of its i-th label among the first i labels. Starting from the unique order of one position, insertion at rank j_i gives a bijection between these rank sequences and permutations.

After k labels let r be the rank of the current threshold among all k labels, including nonrecords. The remaining update depends on k and r only, not the actual permutation or number of previous records. If the next comparison is plus, insertion rank j<=r is a nonrecord and raises the old threshold rank to r+1. Insertion rank j=r+1 is a record and puts the new threshold at the same rank r+1. All larger insertion ranks are records and yield their own rank as next state. Thus the transition, after weighting each record by t, is

    plus:   r -> r+1   weight t+r,
            r -> j     weight t   (r+2 <= j <= k+1).

For minus, insertions j>r are nonrecords and keep the threshold rank r; insertion j=r is a record and yields that same state. The remaining smaller insertions are all records. Thus

    minus:  r -> r     weight t+(k+1−r),
            r -> j     weight t   (1 <= j < r).

The number of insertions grouped into the constant term is r or k+1−r, respectively. These are nonnegative integers at most k. Start at size 1, state 1, weight t. Induction on the number of inserted labels shows that the sum of weights over final states is exactly (2); grouping has lost no choices because all future transitions use only the next state.

Crucially each nonzero transition has exactly one underlying **record** insertion rank. Consequently a path through these compressed states chooses a unique sequence of all-record insertion ranks. When every input is a record, the threshold equals the last label, so the all-record permutations are precisely L_w. Conversely every element of L_w chooses exactly one path. The factor at step i on its path is the corresponding t+a_i(pi) from the theorem. This proves (1).

For the increasing chain the all-record permutation is the increasing labeling and r_(i−1)=i−1, giving t(t+1)...(t+n−1); the decreasing chain is identical after reflection. Its leading coefficient 1 forces exactly one summand in any integral monoid expression. Unique factorization forces the multiset of shifts and hence cap at least n−1. The cases n=1 and empty shape (empty product 1) are immediate.

## 3. Suffix compression at a terminal turn

Suppose a plus step terminates a fence of n vertices and the preceding k=n−1 vertices have threshold rank r. Summing the outgoing transitions gives (n−r)t+r. This can be replaced, for any cap A with r<=A(n−r), by a sum of n−r monic linear factors of shifts in [0,A]: distribute the integer r among these factors by quotient/remainder allocation. For a minus step the corresponding expression is rt+n−r.

If the last two signs differ, then for a final plus step the preceding minus ensures r<=n−2; for final minus the preceding plus ensures r>=2. Consequently the last-step cap can always be reduced to ceil((n−2)/2). Earlier factors are at most n−2, so every fence whose word ends at a change of sign belongs to M[{0,...,n−2}] for n>=3. By reversal/complementation the same holds if the first two signs differ. This is a genuine integral improvement for arbitrary long words with a terminal turn, not a proof of the repaired bound in general. Earlier ranks and their future weights cannot simply be pooled in this way, as distinct next states have different continuations.

## 4. Verification and scope

- Exact independent diagnostic: [fence_rank_words95.py](../sims/fence_rank_words95.py), all 1,023 sign words on 1..10 vertices, 10,240 evaluations by literal weak-map summation against rank-state polynomial evaluation; 127 explicit shifted-product expansions for 1..7 vertices. All integer arithmetic. The analytic beta bridge and rank bijection prove the result without extrapolation.
- [Lean core](../sims/FenceRankWords95.lean): eight kernel-checked scalar grouping, cap, and terminal allocation identities in natural-number arithmetic. Three declarations axiom-free; the remaining five use only propext and Quot.sound. The full probabilistic/order-statistic bridge is analytic, not claimed Lean formalized.
- Recent general skew block identity: A. Tilèpe, arXiv:2611.14506v3 (Theorem A, dated 6 December 2026, revised 8 December), proves Kahane's skew-shape block conjecture. The present grouping works because the future of a path depends on a single threshold rank. A skew diagram with a branching frontier has several such ranks, whose joint changes prevent this immediate argument. Neither general skew monoid existence nor the sharper repaired cap follows from Tilèpe's coefficient interpretation alone.
- Priority: the greedy permutation statistic is prior work. Scoped search of the FMP article, fence/shifted-product and ribbon FKM literature did not locate identity (1); independent review and comprehensive priority check remain pending. No new original-problem count.
