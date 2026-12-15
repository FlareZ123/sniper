# A regular order-nine tournament whose transitive-triple TS digraph is not strongly connected

**Classification:** complete disproof of the proposed universal regular-tournament conjecture; self-contained combinatorial proof, exact reproducible certificate, and a Lean-checked quotient obstruction. **Novelty:** author-level pending independent review. **No original-problem solution count is claimed.**

## The theorem

There exists a regular tournament T on nine vertices for which the directed token-sliding graph R₃(T), on transitive triples, is not strongly connected. In fact, R₃(T) has exactly six strongly connected components, each containing nine states.

## Construction

Partition the vertex set into three blocks
A = {a₀,a₁,a₂}, B = {b₀,b₁,b₂}, C = {c₀,c₁,c₂}.
Inside each block orient a directed 3-cycle:
a₀ → a₁ → a₂ → a₀,
and likewise for B and C. Between blocks orient every arc uniformly:
A → B, B → C, C → A.

Every vertex has exactly one out-neighbor in its own block and all three vertices of the next block as out-neighbors. Thus every vertex has outdegree 4; by the same count every vertex has indegree 4. This is a regular tournament.

## Classification of transitive triples

A triple entirely inside one block is cyclic, since each block is a directed 3-cycle. A triple with one vertex in each block is cyclic, since the block orientation is A → B → C → A.

A triple with two vertices in a block D and one vertex in a different block S is transitive: the two vertices in D have one directed arc between them, and the vertex in S either beats both or loses to both because all cross-block arcs have the same direction.

Therefore the transitive triples are exactly the six classes
C_(D,S) = {triples consisting of a 2-subset of D and one vertex of S}, D ≠ S.
Each class has binom(3,2)·3 = 9 states, giving exactly 54 transitive triples.

## Each class is internally strongly connected

Fix an ordered pair of distinct blocks (D,S).

The two tokens in D form a 2-subset of a directed 3-cycle. There are three possible 2-subsets. They form a directed 3-cycle under legal token slides: from a pair, move the token whose successor in the block cycle is the third, unoccupied vertex. The resulting pair is again transitive.

Independently, the singleton token in S can move around the directed 3-cycle induced by S. These moves preserve the class (D,S). Consequently the internal state graph contains the Cartesian product of two directed 3-cycles, and is strongly connected. (There are no additional internal states.)

## All interclass transitions

Write (D,S) for the class with two tokens in D and one in S, and let R be the third block.

A legal move changing the class has only two possible forms:

1. **Move the singleton from S to R.** This is possible exactly when S → R, and produces class (D,R). If instead the arc is R → S, this directed move is unavailable.
2. **Move one of the two D-tokens into S.** This is possible exactly when D → S, and produces class (S,D).

All other cross-block replacements are impossible as legal states: replacing a D-token by a vertex in R creates one vertex in each block, hence a cyclic triple; replacing the singleton by a vertex in D creates a triple entirely in one cyclic block.

Using A → B → C → A, the complete list of interclass transitions is therefore:

| Source class | Target classes |
|---|---|
| (A,B) | (B,A), (A,C) |
| (B,C) | (C,B), (B,A) |
| (C,A) | (A,C), (C,B) |
| (B,A) | none |
| (C,B) | none |
| (A,C) | none |

The last three classes have no outgoing edge to another class. Since each class is internally strongly connected, they are three distinct sink strongly connected components. The first three classes are the remaining strongly connected components. Hence R₃(T) has exactly six SCCs and is not strongly connected. This proves the theorem.

## Minimality and exact reproduction

The companion checker, sims/regular_tournament_counterexample_agent20.py, does two independent finite tasks:

- constructs the order-nine blow-up, enumerates all 54 transitive triples and all legal moves, verifies that each of the six classes is internally strongly connected, and checks that the only interclass transitions are the six displayed above;
- exhaustively enumerates every regular tournament of orders 5 and 7 (24 and 2,640 labeled tournaments, respectively) and checks strong connectivity of each R₃(T).

The order-nine counterexample is an analytic proof; exhaustive finite enumeration is used only to establish that no smaller nonempty case fails. The script uses only the Python standard library and integer/finite-set operations.

## Lean artifact and formalization boundary

sims/BlockCondensationAgent20.lean kernel-checks the six-node quotient transition system, proves that each of its three sink classes is closed under every quotient step, and proves that no directed path goes from a sink class to a source class.

The Lean artifact formalizes the finite condensation obstruction, **not** the entire token-state-to-quotient correspondence. That correspondence is established by the block-by-block combinatorial argument above and independently checked by the exact Python enumeration. No sorry, admitted theorem, or external axiom is used in the Lean file.

## Relation to the motivating literature

Belavadi, Cameron, Sintiari, and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 Dec 2026), defines directed token sliding by moving a token along an arc and studies TS connectivity for D₄-free and U₅-free tournament classes. The regular-tournament conjecture investigated in this directory is a proposed companion question; it is not stated as an open problem in that paper. The counterexample therefore resolves this proposed question, not an original open problem from the source paper.

## Superseded false lead

An initial attempt to prove that R₃(T) is Eulerian incorrectly used the same forbidden-candidate count for incoming and outgoing moves. The candidate must also satisfy opposite orientations of the replaced token. An explicit regular order-seven example has a state with outdegree 2 and indegree 4, refuting that balance claim. The argument was withdrawn and is not used above.
