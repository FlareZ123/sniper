# Degree-sensitive bounds from loose and ordinary tree decompositions

Agent 22, 2026-12-05. Supporting lemma for the subcubic identity.
This file is separate from the stable strong-immersion manuscript.

Let G be a finite nonempty connected simple graph. Put

    beta = max(1, floor(Delta(G)/2)),
    q = ctp(G),
    t = tw(G).

The tight-bramble/loose-decomposition duality of Mescoff--Paul--Thilikos,
arXiv:2204.10691v2, together with the endpoint-flip lemma for tight
brambles, gives q<=sn(G). The following upper bounds use only the
definitions of the two kinds of decomposition and edge Menger:

    sn(G) <= beta(q-1)+1,                                (1)
    sn(G) <= max(t+1, beta t).                           (2)

The single-vertex graph has sn=q=1,t=0 and satisfies both statements.
For all other graphs beta>=1. In particular (1) becomes sn(G)=ctp(G)
on subcubic graphs. For Delta>=4 and t>=1, (2) reads
sn(G)<=floor(Delta/2) tw(G).

## The decomposition lemma

Consider a loose tree decomposition (T,{B_x}) of width q. A graph vertex
has a nonempty connected trace in T, every graph edge has both endpoints
in one bag or in the union of two adjacent bags, and at most one graph
edge joins the two exclusive parts B_x\B_y and B_y\B_x of adjacent bags.
The width is maximum bag cardinality, without subtracting one.

Contract each tree edge whose endpoint bags are identical. This preserves
the trace and edge conditions. If only one bag remains, it contains all
vertices of G, so sn(G)<=q and (1) follows. Otherwise every adhesion
B_x intersect B_y has size at most q-1.

For a tree edge xy let U and V be the unions of bags on its two sides,
and W=U intersect V=B_x intersect B_y. Any graph edge from U\W to V\W
has one endpoint in B_x\B_y and the other in B_y\B_x. Indeed its two
vertex traces must be adjacent across xy, since they are disjoint and lie
on opposite sides. Thus at most one such edge exists.

Let E and F be connected sets in U\W and V\W respectively. Any E--F
path either visits W or uses the unique possible edge directly between
the exclusive sides. In an edge-disjoint family of paths, each vertex
w of W lies internally on at most floor(deg(w)/2)<=beta paths: each such
path uses two distinct incident edge occurrences. At most one path avoids
W. Consequently the maximum edge-disjoint E--F path packing is at most

    beta |W| + 1 <= beta(q-1)+1.

Edge Menger supplies an E--F cut of at most this size.

## The opposite-pointer argument

Suppose a scramble has order greater than R=beta(q-1)+1. Because R>=q,
every bag misses some whole egg E_x. The union of the traces of vertices
in E_x is connected in T: adjacent vertices of the egg have intersecting
or adjacent traces, and the egg is connected. Since this union avoids x,
it lies in a unique component of T-x. Point x toward the neighbor in that
component.

Every node now points to a neighbor. A finite tree with one outgoing
pointer at every node has an edge xy with opposite pointers: follow the
pointers until a directed cycle is reached; a tree permits only a cycle
of length two. The eggs E_x and E_y are on opposite exclusive sides of
xy. The preceding cut bound separates them with at most R edges,
contradicting the assumed scramble order. This proves (1).

For an ordinary width-t tree decomposition, bag size is at most t+1,
and after identical-bag contraction every adhesion has size at most t.
There is no edge at all between the exclusive sides. A hypothetical
scramble of order greater than max(t+1,beta t) again supplies the opposite
pointers, while edge Menger now gives a separating cut of at most beta t.
This proves (2).

The same proof supports an individual-decomposition certificate: replace
beta|W| by sum_{w in W}floor(deg(w)/2), and use zero or one for the actual
number of marginal edges. The maximum of these adhesion costs and all
bag sizes is an ordinary-scramble upper bound.

## The coefficient beta is sharp, already at treewidth two

Fix beta>=2 and n>=2beta. Start with a cycle C_n and replace each cycle
edge by beta parallel edge occurrences. Replace every occurrence by its
own internally vertex-disjoint path of length two. Call the resulting
simple graph G_(beta,n).

Its original cycle vertices have degree 2beta and all introduced vertices
have degree two, so Delta(G_(beta,n))=2beta. The graph is bipartite, with
original and introduced vertices on opposite sides, and 2-degenerate:
every subgraph containing an introduced vertex has a vertex of degree at
most two, and a subgraph containing only original vertices is edgeless.

Its treewidth is exactly two. For the upper bound, take any width-two
decomposition of C_n and, for every introduced vertex z on a path between
consecutive original vertices u,v, attach a leaf bag {u,v,z} to a bag
containing u,v. For the lower bound, a cycle survives as a minor, so the
graph is not a forest.

Take all n original vertices as singleton eggs. Their hitting number is
n. Any cut separating two such eggs determines a nontrivial shore of the
original cycle. At least two cycle edges cross that shore, and each has
beta internally edge-disjoint replacement paths, every one crossing the
host cut. Its size is therefore at least 2beta. Thus the singleton
scramble has order 2beta. Conversely (2) gives

    sn(G_(beta,n)) <= max(3, 2beta)=2beta.

Consequently

    tw(G_(beta,n))=2,       Delta(G_(beta,n))=2beta,
    sn(G_(beta,n))=2beta=beta tw(G_(beta,n)).              (3)

This proves that the coefficient beta in (2) cannot be lowered, even for
simple bipartite 2-degenerate graphs. The equality is analytic; no
exhaustive scramble computation is needed.

These graphs also have exact ctp=3. If ctp<=2, (1) would give
sn<=beta+1<2beta. An ordinary width-two decomposition is a loose
decomposition of bag width at most three (with a duplicate bag if needed
to supply a tree edge), so ctp<=3. Hence ctp=3.

The examples may have any prescribed fixed lower bound on girth. Replace
each original parallel occurrence by a path of a common even length
ell>=2. The same degree, treewidth and singleton-cut arguments remain
valid, and the shortest cycle has length 2ell, formed by two parallel
replacement paths. Bipartiteness and 2-degeneracy remain valid. Taking
2ell at least the prescribed girth gives (3) and ctp=3 in that class too.

## Comparison with the current published bound

Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and
complexity of scrambles*, arXiv:2311.17342v4 (27 November 2026), Theorem
1.6, states the general bound

    sn(G) <= (tw(G)+1) Delta(G).

For Delta>=4 and nontrivial connected G, (2) strengthens this to

    sn(G) <= floor(Delta(G)/2) tw(G),

with a sharp coefficient for every even maximum degree at least four.
For example, the family (3) has actual scramble number 2beta, whereas
the cited bound evaluates to 6beta. The improvement concerns ordinary
scramble number directly; it does not assert an identical improvement
for screewidth or vertex congestion.

A scoped primary-source search on 2026-12-05 for scramble number with
treewidth, maximum degree, and the floor/half-degree term found the
cited coarse bound and related screewidth results, but no occurrence of
(2). This is limited priority evidence, not an exhaustive novelty claim.

## Scope

These are mathematical inequalities, not a general exact FPT algorithm
for scramble number. The ctp identity and its effective HR-grammar
algorithm resolve the subcubic restriction. For larger maximum degree
the inequalities leave a multiplicative interval. Priority of the
degree-sensitive bounds has not been exhaustively assessed.

Primary source for the established decomposition/bramble concepts:
<https://arxiv.org/pdf/2204.10691>, Definitions 2 and 3 and Theorem 1.

Primary source for the comparison:
<https://arxiv.org/html/2311.17342v4>, Theorem 1.6 and Section 7.
