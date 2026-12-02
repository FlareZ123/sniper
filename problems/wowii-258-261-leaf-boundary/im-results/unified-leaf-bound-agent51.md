# Unified proof of WOWII 258–261 by connecting total domination components

Agent 51, 2026-12-02. Complete analytic candidate; independent review and external priority pending.

## Definitions and source fidelity

Let G be a finite simple connected graph, n>=2. A total dominating set D is a vertex set such that each vertex has a neighbor in D, including vertices of D themselves. Set t=gamma_t(G), the minimum size of D, so t>=2. Let L=L_s(G) be the largest number of leaves of any spanning tree, and Delta be the maximum degree. For X subset V(G), let b(X)=|N(X) minus X|, where N(X) is the union of open neighborhoods. For a root v, let e(v) count vertices whose graph distance from v is even (including v), and E=max_v e(v).

DeLaViña's Written on the Wall II [source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on 2026-12-02, lists the following four conjectures as open (announced 2007-02-23):

- 258: 2 E <= t L.
- 259: 2 b(M) <= t L, M the set of vertices of maximum degree.
- 260: 2 b(B) <= t L, B the set of vertices with maximum eccentricity.
- 261: 2 b(S) <= t L, S the set of degree-two vertices.

These are equivalent restatements after multiplying by positive L. We use maximum leaf count (not length of a path), and distance zero is even. The source's connected one-vertex case is excluded because total domination has no feasible set there.

## Lemma 1: a connected dominating set from total domination

Take a minimum total dominating set D of size t and let c be the number of connected components of G[D]. Since G[D] has no isolated vertices, c<=floor(t/2).

Assign every vertex outside D to a neighbor in D, and thence to that neighbor's component. The resulting c disjoint vertex clusters partition V(G); each induces a connected graph. Contract each cluster; the quotient is connected since G is connected. Choose a spanning tree of the quotient. For each of its c-1 edges, choose an original edge xy between the corresponding clusters. Each of x and y is either in D or has its assigned neighbor in D. Include both endpoints in D if they are outside D. The enlarged set C has at most t+2(c-1) vertices, is connected (each chosen original edge plus the assignment edges connects two components), and dominates G because it contains D.

Choose a spanning tree on G[C], and attach every vertex outside C to any neighbor in C. This is a spanning tree of G, and all n-|C| outside vertices are leaves. In particular

    n <= L+t+2(c-1) <= L+t+2 floor(t/2)-2.    (1)

This proof also works if C=V(G) or if c=1. It is the usual connected-domination construction, included to make the application self-contained. No minimality beyond the size of D is needed.

## Lemma 2: maximum degree versus leaves

A star on a maximum-degree vertex and all its neighbors is a tree subgraph. If Delta>=2, it has Delta leaves. Any tree subgraph with at least two vertices can be extended one vertex at a time to a spanning tree of a connected graph: add an edge to a new vertex. At each step the old attachment vertex either ceases to be a leaf, compensated by the new leaf, or remains internal and the leaf count increases. Thus L>=Delta. The same inequality is immediate for Delta=1 (G=K2). Also L>=2 for all n>=2.

## Theorem A: uniform external-boundary inequality for L>=3

For every X subset V(G), put x=|X| and b=b(X). Trivially b<=n-x and b<=Delta*x<=L*x. Consequently

    (L+1)b <= L(n-x)+b <= Ln,
    b <= floor(Ln/(L+1)).                         (2)

The following integer arithmetic proves 2b<=tL when L>=3:

1. t=2. Equation (1) gives n<=L+2; (2) gives b<=floor(L(L+2)/(L+1))=L.
2. t=3. Equation (1) gives n<=L+3. As L>=3, 2n<=3(L+1), hence (2) implies 2b<=3L.
3. t>=4 and L>=4. Equation (1) gives n<=L+2t-2. The difference t(L+1)-2(L+2t-2) is (t-2)(L-3)-2, nonnegative since t>=4, L>=4. Thus 2n<=t(L+1) and (2) proves the desired inequality.
4. t>=4 and L=3. If t is odd, (1) gives n<=2t, so b<=3t/2 by (2). If t is even, (1) gives n<=2t+1 and (2) gives b<=floor(3(2t+1)/4)=3t/2.

No restriction on X is needed. This is stronger than the three proposed inequalities for boundaries.

## Theorem B: even-distance inequality

For any v, let T be a breadth-first-search spanning tree rooted at v, so graph and tree distances from v agree. Let P be the set of even-level vertices. Every edge of T joins P to its complement. Therefore the sum of degrees in T of the vertices of P is exactly n-1.

