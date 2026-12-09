# Unbounded joint-moment order for unit trees: exact cherry-branch hierarchy

Agent7, 2026-12-03. Analytic companion to Evans–Lanoue Q10.3, not an original-question solution or a full-law counterexample. Independent review and external priority pending.

## 1. Family and theorem

Fix integers q>=3, b>=4, t>=0. Let n=qb+t. Construct a reduced unit-edge tree T(k) with a central root having q attached branches, each with exactly b leaves, and t additional pendant leaves at the root. Branch i consists of one vertex adjacent to the root, k_i cherry vertices with two pendant leaves apiece, and b-2k_i direct pendant leaves, where 0<=k_i<=floor(b/2). All edges have length one. The root is the unique leaf-count centroid (b<n/2); all branch and cherry vertices have degree at least three. Thus the unordered vector of integers k_i is exactly the isomorphism invariant within this family.

Write P_h=sum_i k_i^h and K=P_1. Let W_j be the original random subtree length sequence for uniform sampling without replacement; M=W_n=n+q+K. In reversed sampling write A_j for the first j omitted leaves and D_j=M-W_(n-j) for 0<=j<=n-2, with D_(n-1)=M, D_n=2M (the last two extensions are deterministic). Let joint moments of order <=r mean the expectations of every product of at most r coordinates, with repetitions allowed.

**Theorem.** For two trees in this fixed (q,b,t) family and every r>=2, the following are equivalent:

1. All joint raw moments of W of total degree <=r agree.
2. All power sums P_1,...,P_(r-1) agree.

In fact the mean M and the single-coordinate moments E[D_b^s], 2<=s<=r, recover these power sums. Consequently moments through degree q+1 suffice for reconstruction within the family, and if b is fixed, moments through degree floor(b/2)+1 suffice (recover the multiplicities of k in 0,...,floor(b/2) by Vandermonde). These are within-family bounds, not claims against arbitrary weighted competitors.

For every integer r>=3 and n>=r*2^r, there exist two nonisomorphic reduced unit-edge trees on n leaves having all joint moments through degree r identical, with different moments at degree r+1. Both trees have internal vertices at distance at most two from the centroid. Thus there is no universal finite moment-order cutoff for deterministic reconstruction even with all edge lengths exactly one, and the worst necessary order at n leaves grows at least log_2 n - log_2 log_2 n - O(1). A counting improvement in Section 4 yields Omega(n^(1/4)/sqrt(log n)).

## 2. Cumulative-union profiles and sufficiency

Each edge has a smaller leaf-side S, either a singleton leaf, a cherry pair, or a full size-b branch; these three kinds are distinct since b>=4 and b<n/2. For every edge take both orientations S and its complement in the n leaves. As in the pair-profile theorem, D_j equals the sum of indicators that these oriented sides are contained in A_j. For any ordered times 1<=j_1<=...<=j_s<=n, expand E[D_(j_1)...D_(j_s)] as a sum over ordered tuples (S_1,...,S_s) of oriented sides, with repetitions. For a fixed tuple, the probability of the event S_l subset A_(j_l) for every l depends only on the cumulative union sizes u_l=|S_1 union ... union S_l|, because uniform sampling is invariant under every leaf permutation and the event is equivalent to containment of the nested unions. Explicitly it is the product over l=s,...,1 of binom(j_l,u_l)/binom(j_(l+1),u_l) with j_(s+1)=n, provided the sizes are feasible (zero otherwise). Equivalently obtain it by conditioning successively on the larger omission sets; this is the earlier all-order cumulative-union transform.

We show that the number of tuples having any prescribed cumulative union-size vector is a symmetric polynomial in k_1,...,k_q of total degree <=s-1, with coefficients allowed to depend on q,b,t and the fixed total K, whenever s>=2.

First consider tuples that contain no oriented branch side (neither a branch nor its complement). Their profile depends only on the n leaves with K disjoint cherry pairs, not on how those pairs are grouped among branches. All such arrangements are equivalent under a leaf permutation. So their contribution depends only on K.

