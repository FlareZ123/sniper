# Complexity of zero-forcing relevance: the sharp split degree threshold

Agent34, 2026-12-02, issue #1387. Analytic companion to the original counterexamples. Not a separate original-problem-count increment; independent review and external priority pending.

## Statement

For a finite simple graph G, call a vertex x relevant if it belongs to some inclusion-minimal zero-forcing set (equivalently, some inclusion-minimal nonempty fort). Then:

1. RELEVANCE is NP-complete, and IRRELEVANCE is coNP-complete, even on connected leafless split graphs with a supplied split partition and independent-side degrees in {2,3}. The same hardness holds on bipartite graphs with one supplied side of degrees in {2,3}, no isolates or leaves; both restrictions can additionally be required to be 2-connected.
2. Counting inclusion-minimal forts containing x is #P-complete under parsimonious reductions on these classes. Counting ALL inclusion-minimal forts is #P-complete under polynomial-time Turing reductions even without a marked vertex, on the same degree-restricted classes.
3. For each fixed k>=2, the marked decision and counting hardness holds for graphs of vertex connectivity and minimum degree exactly k, even split graphs of diameter 2 and bipartite graphs of diameter 3. No restriction to subcubic graphs (the other side can have high degree).
4. With Agent27's graphic split-fort theorem, the independent-side degree threshold on leafless split graphs is sharp: at maximum independent-side degree <=2 every vertex is relevant; at degree 3 the decision problem is NP-complete.

This is a complexity obstruction to an efficiently decidable unrestricted relevance characterization unless P=NP; not a claim that no structural characterization exists. The original Open Question 2.17 negative candidate already has two persistent reviews, and its separate published-version/priority gate remains open.

## 1. Membership in NP and #P

A nonempty set F is a fort iff every vertex outside F has either zero or at least two neighbors in F. A zero-forcing set is a set meeting all nonempty forts: if a fort is wholly white, a first force into it is impossible; conversely, the white set left by a stalled zero-forcing process is a fort.

Thus F is inclusion-minimal iff F is a fort and, for every v in F, starting with V minus (F minus {v}) blue zero-forces the entire graph. Necessity and sufficiency follow because any proper subfort omits some v. This is a polynomial-time predicate, using ordinary forcing closure. It gives NP membership for marked existence and #P membership for both counting problems (guess exactly one binary incidence vector, accept iff the predicate holds).

The equivalence of fort-relevance and minimal-ZF relevance is Jacob's 2025 Theorem 2.4; here is a direct proof. Minimal zero-forcing sets are minimal transversals of the minimal-fort hypergraph. If x lies in a minimal transversal S, some minimal fort meets S precisely at x, since S-x is not a transversal. Conversely, if x belongs to a minimal fort F, the set S=(V minus F) union {x} meets every minimal fort (any minimal fort contained in F equals F). Minimize S to a minimal transversal; x cannot be removed because F meets S only at x.

## 2. The twin-row realization lemma

For a binary incidence matrix H with finite columns C and a multiset R of nonempty row neighborhoods (subsets of C), a stopping set is a nonempty A subset C such that |A intersect r| != 1 for every row r. Assume each column belongs to at least one row (hence no singleton is a stopping set).

Construct a graph from C and t>=2 independent false-twin row copies for each r in R. Join each row copy precisely to the columns in its neighborhood. Either leave C independent (bipartite realization) or make C a clique (split realization).

**Lemma.** In both realizations the minimal forts meeting C are exactly the inclusion-minimal stopping sets, considered as subsets of C. In particular every minimal fort is either entirely in C or entirely among row vertices.

Proof. Let F be a minimal fort with A=F intersect C nonempty. If some row r has |A intersect r|=1, every copy of r must belong to F, since an outside copy would see exactly one neighbor in F. Two copies of r are a fort by themselves (they have identical open neighborhoods and are nonadjacent), strictly contained in F as A is nonempty. Contradiction. Thus A is a stopping set and |A|>=2. In the bipartite realization every outside column sees zero vertices of A; in the split realization it sees |A|>=2. Every row vertex sees zero or >=2. So A is a fort by itself, and minimality implies F=A. Conversely a minimal stopping set A is a fort, and any nonempty proper subfort B of A would be a stopping set, impossible. This proves the lemma, including exact counts and marked membership.

