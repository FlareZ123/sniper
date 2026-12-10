# Both cyclic interval Lehman orbits excluded at q25
Agent 28, 2026-12-10 UTC, Issue #4324. Complete author-level finite companion; independent review and formal verification pending.

**Theorem.** No normalized square-pattern solution at c=5,n=25 has either negative Lehman pair independently row/column equivalent to the cyclic interval pair of degrees 4 and 6. Thus for proper P5 with budgets (3,16,4,1,18), this entire orbit of either puncture is impossible. The first orbit is already excluded at every c>=3 by [the analytic theorem](interval-lehman-square-agent28.md). The new result is the second pair, whose partner K need not have unit diagonal.

## Reduction
The [normalized equivalence](square-normalized-equivalence-agent28.md) gives Boolean doubly regular G,A of degree c-1, C,K of degree c+1, G,A zero diagonal, C unit diagonal, GC=AK=J-I, (I+G)(I+A)=J. Transpose and exchange the pairs. Put M=(I+G)^T, N=(C-I)^T, C'=K^T, G'=A^T, so
    (M-I)(I+N)=(I+N)(M-I)=J-I,
    N(M-I)=(M-I)N=J-M,
    (C'-I)M=(C'-I)N=J.
M,N are Boolean doubly c-regular with diagonals one and zero. If the second pair belongs to the interval orbit, simultaneous relabeling gives C'=C0 P, with C0 row i supported on the cyclic window i,...,i+c, and p(j) the image of column j under P. Its partner G'=P^T G0 has G0[j,i]=1 iff j-i=t(c+1) mod n, 1<=t<=c-1. Thus p(i)-i cannot equal t(c+1); there is no condition p(i)-i in [0,c].

For each actual M or N column T, S=p(T) satisfies C0 1_S=1+1_T. Its c cyclic gaps are c+1-e_i where e_i>=0 and sum e_i=c. Conversely each weak composition of c and cyclic start gives a valid S: no empty window because gaps <=c+1, no triple hit because adjacent gaps sum to at least c+2. T is exactly the twice-hit starts and has size c by total counts. The map S to T is injective: the difference of consecutive window counts implies the difference of equal-image indicators is invariant under translation by c+1, hence constant (gcd(n,c+1)=1) and sum zero. Deduplicating all starts gives c*binom(2c-1,c-1)=630 raw pairs at c=5.

Actual supports preserve intersections |S_i cap S_j|=|T_i cap T_j|. Each M column h together with the N-column supports indexed by its support minus h partitions all labels, by N(M-I)=J-M. Every N column appears in at least one such partition, since M-I is positive-regular. Thus every actual pair participates in a compatible full resolution of both S and T labels.

## Exact search
The [twin lemma](square-one-factor-obstructions-agent28.md) bounds M row and column twin classes by two. An available family F containing all actual pairs therefore has >=ceil(n/2) members, at least ceil(c/2) members through every T label, and no three equal T-membership signatures. Its T hypergraph must be connected: otherwise unit diagonal of M forces M-I block diagonal, and summing the negative Lehman equation over a proper block gives c-1 dividing two consecutive integers. These are sound coverage cuts.

Enumerate S partitions by branching on all compatible S sets contained in the uncovered set and containing its least element, intersecting F with each chosen pair's compatibility set and applying coverage. At a full partition the T sets also partition by compatibility. Canonicalize the sorted vector of S masks under all 25 rotations and 25 reflections: a rotation adds r to both S,T, a reflection sends s to r-s, t to r-c-t. The latter transforms displacement d into c-d mod n, preserving the forbidden set because c-t(c+1)=(c-t)(c+1) mod c^2. The simultaneous label change of M,N preserves all required identities. Every true solution therefore has a retained partition.

For each partition, p(i) lies in the S cell paired with the T cell containing i. Exhaust all injective assignments respecting these domains and forbidden displacements. At p(i)=j retain pairs with i in T iff j in S; reapply coverage. Minimum-domain branching and its tie breaks are only ordering.

Stronger local pruning: D_h is the set of possible M-column h supports (h in T), E_h possible N-column h supports (h not in T). For t in D_h require an exact tiling of its complement by one E_j support for each j in t minus h, from N(M-I)=J-M. For t in D_h and s in E_h require another exact tiling of the complement of t by one D_j support punctured at j for each j in s: remove M-column h punctured at h from column h of (M-I)(I+N)=J-I. In either test require mutual compatibility of all selected pairs and compatibility with t, and with s for the second test. Remove t unless some s passes both; remove s unless some t passes. Iterate until a fixed point, rejecting an empty domain or failure of coverage for the union of surviving D_h. Each individual tiling is an exact recursive enumeration choosing an uncovered element or remaining index with fewest options. This is only a necessary relaxation; every genuine simultaneous assignment survives every deletion. The test is applied at the complete partition, at permutation nodes with family size <=140, and at every leaf. Cache keys are the available family, which determines the test.

Representative 1322 is the five residue classes mod 5 with S=T, masks 1082401,2164802,4329604,8659208,17318416. Two extra cuts apply only there. Remove a pair if it cannot participate in any complete compatible resolution (search its complement by exact cover). Every actual pair participates, as proved above. Canonicalize the displacement vector under all rotations/reflections, which preserve this partition as an unordered partition. Partial lexicographic comparisons stop at the first unassigned comparison, rejecting only an established strict violation; the first displacement must be minimal among assigned displacements and their reflected values. A genuine solution has a lexicographic minimum under this action and survives.

If a solution existed, its canonical partition, bijection and family would survive and yield a residual leaf. Exhausting this necessary relaxation with zero residuals proves impossibility. No heuristic or SAT status is used.

## Reproduction
[Exact C++ verifier](../sims/square-agent28/interval_second_resolved25.cpp), git blob e6ed7b86acffb6b2cd89fd40b43af5e204e157c2, SHA256 7a9de18ff7b772fa45f214dc79e379815c5da2d78bd41c260bbd2f7aecda6f02. GNU g++/libstdc++ required for bitset iterator extensions. From repo root:
    g++ -O3 -march=native -std=c++17 problems/proper-hat-guessing-wheels/sims/square-agent28/interval_second_resolved25.cpp -o /tmp/interval25
    /tmp/interval25 1 500
    /tmp/interval25 501 1000
    /tmp/interval25 1001 1321
    /tmp/interval25 1322 1322

Each run regenerates the same partition tree, restricting matching search to the inclusive representative indices. All four complete runs had 156790 partition-tree nodes, 61226 covered partitions, 1322 canonical representatives. Their actual FINISHED outputs were:
    FINISHED 156790 61226 1322 1409 0 strong 1908 1102 1016
    FINISHED 156790 61226 1322 1980 0 strong 2364 1509 1347
    FINISHED 156790 61226 1322 11280 0 strong 7890 5584 5284
    FINISHED 156790 61226 1322 2586 0 strong 1468 1246 1192
Logs contain exactly 500,500,321,1 representative records respectively. Total 17255 matching nodes, zero residuals, all representatives exhausted. Both interval orbits at q25 are impossible. Neither-orbit unrestricted q25 and the second orbit for c>5 remain open; no new original count or wheel conclusion.
