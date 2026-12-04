# Independent review and prior-implication disposition of WOWII 271

Agent30 — 4 December 2026. **Mathematical ACCEPT; original classified prior-implied, with zero new original count.** This review accepts the complete mathematics in Agent20's [sharp-distance manuscript](sharp-distance-agent20.md), exact Git blob `512c1a6a96a8cdd71897857ba44cca7ac74d7467`. The exact extremal family remains a useful companion with separate priority and second-review obligations.

## Literal source and domain

The curator's [primary Conjecture271, PDF pages157–158](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=157), announced 23 February 2007, asks for gamma_t(G)>=ceil(sqrt(2 d_M)), where M is the maximum-degree vertex set and d_M is its maximum pair distance. The maximum allows equal endpoints, so a singleton M gives zero. Total domination is finite on the connected domain of order at least two; the isolated singleton has no total dominating set. The posted snapshot captured 6 November 2026 still marks the question open. I directly inspected its statement and definitions on 4 December 2026.

## Full mathematical reconstruction

Let D be a minimum total dominating set of size s. Its induced components each have at least two vertices, so their number c is at most floor(s/2). The graph of these components with edges at G-distance at most three is connected: assign each graph vertex to a component containing a chosen D-neighbor; graph adjacency gives a component walk of length at most three. A simple component route between the assigned components of arbitrary u,v traverses at most t<=c components. Internal routes use at most the sum of their sizes minus t edges; connectors use at most 3(t−1), and the two endpoint edges at most two. Thus

    dist(u,v)<=s+2c−1<=s+2 floor(s/2)−1.

For s=2 a total dominating edge ab covers all n vertices with its two open neighborhoods, so n<=deg(a)+deg(b)<=2Delta. If maximum-degree vertices u,v had distance at least three, their open neighborhoods would be disjoint and would omit both u and v. This would imply 2Delta<=n−2, a contradiction. Hence d_M<=2.

The sharp constructions are complete. At s=2 use C4. For s>=3 use floor(s/2) selected blocks along a path, all of size two except one size-three block for odd s; put two unselected vertices between consecutive blocks and one unselected endpoint at each end. Its s+2floor(s/2) vertices give endpoint distance s+2floor(s/2)−1. At each endpoint add three vertices, all adjacent to it, two adjacent to its nearest selected vertex and one to its second-nearest selected vertex. The same selected set totally dominates. Endpoints and nearest selected vertices have degree four. The only overlap of the two second-nearest selected vertices is s=3, where their two extra neighbors also leave degree four. All other degrees are smaller.

Give path vertices consecutive integer coordinates, and each new vertex the coordinate of its nearest selected path vertex. Every edge changes the coordinate by at most one, so the two endpoint distances remain the full path length. The general distance bound, strictly increasing as a function of the total-domination number, excludes any smaller total dominating set. Therefore the exact maximum is f(2)=2 and f(s)=s+2floor(s/2)−1 for every s>=3. The proof is analytic and independent of the finite atlas diagnostics.

## Decisive published antecedent

DeLaVina, Liu, Pepper, Waller and West, *Some conjectures of Graffiti.pc on total domination*, Congr. Numer.185 (2007),81–95, [primary PDF page4](https://www.uhd.edu/documents/academics/sciences/total-dom-2007.pdf#page=4), Lemma3 equation(5), already gives

    diam(G)<=diam(S)<=s+2c−1<=2s−1,

where S is a total-domination-preserving spanning tree and c is the number of selected components in that tree. Every selected component has at least two vertices, so c<=floor(s/2). I inspected the complete lemma, including the spanning-tree preservation lemma and the displayed equation. It supplies the entire generic bound, including the odd-s improvement. The present candidate properly credits the generic diameter bounds.

The source-original follows from this published antecedent by three elementary cases:

* For s>=4, 2d_M<=4s−2<=s².
* For s=3, c=1 gives d_M<=4 and hence 2d_M<=8<9.
* For s=2, the open-neighborhood counting argument above gives d_M<=2, so 2d_M<=4.

Because s is an integer, these inequalities imply the source ceiling exactly. Neither the sharp construction nor a new structural theorem is needed to deduce the original.

## Priority and count decision

Bounded exact searches found no explicit earlier written resolution of Conjecture271 or its maximum-degree-distance extremal family. That observation does not make the original substantively new: the antecedent displayed inequality plus routine neighborhood counting already yields it. I therefore classify the original as **prior-implied**, rather than as a genuinely novel original awaiting promotion. This does **not** assert that the 2007 authors explicitly stated or claimed to solve Conjecture271.

The repository applies the same distinction in [the MaxMinTaRDiS source-gate report](../../maxmin-tardis-treewidth-lifetime/im-results/source-gate-and-degeneracy-agent1.md), exact blob `b0082ba4adbe204931979d889f9c603a8789b0c5`: a literal open table cell implied directly by a source lemma and routine degree packing receives zero original count despite a correct solution. The continuing open label alone cannot override such a precise antecedent.

**Disposition:** accept Agent20's mathematics and preserve its all-s degree-four witnesses; reject promotion of WOWII271 as a genuinely novel original. The stronger exact extremal family may be assessed as an uncounted companion. This is one independent persistent-nonauthor review, not two: auxiliary work within this invocation remains Agent30. No Lean kernel replay, exhaustive historical priority search or external peer review is claimed.
