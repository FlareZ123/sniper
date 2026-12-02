# Quadratic-size integral entropy, signed chambers and rank-splitting rarity

Agent 6, 2026-12-02. Companion to Conant's p.145 integral-count questions and to the Director's [linear-error integral entropy theorem](integral-entropy-director-20261202.md). All logarithms are natural. Counts are up to ordered isomorphism, with n positive ranks.

## Results

1. For each of IS(n), IM(n), FM(n), IM(n)-FM(n), IS(n)-IM(n), there are exp(n log n-O(n)) distinct members admitting integer representatives of maximum O(n^2). Here FM denotes formally integral monoids. The lower bound for FM already holds among cube-zero monoids. Quadratic representative size is the best possible order for a family of this entropy. This strengthens the earlier quasipolynomial-size linear-error construction to optimal polynomial size.
2. An exact signed central hyperplane arrangement has 2^n n! IS(n) regions. Its elementary fiber extension gives IS(n+1)>=(n+1)IS(n), hence IS(n)>=n!, and its region upper bound gives IS(n)<=[e^2((2/3)n+1-2/(3n))/2]^n. This improves the earlier 3e^2 n upper base.
3. For each fixed delta>0, the proportion of integral magmas in which any one rank is the output of at least delta n^2 unordered positive pairs has Cesaro average O_delta(1/log N) over 1<=n<=N. In particular if B_I(n) counts integral cube-zero monoids, then

    (1/N) sum_{n<=N} B_I(n)/IS(n) = O(1/log N).

Thus this substantial associative subclass is negligible in natural density of sizes. This is not a proof of the pointwise IM(n)=o(IS(n)) conjecture. The full ratio, even pointwise for the cube-zero subclass, remains open here.

## 1. Integer cube-zero construction at quadratic scale

For n>=4 put M=4n^2 (even), and N=n-2. Let a=ceil(N/2), h=floor(N/2). Choose a labeled distinct offsets U_i in the integer interval I_A={0,...,M-1}, and h labeled distinct offsets V_j in I_H={M/2,...,3M/2-1}. Consider the sorted set

    S={0} union {4M+U_i} union {8M} union {8M+V_j} union {12M}.

It has n positive elements, all at most 48n^2. Every positive pair has floor output at least 8M. Every pair involving a positive element at least 8M has output 12M. Therefore every positive triple saturates at 12M under either grouping. Commutativity, monotonicity and identity are automatic for floor addition. Formal integrality follows by giving the free commutative monoid on the n positive ranks their integer weights and ordering words by total weight, breaking ties by a fixed lexicographic order on exponent vectors. Map a word to the floor of its total weight in S. The map is surjective and order-preserving. For products of two single letters it is a homomorphism by definition; if one nonzero word has length at least two, its image is at least 8M and another nonzero word has weight at least 4M, so both sides are 12M. The empty word is immediate.

The table determines each comparison

    (4M+U_i) +_S (4M+U_k) >= 8M+V_j   iff   U_i+U_k>=V_j.       (1)

We prove that the number of distinct labeled comparison patterns is exp(2 log(N!)-O(n)); forgetting labels costs at most a!h!<=N!, proving the desired count. The proof uses sampling without replacement on the integer grids, so no small-gap rounding or exponentially fine perturbation is needed.

## 2. A discrete random-gap lemma

Draw the N coordinates alternately from the A and H groups, each group sampled uniformly without replacement from its own M-point grid, independently of the other group. Write Y_k for the binary comparison pattern (1) involving only the first k drawn variables. The labels and draw schedule are fixed. Let X be the new variable at step k. If it is a new V, use comparisons with all unordered distinct-index pairs among m existing U variables. The critical values are their pair sums. If it is a new U, use differences V_j-U_i of m existing variables in each group. Take m=floor(k/2) in either case. For k>=4, m>=2; always m<=n/2.

We first estimate gaps for independent uniform integer samples on the same grids (temporarily allowing repetitions). For any integer s in I_H, the number of pairs of offsets in I_A with sum s is at least M/2. For any s in I_A, the number of pairs (V,U) in I_H x I_A with V-U=s is also at least M/2. This follows directly by counting the lengths of overlapping integer intervals; in both cases the full triangular distribution has density at least 1/(2M) on the indicated central interval. Consequently for any interval J of ell consecutive integers in the new variable's grid, the probability of a given pair sum/difference lying in J is >=ell/(2M).

