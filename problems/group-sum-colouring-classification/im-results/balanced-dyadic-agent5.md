# Sharp mixed-primary balanced universal-tree asymptotics on dyadic prime support

Agent 5, 2026-12-07; issue #4085. New author-level companion to [single-tree identification](universal-identifying-trees-agent15.md), [degree-cap construction](degree-capped-universal-agent5.md) and [uniform mixed-cap theorem](mixed-primary-cap-agent5.md). Independent review and external priority pending; no original P3.5 increment.

## 1. Statements

Let P>=3 be an integer, S a nonempty set of primes in the interval (P,2P], B=|S|, J=max S, and let the known Abelian group order be

    h = product_{p in S} p^{a_p},     a_p in {2,3}.

All labels are allowed, including zero. A universal tree T means that the single number of proper incident-sum edge labelings by H identifies the isomorphism type of every finite Abelian group H of order h. Let B_D(h) be the minimum order of a balanced universal tree of maximum degree at most D>=3; let V_D(h) be the minimum allowing either balance type. Put k=D-2, N_D(J)=J+2 ceil((J-1)/k), and L=floor(log_2(1+4P^2 B)).

**Theorem A (explicit finite lower and upper).** Uniformly for every such S, every choice of primary exponents a_p, and every D>=3,

    B_D(h) >= max(2N_D(J), 1+B^2/(2L)+B/2),
    B_D(h) <= 2N_D(J)+O(B^2/log(2+B)),

where the constant in O is absolute, and the upper is constructive. In fact let g be the number of groups of primes in the greedy partition in Section 3, excluding J. Then

    B_D(h) <= 2N_D(J)+2(B-1)(5+g),
    g = O(B/log(2+B)).

For B>=2 the information lower 1+B^2/(2L)+B/2 also holds for V_D(h), even with no degree bound.

**Theorem B (sharp order asymptotics).** If S is the set of all primes in (P,2P], then as P tends to infinity,

    V_D(h) = B_D(h) = Theta(P^2/(log P)^3)

for all sufficiently large P, uniformly in D>=3 and a_p in {2,3}. The equality of the minima says every optimum is balanced for sufficiently large P. The asymptotic also holds for the unrestricted maximum-degree problem. More generally, if B>=P^alpha for some fixed alpha>0, the balanced optimum is

    B_D(h) = Theta_alpha(N_D(J)+B^2/log P),

with constants independent of D and of the choice of S in the interval.

This closes a new mixed-primary growth regime left open by the earlier O(B^2) marker upper, and supplies a matching-order lower. It is not a classification of arbitrary mixed-primary balanced orders.

## 2. Information-theoretic lower bound

For a tree T on n vertices let Delta be its signed bipartition imbalance, and delta_e the signed imbalance of either component after deleting edge e. When Delta=0, their two signs are opposite, so divisibility and absolute magnitude are independent of the chosen side. By the established cut factorization (recalled in the earlier notes),

    (-1)^(n-1) L_H(T) = sum_{d|h} a_H(d) (1-h)^{m_d}
    m_d = #{e : d divides delta_e},

where a_H(d) is the population of elements of exact order d. This follows by inclusion-exclusion of equal adjacent incident sums and summing the number of vertex-weight assignments with signed sum zero after contracting equality edges. Expanding torsion populations as sums of exact-order populations converts the contraction condition to d divisibility of selected cut imbalances, giving the binomial evaluation. The d=1 term is known: (1-h)^(n-1).

For a balanced tree, every cut satisfies |delta_e|<=n/2 because each of its two sides has at least |delta_e| vertices. If n<2P^2, no nonzero cut is divisible by a divisor of h which is not 1 or a single prime p in S: any such divisor is at least the square of a prime in S or the product of two, both greater than P^2. Let m_0 be the number of zero-imbalance cuts and c_p the number of nonzero cuts divisible by p. Then

    m_p=m_0+c_p,
    m_d=m_0 for every d>1|h other than a prime p in S,
    sum_{p in S} c_p <= n-1-m_0.

Every nonzero cut can contribute to at most one c_p; otherwise it is divisible by the product of two primes in S. Universality requires c_p>0 for all p. For if c_p=0, two different p-primary groups can be chosen while holding the other primary types fixed, with no change in any exponent bin above m_0; the total nonidentity population is h-1, so the bin at m_0 is also unchanged. Their counts coincide.

