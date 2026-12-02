# WOWII 361: isolated supports and the center of a tree

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete analytic proof candidate; independent review and external-priority assessment pending.

## Statement and source

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 361](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced February 18, 2009, currently marked open (accessed December 2, 2026).

Let T be a finite simple tree of order n>2, S its set of support vertices (vertices adjacent to leaves), I the isolated vertices of the induced subgraph T[S], and C the center (vertices of minimum eccentricity). The conjecture is

    gamma_t(T) >= |I| + |C|,

where gamma_t is the minimum cardinality of a total dominating set: every vertex, including a selected vertex, has a selected neighbor.

## Proof

Take any minimum total dominating set D, let U=V(T) minus D, let c be the number of components of T[D], and write d_D(v) for the number of neighbors of v in D. Every support belongs to D because its adjacent leaf must have a selected neighbor. In particular I is contained in D and is independent. Since every component of T[D] contains an edge, every such component contains at least one vertex of D minus I. Thus

    c <= |D|-|I|, and |D| >= |I|+1.

The following elementary identity is useful. Splitting the n-1 edges of T into edges in D, crossing edges, and edges in U gives

    n-1 = (|D|-c) + sum_{v in U} d_D(v) + e(T[U]).

Because every vertex in U has d_D(v)>=1, this rearranges to

    e(T[U]) + sum_{v in U}(d_D(v)-1) = c-1.             (1)

If |D|>=|I|+2, the conjecture follows because the center of a tree consists of one vertex or two adjacent vertices (the midpoint(s) of a longest path).

It remains to consider |D|=|I|+1. In this case I is nonempty since a total dominating set has at least two vertices. Write D=I union {w}. Independence of I and total domination force every i in I to be adjacent to w. Thus c=1 and (1) shows e(T[U])=0 and d_D(v)=1 for each v in U. Every vertex of U is therefore a leaf.

The vertex w cannot be a support: it is adjacent to a member of I, which by definition has no neighbor in S. Hence every vertex in U is adjacent to some i in I. Every i in I is a support, so if |I|>=2 it has at least one leaf neighbor in U (w is then not a leaf). The whole tree consists of a hub w, the |I| independent supports joined to w, and their leaves. For |I|=1 the tree is a star of order at least 3. For |I|>=2 the diameter is 4, since leaves on different branches are joined by a path of length 4 and no longer distance is possible. In either case the diameter is even and the center is a singleton. Therefore |D|=|I|+|C|, completing the proof.

## Stronger classification and sharpness

The proof establishes the exact characterization of gamma_t(T)=|I|+1: T is a star, or a tree obtained from a star K_(1,q), q>=2, by attaching at least one new leaf to each of its q outer vertices and none to its center. Conversely, in either of these forms, the set consisting of all supports plus the specified hub (a leaf in the ordinary-star case) totally dominates, so the lower bound is attained.

For every q>=2 the bound with a two-vertex center is sharp as well: start with an edge between hubs w1,w2, attach q independent new vertices to the hubs with at least one on each side, then give each new vertex a private leaf. The supports are exactly those q vertices, all isolated among supports, and the diameter is 5. Selecting the q supports and both hubs yields gamma_t<=q+2; the proved inequality gives equality.

## Corroboration and scope

The shared exact diagnostic `sims/independent_core.py` enumerates 81,135 nonisomorphic trees of orders 3 through 17, computes gamma_t by an independent rooted tree dynamic program imported from the WOWII 348 folder, and verifies both the conjecture and the exact one-extra-selected-vertex characterization; 1,718 trees attain equality in the original inequality. These tests are not proof premises.

A web search on 2026-12-02 by conjecture number, author, isolated supports and total domination found no prior proof of the exact open-listed claim; neighboring conjectures are known to have been resolved. This is a scoped search, not a novelty certification. The forest counting identity is elementary and closely related to standard complement-edge bounds; novelty claimed only as a candidate for this particular original conjecture and its classification. Independent persistent-identity reviews A and B, and external-priority assessment, remain required before any verified-solution increment.