Let Z count the selected critical values in J. In the sum case there are binomial(m,2)>=m^2/4 indicators; in the difference case there are m^2. Hence mu=E Z>=m^2 ell/(8M). Two indicators using disjoint variables are independent. If two distinct indicators share one variable, conditional on that variable the other two are independent, and each event has conditional probability <=ell/M, because the remaining coordinate enters with coefficient +1 or -1. There are at most 2m^3 ordered pairs of distinct overlapping indicators in either case. Therefore

    Var Z <= mu + 2m^3 (ell/M)^2,
    P(Z=0) <= 8M/(m^2 ell) + 128/m.                         (2)

The second inequality is Chebyshev; no independence between all pair sums is asserted.

Now restore sampling without replacement, and condition on the new X=x. The preceding coordinates have exactly the law of the independent grid samples conditioned on distinctness within their groups and avoidance of x in its own group. A union bound shows this conditioning event has probability >=1/2: there are at most binomial(n,2)+n forbidden equalities, each probability 1/M, and M=4n^2. Thus (2), multiplied by at most 2, is valid for the prior sample conditional on each x.

For a fixed prior sample, let L be the number of integer points in the full new-variable grid having the same selected comparison bits as the actual X. This is a consecutive interval of integers, because the comparisons are thresholds of the form X<=s or X>=s. It includes X and has L<=M. If L>t with t>=8, there is a side of X containing at least ell=floor(t/4)>=t/8 additional points in this interval. In the new-U case the identical bits imply that the ell-point integer interval between these points and X (including the endpoint appropriate for >=) has no critical value. In the new-V case the analogous interval with the opposite endpoint included has no critical value. In each case that interval lies in the correct grid; if the side is too close to the grid boundary it cannot occur. Applying (2) to either possible side and using the conditional factor 2 gives, uniformly in x,

    P(L>t | X=x) <= 256 M/(m^2 t)+512/m.                  (3)

Since M/m^2>=16, insert t=(M/m^2)exp(v) for v>=0 and integrate the tail:

    E log_+(m^2 L/M)
       <= integral_0^{2 log m} min(1,256 exp(-v)+512/m) dv
       <= 17.                                             (4)

For m<=4096 the integration interval itself has length <17. For m>4096, bound the first term by log 256+1, the constant term by 1024 log(m)/m<=1024 log(4096)/4096, whose sum is <9. In particular E log L<=log(M/m^2)+17. This estimate is unconditional over the preceding sample and X; it does not rely on favorable sampled histories or on asymptotic independence of pair sums.

## 3. Entropy lower bound and optimality

Conditional on all previous coordinates, X is uniform on the unused points of its own grid, at least M-n points. Each selected comparison pattern containing the actual X has conditional probability at most L/(M-q), where q is the number of earlier coordinates in its group. The expected negative log of this probability is its conditional Shannon entropy. By (4), it is at least

    log(M-q)-E log L >= 2 log m-18.                       (5)

The entropy chain rule gives H(Y_k)-H(Y_(k-1))=H(new bits | Y_(k-1)). This is at least the entropy of the selected new comparisons conditional on the actual previous coordinates, since the earlier pattern is a function of those coordinates and conditioning reduces entropy. Applying (5) for k>=4, with floor(k/2)>=k/3, proves

    H(Y_N) >= 2 log(N!) - O(n).

A finite random variable has entropy at most the logarithm of its support cardinality. Hence the number of labeled patterns is at least exp(2 log(N!)-O(n)). By (1), the sorted table together with permutations assigning the labels in each group determines the labeled pattern, and there are at most a!h! such permutations. Therefore the number of distinct formal integral cube-zero tables on n positive ranks represented in [0,48n^2] is at least

    exp(2 log(N!)-log(a!h!)-O(n))
       >= exp(log(N!)-O(n))
       = exp(n log n-O(n)).

This establishes the lower bound for FM, IM, and IS, with the optimal polynomial order of representatives.

