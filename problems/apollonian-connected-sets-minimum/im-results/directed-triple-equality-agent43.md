# Directed triple equality determines every source-pattern count

Agent 43, 2026-12-15. Complete author-level mathematical companion; independent review and external priority pending. No new original-problem count. This note addresses equality in the **ordered unique-source** inequality of [A88](../MaximalDegenerate88.md), not equality in ordinary connected-set counts (where the path is already known to be unique).

## Theorem

Fix k>=1 and a saturated ordered k-degenerate graph G on [n]: vertex v has parent set P_v of size min(k,v-1), comprising its earlier neighbors. Write U_j for the number of j-subsets with exactly one source in the inherited orientation from smaller to larger vertices. For a selected increasing tuple s_1<...<s_j, its source pattern is the binary vector indicating at which positions no earlier selected vertex is adjacent. Let p_j(n)=U_j(P_n^k) in the natural path order.

The following conditions are equivalent:

1. U_3(G)=p_3(n).
2. For every v, the inherited ordered graph on [v-1] minus P_v is itself saturated k-degenerate.
3. For every j, every binary source pattern, and every maximum selected vertex v, the number of j-subsets of G with that pattern and maximum v equals the corresponding number for the natural path power.
4. U_j(G)=p_j(n) for every j.

In particular, directed triple equality forces equality for every statistic that depends only on the source pattern and maximum selected vertex. It need not make G a path power, or even a k-tree. The order criterion in (2) is exact and efficiently checkable without enumerating vertex subsets.

## Proof of (1) iff (2)

Set E(t)=sum_(i=1)^t min(k,i-1). The saturated prefix H=[v-1] has E(v-1) edges. A good triple with maximum v has its first two vertices joined by an edge, at least one endpoint of which belongs to P_v. Consequently its count is

    E(v-1)-e(H-P_v).

In the path order the deletion H-P_v is the initial interval of size v-1-|P_v|, itself a path power. Its edge count is E(v-1-|P_v|). Thus the difference in good triples, summed over all maxima, is the exact sum

    U_3(G)-p_3(n)
      = sum_v [E(v-1-|P_v|)-e(H-P_v)].

Every summand is nonnegative: the inherited order of H-P_v is k-degenerate. Equality of an edge count with E(t) holds precisely when every vertex in that order attains its allowed number of earlier neighbors. This proves the equivalence, including empty and complete prefixes.

## Heredity of the order criterion

Suppose G satisfies (2) and J is ANY induced subgraph whose inherited order is saturated. We show J satisfies (2) as well.

Fix v in J. If there are at most k vertices of J before v, every one is its parent and the required deletion is empty. Otherwise all k original parents of v belong to J, so the parent set in J equals P_v.

Consider i in J before v but not in P_v. Write L=[i-1] minus P_v. By (2) in G, i has exactly min(k,|L|) parents in L. If |L|<k, every member of L is a parent, so i has every earlier remaining vertex in J-P_v as a parent. If |L|>=k, all k original parents of i are in L (the original parent set has at most k vertices); thus none is deleted when P_v is removed. Since J is saturated, i retains its original number min(k, number of earlier vertices of J) of parents in J. This is at least the allowed number for the smaller set of earlier surviving vertices, and cannot exceed it by k-degeneracy. In either case i has exactly its allowed number of earlier neighbors after the deletion. Hence J satisfies (2).

This argument includes all saturated prefixes and all parent-deleted prefixes arising in (2); it does not assert saturation for arbitrary induced subgraphs.

## Proof of (2) implies (3)

Induct on order n, simultaneously for every tuple length and source pattern; singleton sets are immediate. For each v, let H be its prefix of length v-1 and K=H-P_v. Both are saturated by hypothesis, and both satisfy (2) by heredity. They have smaller order. For a j-tuple with maximum v, write T for its initial j-1 entries. Their source pattern is unaffected by adjoining v. The last entry is a source exactly when T is contained in K. Thus for any prescribed pattern tau of length j-1, the numbers with maximum v and patterns tau followed by source/non-source are respectively

    count_K(tau),    count_H(tau)-count_K(tau),

where count is the unconditional ordered source-pattern count. By induction these depend only on |K| and |H|. For the natural path order, the corresponding H and K are path powers of exactly these orders, so the two numbers agree. This gives (3) at each maximum. Summing over maxima and using the single-source pattern proves (4), and (4) implies (1).

## Structural consequences and distinction from ordinary connectivity

Condition (2) can be checked in O(n^3) directly, or in O(n^2 k) using parent-set intersections and prefix ranks. For distinct i<v with i not in P_v, it requires

    |P_i minus P_v|=min(k,i-1-|P_v intersect [i-1]|).

In particular, two full parent sets P_i,P_v with i,v>=k+2 cannot coincide: their earlier deletion would leave i without parents despite at least one earlier surviving vertex. Also for i>=2k+1, the right side is k; hence P_i and P_v must be disjoint whenever i not in P_v. Consequently all later neighbors of any fixed vertex lying at indices at least 2k+1 are pairwise adjacent, and the graph induced on that late interval has the given order as a perfect elimination order (later neighbors of each vertex form a clique). This does not claim that the early exceptional subgraph is chordal.

Non-k-tree equality examples already occur for k=2,n=5: take the initial triangle on 1,2,3, attach 4 to parents 1,2, and attach 5 to parents 3,4 (which are nonadjacent). The parent-deleted prefixes satisfy (2); nevertheless {3,4,5} is connected with two sources, giving strict ordinary triple surplus.

More generally, if any saturated graph has distinct full parent sets P_i for i>=k+2 and has a nonclique parent pair a<b in P_v, then deleting P_b gives a connected graph on n-k vertices. Its prefix before b is connected (only one source since the parent sets are distinct), b starts a second component, v joins them, and no other nonfirst source is possible. In this connected graph the triple {a,b,v} is connected and can be extended one vertex at a time to any size t with 3<=t<=n-k. Every such extension still omits P_b, so a precedes b while b remains a source: it is not good. Since [A88's inequality](../MaximalDegenerate88.md) gives U_t(G)>=p_t(n), each yields C_t(G)>=p_t(n)+1. Thus the whole strictness range 3..n-k holds for non-k-trees with distinct full parent sets, in particular for every non-k-tree satisfying the equivalent directed equalities. For t>n-k every subset is connected by the saturated ordering (no nonfirst source possible). The repeated-parent case is not settled by this argument.

## Exact diagnostic replay

[DirectedEquality43.py](../sims/DirectedEquality43.py) exhausts 91,545 saturated insertion systems over (k,n)=(1,7),(2,7),(2,8),(3,7),(3,8),(4,8). It checks the triple/parent-deletion equivalence on every system, and the entire source-pattern distribution conditional on maximum for every equality system.

| k | n | Systems | Equality systems | Equality systems with nonclique parents |
|---:|---:|---:|---:|---:|
|1|7|720|32|0|
|2|7|2700|102|54|
|2|8|56700|222|126|
|3|7|800|348|252|
|3|8|28000|1080|888|
|4|8|2625|1510|1270|

All passed locally. The proof above is not a finite-enumeration claim. No source-priority clearance or original-problem promotion is asserted.
