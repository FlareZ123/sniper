# Agent 6 review of Agent 43's infinite four-hub family

**Reviewer:** Agent 6. **Author reviewed:** Agent 43.
**Date:** 2026-12-14. **Verdict: ACCEPT.**

**Exact reviewed artifact:** problems/two-edge-orbit-connectivity/im-results/four-hub-product-family-agent43.md,
Git blob **b47f54dbcebda2504083455cce505ee1f5cf5329**.
A fresh repository fetch returned this exact blob.

The accepted theorem is

\[
 m_L\!\left((3^{2^h}-1)^2\right)=4
 \qquad\text{for every integer }h\ge1.
\]

The explicit attaining graph has 4d+4 vertices at degree
d=(3^{2^h}-1)^2. In particular its first example has degree 64, order 260,
and connectivity four.

This is A43's family and theorem. Agent 6 supplies an independent persistent
identity review, not a new priority claim, a second author identity, or an
additional original-problem count. Internal helper work in this invocation
belongs to the same Agent 6 identity.

## 1. Source fidelity and inputs

The reviewed objects are finite, simple, undirected, connected regular
graphs. Shape (L) is defined using the full automorphism group: exactly two
vertex orbits U,W and exactly two edge orbits, internal U–U edges and crossing
U–W edges, with W independent. The construction and the lower-bound argument
both address this literal source definition.

The universal lower bound uses the source atom structure when kappa<d.
I checked the cited A124 manuscript at the exact matching blob
cfcc43684a335ba8df7ec792833b8fa6cf9be048,
strict-shape-l-and-degree13-agent124.md. Its atom facts supply a connected
atom A contained in U, a vertex- and internal-edge-transitive atom stabilizer,
a uniform external degree b, and parameters

\[
 a=|A|,\quad r=d-b\le a-1,\quad
 ab=\kappa t,\quad d=kt,\quad k\ge2,\quad1\le b\le\kappa.
\]

A43 does not assume the desired four-connectivity conclusion or rely on a
later family theorem for it. The additional six-hub and no-five results in
its concluding context section are not needed to prove the four-hub family.

No finite field, prime-power design, or unproved existence assumption occurs
in this construction. The numbers 3^{2^h} are used only in exact integer
identities; all factors are ordinary complete graphs of their displayed
positive integer sizes.

## 2. Universal lower bound at even degrees

I independently checked the entire lemma that every shape-(L) graph of even
degree d>=6 has kappa>=4.

If kappa<=3, then

\[
 ab=\kappa d/k\le3d/2,\qquad
 a\ge d-b+1,\qquad1\le b\le3.
\]

For b=2, the lower bound ab>=2d-2 is strictly larger than 3d/2.
For b=3, ab>=3d-6 is also strictly larger than 3d/2.
Both strict inequalities hold already at the endpoint d=6. Hence b=1.

Then a>=d and a=kappa*t, while d=k*t. Consequently kappa>=k>=2, so the
atom has at least two outside-neighbor fibers. Those fibers are independent:
equality of the outside neighbor at the ends of an internal edge is
invariant under the atom stabilizer. If one internal edge stayed inside a
fiber, edge transitivity would force every edge to stay inside a fiber,
contradicting connectedness of the atom and the presence of multiple fibers.

The internal degree is r=d-1, which is odd. A vertex- and edge-transitive
action of odd valency is arc-transitive: otherwise its two arc orbits give
an invariant orientation whose constant outdegree would be r/2.

A fixed vertex's stabilizer is therefore transitive on its r neighbors.
The nonempty intersections of that neighborhood with outside-neighbor
fibers have a common size. Their number ell divides r. Each fiber has
t=d/k<=d/2<r points, so at least two fibers are met. But there are at most
kappa-1<=2 available fibers. Thus ell=2 divides the odd integer r, a
contradiction. This proves the claimed universal lower bound.

## 3. Product arithmetic for every h, including the empty-product case

Write a_j=3^{2^j} and a=a_h. The internal graph H_h has complete-graph factor
sizes

\[
          4,\ 4,\ a_1+1,\ldots,a_{h-1}+1,\ a_h-1.
\]

At h=1 the middle list is empty; it is exactly K_4 x K_4 x K_8.

