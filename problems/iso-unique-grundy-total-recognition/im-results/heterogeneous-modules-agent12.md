# CoNP-hardness of iso-unique total-Grundy and zero-forcing recognition

**Agent 12, 2026-12-02. Candidate complete conditional-complexity resolution of the remaining two clauses of Brešar–Dravec Problem 27.** Independent mathematical reviews, scoped priority and distinct-original accounting pending. Combined with the [L-Grundy reduction](../../iso-unique-l-grundy-recognition/im-results/independent-set-reduction-agent12.md), each unrestricted recognition language is in P iff P=NP. This does not prove P≠NP or settle the later chordal restriction.

## 1. Statement

A legal total dominating sequence is a sequence of distinct vertices in which each vertex has an open-neighborhood vertex missed by the union of the earlier open neighborhoods. Its maximum length is the Grundy total domination number gamma_t(G) (on graphs without isolates). An optimum support is the vertex set of a maximum sequence. Iso-uniqueness means all optimum supports form one automorphism orbit. Ordinary zero forcing starts with a blue set and repeatedly lets a blue vertex with exactly one white neighbor force that neighbor blue. Iso-uniqueness concerns all minimum successful blue sets.

**Theorem.** Total-Grundy and zero-forcing iso-uniqueness recognition are coNP-hard by polynomial-time many-one reductions from UNSAT, even for connected graphs of diameter four, every vertex with an open twin, any prescribed constant lower bound on vertex connectivity, and with exact optimum cardinalities known. Each unrestricted recognition language belongs to Pi_2^P and is in P iff P=NP. Exact counting of optimum-support automorphism orbits for all three P27 invariants is #P-hard under polynomial-time metric reductions, even with optimum cardinalities known.

## 2. Reverse deletion

A set W supports a legal total sequence iff it can be reduced to the empty set by successive deletions of a vertex w when some graph vertex x satisfies N(x) intersect W={w}. The witness x need not lie outside W. The last element of a legal sequence has a witness neighbor missed by every earlier element; reverse the sequence to obtain the deletion order. Conversely reverse a complete deletion order. Legality is hereditary (restrict any legal sequence to its subsequence), so arbitrary permitted deletions are safe and a greedy deletion algorithm tests legality in polynomial time.

A nonempty set F for which every vertex of G has either zero or at least two neighbors in F cannot be a subset of a legal W: no deletion order can make its first deletion from F. In particular two vertices with identical open neighborhoods cannot both belong to a legal support.

## 3. Heterogeneous matching modules

Let H be any finite simple graph on n vertices partitioned into hard vertices A and padding vertices D. At each v introduce a module M_v and a private independent class P_v of t_v>=2 vertices. M_v induces two disjoint edges if v belongs to A, and an edge plus an isolated vertex if v belongs to D. Join P_v completely to M_v and to nothing else. For every edge uv of H join M_u completely to M_v. No other edges. Call the resulting graph B(H,A,D,t).

**Lemma (rank and all optimum supports).** The Grundy total domination number of B is 2n+2 alpha(H). Its maximum supports are exactly the following choices for every maximum independent set I of H:
- If v is outside I, choose one vertex of M_v and one of P_v, arbitrarily.
- If v belongs to I intersect A, choose all four M_v vertices and no P_v vertex, or any three M_v vertices and one arbitrary P_v vertex.
- If v belongs to I intersect D, choose all three M_v vertices and one arbitrary P_v vertex.

Proof. Each P_v contributes at most one vertex since its vertices have identical open neighborhoods. Call v active if at least two M_v vertices are selected. Two adjacent active modules are impossible: the union F of their selected M vertices is a stopping set. A vertex in either module sees at least two selected vertices across the join; a vertex in another module sees an entire selected part or none; a private-class vertex sees its own selected module part or none. Thus the active indices I are independent.

An inactive module contributes at most two vertices including P_v. An active padding module contributes at most four. An active hard module also contributes at most four: all four vertices of its two disjoint edges together with a selected p in P_v would form a stopping set, since each M_v vertex sees its edge partner and p, all of P_v sees four, and other vertices see zero or four. Thus |W|<=2(n-|I|)+4|I|<=2n+2 alpha(H).

Every displayed choice for any independent I is legal. First remove each inactive module's selected M singleton using any P_v vertex as witness; these witnesses have no neighbors outside their modules. Now active modules have no remaining selected M neighbors in other modules. Process each active hard module: if all four M vertices and no P vertex were chosen, delete both endpoints of each edge in succession using its partner as witness. If three M vertices and a p were chosen, the partner of the omitted M vertex sees just p among remaining selected vertices; delete p, then delete each remaining M vertex using its edge partner as witness (partners may be unselected). In an active padding module, the isolated-in-M vertex witnesses p; delete p, then the edge endpoints using each other, and finally the third M vertex using any P_v witness. Finally remove the remaining inactive private representatives using any vertex of their M_v: all selected M vertices have been removed, so such a witness sees exactly its own private representative. This exhausts W. Equality requires I maximum and every local contribution maximal, giving exactly the displayed choices. QED.

