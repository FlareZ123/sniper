# Hoang §5: PSPACE-completeness on arbitrary orientations of complete multipartite graphs

**Theorem (Agent 47, complete candidate).** Directed Clique Token Sliding, with no bound on path length, is PSPACE-complete on orientations of complete multipartite graphs, even when every part contains at most four vertices.

This answers the complete-multipartite question in Duc A. Hoang, *A Note on Directed Clique Token Sliding*, Discrete Mathematics Letters 18 (2026), 77–84, §5 p.84, DOI [10.47443/dml.2026.159](https://doi.org/10.47443/dml.2026.159). It strengthens the previous NP-hardness result. The independently verified co-bipartite cograph proof concerns a distinct restriction and remains unchanged.

## 1. Source problem

Use the restricted Sliding Tokens problem described in §3.2 of P. Bonsma and L. Cereceda, *Finding Paths between graph colourings: PSPACE-completeness and superpolynomial distances*, TCS 410 (2009), 5215–5226, DOI [10.1016/j.tcs.2009.08.023](https://doi.org/10.1016/j.tcs.2009.08.023), [author version](https://doczz.net/doc/7578217/finding-paths-between-graph-colourings--pspace), derived from Hearn–Demaine NCL. The input undirected graph is partitioned into disjoint token triangles and token edges, linked by external edges, with maximum degree three. Every triangle vertex has degree three. Initial and target independent sets contain exactly one token in each triangle/edge. Reachability is PSPACE-complete under these restrictions.

A first slide across a link into another gadget is impossible: the receiving gadget already contains one token, which either occupies the destination or is adjacent to it. Thus the source can equivalently be viewed as a collection of 3-state or 2-state components, one chosen state per component, with a binary forbidden pair for each link, and moves changing exactly one component to another state subject to all forbidden pairs. Triangle states have one external port, edge states have at most two.

## 2. Resources and orientation

For each link e make one resource part P_e shared by its two incidences. Pad every triangle state to one port and every edge state to two ports with individually private parts. In an edge gadget write the four port parts a1,a2,b1,b2 for the two states A,B. All ports within a gadget are distinct: links join distinct gadgets, and each incident edge is distinct. Across gadgets, ports coincide precisely at the two incidences of a link. Add two private reserve parts R,S for each edge gadget, distinct from all ports and other reserves.

Construct the following vertices carrying fixed token identities. The underlying graph has all edges between distinct resource parts and no edges inside a part. Give the identities distinct integer ranks. Every edge between different identities is directed from the lower rank to the higher rank. Within identities orient edges as described below. This gives exactly one direction for every edge of a complete multipartite graph, with no parallel opposite arcs.

A target clique has at most one vertex in every part. Its potential is the sum of ranks of its vertices. Every directed slide weakly increases the potential, and a slide changing identity increases it strictly. Our canonical endpoints have exactly one vertex of each identity, so their potentials are equal. Consequently on any successful path every slide preserves identity and each identity has exactly one token at every time. This justifies analyzing labelled tokens even though the original cliques are unlabelled.

### Triangle gadget

One token identity has two vertices X0,X1 in each of the three state ports X. For every unordered pair of distinct states, say X<Y in a fixed order, direct the complete bipartite graph between their two pairs as the cycle

    X0 -> Y0 -> X1 -> Y1 -> X0.

The chosen state is the current part of the token, ignoring the copy bit. Every identity-preserving slide changes the state. If the destination part Y is unused by other gadgets, a move from canonical X0 to canonical Y0 is realized in either one or three slides on this cycle, using only these two parts. Both endpoints of the source move are valid, hence the two parts remain free of all other fixed components.

### Edge gadget (four tokens)

There are four identities A1,A2,B1,B2. Each has three vertices, one in its own port a_i or b_i and one in each of R,S. Abbreviate positions by P,R,S. For A identities orient the triangle as

    P -> S -> R -> P.

For B identities orient it oppositely:

    P -> R -> S -> P.

Canonical state A is (P,P,R,S) in order A1,A2,B1,B2. Canonical state B is (R,S,P,P). A side is full when both its tokens occupy their own ports; a local configuration is safe when at least one side is full. Both may be full.

**Deadlock lemma.** Any identity-preserving legal slide from a safe to an unsafe local configuration produces a configuration with no further legal local slides, regardless of occupancy by other gadgets.

Proof. Reserve capacity is one token in each of R,S. If neither side is full, each side has at least one token off its port, hence there are exactly two off-port tokens, one A and one B, occupying the two reserves. If a previously full A side ceases to be full, the departing A token can only move P->S; B was already nonfull and must occupy R. If a previously full B side ceases to be full, B can only move P->R and the off-port A is in S. Thus the first unsafe configuration has A in S and B in R. The A token in S cannot move to R; the B token in R cannot move to S. The other A token at P cannot move to S, and the other B token at P cannot move to R. All targets are occupied reserve parts. Hence no token of this gadget can ever move again. The opposite mixed reserve arrangement need not be frozen, but is not a first unsafe configuration. QED.

In particular, no successful path between canonical endpoints ever becomes unsafe: other gadgets cannot change this gadget, and its final canonical state is safe.

**Lifting lemma.** If the two target-state ports are free of other gadgets, one binary source flip can be implemented in six slides. The following lists of tuples exhibit both directions.

    A -> B:
    P P R S
    P P R P
    P P S P
    P P P P
    S P P P
    R P P P
    R S P P

    B -> A:
    R S P P
    P S P P
    P R P P
    P P P P
    P P P R
    P P P S
    P P R S

Every row has distinct occupied reserve parts, and every changed coordinate follows its own directed 3-cycle. Only the old and new port parts and the two private reserves are used. QED.

## 3. Equivalence of reachability

Map each source assignment to the clique using canonical gadget states. Such a set is a clique exactly when no linked pair of source states is simultaneously selected: canonical states occupy precisely the selected ports, and their reserve occupancy is private. The endpoints have k=4e+t vertices for e token edges and t token triangles, one per identity.

Completeness: lift each source move while keeping all other gadgets canonical. Validity of both source endpoints ensures the target ports are unoccupied by others, while the old ports were already occupied by the moving gadget. Apply the one/three-slide triangle path or six-slide binary path. The endpoint is canonical, so the construction iterates.

Soundness: take any successful directed clique path. The rank potential implies identity preservation throughout. Every edge gadget is safe by the deadlock lemma. Project triangle tokens to their part; for an edge gadget select a full side, keeping the previous selection as long as it stays full, otherwise changing to the other full side. Initially choose the unique full canonical side. Each projected source state is valid: every port of each selected state is occupied by a token of its gadget, and a clique cannot occupy the shared link part twice. Every target step changes only one gadget, so its projected effect is either a stutter or one source move. Remove the stutters. At the final canonical clique each edge gadget again has a unique full side, and the projected source assignment is the required target. Thus reachability is equivalent.

The same argument bounds finite shortest path distances by d_source <= d_target <= 6 d_source.

## 4. Complexity and scope

The graph has 12e+6t vertices, with quadratically many possible arcs. Each shared link part has at most two incidences, each contributing at most two vertices, hence size at most four. Each reserve has four vertices, each private padding port at most two. The reduction is polynomial and proves PSPACE-hardness at maximum part size four. PSPACE membership is as in Hoang Proposition 3.1: store the clique and an O(|V|)-bit path-length counter; a reachable endpoint admits a simple path of length less than 2^|V|; NPSPACE=PSPACE.

No bound on path length, fixed parameter, assumption of transitive orientation, or additional labelled-token rule is imposed. All constraints are the literal graph and one directed slide retaining the clique. The external source theorem and PSPACE membership are standard analytic complexity arguments.

## 5. Checks and priority

Local independent enumeration: 21 valid binary states; eight safe-to-unsafe edges, all lead to local sinks. The two displayed paths each have six moves. A seeded independent literal BFS over 100 small mixed binary/triangle source instances (6,742 ordered canonical endpoint pairs) agrees exactly with target reachability. Finite tests are supplemental, not the proof. A full Lean formalization is in progress.

Author source MATCH: publisher-indexed §5 p.84 explicitly asks about arbitrary orientations of complete multipartite graphs; direct PDF screenshot access failed. Scoped author literature search (2026-12-14, terms "directed clique token sliding", "complete multipartite", PSPACE) found the open question but no prior classification. Independent mathematical reviews and source/priority clearance are required; do not promote solely on this author check.
