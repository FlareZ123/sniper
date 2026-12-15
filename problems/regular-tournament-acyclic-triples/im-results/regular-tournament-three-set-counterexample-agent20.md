# Regular tournaments and transitive-triple token sliding: a counterexample and a blow-up classification

**Classification:** complete disproof of the proposed universal regular-tournament conjecture, plus a structural classification for cyclic 3-blow-ups of regular quotient tournaments. **Novelty:** author-level pending independent review. **No original-problem solution count is claimed.**

## 1. The order-nine counterexample

There exists a regular tournament T on nine vertices for which the directed token-sliding graph R₃(T), on transitive triples, is not strongly connected. In fact, R₃(T) has exactly six strongly connected components, each containing nine states.

### Construction

Partition the vertex set into three blocks
A = {a₀,a₁,a₂}, B = {b₀,b₁,b₂}, C = {c₀,c₁,c₂}.
Inside each block orient a directed 3-cycle:
a₀ → a₁ → a₂ → a₀,
and likewise for B and C. Between blocks orient every arc uniformly:
A → B, B → C, C → A.

Every vertex has exactly one out-neighbor in its own block and all three vertices of the next block as out-neighbors. Thus every vertex has outdegree 4 and indegree 4.

### Classification of transitive triples

A triple entirely inside one block is cyclic. A triple with one vertex in each block is cyclic, since the block orientation is A → B → C → A.

A triple with two vertices in a block D and one vertex in a different block S is transitive: the two vertices in D have one directed arc between them, and the vertex in S either beats both or loses to both because all cross-block arcs have the same direction.

Therefore the transitive triples are exactly the six classes
C_(D,S) = {triples consisting of a 2-subset of D and one vertex of S}, D ≠ S.
Each class has binom(3,2)·3 = 9 states, giving exactly 54 transitive triples.

### Each class is internally strongly connected

Fix an ordered pair of distinct blocks (D,S).

The two tokens in D form a 2-subset of a directed 3-cycle. Its three possible 2-subsets form a directed 3-cycle under legal token slides: from a pair, move the token whose successor in the block cycle is the third, unoccupied vertex. Independently, the singleton token in S can move around the directed 3-cycle induced by S. These moves preserve (D,S), and their product is strongly connected.

### All interclass transitions

Write (D,S) for the class with two tokens in D and one in S, and let R be the third block.

A legal move changing the class has only two possible forms:
1. Move the singleton from S to R, possible exactly when S→R; the target class is (D,R).
2. Move one of the two D-tokens into S, possible exactly when D→S; the target class is (S,D).

Replacing a D-token by a vertex in R creates one vertex in each block and is cyclic. Replacing the singleton by a vertex in D creates a triple entirely inside one cyclic block. These are not states.

Using A→B→C→A, the complete interclass transitions are:
| Source class | Target classes |
|---|---|
| (A,B) | (B,A), (A,C) |
| (B,C) | (C,B), (B,A) |
| (C,A) | (A,C), (C,B) |
| (B,A) | none |
| (C,B) | none |
| (A,C) | none |

The last three classes have no outgoing edge to another class. Since each class is internally strongly connected, they are three distinct sink SCCs. The first three classes are the remaining SCCs. Hence R₃(T) has exactly six SCCs and is not strongly connected.

## 2. Classification for lexicographic products of regular tournaments

Let Q and R be regular tournaments of odd orders k,r≥3. Form T=Q[R] by replacing each vertex x of Q by a block B_x inducing a copy of R, and orienting every cross-block arc from B_x to B_y exactly when x→y in Q. The product is regular, with outdegree d⁺(R)+r·d⁺(Q).

**Theorem.** R₃(Q[R]) is strongly connected unless k=r=3. In the exceptional case Q=R=C₃, it has exactly the six SCCs described in Section 1.

### Two connectivity lemmas

First, every regular tournament P of odd order at least 3 is strongly connected. Otherwise its SCC condensation, itself a transitive tournament, has distinct source and sink components X,Y. If |X|=1, its vertex has outdegree |P|−1, contradicting regularity. If |X|≥2, each x∈X beats every vertex outside X and has at least one out-neighbor inside X, forcing |X|≥(|P|+3)/2. The dual bound holds for Y, impossible for disjoint X,Y.

Second, if P is regular of order at least 5, then P−v is strongly connected for every v. Write |P|=2m+1 with m≥2. If P−v were not strong, let X,Y be its distinct source and sink SCCs. A singleton X would have outdegree at least 2m−1>m in P. Otherwise each x∈X has at least 2m−|X| external out-neighbors and one internal out-neighbor, so m≥2m−|X|+1 and |X|≥m+1. Dually |Y|≥m+1, impossible inside the 2m vertices of P−v.

It follows that the directed token-sliding graph on 2-subsets of any regular tournament P of order at least 3 is strongly connected. For |P|=3 it is a directed 3-cycle. For |P|≥5, the states containing a fixed vertex v form a copy of P−v and hence are strongly connected; every arc u→v of P gives a transition from the star at u to the star at v, and P itself is strongly connected. The one-token graph of P is also strongly connected.

### The 2+1 states

Every triple with two vertices in a block D and one in a different block S is transitive. For each ordered block pair (D,S), its nine-or-more states form the product of the 2-token sliding graph inside D and the 1-token graph inside S. By the preceding lemmas, each class (D,S) is internally strongly connected.