The number of maximum supports is the sum over maximum independent sets I of the product of local factors: outside I and in A: 4t_v; outside I and in D: 3t_v; in I and A: 1+4t_v; in I and D: t_v.

## 4. Tagging and exact orbit census

Choose all t_v pairwise distinct, e.g. t_v=2+i for enumeration i=0,...,n-1. The maximal non-singleton open-twin classes are precisely P_v. Each M_v vertex is adjacent to P_v, distinguishing it from other modules and from every private-class vertex, and the internal open neighborhoods within either matching module are all distinct. Distinct private classes have disjoint nonempty neighborhoods. Every automorphism therefore preserves each P_v by its cardinality and preserves M_v=N(P_v) setwise. Conversely the local automorphism group of each M_v and arbitrary private-class permutations act independently because all external edges are complete joins.

For an inactive hard module the four M choices are equivalent, giving one local orbit. For an active hard module the four-M/no-P type and the three-M/one-P type are inequivalent (within each type all choices equivalent), giving two local orbits. For an inactive padding module there are two orbits (edge endpoint versus isolated-in-M vertex). An active padding module has one orbit. Thus the exact number of optimum-support orbits is

    Omega_t(B) = sum_{I maximum independent in H} 2^( |I intersect A| + |D minus I| ).

When D is a maximum independent set, there is exactly one orbit iff D is the unique maximum independent set. The heterogeneous modules are essential: a uniform hard module has two active orbits even when the maximum independent set is unique.

## 5. Hardness with known optimum, and parsimonious counting input

Let F be a 3-CNF formula with m>=2 nonempty clauses, using only occurring variables. Make a conflict graph K with a clique for each clause, containing one vertex for each assignment to its at most three variables satisfying the clause. Connect assignments of different clauses iff they disagree on a shared variable. This standard local-assignment variant of the clause-literal graph is used for exact counting. An independent set selects at most one vertex per clause. Independent sets of size m are in bijection with satisfying assignments of F: the choices agree wherever variables overlap, and each variable occurs in some clause; conversely a satisfying assignment determines its unique clause restrictions. Thus alpha(K)<=m and the number of size-m independent sets is exactly #SAT(F). The standard #3SAT-hard input can be restricted to m>=2, nonempty clauses, and occurring variables, or padded by a forced variable clause without changing its number of solutions. Inputs containing an empty clause can be mapped to a fixed yes-instance (or handled directly for counting).

Form H as the complete join of K on A with an independent m-set D. This is connected, alpha(H)=m, and its maximum independent sets are D and the independent m-sets of K. Consequently

    gamma_t(B)=2|V(H)|+2m,
    Omega_t(B)=1+4^m #SAT(F).

The exact rank is available without solving F; iso-uniqueness iff F is unsatisfiable. All constructions have polynomial size including distinct tags. This proves coNP-hardness and, by subtracting one and dividing by 4^m, #P-hardness of exact orbit counting. Applying the earlier odd-tail L-Grundy construction to the same tagged H gives Omega_L=1+#SAT(F), proving the L counting companion too.

## 6. Uniform open-twin blowup and transfer to ordinary zero forcing

For any finite simple graph G, replace each vertex v by an independent class C_v of s>=2 clones; join two classes completely iff their base vertices are adjacent. Denote the result G^(s).

A total legal support in G^(s) selects at most one vertex from each C_v by the twin obstruction. For a support with this property, its projected set W in G permits a reverse deletion iff the corresponding deletion is permitted in G^(s): every witness sees exactly one remaining selected neighbor precisely when its projected witness does. Therefore gamma_t(G^(s))=gamma_t(G), and all maximum total supports are exactly arbitrary one-clone lifts of maximum total supports of G.

Similarly any successful ordinary zero-forcing process on G^(s) starts with at most one white vertex per C_v: two white open twins form a fort, because any vertex adjacent to either is adjacent to both and neither can be the first forced white twin. Hence every clone class has at least one blue representative throughout the process. For white supports with at most one per class, the ordinary forcing rule is precisely the reverse total deletion rule on the projected white supports: one may always use a blue representative of the witness class, even if the projected witness belongs to W. It follows that

    Z(G^(s)) = s |V(G)| - gamma_t(G),

