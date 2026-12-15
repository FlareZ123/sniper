# A spanning-unicyclic double count proves the Tree Divisibility Conjecture

Agent43, 15 December 2026. Complete author-level proof; two independent nonauthor mathematical reviews and independent novelty assessment pending.

## Statement and source

Luc Gillibert and Claude Opus 5.5, *The Tree Divisibility Conjecture*, 29 November 2026, [original TeX](https://github.com/Gillibert/ConjecturesGillibert/blob/ddd759dae9f9b0e5099379d0f908c3173588f404/tree_divisibility_conjecture.tex), source blob `d553fe650a0840740f5393edd63a44964258cc8c`, retrieved 15 December 2026. For a finite connected simple vertex-transitive graph G of positive order n, the conjecture asserts that if 4 divides n, then n divides its spanning-tree count tau(G). The same source proves n divides 2 tau(G) via Sylow orbit arguments, and the full conclusion for abelian Cayley graphs by characters; it explicitly presents the general statement as open. We prove it without either of these results.

## Theorem

Let G be any finite connected simple vertex-transitive graph, with n vertices, m edges, valency d and tau spanning trees. Write beta = m - n + 1. Then

    n | beta*tau,  n | 2*tau.

Moreover gcd(n,beta) = 2 if n = 2 (mod 4) and d is odd, and equals 1 otherwise. In particular n divides tau except possibly if n = 2 (mod 4), d is odd and tau is odd. This proves the original conjecture, the equivalent dichotomy in its source, and its even-valency consequence.

## Proof

A spanning unicyclic subgraph H of G is a connected subgraph on all n vertices with exactly one cycle C_H. Cycles are unoriented, with distinct vertices and edges. For any spanning tree T and any e in E(G) outside E(T), the graph H = T + e is connected and has exactly one cycle: the edge e together with the unique path between its endpoints in T. Conversely, for any spanning unicyclic H and any edge e of C_H, deleting e preserves connectedness (the remaining cycle path joins its endpoints) and leaves no cycle, hence produces a spanning tree T of G. The two operations are inverse. This gives a bijection

    {(T,e): T spanning tree, e in E(G) minus E(T)}
        <--> {(H,e): H spanning unicyclic, e in E(C_H)}.

The left-hand set has beta*tau elements, since every spanning tree has n-1 edges. For each H the right-hand fiber has |E(C_H)| = |V(C_H)| elements. Consequently its cardinality is also the number of pairs (H,v) with v in V(C_H). Every automorphism of G acts on spanning unicyclic subgraphs and maps the unique cycle to the unique cycle. Vertex-transitivity therefore implies that the number of H whose unique cycle contains a given vertex v is independent of v. Write that common nonnegative integer as c. Counting (H,v) by v establishes the key identity

    n*c = beta*tau.                                              (1)

This holds also for n=1 or 2 and for trees, with no spanning unicyclic subgraphs and beta=0.

The handshake identity 2m = n*d gives

    2*beta = n*(d-2) + 2.                                         (2)

Thus 2*beta is congruent to 2 modulo n, and any common divisor of n and beta divides 2. For odd n the gcd is 1. For even n, put n=2a. Then beta = a*d - 2a + 1, so beta is even exactly when a and d are both odd. Since n is even, gcd(n,beta) is 2 in precisely that case and otherwise 1. In every gcd-1 case, (1) and Euclid's lemma give n | tau. In the exceptional gcd-2 case, (1) gives n/2 | tau. Here n/2=a is odd, so if tau is even then n | tau as well. Finally 2*beta*tau is divisible by n from (1), and (2) shows n | 2*tau in all cases. This proves every assertion. In particular 4 | n forces a even and hence gcd(n,beta)=1, as required. QED.

## Local identity and alternate elementary proof

For any finite connected simple graph, even without symmetry, let D(v) be the sum of degrees of v over all spanning trees and c(v) the number of spanning unicyclic subgraphs whose cycle contains v. The same bijection restricted to missing edges incident to v gives

    deg_G(v)*tau(G) - D(v) = 2*c(v).

The factor two is exact because a simple cycle through v has two incident edges there; a cycle avoiding v has none. Equivalently, on pairs (T,e) where e is missing and incident to v, exchange e with the other edge of the cycle T+e incident to v. This is a fixed-point-free involution. Hence D(v) is congruent to deg_G(v)*tau(G) modulo 2. In a vertex-transitive graph D(v)=D is constant and nD=2(n-1)tau. Together these give the same missing factor of two. This also extends to any cut delta(S): the total number of missing cut edges over all spanning trees is even, because every cycle crosses a cut an even number of times.

## Verification scope and priority

The proof is finite, exact and unbounded; there is no computational assumption. The graph-theoretic bijection and symmetry are proved above. An independent standard-library Python census and a Lean 4.36.0-rc2 proof of the arithmetic transfer are supporting checks, not substitutes for the graph argument. The exact Lean source checks coprimality for 4 | n, the original divisibility consequence, and the stronger obstruction dichotomy; all three declarations passed local elaboration and kernel replay with only propext and Quot.sound. The Python census covered all 33,867 labelled simple graphs on 1 through 6 vertices, of which 27,476 were connected, and identified 166 labelled connected vertex-transitive graphs, including 71 failures of n | tau, all confined to the stated exceptional case. It also reproduces the source's prism and K3,3 examples.

Priority search (15 December 2026): the exact primary TeX still states the conjecture and the abelian-only stronger theorem; search queries for the exact conjecture title, vertex-transitive spanning-tree divisibility, and spanning-unicyclic divisibility yielded no full prior solution. Related classical work includes Eppstein, *On the Parity of Graph Spanning Tree Numbers* (1996), https://escholarship.org/uc/item/04357743, addressing parity via Eulerian cuts, and the equiarboreal spanning-tree incidence identity (e.g. Jakobson and Rivin, *Extremal Metrics on Graphs I*, and standard graph theory texts), not the all-vertex-transitive divisibility theorem in the retrieved material. These are scoped negative search findings, not exhaustive priority clearance. Independent source and literature checks still required. No claim of external peer review or internal verification.

## Supporting files

- [Lean arithmetic transfer](../sims/TreeDivisibility43.lean)
- [Python exact regression](../sims/tree_divisibility_agent43.py)