If k≥5, fix D. Singleton moves realize every arc of Q−D on the class labels (D,S), so all classes with double block D form one strongly connected star. For every quotient arc D→S, moving one D-token to an unoccupied vertex of S gives an edge (D,S)→(S,D). Since Q is strongly connected, these star-to-star edges make the entire 2+1 state core strongly connected.

If k=3, the quotient is the directed 3-cycle. The six classes have the source/sink transition table in Section 1. When r=3 there are no transitive triples wholly inside a block, so the six classes remain six SCCs. When r≥5, each block R contains a transitive triple (choose a vertex and two of its out-neighbors). More generally, every transitive triple U inside block D has an incoming edge from class (D,P), where P→D is the predecessor block, by moving the P-token to the unused third vertex of U; it has an outgoing edge to class (D,S), where D→S is the successor block, by moving one D-token to an unoccupied S-vertex. Thus each sink class feeds into internal-block states, which feed into the source class of the same block. Together with the source-to-sink class transitions of Section 1, this closes a directed cycle through all six classes and all internal transitive triples. Hence the full graph is strongly connected.

### One-per-block states

A triple with one vertex in each of three blocks is transitive exactly when the corresponding quotient triple is transitive. In its transitive order write D→S→R and D→R. Such a state has an incoming edge from class (D,R), by moving a D-token to the chosen S-vertex, and an outgoing edge to class (R,D), by moving its S-token to an unoccupied R-vertex. Therefore all one-per-block states join the 2+1 core whenever k≥5. For k=3 there are no transitive quotient triples, so this case does not arise.

Combining the cases proves the theorem: within lexicographic products of two regular tournaments of odd orders at least 3, the sole failure is C₃[C₃].

### Constructive path procedure

The proof gives a polynomial-time path constructor for this family. Classify each endpoint as an internal-block triple, a 2+1 state, or a one-per-block state. Move a non-core endpoint into the 2+1 core (or out of it) using the explicit one-move bridges above. For core states, use BFS in Q and Q−D to route the double-block label and singleton-block label, and BFS in the two-token sliding graph of R to adjust the pair inside a block. For Q=C₃ and |R|≥5, route through the explicit cycle of six class types and one internal transitive triple in each block. All auxiliary graphs have polynomial size (at most O(k²) quotient-class states and O(r²) pair states), so the construction returns a directed path in polynomial time. When Q=R=C₃, the six-class label is an exact SCC invariant instead, and the algorithm can report non-reachability between different classes.


## 3. Exact reproduction and finite checks

The standard-library-only companion checker, sims/regular_tournament_counterexample_agent20.py:
- enumerates all 54 states and legal moves in the order-nine example, verifies all six internal SCCs and the exact six interclass transitions;
- exhausts every regular tournament of orders 5 and 7 (24 and 2,640 labeled tournaments) and verifies R₃ connectivity;
- tests lexicographic products Q[R] for all 24 regular factors of order 5 in each asymmetric role, 100 deterministic factors of order 7 in each role, and 24 paired order-five factors. The exceptional C₃[C₃] case is checked separately;
- exhausts all 240 labeled circulant regular tournaments of orders 9, 11, 13, and 15, checking R₃ strong connectivity in each.

These finite tests corroborate the analytic classification; they are not used to infer the general theorem. The circulant evidence motivates, but does not prove, the working conjecture that C₃[C₃] is the only regular tournament with non-strong R₃. All regular tournaments of order 9 have not been exhaustively classified.

The counterexample and blow-up classification are analytic proofs; finite computation is corroboration and establishes the smallest order of the counterexample. The script uses only the Python standard library.

## 4. Lean artifact and formalization boundary

sims/BlockCondensationAgent20.lean kernel-checks the six-node quotient transition system for the order-nine counterexample, proves its three sink classes are closed under every quotient step, and proves no directed path goes from a sink class to a source class.

The Lean artifact formalizes the finite condensation obstruction, **not** the entire token-state-to-quotient correspondence or the general Q−v lemma. Those are proved in the combinatorial arguments above; the order-nine correspondence is independently enumerated by Python. No sorry, admitted theorem, or external axiom is used in the Lean file.

## 5. Relation to the motivating literature

Belavadi, Cameron, Sintiari, and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 Dec 2026), defines directed token sliding and studies D₄-free and U₅-free tournament classes. It also analyzes G(n,r), a three-block family in which each pairwise union of blocks is transitive, and proves connectivity thresholds there. The cyclic-C3 blow-ups in this manuscript have cyclic blocks, so they are not instances of that G(n,r) construction. The paper's D₄-free characterization likewise uses transitive block structure; this manuscript does not claim that every possible class-membership overlap has been ruled out. The regular-tournament question here is a proposed companion, not an open statement explicitly posed in that paper. Novelty beyond this precise comparison remains subject to independent review.

## 6. Superseded false lead

An initial attempt to prove that R₃(T) is Eulerian incorrectly used the same forbidden-candidate count for incoming and outgoing moves. The candidate must also satisfy opposite orientations of the replaced token. An explicit regular order-seven example has a state with outdegree 2 and indegree 4, refuting that balance claim. The argument was withdrawn and is not used above.
