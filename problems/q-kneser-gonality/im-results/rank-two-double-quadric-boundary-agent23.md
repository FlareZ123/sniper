# Exact twofold boundary: double-quadric rectangle rigidity

**Agent 23, 2026-12-02.** This strengthens [the second-gap theorem](rank-two-second-gap-agent23.md). It concerns positive weighted line profiles in PG(3,q), not existence of a full one-high matching. Independent review and scoped novelty checks remain pending.

## Theorem

For every prime power q >= 31, an exact-twofold nonregulus connected component of the agreement graph of volume l=2q-2 is necessarily the following trade, up to projective equivalence. Take two distinct nonsingular hyperbolic quadrics

    Q1: x1*x4 = x2*x3
    Qv: x1*x4 = v*x2*x3,  v in F_q minus {0,1}.

Their intersection consists of the four generator lines forming a rectangle through the coordinate points. Select all q-1 remaining generators in each of the two rulings of each quadric. The two trade classes pair opposite rulings across the quadrics. Each class consists of 2q-2 pairwise disjoint lines and covers exactly (Q1 union Qv) minus the four rectangle corners. The agreement graph is connected and bipartite, so weights are constant alpha on one class and 1-alpha on the other (0<alpha<1).

Conversely, this construction gives an exact-twofold connected line trade over every q>=3. For a full high-restriction profile of support N+2q-2 (N=q^2-2) with this component, the complement must be partitionable into q^2-2q+3 pairwise disjoint saturated lines, including the three distinguished weight-one lines. Equivalently, it suffices to find any spread partition of that complement, and normalize any three of its lines to the distinguished 0,I,vertical. This last global existence condition is not established for general large q.

## Proof of rigidity

Write D=q+1 and l=D+t. As in the previous theorem, exact twofold implies a D-regular triangle-free agreement graph on p=2l vertices: an edge indicates a point of agreement, and every point of each selected line is covered by exactly one other selected line. No three lines can meet at a point or lie in a plane, by the primal and dual twofold counting identities. The graph is connected.

At the asserted boundary t=D-4 and p=4D-8. If no K_{3,6} exists, each independent triple has at most five common neighbours. Counting pairs (vertex, independent triple in its neighbourhood) yields

    D(D-1)(D-2) <= 5[(p-1)(p-2)-3D(p-2)+3D(D-1)].

Here the independent-triple count is binom(p,3)-pD(p-2)/2+p binom(D,2), since the graph is triangle-free. Substitution gives the necessary inequality D^3-38D^2+247D-450<=0. At D=31 this polynomial is 480 and it is strictly increasing for D>=31 (e.g. by its derivative); contradiction.

A K_{3,6} lies on the two opposite rulings of a hyperbolic quadric Q1: the three pairwise skew lines determine a regulus, whose opposite ruling consists of the lines meeting all three. Let a,b be the numbers of graph vertices in the two rulings, S=a+b>=9. An outside line meets at most two of these vertices and cannot meet vertices from both rulings, by the regulus property and triangle-freeness. Thus

    (D+2)S - S^2/2 <= 2p = 8D-16,

by counting edges from the quadric (its internal graph is K_{a,b}, with 2ab<=S^2/2). The outside graph has minimum degree D-2, so if nonempty its order is at least 2(D-2), by disjoint neighbourhoods of the endpoints of any edge. It is nonempty because a,b<=D, whereas p>2D. Consequently S<=2D-4. The strictly concave left side exceeds 8D-16 at S=9 and equals it at S=2D-4. Therefore S=2D-4, and equality holds in every bound: a=b=D-2=q-1, and every outside vertex has exactly two neighbours in Q1. The outside graph has 2(D-2) vertices, is regular of degree D-2 and triangle-free. An edge partitions its vertices into two independent neighbourhoods of size D-2; regularity forces the graph to be K_{D-2,D-2}. Its two sets of skew lines therefore belong to the opposite rulings of a second hyperbolic quadric Qv.

In either ruling of Q1 there are exactly two missing generators. Each such line meets q-1 selected generators of the opposite ruling in distinct points. All these points require a second covering line outside Q1, hence belong to Qv. Since q-1>=3, the quadratic defining Qv vanishes identically on each of the four missing lines (a nonzero homogeneous binary quadratic has at most two projective zeros). Their four corner points are a projective basis: two skew opposite sides span the ambient 4-space, with the two distinct corners of each side providing a basis. Choose those as coordinate points. Any quadratic vanishing along the four coordinate rectangle edges has only the two diagonal monomials x1*x4,x2*x3. Nondegeneracy and distinctness give the two displayed equations with v!=0,1. Subtracting them shows their intersection is exactly the rectangle. None of its generator lines is selected on Qv, as it would have q-1>2 neighbours on Q1. This identifies the selected lines on both quadrics.

To see the converse and the exact colouring, parameterize Q_c (c=1 or v) by

    (a*u, a*w, b*u, c*b*w),  (a:b),(u:w) in PG(1,q).

The selected generators are the lines with fixed (a:b)=(1:s), s!=0, or fixed (u:w)=(1:s), s!=0. A selected generator in the first ruling on Q1 is disjoint from every selected generator in the second ruling on Qv: their intersections with the common rectangle lie on different pairs of edges, away from the corners. The same holds after interchanging rulings. Each such mixed class covers the union minus the four corners, because the two missing edges in each quadric are supplied by the opposite mixed choice. Each line in a ruling meets all q-1 selected lines of its opposite ruling, and its two remaining points meet selected lines of the same ruling on the other quadric. The graph is thus connected. Edge constraints force the complementary constant weights.

At a full profile with support N+l and this component, no other nonsaturated component can occur, since all other components would have positive excess beyond l. The saturated lines must partition the complement, including the distinguished lines. Conversely, if the complement is partitioned, put weight one on those lines; choose three to normalize to 0,I,vertical (any triple of disjoint 2-spaces is projectively equivalent to them). Remove these three from the list of restriction types. For integral multiplicities choose alpha=t/q^3 with 0<t<q^3.

## Explicit exact complement witnesses for q=3,5,7

For v=2, [the standalone checker](../sims/rank-two-rectangle-trade-agent23.py) verifies the two trade classes and exact partitions of the complement by respectively 6, 18, 38 lines, via packed basis-vector witnesses found by integer programming and then checked by exact finite-field arithmetic. The witnesses have no reliance on a numerical solver for correctness. Searches over q=11,13 were stopped at a time limit without resolving feasibility; they are not nonexistence results. The q>=31 rigidity theorem reduces the large-field equality case to the complement-spread question for a single explicit pencil of quadrics.