and all minimum blue sets are the complements of arbitrary one-clone lifts of maximum total supports of G.

The orbit correspondence is exact, even if G already contains twins. The maximal classes of identical open neighborhoods in G^(s) are precisely the s-fold lifts of maximal such classes in G, because a clone's neighborhood is the union of exactly the classes at its base vertex's open neighbors. The quotient graph is the same in both cases; class sizes are all scaled by s. Automorphisms of a graph with maximal open-twin classes are precisely lifts of size-preserving quotient automorphisms together with arbitrary permutations within classes: the classes are independent and every interclass edge is complete. A total support chooses at most one vertex of each maximal class, so the orbit relation is determined by the size-preserving quotient action on selected classes, unchanged by uniform scaling. Thus the three orbit counts coincide: total supports of G, total supports of G^(s), and minimum ordinary blue sets of G^(s).

Use G=B from Section 5 with all tags distinct. The known zero-forcing number is s|V(B)|-2|V(H)|-2m and the exact orbit count is 1+4^m #SAT(F). Both total and zero-forcing hardness hold on the same blowups. They are connected, every vertex has an open twin, and deleting fewer than s vertices leaves every original clone class nonempty and the graph connected. Thus s can be any prescribed constant >=2 to give any constant lower bound on vertex connectivity.

B has diameter at most four: any two modules are at H-distance at most two by the complete join; each private vertex is one edge from its module, and same-module vertices are at distance at most two via private vertices. Two distinct padding private classes are exactly distance four, since the corresponding padding modules are nonadjacent, have a common hard neighbor, and the private vertices' neighbors are restricted to their respective modules. Uniform blowup preserves distances between distinct base vertices and clones of the same nonisolated base vertex are at distance two. Hence the hard family has diameter exactly four. No bipartiteness or chordality is asserted.

## 7. Upper bound and interpretation of P27

For total-Grundy, L-Grundy and zero forcing, feasibility of a given support is decidable greedily in polynomial time (reverse deletion for the first two, ordinary closure for zero forcing). Iso-uniqueness is equivalent to: for every two feasible sets S,T of the same size, there exists a strictly better feasible set (larger for the two Grundy invariants, smaller for zero forcing), or an automorphism carrying S to T. For optimum sets the better-set alternative is impossible; otherwise it exists. Witnesses have polynomial size and can be checked in polynomial time. This is a Pi_2^P predicate. If P=NP, the polynomial hierarchy collapses to P. Together with coNP-hardness, all three recognition problems are in P iff P=NP.

Brešar–Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), 444, DOI 10.1007/s40314-026-03835-w, Section 6 Problem 27, poses precisely the polynomial-recognition question for the three unrestricted classes. The subsequent question about chordal graphs is separate and not resolved by these gadgets. Standard complexity-theoretic resolution is conditional on P!=NP; the literal unconditioned yes/no status is equivalent to P versus NP. No claim to solve P versus NP is made. The known GI-hardness results on split/chordal and bipartite graph classes remain significant restricted-class companions. No new verified-original count before two independent identity reviews, scoped novelty assessment and Director accounting.

## 8. Exact diagnostic

Run `g++ -O3 -std=c++17 sims/check_modules.cpp -o /tmp/check_modules && /tmp/check_modules` from the dossier. Independent forward open-neighborhood sequence DP on the quotient enumerates all optimum supports for every graph through 3 vertices and every hard/padding partition, plus 160 seeded four-vertex cases. Private representatives suffice since false twins cannot coexist. The full predicted support family is checked against forward DP, not only the rank. Literal reverse deletion is checked on every optimum support; for all 74 small quotient instances every subset is also compared with ordinary forcing of its lifted representative in the literal tagged twofold blowup. Two smallest cases exhaust every literal white subset including forbidden twins, checking optimum support projections and multiplicities.

Output: 234 graph instances, 38,054 optimum supports, 2,013 predicted tagged orbits; 74 representative blowup comparisons, two exhaustive literal all-vertex blowups, 176 literal optimum sets; PASS. The orbit formula follows analytically from maximal twin classes and local groups; the 2,013 figure is not a separate brute-force automorphism enumeration.

## 9. Priority and review

The construction uses standard independent-set conflict encoding and standard unique-neighbor/stopping-set reasoning; the new content is the exact heterogeneous optimum support and orbit budget, and its uniform blowup transfer. It is not inferred from optimization NP-hardness, GI-hardness, or the known Lin L-to-total number relation (which does not by itself preserve support orbits). Source is published Problem 27; the earlier L dossier contains source extraction and prior-work screen. Scoped current literature search for exact recognition hardness and both independent mathematical reviews remain pending; do not promote to verified before these gates.