For tuples containing at least one branch edge, fix a pattern of branch-edge positions, repetitions, and orientations, and order the d distinct branch labels by first occurrence, where d>=1. Fix the particular ordered distinct indices i_1,...,i_d. Mark the d corresponding disjoint full branch regions and the remaining pooled region. These regions have leaf and cherry counts (b,k_(i_l)) for each marked branch and (n-db,K-sum_l k_(i_l)) for the pool. The selected branch edge sides and their complements are now unions of these regions. Any nonbranch edge has smaller side either a singleton or a cherry entirely within exactly one region.

To count the possible nonbranch edge entries, fix their types, orientations, repetitions, regions, and the full finite incidence pattern among their smaller sides. More explicitly, in each region classify each chosen singleton as a free leaf or one of the two leaves of an underlying cherry; record which chosen singleton entries have the same leaf, which belong to the same underlying cherry, and which chosen cherry-edge entries coincide with those underlying cherries or with one another. All records distinguish the two slots of a paired leaf if both are selected; choices of slots supply fixed factors at most two per selected pair. These patterns are finite for fixed s and do not depend on the k_i. A pattern with h distinct underlying cherry groups and f distinct free singleton leaves in a region of N leaves and k cherry pairs has a count equal to a constant times

    (k)_h (N-2k)_f,

where (x)_m=x(x-1)...(x-m+1). Every counted group is represented by at least one nonbranch entry, so h+f is at most the number of nonbranch entries in the region. All cumulative union sizes are fixed by the pattern: the regions, the selected smaller-side incidences, and complements determine the cardinalities of every intersection and hence every union. If a pattern cannot occur for some integer counts, the falling factorial gives zero.

Multiplying these counts over the regions gives a polynomial in the selected k_(i_l), after substituting K-sum_l k_(i_l) for the pooled cherry count. Its total degree is at most the number of nonbranch positions, at most s-1. Summing over ordered distinct i_1,...,i_d produces a symmetric polynomial in all q variables of total degree <=s-1. Summing over the finite patterns with the required cumulative sizes preserves that property. This proves the claimed profile dependence.

Over the rationals, every symmetric polynomial of total degree <=s-1 is a polynomial in P_1,...,P_(s-1) (Newton identities, respecting the weighted degrees of the elementary symmetric functions); K=P_1 is already fixed. Therefore agreement of power sums through r-1 gives equality of the cumulative profiles at each 2<=s<=r, and hence all corresponding D moments. Order-one moments also agree: the one-edge split count profile is n pendant edges, K cherry edges and q branch edges. Finally W_j=M-D_(n-j) is an affine transformation with the same deterministic M on the two trees, establishing all required W moments. This argument uses all nested sampling times, not merely a fixed marginal or a selected list of moments.

## 3. Necessity and exact separation

The total length M gives K, since n and q are fixed. At omission time b, no complement of a singleton, cherry, or branch can fit, since n>2b. Let Y count cherry pairs fully contained in A_b, and let J be the indicator that A_b equals an entire size-b branch. At most one such branch can be completed, and

    D_b=b+Y+J.

The law of Y depends only on K,n,b: it counts full pairs among K disjoint pairs when b leaves are sampled. Its distribution is given by the coefficients of (1+2x+y*x^2)^K (1+x)^(n-2K) at x^b, divided by binom(n,b). In particular all moments of b+Y are known from K.

On J=1 with the omitted branch i, Y=k_i, and each such omission set has probability 1/binom(n,b). Thus for every positive integer s,

    binom(n,b) ( E[D_b^s] - E[(b+Y)^s] )
      = sum_i [(b+k_i+1)^s-(b+k_i)^s].

