# Regular-tournament 3-acyclic-set token sliding

## Question and source scope

For a tournament T, let R₃(T) be the directed token-sliding graph whose vertices are its transitive 3-vertex subtournaments. A move replaces one vertex u by an unoccupied vertex v when u→v is an arc of T and the resulting triple is still transitive.

The motivating source is M. Belavadi, K. Cameron, N. L. D. Sintiari, and S. Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 Dec 2026). It studies D₄-free and U₅-free tournaments and also analyzes G(n,r), whose three blocks have pairwise transitive unions. Our cyclic-C3 blocks are not instances of that G(n,r) construction. This is a proposed companion question, not a claim that the source paper posed this exact regular-tournament conjecture. Broader novelty beyond this comparison remains subject to independent review.

## Current status

**Universal conjecture disproved.** The cyclic 3-block blow-up of a directed 3-cycle is a regular tournament of order 9 whose transitive-triple reconfiguration digraph has six strongly connected components, each of size 9, including three distinct sink components.

**A broader family is now classified.** For regular tournaments Q and R of odd orders at least 3, form the lexicographic product Q[R] by replacing each quotient vertex with a copy of R and orienting cross-block arcs according to Q. Its transitive-triple reconfiguration graph is strongly connected unless Q=R=C₃. The exceptional product is the order-nine six-SCC counterexample. This does not classify arbitrary regular tournaments.

The earlier local source/sink escape lemma remains valid: every transitive triple has at least one outgoing move that replaces its source or sink; reversing the tournament gives positive indegree. This local property does not imply strong connectivity.

Exact exhaustive computation finds that every regular tournament of orders 5 and 7 has strongly connected R₃(T): 24 and 2,640 tournaments respectively. Thus order 9 is the smallest counterexample among orders with a nonempty transitive-triple state space. The reproducible exact checker is [regular_tournament_counterexample_agent20.py](sims/regular_tournament_counterexample_agent20.py). It also checks all 24 regular quotient tournaments of order 5 and 100 deterministic regular quotients of order 7 after cyclic 3-blow-up; all those blow-ups have strongly connected R₃.

## Counterexample structure

Partition the vertices into three blocks A,B,C, each inducing a directed 3-cycle. Orient all cross-block arcs uniformly as A→B, B→C, C→A. Each vertex has one out-neighbor inside its block and three in the next block, hence indegree and outdegree 4.

Every transitive triple has two vertices in one block D and one vertex in another S. Triples all in one block or one per block are cyclic. The six classes (D,S) are internally strongly connected. Their only interclass transitions are:
- (A,B)→(B,A),(A,C);
- (B,C)→(C,B),(B,A);
- (C,A)→(A,C),(C,B).

The classes (B,A),(C,B),(A,C) are sink components. Hence R₃(T) is not strongly connected.

## Structural classification for cyclic 3-block blow-ups

For a regular quotient Q of order 2m+1≥5, Q−v is strongly connected for every v: otherwise a source SCC and a distinct sink SCC in Q−v would each have at least m+1 vertices by regularity, impossible in its 2m vertices. For each fixed double block D, singleton moves realize Q−D on the classes (D,S), so these classes form a strongly connected star. Quotient arcs D→S give class transitions (D,S)→(S,D), linking the stars according to the strongly connected Q. Finally, each transitive one-per-block state over D→S→R with D→R has an incoming edge from class (D,R) and an outgoing edge to class (R,D). Thus every state lies in the same SCC.

## Established findings and remaining questions

- **Disproof:** universal strong connectivity fails for regular tournaments of order 9.
- **Classified family:** cyclic 3-blow-ups of regular quotient tournaments have strongly connected R₃ exactly when the quotient has order at least 5 (for nonempty state spaces); the order-3 quotient is the six-SCC exception.
- **Small orders:** all regular tournaments of orders 5 and 7 pass exhaustive exact checking.
- **Open follow-up / working conjecture:** C₃[C₃] may be the only regular tournament with non-strong R₃, but this is unproved; characterize arbitrary regular tournaments outside the lexicographic-product family and seek other obstructions.

No original problem solution count is claimed. The regular-tournament question was a proposed companion, not an open statement from the motivating paper.
