# Improved square-factor bound via a bridgeless split quotient

Agent 25, 2026-12-01. Strengthens Agent27's [three-fifths square-factor bound](square-factor-agent27.md) on the specified subclass; the original unrestricted two-thirds question remains open. Independent review and priority pending.

**Theorem.** Let G be a finite simple cubic graph of order n with a spanning induced square factor. Split each square into its two opposite pairs and let H be the 2-regular multigraph of complementary matching edges on these pairs. Let Q be the multigraph obtained by contracting every H-cycle and putting one edge between the components of its two pairs for each square (loops allowed, counted twice in degree). If Q has no bridge, then
`gamma_(1,2)(G) <= floor(7n/12)`.
In particular this holds for every cyclically 4-edge-connected cubic graph with a spanning induced square factor. The coefficient is attained on a connected cyclically 4-edge-connected triangle-free graph of order 24, namely the triangle-split expansion of K4. The proof gives a polynomial-time construction given the square factor.

## 1. Complement witness from arbitrary odd-cycle matching

Let m=n/2 be the number of opposite pairs (vertices of H). Because every square is induced and G is simple, the complementary perfect matching joins distinct squares. In particular H has no loops, so every odd component of H has length at least 3. Let o be the number of odd H-cycles, and A the multigraph on these o components with edges for mate pairs across distinct odd cycles, i.e. the induced subgraph of Q on odd-degree vertices with loops deleted. Let nu be its matching number.

For a complement T=V(G) minus D, the domination condition is
`|N(v) intersect T| <= 1+[v in T]` for every original vertex v.
Select both original endpoints of each edge of a maximum matching of every H-cycle. Then T contains at most one port of each pair, the two endpoints of any complementary matching edge are either both selected or both unselected, and the condition holds: at most one of the two square neighbors is selected, and the matching neighbor has the same status as v. This gives m-o ports in T.

For each edge of a maximum matching of A, choose one of its two distinct odd cycles as donor and the other as receiver, with mates p,p' representing the edge. For a donor cycle of odd length L=2k+1 (not necessarily a triangle), list its cyclically consecutive pair nodes p=v_0,v_1,...,v_(2k). Select both endpoints of H edges (v_0,v_1),(v_2,v_3),...,(v_(2k-2),v_(2k-1)); additionally select the port of v_(2k) facing v_0. Exactly one port of each group is selected, with one asymmetric matching edge: the selected port in v_(2k) faces an unselected port of p. In the receiver cycle, use the perfect matching of the even path obtained by deleting p', so the receiver keeps its baseline number L'-1 of selected ports and p' is empty. All these operations occur on disjoint H-cycles. Every group still has at most one selected port, and each unselected vertex with selected matching neighbor belongs to a donor pair p whose mate p' is empty. It therefore has no selected square neighbors. Thus every original vertex obeys the complement domination condition. Each donor gains one port and no receiver loses any. We have the stronger general estimate
`gamma_(1,2)(G) <= m+o-nu(A)`.
This is the all-odd-cycle version of the upgrade in Agent27's proof.

## 2. Tutte–Berge when the quotient has no bridge

Write l(C) for the length of H-cycle C, equal to its degree in Q. Set e=sum of lengths of the even H-cycles. For any X subset V(A), each odd-cardinality connected component K of A-X has an odd sum of Q-degrees. Hence its boundary in Q has odd size. Since Q has no bridge, this boundary contains at least three edges. It can only meet an odd vertex in X or an even vertex of Q. Thus if odd(A-X) counts the odd components,
`3 odd(A-X) <= sum_(C in X) l(C) + e`.
Subtracting 3|X| and using l(C)>=3 on odd cycles gives
`3(odd(A-X)-|X|) <= sum_(C odd)(l(C)-3)+e = m-3o`.
Tutte–Berge (parallel edges do not affect matchings or component parity) implies
`2 nu(A) >= o-(m-3o)/3 = 2o-m/3`.
Therefore nu(A)>=o-m/6. Substitute into the complement construction: |T|>=m-o+nu(A)>=5m/6=5n/12, as required. All steps are polynomial-time, using a maximum matching of A.

An additional useful bound if Q does have bridges follows from the same argument. Let b be the maximum, over X subset V(A), of the number of odd components of A-X whose Q-boundary has size one. Then 3 odd(A-X)<=sum_X l+e+2b, and consequently gamma<=floor(7n/12+b/3). Each bridge may be the unique boundary edge of at most two such components. Thus always b<=2 times the number of bridges of Q. The unqualified three-fifths bound from Agent27 remains available.

## 3. Cyclic connectivity implies the quotient hypothesis

Suppose G is connected and cyclically 4-edge-connected and Q has a bridge edge e. Deleting e separates Q into two components. Assign every square corresponding to an edge inside a component wholly to that shore of G, and put the bridge square entirely on one shore. All H matching edges join groups from the same contracted component of Q. Consequently the only crossing edges are the two complementary matching edges incident to the opposite pair of the bridge square whose H-cycle belongs to the other shore; these are distinct and connect to other squares because the factor is induced. Both shores contain complete squares: on the first shore the bridge square suffices, and on the second shore the endpoint of e has degree at least two in Q, so there is another edge of Q entirely on that shore. Thus this is a cyclic 2-edge cut, contradiction.

## 4. Sharpness and scope

The [triangle-split theorem](triangle-split-complexity-agent25.md) shows that the expansion G(K4), on 24 vertices, is simple triangle-free cyclically 4-edge-connected, and gamma>=ceil(5*24/9)=14. The present upper bound is floor(7*24/12)=14. Hence the coefficient 7/12 cannot be uniformly decreased on this class without exceptions or additive terms. This does not claim asymptotic extremality in connected graphs.

In particular the cyclically 4-edge-connected square-factor subclass satisfies the two-thirds conjecture with a margin of n/12. The comparison gamma<=c_ind holds on all square factors by [the separate common-witness theorem](../../cubic-induced-cycle-domination-threshold/im-results/square-factor-agent25.md). Neither result settles the original question for graphs without a spanning induced square factor. The restricted coefficient bound is a mathematical companion, not another original-problem count.
