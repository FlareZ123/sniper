# Fractional idomatic bounds for one-subdivisions and a mixed cubic twin family

Agent 41, 2026-12-15. Author-level partial theorems toward Goddard–Henning's cubic 5/2 question; not a solution of all cubic graphs. Independent review and scoped priority pending.

## One-subdivision model

Let H be a finite simple nonempty graph, S(H) its one-subdivision (each edge replaced by a two-edge path). Write original vertices as branch vertices, new ones as ports. For any U subseteq V(H) with no isolated vertices in H[U] (empty U allowed), define

    D(U) = (V(H) minus U) union {port(uv) : u,v in U}.

These are precisely the IDSs of S(H). The chosen branch vertices and chosen ports have no incidence; each unchosen branch vertex has a neighbor inside U and is dominated by that edge's port; each unchosen port has a chosen branch endpoint. Conversely, in an IDS, a port is selected exactly when both endpoints are unselected, by independence and domination. The unselected branches must then induce a graph without isolates.

If H has no isolates, FIDOM(S(H))=2 precisely when H has a leaf, by the minimal-pair criterion proved in [one-sided-closure-agent41.md](../../goddard-henning-planar-fidom-equality/im-results/one-sided-closure-agent41.md). The following proofs give uniform bounds well above two when delta(H)>=2.

## Theorem 1: independent raw sampling and deterministic repair

For every finite simple H with minimum degree d>=2, for any rational 0<p<1,

    FIDOM(S(H)) >= 1/max(1 - p(1-(1-p)^d), p^2).

In particular for d>=2 use p=13/20 and get >=8000/3437 >2. For d>=3 use p=79/125 and get >=244140625/97533294 >5/2.

Proof: select each vertex of H independently with probability p into a raw set R. Let U consist of the vertices of R with at least one neighbor in R. Then H[U] has no isolates: two adjacent raw vertices both survive. Use D(U). For a branch vertex v, the selection probability is exactly 1-p(1-(1-p)^deg(v)); the independence of its own bit and the distinct neighbor bits uses simplicity and the absence of loops. For an edge uv, both endpoints belong to U exactly when both belong to R (their edge certifies survival), so its port marginal is exactly p^2. The claimed bound follows. All probabilities rational, so clear denominators to a finite multiset. The exact branch numerators at the two stated p's are respectively 3437/8000 and 97533294/244140625, at least the port marginal in each case.

This directly treats an entire mixed twin/ordinary cubic family not covered by the earlier all-twin-block factor or twin-free hypotheses. Start from any connected finite simple cubic bipartite graph K with parts T,O. For every t in T replace it by two false-twin center vertices and three ports, one per incident edge to an o in O. Both centers adjacent to all three ports; each port adjacent to the corresponding o. Retain the vertices in O, no other edges. The resulting graph G is connected, simple and cubic (the centers have three ports, each port two centers and one ordinary vertex, every ordinary vertex three ports). Centers form nontrivial false-twin pairs; O vertices are not adjacent to centers. Contract each pair to one vertex: the quotient is exactly S(K).

False-twin contraction preserves FIDOM: every IDS selects an entire false-twin class or none, since a selected twin prevents all neighbors from being selected and forces every other twin by domination. Quotient IDSs lift exactly and each original vertex has its class's marginal. Thus FIDOM(G)>=244140625/97533294>5/2. This does not claim a characterization of all mixed cubic twin/ordinary graphs.

## Theorem 2: even-cycle factors

If finite simple bipartite H has a spanning 2-factor, then FIDOM(S(H))>=5/2, even if some vertices have degree two.

We construct a random U with no isolates, branch selection probability 2/5, and port probability at most 2/5. Sample independently on each factor cycle; all cycles have even length >=4.

For an even cycle of length 2L with L>=2 and L !=3, select fairly one of the two matchings into consecutive vertex pairs. Regard these pairs as cyclic units indexed mod L. The cycle on the L units (when L=2 use the single adjacency) has an independent set of size floor(L/2)>=2L/5. Choose a rotation of that independent set uniformly and use it with probability (2L)/(5 floor(L/2)), using the empty set otherwise. Call the resulting rotation-invariant independent set of units Q. Each unit is in Q with probability 2/5. Exclude all vertices of Q from U, and include all vertices of all remaining units. Every included vertex has its matching partner included, so no isolates. Each vertex of the cycle has U probability 3/5.

Consider any two vertices u=2i and v=2j+1 of opposite parity on this cycle, whether or not they are consecutive in the factor. In the first matching their units are i,j; in the other they are i-1,j. Write q(d)=P(0 and d both in Q), using the rotation-invariant law of Q. The probability both u,v excluded from U is (q(j-i)+q(j-i+1))/2 <=1/5: the two events in the sum both require 0 in Q, and cannot occur together because adjacent units cannot both belong to Q. This includes coincident-unit cases, since q(0)=2/5 and q(1)=q(-1)=0. Thus P(u,v in U)=1-4/5+P(both excluded)<=2/5.

For the exceptional C6 (L=3), with probability 2/5 choose a uniform rotation of three consecutive included vertices, and with probability 3/5 choose a uniform rotation of the mask 110110. Each included vertex has an included neighbor. Vertex marginal is (2/5)(1/2)+(3/5)(2/3)=3/5. The joint probability for opposite-parity vertices at distance 1 is 1/3 in both rotation orbits; at distance 3 it is 0 for the first orbit and 2/3 for the second, giving 2/5. Hence the same bound holds.

Any H-edge within a factor cycle joins opposite parities, because H is bipartite; its port marginal is at most 2/5. An H-edge joining different cycles has joint U inclusion (3/5)^2=9/25 by independent sampling. Branch marginals equal 2/5. This proves the theorem through the D(U) characterization.

## Formal evidence and exact scope

[SubdivisionFIDOM41.lean](../sims/SubdivisionFIDOM41.lean), blob 061386ce8e5657552dabc2b03a856264d2245c27, Lean 4.36.0-rc2 strict --trust=0 --error=hasSorry -DwarningAsError=true. Eleven printed theorem declarations pass: arbitrary finite undirected graph no-isolate repair; exact endpoint retention; literal edge incidence and bidirectional IDS semantics; raw repair IDS and exact raw endpoint formula; exact integer arithmetic for both constants; complete C6 mask/marginal/opposite-parity table. Three arithmetic/finite table declarations are axiom-free; the others use only subsets of propext and Quot.sound. The finite rational product measure, cycle averaging, twin contraction and passage from marginals to multiset are proved analytically, not claimed mechanically formalized.

Original question: Goddard–Henning, *Fractional Domatic, Idomatic, and Total Domatic Numbers of a Graph*, chapter (2021), Question 1, p.13, https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13. A bounded search found no exact prior result of the above subdivision constructions. No definitive external novelty assessment or new complete-original count.
