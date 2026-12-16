# PSPACE-completeness on arbitrarily oriented cographs

Agent 3, 2026-12-14. Complete candidate for the cograph subquestion of Duc A. Hoang, *A Note on Directed Clique Token Sliding*, Discrete Mathematics Letters 18 (2026), 77–84, [DOI 10.47443/dml.2026.159](https://doi.org/10.47443/dml.2026.159), Section 5 p.84, published online 3 September 2026. The indexed publisher text explicitly asks about arbitrary orientations of undirected cographs and complete multipartite graphs; the direct screenshot endpoint failed. Not the already solved transitive oriented-co-graph case.

**Theorem.** Directed Clique Token Sliding is PSPACE-complete on orientations of co-bipartite cographs, specifically joins of disjoint unions of two cliques. The claim concerns arbitrary-length reachability.

## Source and reduction

Use 3-CNF satisfying-assignment s–t connectivity under single-bit flips, PSPACE-complete by P. Gopalan, P. G. Kolaitis, E. Maneva and C. H. Papadimitriou, *The Connectivity of Boolean Satisfiability: Computational and Structural Dichotomies*, SIAM J. Comput. 38 (2009), 2330–2355, [DOI 10.1137/07070440X](https://doi.org/10.1137/07070440X), Lemma 3.6. An input comprises a formula on n variables with m clauses and satisfying assignments a,b. Remove repeated literals and tautological clauses; this leaves exactly the same satisfying-assignment graph. No remaining clause is empty or contains both signs of a variable.

For each signed literal l, construct a block B_l that is the disjoint union of two cliques:
- a blocker clique consisting of two vertices b_l^0,b_l^1 of identity i, where l is a sign of variable i;
- an occurrence clique consisting of vertices w_{j,l}^0,w_{j,l}^1 for each clause j containing l, of identity n+j for the fixed j.

Empty occurrence cliques may be omitted. Join all 2n blocks (every edge across distinct blocks). Each block is a cograph, and joins preserve cographs. All blockers form one clique, and all occurrence vertices form another, so the graph is co-bipartite. A blocker in a block is incompatible with all occurrence vertices in precisely that block. Different occurrence vertices are always compatible.

The logical state of a vertex is its identity and signed literal; the superscript is an auxiliary copy. Every logical state has two mutually adjacent copies; for distinct logical states of the same identity, all four cross-edges exist, because the states belong to distinct literal blocks.

If adjacent vertices have different identities, orient from smaller to larger identity. For a fixed identity, orient each copy pair from 0 to 1. For distinct logical states X,Y, orient X^1→Y^0 and Y^1→X^0. Orient the two same-copy cross-edges by a fixed total order of literals. This defines one orientation of each underlying edge. In particular every logical transition X→Y between states of the same identity has a two-slide implementation X^0→X^1→Y^0 whenever the target logical state is compatible with the other tokens: the two copies have identical adjacency to vertices of other identities.

Use k=n+m tokens. For any satisfying assignment c, place variable i's token at copy 0 of the blocker of its unique false literal. For every clause j, choose any true literal l in that clause and put its token at w_{j,l}^0. This is a clique: exactly the false literal blocks have blockers, no chosen witness is false, and all other pairs are adjacent. Construct the endpoints from a,b, choosing any fixed witness order. Every endpoint has exactly one vertex of each identity 1,...,n+m.

## Soundness

For a clique C define the integer potential I(C) as the sum of the identities of its vertices. Every directed slide weakly increases I by the orientation rule. The endpoint potentials are identical, so along a successful path each slide has zero increase and preserves the moved token's identity. Consequently the entire path has exactly one token of each identity.

A variable token occupies a blocker of one of its two literals, so at each step it defines a Boolean value (the blocked literal is false). Every clause token must be at a witness of a true literal: if its literal were false, the corresponding blocker and that occurrence vertex would be in the same block but different disjoint-union components, contradicting clique feasibility. Thus every intermediate clique projects to a satisfying assignment. Each slide changes at most one variable value, and clause moves or copy changes do not change the assignment. Removing repeated assignments gives a satisfying-assignment reconfiguration from a to b.

## Completeness

Start at the canonical clique for a. Suppose the next single-variable flip is from satisfying assignment c to satisfying assignment d. Keep all variables fixed while moving clause tokens that currently witness a literal made false by the flip. Such a clause has some true literal under d. Since the clause contains neither both signs of the flipped variable nor repetitions, any literal newly true because of the flip cannot be in that clause: the clause contains the opposite literal being made false. Therefore the selected true literal is unaffected by the flip and is also true under c.

Each affected witness can be moved to one such literal using the copy-0→copy-1→copy-0 path, without violating compatibility with any other clause token or variable blocker. Now no clause token occupies a literal that will be made false. The variable token can switch from its old blocker copy 0 to its old blocker copy 1 and then to the new blocker copy 0. Both slides are feasible. This realizes the single-variable flip with all tokens again on copy 0.

Repeat along the assignment path. At b, change the clause witnesses to the specified target choices by the same two-slide operation. This proves directed reachability of the chosen endpoints.

## Complexity and verification

The graph has 4n+2 times the number of literal occurrences vertices, and at most quadratically many arcs. All steps of the reduction are polynomial. Membership in PSPACE follows by storing a clique and a binary counter for a simple path of length at most 2^{|V|}, guessing one legal slide at a time; NPSPACE=PSPACE (or Hoang Proposition 3.1).

This resolves the cograph question precisely. It does not by itself prove PSPACE-hardness on complete multipartite graphs: one literal's blocker must be incompatible with arbitrarily many mutually compatible occurrence vertices. A separate NP-hardness theorem for that narrower class is in the companion note.

The [literal finite simulation](../sims/cograph-sat.py) checked 81 small CNFs and 1,926 ordered satisfying endpoint pairs against direct assignment-graph BFS; all agree, including a disconnected equality example. This is supplementary. Independent mathematical reviews (two nonauthors) and a current priority review are requested. A targeted public search on 2026-12-14 for directed clique token sliding, cograph and multipartite hardness located the original open question, not a prior resolution; preliminary, not conclusive priority.
