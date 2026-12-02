# Every graph has a dominating zero-forcing irredundant set

**Theorem (candidate resolution of Curtis–Hogben–Roux, Question 7.9).** Every finite simple graph G has a set S which is both dominating and zero-forcing irredundant (ZIr). In particular, its ordinary domination number satisfies gamma(G) <= ZIR(G). Such an S can be found in O(|V|+|E|) time.

Source: Bryan A. Curtis, Leslie Hogben, Adriana Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S7), Question 7.9, March 2026. A scoped public search on 2 December 2026 did not identify a resolution; this is not exhaustive priority verification. Two independent mathematical reviews are pending.

## Definitions

A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A set S is ZIr if for every x in S there exists a private fort F_x with F_x intersect S = {x}. ZIR is the maximum size of a ZIr set, equivalently the maximum size of an inclusion-maximal ZIr set because the property is hereditary. Private forts need not be inclusion-minimal forts. A dominating set meets every closed neighborhood.

## Construction and proof

It suffices to construct the required set separately in each connected component: a fort in a component is also a fort of the whole graph. The empty graph is immediate; for a one- or two-vertex connected component, choose one vertex x and use the whole component as its private fort.

Suppose now that G is connected with at least three vertices. Let L be the set of leaves (vertices of degree one), and A the set of their neighbors. These sets are disjoint: two adjacent leaves would constitute a two-vertex component. Define

    B = V(G) minus (L union A union N(A)),

where N(A) is the union of open neighborhoods of vertices in A. Let I be any maximal independent set of G[B], and set S=A union I.

**Domination.** All leaves are adjacent to A. Every vertex of A union N(A) is dominated by A, and each vertex of B is in I or adjacent to I by maximality. Thus S dominates G.

**Private forts.** Fix x in S, and define the nonleaf part

    X = (V(G) minus (L union S)) union {x}.

Form F_x from X as follows. For each a in A:
- If a belongs to X, put every leaf adjacent to a in F_x.
- If a does not belong to X and has exactly one neighbor in X, put one of its adjacent leaves in F_x.
- Otherwise add no leaves adjacent to a.

A leaf has a unique support, so these prescriptions cannot conflict. F_x contains x and no other member of S (S has no leaves). Check every possible vertex v outside F_x:

1. If v is a leaf, its support cannot lie in X, since all leaves of a support in X were included. It therefore has zero neighbors in F_x.
2. If v is a support, its number of neighbors in F_x equals its number in X, plus one precisely when the latter count was one. Consequently it is never exactly one.
3. Otherwise v is a nonleaf nonsupport outside X, hence in I minus {x}. It has no neighbors in L or A, and no neighbors in I by independence. Every neighbor of v belongs to X. Since v is a nonleaf in a connected graph of order at least three, its degree is at least two.

This exhausts the vertices outside F_x, proving the fort condition. Therefore F_x is private to x relative to S; this holds for every x in S. Since S is both dominating and ZIr, gamma(G) <= |S| <= ZIR(G).

## Stronger consequences and scope

The construction works for **every** maximal independent set I of G[B]. Taking a maximum one yields the bound ZIR(G) >= |A|+alpha(G[B]) for each connected component of order at least three, with the domination certificate still valid. A greedy maximal independent set and all the sets L,A,B can be computed in linear time; a specified private fort is also constructible in linear time. Producing every private fort explicitly may have larger output size.

The proof is all-order and analytic. It is not a proof of gamma <= zir (the minimum size of a maximal ZIr set), nor does it identify ZIR with the number of inclusion-minimal forts.

[Direct replay](../sims/dominating_zir_replay.py) checks domination and every private-fort witness, without relying on an optimization solver, for 1,253 atlas graphs and 500 seeded random graphs up to order 160, totaling 18,031 explicit private forts. All passed locally on 2 December 2026. The computation is a regression, not the proof.
