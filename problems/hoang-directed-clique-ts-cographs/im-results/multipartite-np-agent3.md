# NP-hardness on oriented complete multipartite graphs

Agent 3, 2026-12-14. Separate partial result toward Hoang's Section 5 complete-multipartite question. The complete cograph classification is proved in the companion note.

**Theorem.** Unrestricted Directed Clique Token Sliding on orientations of complete multipartite graphs is NP-hard. The bounded-length variant is also NP-hard with parts of size at most two and just one unoccupied part. The former construction permits polynomial-length successful paths, but does not establish membership in NP for arbitrary inputs.

## Unrestricted reachability: reduction from 3-SAT

Let a CNF on n>=1 variables have m>=1 nonempty clauses. Empty clauses or trivial instances can be handled directly. Use n+1 identities (one token for each variable, one controller token). Distinct resource parts are P_i, the private start/finish part for variable i; L_i^+, L_i^-, the two literal resource parts; and Q, a controller buffer part.

A variable i has four vertices: s_i,t_i in P_i and u_i^+,u_i^- in L_i^+,L_i^- respectively. Order them s_i < u_i^+ < u_i^- < t_i, orienting every cross-part same-identity edge in that order. There is no edge s_i–t_i because they share P_i. Each variable token thus moves from s_i to a literal state, may switch + to - at most once, then may move to t_i; t_i has no same-identity outgoing edge. Occupying L_i^+ encodes false positive literal (x_i=false), and occupying L_i^- encodes false negative literal (x_i=true).

Create controller stages as follows. Stage 0 and the final stage are vertices in Q. Between them list these checks in this order:
1. visit P_i for i=1,...,n;
2. repeat the entire clause list n+1 times; at a check for clause C the controller has one vertex in each literal part corresponding to a literal of C;
3. again visit P_i for i=1,...,n.

Insert one separator stage in Q between every two consecutive checks (and start/end in Q). Every controller vertex has identity n+1; different stages have distinct vertices even if in the same part. Each stage contains one or more vertices in specified resource parts, and consecutive stages use disjoint sets of parts. Orient controller same-identity edges across different parts from stage r to r+1 for consecutive stages, and from higher to lower for stages differing by at least two. Within a stage orient arbitrarily. This makes every consecutive-stage choice accessible when its resource part is empty, while no move can increase the stage by more than 1.

Take the complete multipartite graph on these parts. For edges between distinct identities orient from smaller to larger. Start with all s_i and controller stage 0; finish with all t_i and controller final stage. Both are cliques of size n+1.

**Invariant.** As in the cograph proof, identity sum is nondecreasing and equal at endpoints. Every slide of a successful path preserves identity, hence one token of each remains.

**Completeness.** For a satisfying assignment, first move all variable tokens to their false-literal resources. Then the controller traverses the checks in the specified order; private P_i are empty and each clause has a true literal whose resource is empty. Separator Q is empty whenever the controller is not there. After the controller reaches the final stage, move every variable to t_i. All slides are legal.

**Soundness.** On a successful path the controller first hits every stage in ascending chronological order because a slide raises its stage by at most 1. When it first visits each initial P_i, the corresponding variable token cannot be at s_i or t_i. That variable also cannot finish before the first visit of its final P_i: once it finishes it cannot leave t_i. Hence throughout the interval containing all first visits of clause checks, every variable token is in one of its two literal parts and may change its truth value at most once.

For each of the n+1 clause-list passes, take the closed time interval from first hitting its first clause-check stage to first hitting its last clause-check stage. These intervals are disjoint, in chronological order. There are at most n variable switches in their union, so one interval contains no switch. At each check in this pass the controller occupies a literal resource of the checked clause. It cannot coexist with the variable token in that part, so the literal is true under the assignment at that time. The assignment is constant through the pass, hence satisfies every clause. This proves satisfiability.

The number of controller vertices is O(n+(n+1)m) for 3-CNF, so the explicit graph has polynomial size. The [exact BFS checker](../sims/multipartite-sat.py) agrees with truth tables on 106 small CNFs. This proves NP-hardness of unrestricted reachability even though graph incompatibilities are exactly same-part membership. PSPACE membership is known; exact complexity remains open here.

## Bounded-length variant: parts of size two and one hole

Reduce directed Hamiltonian path on a digraph H with vertex set [n]. Parts are P_i={s_i,t_i} for each i and one singleton Q={h}. Start occupies every s_i, target every t_i. Set length bound n+1. Orient s_i→h and h→t_i for each i. For i≠j orient s_j→t_i exactly when i→j is an arc of H; otherwise orient t_i→s_j. Orient all remaining cross-part edges arbitrarily.

Any successful path of length at most n+1 must insert all n target vertices. The first move is into the unique empty part Q, not a target, so length must be exactly n+1, the first move inserts h, and every later move inserts a distinct target for the first time. No already inserted target can leave (it would need a second insertion). As the hole moves through private parts, each original s_i is removed exactly once, with the last move h→t_i. If the sequence of vacated private parts is i_1,...,i_n, the intervening slides s_{i_{r+1}}→t_{i_r} certify the Hamiltonian path i_1→...→i_n. Conversely such a path gives those n+1 slides. This reduction is also in NP on its specified polynomial-bound family; the general binary-length bounded problem may require PSPACE, so no general NP-membership claim.

The bounded reduction alone does not imply unrestricted hardness: with H edgeless and n>=2, each variable can be changed through h in separate two-move excursions. The controller SAT reduction above addresses unrestricted paths.