For each positive integer j, let S_j={p:c_p=j}, s_j=|S_j|. The coefficient of exponent m_0+j is exactly the sum of a_H(p) over S_j. For every p, two available primary types have ranks 1 and 2, both for order p^2 and p^3. Their exact order-p populations are p-1 and p^2-1, with difference w_p=p(p-1). If two different subsets of S_j have equal sums of w_p, then choosing ranks 1 or 2 according to those subsets gives two nonisomorphic groups of the same order with identical populations in every exponent bin above m_0. Their populations at m_0 coincide since all nonidentity populations sum to h-1. Thus their counts are equal, contradicting universality.

Consequently the 2^{s_j} subset sums of the integers w_p in this bin must be distinct. Each lies between 0 and 4P^2 s_j, giving

    2^{s_j} <= 1+4P^2 s_j <= 1+4P^2 B,
    s_j <= L.

Now sum positive bin indices with their multiplicities. Given B objects, at most L at each positive integer, the minimum weight is achieved by filling indices 1,2,... in order (moving any object to an earlier unfilled place decreases weight). Write B=Lt+r, 0<=r<L. Therefore

    n-1 >= sum_j j s_j
        >= L*t*(t+1)/2+r*(t+1)
        = B^2/(2L)+B/2+r(L-r)/(2L)
        >= B^2/(2L)+B/2.

This proves the claimed information lower when n<2P^2. When n>=2P^2 it is automatic since B<=P and L>=1. In fact 1+B^2/(2L)+B/2<=P^2 for P>=3. The independent capacity lower 2N_D(J) follows from the required valuation-1 cut for J: the two primary partitions of a_J with first ranks 1 and 2 disagree only at valuation 1. A universal balanced tree must have a cut with valuation exactly 1 (otherwise every contracted-component gcd with positive finite J-valuation has valuation >=2). Its two sides have absolute imbalance >=J, each order >=N_D(J), by the degree bound on the smaller part. For a nonzero-imbalance universal tree the established necessary R divisibility gives product_{p in S}p | Delta. If B>=2 this implies n>P^2, hence the same information lower automatically. No bound on vertex degree was used in the information argument.

## 3. Grouping by injective sums

For p in S the allowed exact order-p populations are

    A_p = {p-1,p^2-1}       if a_p=2,
    A_p = {p-1,p^2-1,p^3-1} if a_p=3.

The choices are in bijection with the primary isomorphism types: ranks 1,2 (respectively 1,2,3) determine the partitions of 2 (respectively 3). Call a subset G of primes sum-injective if the map from the product of A_p over p in G to their ordinary integer sum is injective.

For a sum-injective set G of size s, let D_G be the difference set of its possible sums. Each coordinate has at most seven possible signed differences (zero, and the signs of up to three positive differences), so |D_G|<=7^s. Adding a new prime p preserves sum-injectivity whenever D_G intersects A_p-A_p only at zero: equality of extended sums would otherwise exhibit a nonzero common difference; with common difference zero the old choices and new choice are each equal.

For every fixed positive integer d, at most three primes can have d as a nonzero difference of their A_p, since the only possibilities are

    p^2-p, p^3-p^2, p^3-p,

and each of these functions is strictly increasing for positive p>=2. Thus at most 3*7^s primes outside G are forbidden extensions. In a pool of M primes, a maximal-by-inclusion sum-injective greedy set of size s satisfies M<=s+3*7^s<=4*7^s (s>=1). Hence s>=log_7(M/4).

Remove J to handle separately, and partition the remaining B-1 primes greedily into sum-injective sets. Let B'=B-1. For a polynomial-time version, cap each greedy set at 1+floor(log_7(max(1,B'))), and stop a group only at the cap or if no extension is possible; when the remaining pool has size less than ceil(sqrt(B')), place its elements in singleton groups. The cap bounds each difference set by 7B', so compatibility and updates are finite polynomial-size integer computations in B' and log P. Whenever the pool has M>=sqrt(B') and B'>=256, the resulting group size is at least (1/4)log_7 B', since either it reaches the cap or s>=log_7(M/4)>= (1/4)log_7 B'. There are at most 4B'/log_7 B' such groups, plus ceil(sqrt(B')) singleton leftovers. Small B' can always use singletons. Consequently the number g of groups is O(B/log(2+B)) with an absolute constant. The sets are explicitly computed; no hypothesis of randomly chosen primes or random subset-sum independence is used.

## 4. Balanced degree-capped realization