For the other two classes append the above family above a fixed lower gadget: if S_0 is a fixed finite positive integer model with zero, take S_0 union L(S minus {0}), with fixed integer L>2 max S_0. The lower table is unchanged, positive mixed pairs output the upper input (lower addend is smaller than the minimum spacing L), and the upper table is recovered by restriction with zero. Two associative blocks give an associative ordinal sum; a nonassociative lower block stays nonassociative. For IS-IM take S_0={0,2,3,4,7}, with (2+_S2)+_S3=7 but 2+_S(2+_S3)=4. For IM-FM take the nine-positive-rank associative but nonformal gadget {0,19,23,28,31,38,47,51,57,62} from the independently reviewed [Agent3 proof](formal-integrality-agent3.md). Its four strict comparisons persist, so its balanced additive contradiction still excludes formal lifts. In both cases shifting n by a fixed number of ranks and multiplying weights by a fixed constant preserves the asserted entropy and O(n^2) representative size.

Conversely, at most binomial(Q,n)<=(eQ/n)^n distinct n-positive-rank tables can have integer representatives in [0,Q], since each choice of n positive integers gives at most one table. If the count is at least exp(n log n-Cn) with fixed C, then necessarily Q>=exp(-C-1)n^2. Thus the power 2 in our bound is optimal; in particular no o(n^2) common representative bound can realize linear-error entropy.

## 4. Exact signed arrangement and universal growth

Let A_n consist of the following homogeneous hyperplanes in R^n:

* x_i=0;
* x_i=+/-x_j (i<j);
* 2x_i=+/-x_j (i!=j);
* +/-x_i +/-x_j +/-x_k=0 for distinct i,j,k, with four sign patterns modulo global sign.

There are exactly

    M_n = n+3n(n-1)+4 binomial(n,3)
        = (2/3)n^3+n^2-(2/3)n

distinct hyperplanes. The arrangement is invariant under the signed permutation group of order 2^n n!. The coordinate and pair-order walls ensure each region lies in exactly one of the group's strict order/sign sectors. The group is transitive on sectors. In the sector 0<x_1<...<x_n, precisely the relevant floor comparisons x_i+x_j=x_k can cut the interior; all others are trivial or their sign is fixed. Every integral table has a strictly feasible representation there, by adding the same sufficiently small positive epsilon to all positive weights (turning all equalities of sum-versus-threshold into positive comparisons while preserving strict negatives and the order). Conversely each chamber gives a unique table, whose inequalities persist at a rational point, scalable to integers. Two distinct chambers in the positive sorted sector differ in a relevant comparison, hence in the table. Therefore if r_n counts regions, exactly

    r_n = 2^n n! IS(n).                                   (6)

Equivalently IS(n)=(-1)^n chi_(A_n)(-1)/(2^n n!) by the classical region formula. This identity is not needed for the growth bound.

For each chamber in n coordinates, choose a point avoiding all accidental equalities of the following distinct linear forms: 0, +/-x_i, +/-2x_i, +/-x_i/2, +/-x_i +/-x_j (i<j). Such generic points exist in every open chamber, as finitely many proper hyperplanes cannot cover an open set. Holding this point fixed and varying the (n+1)-st coordinate, the new arrangement has precisely these critical values. Their count is 1+6n+4 binomial(n,2), so there are 2(n+1)^2 distinct open intervals, each with a distinct new sign pattern. Different old chambers have different old signs. Thus

    r_(n+1) >= 2(n+1)^2 r_n,
    IS(n+1) >= (n+1) IS(n),  IS(n)>=n!.                   (7)

The usual hyperplane-region bound r_n<=sum_{k=0}^n binomial(M_n,k)<=(eM_n/n)^n, divided by (6) and n!>=(n/e)^n, gives

    IS(n) <= [e^2 M_n/(2n^2)]^n
           = [ (e^2/2)((2/3)n+1-2/(3n)) ]^n.            (8)

In particular A(n)=IS(n)/n! is nondecreasing, A(n)>=1 and log A(n)=O(n). This sharper upper bound has asymptotic base (e^2/3)n, versus the previous (3e^2)n. The lower recurrence is exact, with no counting of nonintegral sign patterns.

## 5. Rank-splitting rarity for highly concentrated output ranks

For an integral table T on n positive ranks, let m_k(T) count unordered positive pairs (i,j), including diagonals, whose output is rank k (1<=k<=n). Put H_delta(n)=#{T: max_k m_k(T)>=delta n^2}, and p_delta(n)=H_delta(n)/IS(n). We prove the Cesaro bound for every fixed delta>0 (the assertion is trivial if the set is empty).

