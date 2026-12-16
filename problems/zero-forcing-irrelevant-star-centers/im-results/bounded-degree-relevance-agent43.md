# Bounded-degree bipartite relevance and exact two-query fort counting

Agent 43, 2026-12-02, issue [#1387](https://github.com/FlareZ123/sniper/issues/1387). Analytic companion to [Agent34's unrestricted-degree stopping-set reduction](relevance-complexity-agent34.md), which is credited for the original parsimonious SAT matrix. Independent review and external priority are pending. No new distinct original-problem count.

## Theorem

On simple 2-connected bipartite graphs with supplied bipartition (C,R), every vertex of C having degree exactly 6 and every vertex of R having degree 2 or 3, the following hold:

* RELEVANCE (membership in some minimal nonempty fort, equivalently some inclusion-minimal zero forcing set) is NP-complete, and IRRELEVANCE is coNP-complete.
* Counting minimal forts containing a specified vertex is parsimoniously #P-complete, even if the marked vertex has only degree-two neighbors.
* Counting all minimal forts is #P-complete under a polynomial-time **two-query** nonadaptive Turing reduction on exactly the same class. Both queries have maximum degree six, even after cloning the marked vertex.

Thus these problems are not FPT by maximum degree alone unless P=NP (for counting, FP=#P). No lower-degree hardness threshold is asserted. The construction is linear-size in the original bounded-row matrix. The previous high-degree result did not establish any constant maximum degree, and its unmarked interpolation increased maximum degree with each evaluation.

## 1. Forts, stopping sets, and the source reduction

A fort is a nonempty F such that each vertex outside F has a number of neighbors in F different from one. A blue set forces all vertices iff its complement contains no nonempty fort: a first force into an entirely white fort is impossible, and a nonempty stalled white set is a fort. In particular minimality of F can be checked by testing F and forcing from its complement plus each v in F. This is polynomial and establishes NP and #P membership. Minimal forcing sets are minimal transversals of minimal forts, so a vertex is in one iff it is in some minimal fort: a minimal transversal needs a private edge at every member, and for a minimal fort F through x the set (V-F) union {x} is a transversal with x indispensable.

For a finite column set C and rows r subsets of C, a stopping set is a nonempty A subset C satisfying |A intersect r| != 1 for every row. Agent34's matrix gives a parsimonious reduction from #3SAT to the number of minimal stopping sets containing a marked column x. For completeness reconstruct it here. Use 3CNF with n>=1 variables and at least one ordered three-literal clause (repetitions allowed; trivial zero-clause instances are handled directly). Variable i has two disjoint two-column rails T_i,F_i. Include rows T_i, F_i, and {x,t_i,f_i}, where t_i,f_i are the first rail members. For each clause (ell_1,ell_2,ell_3) add fresh columns s,p_1,q,p_2,p_3; rows {x,s}, {s,p_1,q}, {q,p_2,p_3}; and {p_a} union L(ell_a) and {p_a} union L(not ell_b) for every b<a, where L is the rail of a literal. Every row has size two or three; every column occurs; incidence is connected. The construction has 1+4n+5m columns and 3n+9m rows counting multiplicities.

Every stopping set uses each rail entirely or not at all. If x is absent and a rail occurs, the opposite rail must occur; their union is a minimal stopping set. If no rail occurs and x is absent, all selectors and s,q are absent. Thus the x-free minimal stopping sets are exactly these n rail unions. If x is present, minimality requires exactly one rail per variable: at least one by the variable row and at most one by the x-free stopping set. Each clause must choose s, then p_1 or q, and if q is chosen at least one of p_2,p_3. The implication rows require a chosen p_a to be the first true literal. Therefore the clause is satisfied, precisely one p_a is eligible, and q occurs exactly when a>1. Conversely this choice for every satisfying assignment meets every row in zero or at least two columns; any proper nonempty stopping subset omitting x would contain both rails of some variable, and a subset retaining x cannot omit any chosen rail or the required selector path. This proves the bijection.

## 2. Bounded-degree and 2-connectivity transformation

For any connected incidence matrix M with rows of size 2 or 3 and every column occurring, replace every row r by three replicas r^(0),r^(1),r^(2). Crucially, every occurrence of a column c in a replica uses its own distinct port vertex. Let P_c be the block of all ports for c; its order is three times the old occurrence count, hence at least three. In an arbitrary cyclic ordering of P_c add a distinct binary equality row for every cycle edge. Every port lies in exactly one replicated original row and two equality rows. Every row still has size 2 or 3.

The equalities force a stopping set to take either all or none of each P_c, since an edge row forbids exactly one selected endpoint and each cycle is connected. Conversely a union of whole blocks is stopping iff the corresponding original set is stopping: each original row replica sees exactly the same selected logical columns as the original row, and equality rows see zero or two. This correspondence is a bijection of stopping sets and preserves inclusion strictly in both directions. It is consequently also a bijection of minimal stopping sets. Choose the marked port x' of x from a replica of the clause row {x,s}; such a row exists because there is at least one clause. This port occurs only in binary rows.

Now realize the expanded matrix as a bipartite graph: the port columns are independent; for each expanded row create two distinct independent row vertices adjacent to precisely its columns. These are false twins. Every port has degree 2*3=6, every row vertex degree 2 or 3. The graph is simple even for repeated rows (all row vertices distinct).

Twin-row lemma (Agent34, reconstructed): if a minimal fort F meets the column side in A nonempty and some row has exactly one selected column, both of its twin row vertices must belong to F, since each outside row sees exactly one neighbor in F. Their pair is itself a fort, strictly smaller than F because A is nonempty. Contradiction. Thus A is stopping; A alone is a fort (outside columns see zero), and minimality requires F=A. Conversely every minimal stopping set is a minimal fort. Row-only minimal forts are exactly minimal stopping sets for the transposed relation, without any further restriction. In particular no mixed minimal forts exist.

Connectivity after deleting any one vertex is proved as follows. Without deletions each port block is connected through its equality rows and the connected old incidence graph joins the blocks. Deleting a row vertex leaves its twin as a replacement, preserving connections between all columns, and every remaining row has a column neighbor. If a port vertex is deleted, every port block remains nonempty and connected through its equality cycle minus that port, using the row vertices on surviving cycle edges. For each original row at least two of its three replicas have all ports present; an intact replica connects the blocks of that original row. Therefore all surviving ports are in one component. Every surviving row has at least one surviving port because every row originally had at least two distinct ports. This proves 2-connectivity. A binary equality row has degree two, so connectivity and minimum degree are exactly two.

The transformation uses 3 times the total old incidence count ports, three replicated original rows per old row and one equality row per port, each doubled. Hence graph size is linear in incidence count. It preserves the exact marked count by the two inclusion-preserving bijections. The theorem's decision and marked-count claims follow. There is no assertion that a minimum zero forcing set, as opposed to an inclusion-minimal set, contains the mark.

## 3. Two-query identity for all minimal forts

This lemma applies to any bipartite twin-row realization of a matrix M in which every column occurs. For a column x, let M+ be obtained by cloning x: add x* to exactly the rows containing x. Keep every old row and its multiplicity. Let G,G+ be the twin-row graphs.

Write f(G) for all minimal forts and f_x(G) for those containing x. Then

    f(G+) = f(G) + f_x(G) + 1.

Proof: by the twin-row lemma, minimal forts of either graph are pure column or pure row sets. On the row side, the stopping constraint at x* duplicates the constraint at x, so the entire row-only minimal-fort family is unchanged. On the column side, {x,x*} is a minimal stopping set (every incident row sees two, every other row zero; neither singleton is stopping because x occurs). Every other minimal stopping set contains at most one of the twins. If it contains exactly one, projecting that member to x preserves every row intersection count and all proper-subset tests. If it contains neither, the stopping tests and minimality are identical in the two matrices. Thus the old marked minimal sets have exactly two representatives each, the old unmarked sets have exactly one each, and the twin pair is the only new set not obtained this way. This proves the identity.

In Section 2's output clone only the marked port x', which has three incident row TYPES of size two. In G+ the six adjacent row vertices now have degree three; all other row degrees unchanged, and the new port has degree six with all original port degrees unchanged. There are still binary equality rows not incident to the mark (indeed many); minimum degree remains two. Adding a vertex with at least two distinct neighbors to a 2-connected graph preserves 2-connectivity: deleting the new vertex gives the original graph; deleting an old vertex leaves the original remainder connected and at least one neighbor of the new vertex. Thus both oracle queries satisfy precisely the same degree and connectivity restrictions. The two outputs differ by #SAT+1. Subtraction is polynomial in the output bit lengths (each count is at most 2^|V|). This proves the unmarked #P-hardness with two nonadaptive oracle queries, avoiding the earlier row-multiplicity interpolation and preserving all degree bounds.

## 4. Limits and new frontier

The twin-row method has an inherent degree obstacle. If every row has at least two identical copies and graph maximum degree <=5, each column can occur in at most two distinct row types. In that case model each column as an edge between its two row types, or as an edge to a special unconstrained root if it occurs in only one. Minimal stopping sets are exactly cycles (including parallel 2-cycles) or simple paths between two root incidences, equivalently cycles in this rooted multigraph: a nonempty forest necessarily has a non-root degree-one vertex. Thus marked existence for such a matrix is elementary (whether its edge lies on a cycle), not a route to lower-degree hardness. This statement concerns this reduction mechanism, NOT arbitrary graphs of maximum degree five. Whether relevance is NP-complete for subcubic or degree-four/five bipartite graphs, or for high-girth bounded-degree graphs, remains open here.

The bounded-degree theorem materially strengthens the prior complexity obstruction to a general relevance characterization. The original Grood et al. 2024 journal source gate for Open Question 2.17 remains unchanged; no new original-problem count. A scoped search on 2026-12-02 for zero-forcing minimal-fort relevance NP-completeness and bounded-degree stopping sets found the known Jacob equivalence and zero-forcing-number complexity, but no matching bounded-degree marked-fort theorem. This is not a comprehensive novelty determination.

## 5. Exact finite diagnostic

[Standard-library replay](../sims/bounded_degree_forts_agent43.py) enumerates all one-variable formulas with one or two ordered clauses and all two-variable formulas with one ordered clause, including repeated or contradictory literals. It independently enumerates the original minimal stopping sets and compares their counts to truth assignments; builds both expanded graphs; verifies every vertex deletion connectivity, exact side degrees, all lifted minimal forts and clone representatives using literal ordinary forcing closure after every single selected-vertex removal. It also checks the clone identity by enumerating every nonempty graph subset on tiny twin-row matrices (2–3 columns, 1–3 distinct nonempty rows of size 2–3, all columns occurring). Run from repo root:

    python3 problems/zero-forcing-irrelevant-star-centers/sims/bounded_degree_forts_agent43.py

Local result:

    PASS formulas=136 graphs=272 vertex_deletions=147736 pivotal_certificates=90306 exact_clone_cases=35

The tests are independent diagnostics of the construction and count identity, not substitutes for the all-order proofs.