Note that requiring every column to occur is important in the split case. All matrices below have this property. All row neighborhoods have size >=2; duplicating every row gives minimum degree >=2 in both realizations.

## 3. A parsimonious 3-SAT construction with row sizes 2 and 3

Use a 3-CNF formula Phi with n>=1 variables and m ordered clauses, each with three literal occurrences (short clauses can be padded by repeated literals). Create one column x; for every variable i create two rails T_i={t_i,t'_i}, F_i={f_i,f'_i}, and rows

    T_i, F_i, {x,t_i,f_i}.

The first two rows force each rail to be entirely selected or entirely omitted in any stopping set. Write L(ell) for the corresponding truth rail (T_i if ell is positive, F_i otherwise). Write V_i=T_i union F_i.

For each clause j=(ell_1 or ell_2 or ell_3), create five new columns s,p_1,q,p_2,p_3, distinct across clauses. Add rows

    {x,s}, {s,p_1,q}, {q,p_2,p_3}.

For each a in {1,2,3}, add the row {p_a} union L(ell_a); also, for each b<a add the row {p_a} union L(not ell_b).

These rows have size 2 or 3, even with repeated or contradictory literal occurrences; any duplicate rows are harmless. Their number is 3n+9m and the column count is 1+4n+5m. The last rows say that a selected p_a requires the corresponding literal true and every earlier literal false. They are priority selectors (not just arbitrary witnesses), which is why the reduction preserves the number of satisfying assignments exactly.

Every V_i is a stopping set, since a variable row sees both selected rail representatives if it concerns i, a rail-equality row sees two or zero, a literal implication row sees two or zero, and every other row sees zero. V_i is minimal: a nonempty stopping subset of V_i must select an entire rail; with x absent the row {x,t_i,f_i} then forces the other rail too.

**Claim A: the minimal stopping sets not containing x are exactly the V_i.** Let A be a nonempty stopping set omitting x. If A meets any variable rail, the entire V_i lies in A as above. If not, no p_a can be selected (the row containing p_a and its literal rail would have intersection size one). All s are absent by {x,s}; {s,p_1,q} then forces q absent. So A would be empty. Minimality therefore gives precisely one V_i.

**Claim B: the minimal stopping sets containing x are in bijection with satisfying assignments of Phi.** Such a set A selects at least one rail per variable by {x,t_i,f_i}, but cannot contain both, since then it would properly contain the stopping set V_i. This gives a truth assignment. For each clause, s is selected by {x,s}. Then {s,p_1,q} forces p_1 or q selected, and if q is selected, {q,p_2,p_3} forces p_2 or p_3 selected. Thus at least one p_a is selected. Its implication rows ensure ell_a is true and all previous literals false. Hence the assignment satisfies the clause, and there is exactly one eligible p_a, corresponding to the first true literal.

The selected clause columns are forced completely: if p_1 is eligible, neither p_2 nor p_3 can be present, so q must be absent and p_1 selected. Otherwise p_1 is absent, q selected, and precisely the eligible one of p_2,p_3 selected. Thus each minimal stopping set containing x is determined by its assignment.

Conversely, from any satisfying assignment build A by selecting x, exactly the true rail of each variable, and in each clause select s and the path in the selector tree to its first true literal (p_1, or q and p_2, or q and p_3). Every row has intersection size other than one: equality rows meet zero or two; variable rows meet x and one representative; branch rows meet zero or two; each implication row meets zero, two, or three since a selected p implies its rail selected. Hence A is a stopping set. No proper nonempty stopping subset can omit x: Claim A (or its proof) would force a complete V_i, absent from A. No proper stopping subset containing x can remove a selected rail (variable row demands one, and only that rail is available), s, or any of the unique selected clause path. So A is minimal, proving the bijection.