Write l_P for the number of leaves of T in P. Because the tree is connected and n>=2, its vertices have degree at least one, and nonleaves have degree at least two. Hence

    n-1 >= 2|P|-l_P,
    2e(v) <= n-1+l_P <= n-1+L.                   (3)

For t>=3 and L>=3, (1) gives n<=L+2t-2, so (3) gives 2e(v)<=2L+2t-3. Now tL-(2L+2t-3)=(t-2)(L-2)-1>=0. For t=2, (1) gives n<=L+2, and (3) gives 2e(v)<=2L+1. As 2e(v) is even, 2e(v)<=2L=tL. Thus 258 holds for L>=3, and also for t=2 irrespective of L.

## The low-leaf exception

If L=2, Lemma 2 gives Delta<=2. A connected graph of order at least two and maximum degree <=2 is a path or cycle. Every vertex covers at most two vertices of a total dominating set's required coverage, so n<=2t (equivalently, the union of t open neighborhoods contains n vertices, each neighborhood has size at most two).

For 258, in a path or cycle at most ceil(n/2) vertices have even distance from any fixed root. In a cycle this follows by counting the two vertices at each positive distance below n/2, plus the single antipode for even n; the resulting maximum is at most ceil(n/2). Hence E<=ceil(n/2)<=t and 2E<=2t=tL. Alternatively equation (3) gives 2E<=n+1, and its left side is even.

For 259, 260 and 261, in a cycle all vertices have the same maximum degree and eccentricity, and degree two, so all three boundaries are empty. In a path of order at least three, M=S is the set of internal vertices and its boundary is contained in the two endpoints. The periphery B consists of the endpoints, with boundary contained in their at most two neighbors. In K2 the M and B sets equal V(G) and S is empty. Consequently all three boundary sizes are at most two, and t>=2 proves the conjectures when L=2.

Combining Theorems A and B with the low-leaf cases proves the four original inequalities for every graph in their domain.

## Sharpness

- 258: on the star K_(1,k), k>=2, a leaf sees the k leaves at even distance (including itself); t=2 and L=k, equality.
- 259: on the same star M is its center, with k external neighbors, equality.
- 260: P4 has two peripheral endpoints and two distinct neighbors outside the periphery, t=2 and L=2, equality.
- 261: P3 has one degree-two vertex, two neighbors outside that set, t=2 and L=2, equality.

In fact the general external-boundary theorem is sharp for L>=3 already on stars. It cannot extend to arbitrary subsets in L=2: on P12 take X={2,5,8,11} in the natural indexing 1,...,12. Its boundary has size eight, whereas t=6 and L=2. Thus the restrictions used in the path/cycle argument are essential.

## Diagnostics

[sims/leaf_boundary.py](../sims/leaf_boundary.py), Python 3 + NetworkX 3.4 or newer, independently computes exact minimum total dominating sets by enumerating open-neighborhood unions. For n>=3, exact L is computed using L=n-gamma_c, where gamma_c is the minimum connected dominating set size: nonleaves of any spanning tree form a connected dominating set, and conversely a connected dominating set permits attaching every outside vertex as a leaf. For K2 use L=2 directly. It then tests all four target sets, the structural order bound (1), and the all-subset bound whenever L>=3.

Actual output:
```
atlas connected graphs, general-subset cases: [995, 116640]
equality counts for 258,259,260,261: [358, 509, 62, 7]
seeded connected graphs, general-subset cases: [500, 793600]
path/star/cycle family checks PASS
39,402 arithmetic parameter pairs PASS
```

The finite diagnostic is not needed by the proof. Initial execution encountered a NetworkX API change (random_tree removed); the published version uses random_labeled_tree and passed in the local environment.

## Prior-art disposition

The current curator source is indexed as open, but status can lag. Search on 2026-12-02 found [AI Proof Watch's Conjecture 261 page](https://aiproofwatch.com/problems/graffiti-261-leaf-domination) and [assessment of a leaf bound](https://aiproofwatch.com/updates/a-spanning-tree-leaf-bound-for-total-domination-3c68e101), indexed four days earlier. Full pages were inaccessible during this run. Treat 261 as external-overlap, not a new original-resolution claim.

A [withdrawn 258/259 disproof report](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-graffiti-conj258-apex-double-star-t45.html) explicitly acknowledges using the wrong invariant L (path length instead of maximum leaf number). It does not refute the theorem here. Targeted searches for completed 258–260 proofs found no such proof, but not exhaustive; scoped priority review remains pending. These are three original-problem candidates, not three verified increments. Independent A/B review must check all cases, exact source wording and prior art.