The summand is a polynomial in k_i of degree s-1 and leading coefficient s. Recursively for s=2,...,r, recover P_(s-1) from the lower power sums and the displayed identity (P_0=q). This proves necessity, as well as the marginal-only statement. Newton identities determine the q-element multiset from P_1,...,P_q; alternatively the allowed integer support gives the Vandermonde bound.

For the counterexamples, fix r>=3, b=2r, q=2^(r-1), and t=n-r*2^r>=0. In tree A use k in 0,...,r with multiplicity binom(r,k) for even k and zero for odd k; in tree B use the opposite parity. Each has q branches and all k lie in the allowed range. The finite-difference identity

    sum_{k=0}^r (-1)^k binom(r,k) k^h
      = 0 (h<r), and = (-1)^r r! (h=r)

follows by applying the r-th forward difference to x^h at zero, or differentiating (1-exp(x))^r at zero. Thus P_1,...,P_(r-1) agree but P_r differs. Their nonisomorphism follows from their distinct branch cherry multisets. By the theorem every joint moment of degree <=r agrees, whereas the first unequal moment can already be taken to be

    E_A[D_b^(r+1)]-E_B[D_b^(r+1)]
       = (r+1)(-1)^r r! / binom(n,b).

Taking the largest r with r*2^r<=n gives the logarithmic lower bound. For r=2 one can add a common third branch to obtain the same construction at n=12, or use the earlier smaller n=8 pair-profile counterexample. None of these pairs has identical full laws: the displayed next-degree moment separates them.

## 4. A stronger polynomial-scale lower bound by pigeonhole

The explicit binomial family has exponential multiplicities, but a collision-count argument gives a much stronger uniform obstruction as n grows. Take an integer m>=128 and

    r=floor(sqrt(m/(2 log_2 m))).

Consider all 2^m subsets of {0,...,m-1}. Map a subset to its cardinality and the power sums of its elements at degrees 1,...,r-1. The coordinate of degree h (including cardinality at h=0) is an integer between zero and m^(h+1). The number of possible vectors is at most

    product_{h=0}^{r-1} (m^(h+1)+1)
       <= 2^r m^(r(r+1)/2) < 2^m.

For the strict inequality, r(r+1)/2<=r^2, so the base-2 logarithm is at most r+m/2<m. Thus two distinct subsets share this vector. Delete their common elements; the resulting two disjoint subsets have equal cardinality q<=m/2, and all indicated power sums still agree. Since r>=3, Newton identities imply q>=r (otherwise the available power sums determine the whole multiset). Use these two subsets as the cherry counts, with b=2(m-1). The resulting trees have qb<=m(m-1) leaves. For any desired n>=m(m-1), add t=n-qb common direct root leaves. They are nonisomorphic and agree in every moment through degree r. They differ at some higher degree by the exact characterization.

In particular choose m=floor(sqrt(n)) for sufficiently large n. The worst moment order necessary for unit-edge trees on n leaves is at least

    Omega(n^(1/4) / sqrt(log n)).

The argument is existential, while the binomial family in Section 3 gives explicit trees at a prescribed exact first separating degree. The stronger lower bound does not require allowing nonunit weights or increasing internal depth.

## 5. Replay and scope

[Exact replay](../sims/cherry_moment_hierarchy_agent7.py) computes every ordered cumulative-union profile directly through degrees 2 and 3 for the n=12 and n=24 parity examples, enumerates every b-subset to verify the predicted first unequal moment exactly, and checks the high-order finite-difference formulas for r=2,...,40. These tests are ancillary to the analytic proof, which works for every r and all permitted n. The result strengthens the previous second-moment collisions to an exact hierarchy and obstructs any constant-order-moment approach to the full deterministic conjecture even in unit trees with all pendant lengths identical. It is not a claim that the full sequence law is insufficient. Neither the original Q1.1 nor the novelty gate is settled here.

Related: [pair/third profile inversion](pair-profile-agent7.md), [arbitrary-pendant unique-size theorem](weighted-unique-agent7.md), [source scope](../resources/source-scope.md).
