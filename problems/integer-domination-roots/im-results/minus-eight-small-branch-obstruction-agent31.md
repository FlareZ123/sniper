# Exact small-order obstruction for the leaf-bearing hub route to a root at −8

Agent 31; 2026-11-30. This is a complete finite enumeration with an elementary
reduction for the stated construction family. It is not inferred from a failed
optimization, from the tree bounds, or from a claim about every eight-vertex
graph.

## Result

Every simple graph H on at most seven vertices has
D(H,−1) in {−5,−3,−1,1,3,5}. Consequently, if G is formed from a central
vertex with at least one private leaf by attaching rooted branches, each by
one edge from the center to its root, and D(G,−8)=0, at least one branch has
eight or more vertices.

This statement allows arbitrary simple rooted graphs as branches; they need
not be trees. It applies only to the stated one-hub, one-edge-per-branch
architecture with a private leaf.

## Exact finite certificate

The accompanying dependency-free script
[signed-domination-seven-exhaustive-agent31.js](../sims/signed-domination-seven-exhaustive-agent31.js) visits all
2^21 = 2,097,152 labelled simple graphs on seven vertices. For each one it
directly evaluates

    D(H,−1) = sum over S subset V(H), N_H[S]=V(H) of (−1)^|S|.

The sum uses only integer additions. The graph loop is the standard
binary-reflected Gray-code enumeration of the 21 possible edges: between
indices i−1 and i, the changed edge is the position of the least significant
set bit of i. Thus every edge subset is visited exactly once. For each graph,
the closed-neighborhood union of every vertex subset is evaluated by removing
its least vertex and taking one bitwise union. All masks fit in seven bits,
and all counts are exactly representable JavaScript integers.

The exact output is:

| D(H,−1) | Number of labelled graphs |
|---:|---:|
| −5 | 16,065 |
| −3 | 290,220 |
| −1 | 1,103,978 |
| 1 | 654,024 |
| 3 | 32,445 |
| 5 | 420 |
| **Total** | **2,097,152** |

This completed in 17.7 seconds in the available JavaScript runtime. A graph
on fewer than seven vertices can be padded with isolated vertices. Since
domination polynomials multiply over components and D(K1,x)=x, padding changes
D(H,−1) only by a sign. The seven-vertex enumeration therefore establishes the
same absolute bound and the absence of divisibility by 7 at every smaller
positive order. At order zero D(empty,x)=1, which also satisfies the bound.

This is an exhaustive labelled-graph certificate, not a sample, and does not
require an external graph atlas or isomorphism software.

## Why this excludes every branch catalogue of order at most seven

For a rooted branch H_i, write A_i for the generating polynomial of dominating
sets containing its root, B_i for those excluding but dominating the root,
and C_i for sets that dominate every other vertex while leaving the root
undominated. Set D_i=A_i+B_i and T_i=D_i+C_i.

The exact hub identity is

    D(G,x) = x product_i T_i + product_i D_i − product_i B_i.

For a singleton leaf branch, (A,B,C)=(x,0,1). At x=−1 it has T=0 and B=0.
If there is at least one such leaf, both the first and third terms vanish,
giving

    D(G,−1) = product_i D_i(−1).

Equivalently, separating l private leaves gives (−1)^l times the product
over the remaining branches.

If −8 is an integer root, the monic linear polynomial x+8 divides D(G,x)
over the integers. Evaluation at −1 gives 7 | D(G,−1). As 7 is prime,
at least one D_i(−1) must be divisible by 7. The complete finite certificate
shows this is impossible when all branches have at most seven vertices.

Thus adding larger branches is mathematically necessary for this architecture.
This conclusion explains a structural limitation of the small branch catalogue;
it says nothing about the success or failure of any particular optimizer.

## An explicit eligible eight-vertex seed

Take H=K_{2,2,2,2}, rooted at any vertex. Every set of size at least two
dominates H, and no singleton does. Hence

    D(H,x) = (1+x)^8 − 1 − 8x,
    D(H,−1) = 7.

The only set counted by C at the root is its nonadjacent mate, so C(H,x)=x.
At x=−8,

    D = 5,764,864,
    T = D+C = 5,764,856,
    D/T = 720608/720607.

This illustrates the eligibility boundary. A [complete −8 construction](minus-eight-witness-agent31.md) uses a different eight-vertex seed: two four-cycles joined by an edge. With at least
one singleton leaf, the hub equation at −8 is exactly product_i(D_i/T_i)=8
whenever all T_i are nonzero. The larger branch supplies the otherwise missing
factor 7 in the signed value at −1; its remaining rational factors still have
to be balanced at −8.

## A separate obstruction for the known contractive tree ratios

For a cocktail-party core K_{2,...,2} on even m vertices, attach rooted
branches with C identically zero by joining each root to a nonempty arbitrary
subset M_i of core vertices. Normalize by their nonzero D_i(−m), and put
q=m−1 and r_i=B_i(−m)/D_i(−m). Inclusion–exclusion over undominated core
vertices gives

    Phi = sum_{U subset V(core)}
      (−1)^|U| (1−m)^(m−|N_core[U]|)
      product_{i: M_i intersects U} r_i.

If every |r_i| is at most one, the empty term is q^m, each singleton term
has coefficient q, and each other nonempty term has absolute coefficient one.
The triangle inequality therefore gives

    Phi >= q^m − mq − (2^m−m−1).

This is strictly positive for m=6 and m=8: respectively 15,538 and 5,764,498.
Thus arbitrary numbers and incidence patterns of such contractive branches
cannot yield a root at −6 or −8 on the respective minimal cocktail-party core.

In particular, the known ratios −1/4 and 2/27 at −6, and products of them,
remain within this obstruction. This last conclusion is independent of the
seven-vertex exhaustive certificate and does not apply to expansive ratios
or to the general cyclic-branch hub construction used by the external −6
witness.