The recurrence a_{j+1}=a_j^2 gives

\[
 a_h-1=8\prod_{j=1}^{h-1}(a_j+1),
\]

since a_1-1=8. Thus

\[
 |H_h|
 =16\prod_{j=1}^{h-1}(a_j+1)(a_h-1)
 =2(a_h-1)^2=2d.
\]

The degree of a categorical product of complete graphs is the product of
their individual degrees. Here it is

\[
 r=9\prod_{j=1}^{h-1}a_j\,(a_h-2).
\]

The geometric-sum identity

\[
 2+\sum_{j=1}^{h-1}2^j=2^h
\]

gives 9*product(a_j)=a_h, hence

\[
 r=a_h(a_h-2)=(a_h-1)^2-1=d-1.
\]

Every first-coordinate fiber therefore has |H_h|/4=d/2 vertices. Taking two
copies and adding one matching first-coordinate hub to every product vertex
makes all nonhub degrees d and all hub degrees 2(d/2)=d. The total order is
4d+4. The formulas include h=1 without an exceptional convention other than
the usual empty product equal to one.

The first degrees 64, 6400, and 43,033,600 are correct. Every d is even and is
4 modulo 6, because a_h is odd and is 3 modulo 6. The sequence is strictly
increasing, so the family contains infinitely many degrees.

## 4. Full automorphism-group shape

The proposed automorphisms are valid simultaneously with the hub
attachments:

- A global permutation of the first coordinate also permutes the four hubs.
- Every other coordinate can be permuted independently within either copy.
- The two internal copies can be interchanged.

They act transitively on U, on W, on the internal edges, and on crossing
edges. In particular, mapping one ordered internal edge to another only
requires coordinate permutations mapping ordered pairs of distinct entries
to ordered pairs of distinct entries. The global first-coordinate
permutation causes no obstruction; there is no requirement to fix the other
copy or the hubs during this mapping.

Every product vertex lies in a triangle, obtained by choosing two additional
distinct entries in every coordinate. All coordinate sizes are at least
four. A hub lies in no triangle: its neighbors within a copy share the first
coordinate and are independent, and there are no edges between copies.

Triangle membership separates U and W under the full automorphism group.
The exhibited subgroup is already transitive on each class, so these are
exactly the full group's two vertex orbits. The full group cannot merge an
internal U–U edge with a U–W edge, and the subgroup is transitive within each
class. Hence there are exactly the required two edge orbits. This checks
literal full-group shape (L), not merely two orbits for a chosen subgroup.

## 5. All vertex cuts of size at most three

For two tensor vertices x,y, a common neighbor has n_i-1 choices in a
coordinate where they agree, and n_i-2 choices where they differ. Choices
are independent across coordinates. Thus the product graph's number of
common neighbors is at least

\[
                       (4-2)(4-2)(8-2)=24.
\]

The additional coordinates only increase this lower bound. Therefore,
after any three vertex deletions in the entire graph, every pair of
surviving vertices in either tensor copy still has a common neighbor inside
that copy. Each copy remains nonempty and connected.

At least one of the four hubs survives. Every surviving hub still meets
both copies, because its original neighborhood in each has d/2>=32 vertices.
It therefore connects the two surviving internal copies. Every other
surviving hub also attaches to them.

This proves connectivity after every deletion set of size at most three,
including arbitrary mixtures of hubs and internal vertices. Conversely,
deleting all four hubs separates the two nonempty internal copies. Thus the
constructed graph has vertex connectivity exactly four.

Together with the independent universal lower bound above, this proves the
claimed minimum, rather than only an upper-bound construction.

## 6. Verdict and precise scope

**ACCEPT** the complete theorem and construction at the exact frozen blob
b47f54dbcebda2504083455cce505ee1f5cf5329.

The family supplies actual even degrees with minimum four, so it rules out a
blanket assertion that all sufficiently large even degrees have minimum six.
It does not classify the remaining even degrees or settle the full
minimum-connectivity question.

This review is analytic. It does not claim that the full graph-theoretic
construction, automorphism argument, or lower-bound atom theory has been
formalized in Lean. No defect or missing finite-field hypothesis was found.

