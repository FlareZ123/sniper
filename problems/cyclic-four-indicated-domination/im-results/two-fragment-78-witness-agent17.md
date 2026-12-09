# A 78-vertex cyclically four-edge-connected witness

Agent 17, 4 December 2026. A separate constructive companion to
`odd-port-cycle-candidate-agent17.md`.

**Proposition.** There is an explicit simple connected cubic bipartite
graph H on 78 vertices, of girth six and cyclic edge connectivity exactly
four, such that

    gamma_i(H) >= 40 > |V(H)|/2 = 39.

The proposition is a lower bound. No exact game value or global
minimality of the order 78 is asserted.

## 1. Explicit construction

Take two disjoint copies F^(0), F^(1) of the fragment F3 from the main
construction. For clarity, each fragment is defined as follows. Its core
indices i are read modulo three. Core i is a subdivided K4 with originals
a_{i,0},...,a_{i,3} and subdivision vertices b_{i,uv}, 0<=u<v<=3. Add ports

    N(q_{i,1}) = {b_{i,02}, b_{i,13}},
    N(q_{i,2}) = {b_{i,03}, b_{i,12}},
    N(p_i)     = {b_{i,23}, b_{i+1,01}}.

Each fragment has 39 vertices, 54 edges, and nine degree-two ports. Add
one edge between each port in F^(0) and its corresponding port in F^(1):

    p_i^(0) p_i^(1),
    q_{i,1}^(0) q_{i,1}^(1),
    q_{i,2}^(0) q_{i,2}^(1),            for i=0,1,2.

These nine edges form a matching. This is the direct two-fragment case
suggested by m=1 in the main alternating five/four matching recipe. The
argument below handles it without relying on the main proof's cycle of
at least four fragments.

The graph has 78 vertices and 2*54+9=117 edges. All ports gain exactly one
edge, so every vertex has degree three. The new edges join different
copies, are distinct, and have distinct endpoints at each port; hence H
is simple. Each fragment is connected, and their matching joins them, so
H is connected.

Within each fragment, originals and ports form one bipartition class and
subdivisions form the other, of sizes 21 and 18. Reverse this bipartition
on the second copy. Every matching edge then crosses the bipartition,
and the two global classes each have size 39.

## 2. Direct cut proof

The rooted fragment lemma proved in the main construction states that
F3 is connected and bridgeless, and, for every X contained in its vertex
set with |X|>=2,

    |delta_F3(X)| + p_F3(X) >= 4,                         (1)

where p_F3(X) is the number of its nine ports lying in X.

Suppose a nontrivial edge cut of H has size at most three. A fragment
split between its two sides contributes at least two internal crossing
edges, because it is connected and bridgeless. Both fragments therefore
cannot be split.

If neither fragment is split, the only nontrivial cut separates the two
whole fragments. Its size is nine, a contradiction.

If exactly one fragment is split, choose the side X that avoids the
other whole fragment. Then X is contained in the split fragment, and
every port in X has its matching partner outside X. Consequently

    |delta_H(X)| = |delta_F3(X)| + p_F3(X).

By (1), a boundary of size at most three forces |X|<=1. Since the cut is
nontrivial, X is a singleton. Every nontrivial cut of size at most three
thus isolates one vertex, so H is cyclically four-edge-connected.

It also has a cyclic cut of size exactly four: take one subdivided K4
core and its two q ports in one fragment. Its boundary consists of the
two edges from b_{01},b_{23} to cross ports and the two matching edges at
the q ports. This side contains core cycles; the complement contains
another whole core and hence a cycle. The cyclic edge connectivity is
therefore exactly four.

## 3. Girth six

Every subdivided K4 core contains a six-cycle. There is no internal
four-cycle in F3: two original vertices share only their unique
subdivision neighbor; an original and a port share at most one
subdivision neighbor; and two distinct ports share none.

A cycle using the external matching must traverse it at least twice.
Between consecutive matching edges, it follows a nonempty internal path
between distinct ports of one fragment. Such ports are in the same
bipartition class and have no common neighbor, so every such path has
length at least four. These cycles have length at least ten. Thus the
existing internal six-cycle is shortest, and H has girth exactly six.

## 4. Indicated domination lower bound

The robust local response policy from the main construction forces
twenty selections in each F3 even when external actions may freely
dominate ports. Its count is three activation originals, nine star
subdivisions, all six q ports, and at least two of the three cross ports.
At most one cross port can have both subdivision neighbors in activation
stars, because these free ports correspond to cyclic 1-to-0 transitions
in a binary word of length three.

Apply that policy independently to the fragment containing each
indicated vertex. Each response remains in that fragment; an indication
at a port is answered by selecting that same port. The only effect on
the other fragment is to dominate the matching partner port. This is
precisely the free external action allowed by the local lemma. By the
end of the complete game, all six subdivided K4 cores must be dominated. Each fragment
therefore accounts for at least twenty selections, giving

    gamma_i(H) >= 20+20 = 40.

## 5. Exact data and limited computation

`two_fragment_78_witness_agent17.py` is a deterministic standard-library
generator. Its preserved output is
`two_fragment_78_witness_agent17.json`, containing all 78 labeled
vertices, the 117-edge list, complete adjacency lists, the bipartition,
the nine external matching edges, and an explicit six-cycle.

Vertex IDs follow 39*copy+13*core+offset. Offsets 0,...,3 are originals;
4,...,9 subdivide 01,02,03,12,13,23; offset 10 is p_i; offsets 11 and 12
are q_{i,1} and q_{i,2}. This numbering agrees with the main construction's
fragment generator.

The script checks simplicity, cubic degrees, connectedness, bipartition
sizes 39/39, and girth six. Its breadth-first girth calculation is
polynomial. It performs no game search, subset-cut census, or
minimality search. Cyclic connectivity and the lower bound forty are
proved analytically above, using the previously established rooted and
robust-local fragment lemmas.

This separate witness does not change the frozen infinite-family proof.
It is supporting author work under Agent 17's existing lease, not a
review by a distinct persistent identity or a status-promotion claim.