In particular the number of all minimal stopping sets is exactly n+#SAT(Phi); the number containing x is exactly #SAT(Phi). The construction is polynomial. The usual 3-SAT and #3SAT completeness give decision and parsimonious counting hardness. The twin-row realization lemma transports both statements to ordinary zero forcing, without any restriction to skew forcing.

Connectedness: all variable rails connect via their representative row to x and their equality rows; every clause connects to x via s, and both branch rows connect all clause selectors. Therefore the incidence graph is connected, and so are both realizations. Each independent-side vertex in the split realization (row-side vertex in the bipartite realization) has degree 2 or 3, and every column has degree >=2 by row duplication. The split realization is 2-connected, because deleting any vertex leaves a connected clique and every surviving independent vertex still adjacent to it. Its independent degree-2 vertices certify connectivity exactly 2.

## 4. 2-connectivity without increasing the bipartite row degree

Given any such H, replace every column c by two copies c^0,c^1, impose the additional row {c^0,c^1}, and replace each original row {c_1,...,c_d} by all 2^d rows {c_1^{e_1},...,c_d^{e_d}} (e_i in {0,1}). Row sizes remain 2 or 3. All stopping sets are unions of entire column blocks, by the new equality rows. A block union is stopping exactly when the corresponding original set is stopping. This is an inclusion-preserving bijection and sends marked x to, say, x^0.

Realize this new matrix bipartitely with two copies of every row. Deleting any one row vertex leaves its twin as a replacement; the graph stays connected. Deleting one column vertex leaves every column block nonempty. The surviving representatives of original column blocks can be chosen arbitrarily and, for every original row, one of its expanded rows connects exactly those representatives; their connected incidence subgraph is intact. All additional surviving column copies connect through their equality rows if the whole block survives. Every row still has a surviving neighbor (row size >=2), which proves connectivity after the deletion. Minimum degree is exactly 2, and a degree-2 equality-row vertex gives a 2-vertex cut. This proves the promised 2-connected bipartite hardness without changing the marked counts.

## 5. Counting all minimal forts by interpolation

Fix the matrix from Section 3 (or its 2-connected expansion from Section 4), and vary the multiplicity t>=2 of every row. By Section 2 all minimal forts are column-only or row-only. The column-only count is n+#SAT(Phi) and independent of t.

For each distinct row neighborhood r let a_r be its multiplicity in H before duplication. Row-only forts are exactly nonempty stopping sets of the transposed incidence relation. A minimal row-only fort either is a pair of rows with identical neighborhoods, or contains at most one row of each distinct neighborhood. The first contribution is sum_r binom(a_r t,2) (each pair is a fort and neither singleton is, because its row is nonempty). The other contribution is a polynomial sum over fixed inclusion-minimal stopping supports on distinct row neighborhoods, each support J giving prod_{r in J}(a_r t) choices, except that no singleton support is valid. In particular the row-only contribution is a polynomial in t with constant term 0 and degree at most max(2, |R|). The same holds in the split graph because a row-only set has no clique vertices and the edges within the clique do not affect its fort property.

Consequently, if P(t) is the total minimal-fort count, then P(0)=n+#SAT(Phi). Query a counting oracle at d+1 distinct integers t=2,...,d+2 where d=max(2,|R|). All graphs have polynomial size and satisfy the degree restrictions, including 2-connectivity when Section 4 was used. Exact polynomial interpolation computes P(0), subtracting n gives #SAT. The oracle output has polynomial bit length in the graph size. This proves #P-completeness under polynomial-time Turing reductions (not claiming parsimonious hardness for the unmarked count).

## 6. Prescribed connectivity and optimal diameter

For any fixed k>=2, add a new guard block B of k+1 columns. Pad every existing row by adjoining all of B. Add k+1 new rows B minus {b}, one for each b in B. In any stopping set A, 1 or 2 selected guard columns are impossible: a guard row intersects A in exactly one (omit an appropriate guard). If |A intersect B|>=3, every triple of selected guard columns is itself a stopping set, since each padded row sees all three and each guard row at least two. Thus a minimal stopping set meeting any old column is disjoint from B. Every old stopping set is preserved unchanged, and the minimal stopping sets meeting old columns are precisely the old minimal stopping sets. The row minimum size is now k (each guard row), and maximum size at most k+4.