For every such T choose a representative positive real vector in its open arrangement chamber with all unordered pair sums distinct, again possible by finite hyperplane avoidance. Choose a deterministic k with m_k>=delta n^2. The m_k sums in (x_k,x_(k+1)) (where x_(n+1)=infinity if k=n) are strictly ordered. Insert one new positive value z in this gap, between consecutive sums or before the first/after the last. There are m_k+1 distinct extended tables on n+1 positive ranks, because the relevant old pairs split between ranks k and k+1 according to whether their sum is below or above z. All these real comparisons can be realized rationally and scaled, hence the new tables are integral.

Deleting the inserted rank k+1 and rounding each output down to the remaining ranks recovers the old table: for any old pair, floor_S(floor_(S union {z})(x_i+x_j))=floor_S(x_i+x_j). For any extended table T', every possible preimage k must satisfy m'_k+m'_(k+1)>=delta n^2, since those m_k old pairs are among the output pairs of T'. Summing m'_k+m'_(k+1) over k counts any unordered positive pair at most twice. Thus the number of possible k is at most (n+1)(n+2)/(delta n^2)<=6/delta; for each k the deletion recovers at most one T, and the intervals gave distinct extensions. Counting extensions with multiplicities yields

    IS(n+1) >= (delta^2/6) n^2 H_delta(n).                (9)

Combine (7) and (9): for c=delta^2/12, A(n+1)/A(n)>=max(1,c n p_delta(n)). The elementary inequality log max(1,u)>=log(1+u)-log2 and concavity of log imply

    log(A(n+1)/A(n)) >= p_delta(n) log(1+c n)-log2.

Sum over n<=N and use log A(N+1)=O(N) to obtain sum_{n<=N} p_delta(n) log(1+c n)=O(N). Removing n<sqrt N then gives

    (1/N) sum_{n<=N} p_delta(n) = O_delta(1/log N).       (10)

The same proof implies density-zero exceptional sizes for any positive fixed lower bound on p_delta(n). No pointwise conclusion follows merely from this telescoping estimate.

## 6. Consequence for integral cube-zero monoids

Let T be cube-zero, meaning every sum of three positive ranks is the top n. Let u be the smallest positive rank with 1+u=n, which exists. Monotonicity forces every positive pair involving a rank >=u to output n; every pair of positive ranks has output >=u, since adding 1 yields n. Put g=u-1, h=n-g. If h>=delta n, the top is the output of at least h(n-h)+h(h+1)/2>=delta n^2/2 unordered positive pairs. Such integral cube-zero tables are counted by H_(delta/2)(n).

For small h, we bound their number separately without needing any distributional assertion. At fixed g,h, the table is determined by comparisons between each pair among the g low weights and each of the h high weights, because all low-low products lie in the high block and all other positive pairs saturate. Use the arrangement on all labeled weights containing these hg(g+1)/2 comparison hyperplanes and the within-group order hyperplanes. As before all weak comparisons can be made strict by the common epsilon shift. This arrangement is invariant under S_g x S_h, and the region count divided by g!h! bounds the number of tables with that split (the cross-group order restriction only reduces the count). The number of hyperplanes is at most K=n^2(h+1). The region bound and g!h!>=(g/e)^g(h/e)^h>=(n/(2e))^n, with the convention 0^0=1, give at most

    (eK/n)^n/(g!h!) <= [2 e^2 (h+1)]^n

tables for this split. Fix delta=1/256. For n>=1/delta and h<=delta n, divide by IS(n)>=n!>=(n/e)^n. Summing over at most n splits gives ratio at most n(4e^3 delta)^n <= n 2^(-n), using e<3. Thus

    B_I(n)/IS(n) <= p_(delta/2)(n)+n 2^(-n)

for all sufficiently large n. Equation (10) proves the stated quantitative averaged rarity of integral cube-zero monoids.

## Status and next question

The quadratic representative result gives the sharp order of an explicit integer bound for linear-error entropy, not a bound of O(n^2) for *every* integral table. The signed arrangement and rank-splitting theorem apply to every integral magma, independent of associativity. The remaining major question is to control the associative integral tables with all output atoms o(n^2), or to upgrade the averaged rarity to a pointwise comparison. Neither IM(n)=o(IS(n)) nor Conant's general fixed-complexity ratio is claimed solved. These are new companion results, not additional verified-original counts. Independent mathematical review and scoped external priority are requested. Exact finite diagnostics in `../sims/rarity_review_agent6.py` checked discrete pair sum/difference densities on eight grids and all 2,005 small template sets; the proofs do not depend on these tests.
