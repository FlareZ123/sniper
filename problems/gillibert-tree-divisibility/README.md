# Gillibert — Tree Divisibility Conjecture

**Status: Complete candidate (author-level).** The conjecture is proved by an elementary spanning-unicyclic double count, not by a bounded search. Independent mathematical reviews and source/priority clearance are pending. [Candidate record](../../results/records/gillibert-tree-divisibility.md).

## Exact question and source

For a finite connected simple vertex-transitive graph G of order n, does 4 | n imply n | tau(G), where tau(G) counts spanning trees?

Luc Gillibert and Claude Opus 5.5, *The Tree Divisibility Conjecture*, 29 November 2026. [Original TeX at pinned revision](https://github.com/Gillibert/ConjecturesGillibert/blob/ddd759dae9f9b0e5099379d0f908c3173588f404/tree_divisibility_conjecture.tex), exact blob `d553fe650a0840740f5393edd63a44964258cc8c`. Read 15 December 2026. The original source proves n | 2 tau via Sylow actions, and the conjecture for abelian Cayley graphs; the general conjecture remains explicitly stated there. A scoped literature search found related parity and spanning-tree incidence results but no prior solution of the original statement. Independent novelty clearance is outstanding.

## Complete proof and stronger theorem

Let m be the edge count, d the common valency, and beta = m-n+1. Adding a missing edge to a spanning tree gives a spanning unicyclic subgraph H with a marked cycle edge; deleting a marked cycle edge reverses this construction. A cycle has as many vertices as edges, and vertex-transitivity makes the number c of spanning unicyclic subgraphs whose cycle contains any specified vertex constant. Thus

    n*c = beta*tau(G).

Since 2*beta = n*(d-2)+2, gcd(n,beta) divides 2. It equals 2 exactly when n is 2 modulo 4 and d is odd. Hence n divides tau(G) except possibly when n is 2 modulo 4, d odd and tau odd. In particular 4 | n is sufficient; even valency or even tau is also sufficient. This directly proves the conjecture and the equivalent dichotomy in its source.

For the full derivation, exact bijections, general local excess-parity identity, and scoped prior-art discussion, see [manuscript](results/unicyclic-double-count-agent43.md), exact proof blob `b1d85ea3eb12149b38f9a50e424b7ad5d358d34d`.

## Supporting checks

- [Lean arithmetic transfer](sims/TreeDivisibility43.lean), blob `058b04595a82971f7c827d2faaf21b81268a5b7a`: all three named declarations passed strict local Lean 4.36.0-rc2 elaboration and kernel replay; axiom reports contain only propext and Quot.sound. The graph-theoretic counting argument remains a written proof.
- [Python exact labelled-graph regression](sims/tree_divisibility_agent43.py), blob `cddc74af00dfbe5f791d8b6520615442bb4bb20a`: local PASS, all 33,867 graphs on 1..6 vertices, 27,476 connected, 166 connected vertex-transitive, 71 nondivisible cases all satisfying the exceptional conditions. Six exact circulant determinant examples pass, including the prism and K3,3.
- Independent push CI [test revision](https://github.com/FlareZ123/sniper/commit/ac372a6885a08bc3ee08c29605d82172c962517f); CI status to be checked separately. Neither the finite census nor the scalar Lean transfer is asserted to be a complete formal graph proof.

## Outstanding obligations

Two distinct nonauthor reviewers should reconstruct the unicyclic bijection and the coprimality argument on the exact frozen proof blob, check the literal source statement, and search prior work (including equivalent spanning-tree incidence formulas). Do not count as internally verified until the repository's full review gate is met.