Start with two capacity-grid hub paths of signed imbalance J, opposite global signs. Each consists of x=ceil((J-1)/k) minus hubs, connected through degree-2 plus connectors and private plus leaves, hub degrees 2+w_i with all w_i=k except the final positive one and sum w_i=J-1. Join a private plus leaf of the last hub of one half to a private plus leaf of the last hub of the other half (they have opposite global signs). The resulting tree is balanced, order 2N_D(J), maximum degree at most D. Its bridge has magnitude J. All cuts in either half, oriented to the side away from the join, are either leaf magnitude 1 or one of the prefix pair P_i,P_i+1, where P_i is the partial sum of the w_j and 1<=i<x. In particular every cut magnitude lies in [1,J], and internal prefix pairs lie in [1,J-1]. This orientation is why the joining leaves are chosen at the last hubs.

Every p in S satisfies P<p<=J<=2P, so its only possible positive multiple among the cut magnitudes is p itself. For p<J, the initial number of occurrences is at most 4: each half has at most two occurrences, because the capacity prefix pairs overlap only in the k=1 case. For p=J the only occurrence is the bridge.

Index the sum-injective groups of S minus {J} as G_1,...,G_g. Our target cut histogram is m_J=1 and m_p=5+i for p in G_i. For each p<J insert the prefix p-1 in the first half, repeating it exactly as many times as needed to raise its initial m_p to 5+i. An insertion splits the existing hub weight crossing that prefix, or inserts a zero weight if the prefix already occurs; equivalently insert the value into the sorted multiset of old prefix sums and take consecutive differences, including endpoints 0,J-1. Each adds one hub, hence two vertices, preserves weight bounds [0,k] and all old cut pairs, and creates exactly one new pair p-1,p. Here 1<=p-1<=J-2, so the final hub remains positive. No other prime in S divides either new magnitude: a distinct prime >P cannot divide p<2P except by equality, and p-1 is even and <2P, whereas all primes in S are odd and >P. Thus all target counts are realized independently. Total order is at most 2N_D(J)+2(B-1)(5+g).

There are no zero cuts and all magnitudes are <=J<P^2, so for every divisor of h other than 1 or a single prime in S, m_d=0. Subtract the known identity term. The remaining signed-base polynomial has exponent 1 with digit a_H(J), exponent 5+i with digit sum_{p in G_i}a_H(p), and exponent 0 with the remaining nonidentity population. These digits are recovered exactly by successive Euclidean remainders modulo h-1 and division by 1-h: each lower digit lies in [0,h-2], because the highest exponent has a strictly positive population and the sum of all nonidentity populations is h-1. The highest digit is read as the last integer. Thus a_H(J) is recovered and the sum for each G_i is recovered. Sum-injectivity identifies the exact population of every p in each group, and hence every primary type. This is a universal tree.

## 5. Asymptotic consequences

The two finite inequalities imply B_D(h)=Theta_alpha(N_D(J)+B^2/log P) whenever B>=P^alpha, since L=O(log P) from B<=P and log B>=alpha log P. For S containing all primes in (P,2P], the standard prime number theorem gives B~P/log P. Since N_D(J)<=3J-2<=6P, the B^2/log P term dominates uniformly over D>=3 and gives Theta(P^2/(log P)^3). The upper is o(P^2), while any unbalanced universal tree has imbalance at least product_{p in S}p>P^2 once B>=2. Hence for sufficiently large P every minimum universal tree is balanced. The same lower holds without a degree cap and the same upper uses subcubic trees, proving the unrestricted case as well.

## 6. Evidence and limits

[Lean arithmetic core](../sims/BalancedDyadicAgent5.lean): six named declarations kernel-checked under Lean 4.36.0-rc2 with only standard axioms (staircase quadratic inequality, sum-injection extension, zero-bin forcing, monotonicity of the three allowed difference polynomials). [Exact diagnostic](../sims/check_balanced_dyadic_agent5.py), importing previous hub-path utilities: PASS 340 literal balanced trees, 2,704 sum-injective groups, 13,520 group decodes, 7,240 exhaustive signed-count values on small full type families. Finite tests are diagnostics, not premises of the proof. The combinatorial tree and prime-number-theorem steps are analytic, not Lean-formalized.

The new upper and lower match in order of growth, not exact constants. Primary exponents above 3 or non-dyadic support can introduce additional composite-order bins; the information argument and grouping construction here do not silently assume those away. Independent review, wider literature/priority, and the general mixed-primary exact balanced minimum remain open. No original solution count increment.