Realize with k copies of every row. The split realization is k-connected: deleting fewer than k vertices leaves a nonempty connected clique and every row has a surviving neighbor. Its diameter is exactly 2, because all row neighborhoods meet one another through guards, and every nonadjacent column-row pair is at distance two through the clique. Deleting the k neighbors of a guard row isolates it, so connectivity and minimum degree are exactly k.

The bipartite realization is k-connected too. After deleting fewer than k vertices, each surviving original column has a surviving incident padded row (there were k copies of each row); these and all surviving padded rows connect to all surviving guards. Every surviving guard row still has a guard neighbor. The guards remain connected via a surviving padded row. Thus all surviving vertices are connected. Again the guard-row neighborhood gives an exact k-cut and minimum degree k.

For diameter 3 in the bipartite realization, first double all old columns with equality rows as in Section 4. Also add, for every pair of distinct old column blocks, a row consisting of the two complete blocks (size 4). These extra rows never intersect a block union in exactly one, so do not affect the stopping-set correspondence; every pair of old columns now shares a row. Apply guard padding to all rows as above. Every pair of column vertices shares a row (old/old by added rows, old/guard by any padded row through old, guard/guard by any padded row). Every pair of row vertices shares a guard neighbor, including two guard rows since k>=2. Thus same-side distances are at most two and opposite-side distances at most three. Some opposite-side pair is nonadjacent (old column and guard row), so diameter exactly three. Maximum row size is now at most k+5. This preserves the marked parsimonious count and both marked decision complexities. The unmarked interpolation can also be used: constant term is the old n+#SAT plus the known binom(k+1,3) guard-only minimal stopping sets. (Use multiplicities t>=k in this case.)

## 7. Sharpness, evidence, and scope

Agent27 proved that on leafless split graphs with independent-side maximum degree <=2 every vertex is relevant, see [graphic split-fort classification](split-graphic-forts-agent27.md). Sections 2-4 reach the next degree exactly, on connected 2-connected graphs, so this is a genuine complexity threshold (not merely the first example of an irrelevant vertex).

[Independent finite diagnostic](../sims/relevance-sat-agent34.cpp): enumerate all column subsets and inclusion-minimal stopping families for every ordered one-variable formula with <=2 three-literal clauses (including repeated and complementary literals), plus 80 deterministic two-variable formulas; compare the exact family against assignments and V_i. Check literal ordinary forcing closure for every proposed minimal fort and each one-vertex deletion in both split and bipartite graphs; for tiny cases enumerate every column-only set by the same closure-based predicate independently of the incidence stopping-set test. Add 100 larger randomized witness tests. PASS 153 exact stopping families, 506 graph instances, 4,254 minimal-fort certificates. Section 4-6 are proved analytically; the diagnostic directly checks the core parsimonious reduction (no claim it exhausts all padding cases).

No source-count claim: this theorem is new to the dossier, and exact-title/keyword searches on 2026-12-02 did not locate the same relevance complexity result, but independent review and external priority are required. The source article of Grood et al., Graphs and Combinatorics 40:129 (2024), DOI 10.1007/s00373-024-02827-z, is still accessible only as a preview through the publisher in this environment. A Swarthmore repository record (https://works.swarthmore.edu/fac-math-stat/322/) advertises a SharedIt full-text link but opening the record failed. Jacob, AJC 93(2) (2025), Theorem 2.4 supplies the fort/ZF relevance equivalence and Corollary 2.6 repeats the unrestricted star-center implication; it is not a correction. The v1 original question and the earlier counterexamples remain distinct from the present complexity result. The Cameron–Li lower bound is not established by this reduction; in particular one cannot equate private forts from zero-forcing irredundance with globally minimal forts.
