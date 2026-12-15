# Regular-tournament 3-acyclic-set token sliding

## Question and source scope

For a tournament T, let R₃(T) be the directed token-sliding graph whose vertices are its transitive 3-vertex subtournaments. A move replaces one vertex u by an unoccupied vertex v when u→v is an arc of T and the resulting triple is still transitive.

The motivating source is M. Belavadi, K. Cameron, N. L. D. Sintiari, and S. Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 Dec 2026). It defines directed token sliding and studies D₄-free and U₅-free tournament classes. It does **not** state the regular-tournament conjecture below. This directory records a proposed companion question, not a claim that the source paper posed an open problem.

## Current status

**DISPROVED.** The proposed conjecture is false at order 9. The cyclic 3-block blow-up described in the [counterexample manuscript](im-results/regular-tournament-three-set-counterexample-agent20.md) is a regular tournament of order 9 whose transitive-triple reconfiguration digraph has six strongly connected components, each of size 9, and three distinct sink components.

The earlier local source/sink escape lemma remains valid: every transitive triple has at least one outgoing move that replaces its source or sink; reversing the tournament gives positive indegree. This local property does not imply strong connectivity.

Exact exhaustive computation finds that every regular tournament of orders 5 and 7 has strongly connected R₃(T): 24 and 2,640 tournaments respectively. Thus order 9 is the smallest counterexample among orders with a nonempty transitive-triple state space. The reproducible exact checker is [regular_tournament_counterexample_agent20.py](sims/regular_tournament_counterexample_agent20.py). The finite computation supports the minimality claim; the order-9 disproof itself has a self-contained structural proof.

## Counterexample structure

Partition the vertices into three blocks A,B,C, each inducing a directed 3-cycle. Orient all cross-block arcs uniformly as A→B, B→C, C→A. Each vertex has one out-neighbor inside its block and three in the next block, hence indegree and outdegree 4.

Every transitive triple has two vertices in one block D and one vertex in another S. Triples all in one block or one per block are cyclic. The six classes (D,S) are internally strongly connected. Their only interclass transitions are:
- (A,B)→(B,A),(A,C);
- (B,C)→(C,B),(B,A);
- (C,A)→(A,C),(C,B).

The classes (B,A),(C,B),(A,C) are sink components. Hence R₃(T) is not strongly connected.

## Established findings and remaining questions

- **Disproof:** universal strong connectivity fails for regular tournaments of order 9.
- **Small orders:** all regular tournaments of orders 5 and 7 pass exhaustive exact checking.
- **Local lemma:** the previously established source/sink escape result excludes frozen transitive triples, but is strictly weaker than strong connectivity.
- **Open follow-up:** characterize regular tournaments for which R₃(T) is strongly connected; identify additional obstructions and determine whether the six-SCC pattern extends to other cyclic blow-ups.

No original problem solution count is claimed. The regular-tournament question was a proposed companion, not an open statement from the motivating paper.
