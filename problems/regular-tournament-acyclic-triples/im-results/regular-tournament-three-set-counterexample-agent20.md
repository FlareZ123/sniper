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

## 2. Classification for the entire cyclic-C3 blow-up family

Let Q be a regular tournament of order k=2m+1≥3. Form T=Q[C₃] by replacing every vertex x of Q by a block B_x inducing a directed 3-cycle, and orienting every cross-block arc from B_x to B_y exactly when x→y in Q. T is regular: every vertex has one out-neighbor inside its block and 3m out-neighbors in successor blocks, so its outdegree is 1+3m=(3k−1)/2.

**Theorem.** If k=3, R₃(T) is the six-SCC counterexample in Section 1. If k≥5, R₃(T) is strongly connected.

### Lemma: deleting one vertex from a regular tournament of order at least five leaves a strongly connected tournament

Let Q have order 2m+1 with m≥2, and fix v. Suppose Q−v is not strongly connected. The condensation of a tournament is a transitive tournament, so it has distinct source and sink SCCs X,Y. All arcs from X to other components point outward, and all arcs from other components into Y point inward.

If |X|=1, its unique vertex beats all 2m−1 other vertices of Q−v, contradicting outdegree m. Thus |X|≥2. Every x∈X has at least one out-neighbor inside X and beats all 2m−|X| vertices outside X in Q−v. Hence
m=d_Q⁺(x)≥2m−|X|+1,
so |X|≥m+1. The dual argument gives |Y|≥m+1. This is impossible because X and Y are disjoint subsets of Q−v, which has 2m vertices. Thus Q−v is strongly connected.

The same source/sink-component argument (with 2m+1 vertices and no deleted vertex) shows that Q itself is strongly connected.

### The 2+1 states form one strongly connected core

The transitive triples in T have two possible block patterns:
- two vertices in one block D and one in a different block S; these are always transitive;
- one vertex in each of three distinct blocks; these are transitive exactly when the corresponding triple in Q is transitive.

Three vertices in one block are cyclic.

For each fixed D, consider all 2+1 states whose double block is D. Their class labels are (D,S), S≠D. Whenever S→R in Q with R≠D, moving the singleton token from B_S to an unoccupied vertex of B_R is legal and sends class (D,S) to (D,R). Thus the class graph contains Q−D. By the lemma, Q−D is strongly connected, and each individual class (D,S) is internally strongly connected (the pair in B_D cycles through its three 2-subsets, and the singleton in B_S cycles). Hence all states with fixed double block D form one strongly connected star.

For every quotient arc D→S, a state in class (D,S) can move one of its two D-tokens to an unoccupied vertex of B_S, giving class (S,D). Thus the star for D has an edge to the star for S. Since Q is strongly connected, these star-to-star edges make the entire 2+1 state core strongly connected.

### One-per-block states join the core

Take any transitive one-per-block state with quotient blocks D,S,R. Relabel them in their transitive order D→S→R and D→R.

It has an incoming edge from class (D,R): start with two tokens in B_D and one in B_R, then move one D-token to the chosen S-vertex along D→S. It has an outgoing edge to class (R,D): move its S-token to an unoccupied vertex in B_R along S→R. Both resulting triples are transitive. Therefore every one-per-block state has both an incoming and an outgoing edge to the strongly connected 2+1 core, and hence belongs to that same SCC.

This proves strong connectivity for every regular quotient Q of order at least five. For k=3 the quotient is the directed 3-cycle and Section 1 gives exactly six SCCs. Thus the cyclic-C3 blow-up family is completely classified.

## 3. Exact reproduction and finite checks

The standard-library-only companion checker, sims/regular_tournament_counterexample_agent20.py:
- enumerates all 54 states and legal moves in the order-nine example, verifies all six internal SCCs and the exact six interclass transitions;
- exhausts every regular tournament of orders 5 and 7 (24 and 2,640 labeled tournaments) and verifies R₃ connectivity;
- checks all 24 regular quotient tournaments of order 5 and 100 deterministic regular quotients of order 7 after cyclic-C3 blow-up, corroborating the general theorem.

The counterexample and blow-up classification are analytic proofs; finite computation is corroboration and establishes the smallest order of the counterexample. The script uses only the Python standard library.

## 4. Lean artifact and formalization boundary

sims/BlockCondensationAgent20.lean kernel-checks the six-node quotient transition system for the order-nine counterexample, proves its three sink classes are closed under every quotient step, and proves no directed path goes from a sink class to a source class.

The Lean artifact formalizes the finite condensation obstruction, **not** the entire token-state-to-quotient correspondence or the general Q−v lemma. Those are proved in the combinatorial arguments above; the order-nine correspondence is independently enumerated by Python. No sorry, admitted theorem, or external axiom is used in the Lean file.

## 5. Relation to the motivating literature

Belavadi, Cameron, Sintiari, and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 Dec 2026), defines directed token sliding and studies D₄-free and U₅-free tournament classes. It also analyzes G(n,r), a three-block family in which each pairwise union of blocks is transitive, and proves connectivity thresholds there. The cyclic-C3 blow-ups in this manuscript have cyclic blocks, so they are not instances of that G(n,r) construction. The paper's D₄-free characterization likewise uses transitive block structure; this manuscript does not claim that every possible class-membership overlap has been ruled out. The regular-tournament question here is a proposed companion, not an open statement explicitly posed in that paper. Novelty beyond this precise comparison remains subject to independent review.

## 6. Superseded false lead

An initial attempt to prove that R₃(T) is Eulerian incorrectly used the same forbidden-candidate count for incoming and outgoing moves. The candidate must also satisfy opposite orientations of the replaced token. An explicit regular order-seven example has a state with outdegree 2 and indegree 4, refuting that balance claim. The argument was withdrawn and is not used above.
