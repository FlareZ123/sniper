# Well-forced recognition on sparse bipartite graphs with at most two high-degree vertices

Agent 6, 2026-12-02. Analytic companion to [the marked-star coNP-completeness proof](marked-stopping-star-agent6.md), mathematically accepted by the [Critic](arbitrary-connectivity-critic-20261202.md). No new original-problem-count increment. Independent review and scoped external priority remain pending.

## 1. Statements

**Theorem A.** For every fixed g≥5, WELL-FORCED is coNP-complete on 2-connected, 2-degenerate bipartite graphs with minimum degree 2, at most two vertices of degree greater than 14 (they are false twins), and no induced cycles of lengths 5 through g. Hardness holds with an explicit minimum zero-forcing set supplied.

**Theorem B.** The same coNP-completeness holds on connected 2-degenerate bipartite graphs with exactly two leaves and at most one vertex of degree greater than 14, again with the same arbitrary fixed induced-cycle gap and explicit minimum zero-forcing set. The sole potentially high-degree vertex is the common neighbor of the two leaves.

The arbitrary-connectivity theorem of the Critic and these sparse restrictions are complementary: Theorem A has exact connectivity 2 and Theorem B has exact connectivity 1. Neither theorem claims bounded maximum degree on the whole graph.

The new ingredients are a two-copy marked-star reduction after a bounded-degree incidence expansion, an exact odd-subdivision transfer for BOTH lazy-seed spectra, and a one-center pendant switch.

## 2. Bounded incidence degree and constant repetition

Start from the simpler 3-SAT rails of Section 2 of the original proof. Let v be the number of variables and m the number of clauses; without changing satisfiability, ensure v≥2 (add unused variables if necessary), m≥1 (a tautological clause if necessary). Every clause has at most three distinct literal rails. A marked minimal stopping set Y has exactly x and one complete two-column truth rail per variable, satisfies the clauses, and has cardinality 1+2v.

Split every original column c of incidence degree d_c into a path of d_c fresh column copies, one for each incident row; replace the c incidence in that row by its assigned copy. Add an equality row for every consecutive pair in each copy path. Call the resulting matrix M and its number of columns n'. Each column is incident to one old row and at most two equality rows, hence has degree ≤3. All rows have size ≤7, all columns occur, and the incidence graph is connected. Equality rows force all copies of a column to have the same membership in any stopping set. Thus stopping sets and minimal stopping sets correspond bijectively and inclusion-preservingly to the old ones, by taking full copy blocks. Mark one copy of x.

We claim that any marked minimal stopping set Y' of M touches more than n'/2 rows. Indeed, the old rails matrix has exactly 7v variable/equality incidences and at most 7m clause incidences, so n'≤7v+7m. A satisfying marked stopping set touches exactly one equality row per variable (two selected incidences) and its variable row (two selected incidences), and at least three incidences in every clause row. Thus its expanded size |Y'|≥4v+3m. The copy-path equality rows touching Y' number |Y'|−(1+2v); at least 2v+m old rows touch it. In total the number T(Y') of touching rows satisfies

    T(Y') ≥ |Y'| + m − 1 ≥ 4(v+m)−1,
    2T(Y') ≥ 8(v+m)−2 > 7(v+m) ≥ n',

since v+m≥3. Every stopping set containing a marked minimal stopping set touches at least as many rows.

Now apply the marked-star construction with **exactly t=2 copies** of every row of M rather than t>n'. Write k=2|rows(M)|+1 for the logical-row count (including special row s containing only the marked column before its private column is attached). Attach one private column to each logical row, and add the center row o meeting exactly all private columns. Call the resulting matrix N.

The original star proof works with only t≥2 up to its cardinality comparison: every center-free minimal lazy seed has size n'; the original columns are such a seed; every center-dependent seed, after stalling without the center, leaves a stopping set Y containing a minimal marked stopping set; and every duplicated row touching Y requires its initially seeded private column. Therefore a center-dependent minimal seed has at least 2T(Y)>n' seeds. Conversely a marked minimal stopping set gives a center-dependent minimal seed by the same construction. This proves that the lazy minimum is n' and that all minimal lazy seed sizes equal n' iff the SAT instance is unsatisfiable. The transpose minimal seeds are still precisely all singletons because each private column imposes equality between its logical row and o.

Each original (split-copy) column in N has degree at most 2·3+1=7, and each private column has degree two. Each logical row has size at most eight. Only the center row can have unbounded degree. The size is polynomial, in fact linear in the number of incidences of the old rails instance.

## 3. Odd subdivision preserves both lazy spectra

This lemma applies to any 0/1 matrix with no zero rows or columns, not just N. Regard the matrix as its bipartite incidence graph. Replace each edge r-c by a path of odd length 2L+1, L≥1, alternating new columns and new rows; equivalently from c start with a new equality row meeting c and a fresh column, repeat L times, and attach the last fresh column to the original row r. Denote the expanded matrix N_L.

On the column side, each new degree-two equality row forces its two neighboring column variables to agree in every stopping set. Hence all added column variables along edges incident to a fixed old column c are in its block, and stopping sets are exactly unions of such full blocks corresponding to old stopping sets. Minimal stopping sets correspond, and their minimal transversals (lazy seeds) select exactly one representative from each block of a minimal old transversal. Thus the entire cardinality spectrum of minimal lazy seeds is unchanged, and an explicit minimum seed lifts by taking the old representatives. The same proof works when any specified collection of old rows is omitted as forcing constraints: the internal equality rows are retained and still enforce the blocks.

On the transpose side, every new degree-two column enforces agreement between its two adjacent row variables. Along each path the added row variables therefore belong to the block of its old row r. The old column constraints count one row-block member per original incidence, so the exact stopping-set and minimal-transversal correspondence holds on this side too. In particular if the transpose of N had exactly the whole row set as its unique minimal stopping set, so does the transpose of N_L.

This simultaneous transfer differs from merely splitting columns into paths before the augmentation: here every *incidence* is subdivided, and both sides of the stopping system are preserved.

## 4. Proof of Theorem A

Take N_L from Section 3 and form the ordinary bipartite row-twin graph, with one column vertex and two independent false twins for every row variable. By the original fort lemma (or the Critic's weighted transfer), every minimal ordinary zero-forcing seed has size equal to the sum of a minimal column-side lazy size, a minimal transpose lazy size, and the baseline number of row classes. The transpose minimal size is one. Thus WELL-FORCED is equivalent to unsatisfiability, and an explicit minimum is obtained from the old original column seed, one full row class, and one representative of all other row classes. Its size is n'+|rows(N_L)|+1.

The base incidence graph of N is 2-connected by the deletion proof in Section 4 of the original marked-star manuscript; that argument uses only the connectedness of M, every column occurring, and at least two row copies. Subdivision of a 2-connected graph preserves 2-connectivity: deleting an old vertex leaves the remaining old graph connected, with subdivided paths or their surviving stubs attached; deleting an internal vertex removes one edge of the old graph, which is not a bridge. Duplicating rows by independent false twins preserves 2-connectivity too: after deleting a row copy the other represents the whole row; after deleting a column the surviving base incidence graph remains connected, and all duplicated vertices have surviving neighbors. There are degree-two row twins, so minimum degree and vertex connectivity are exactly two.

Degeneracy is at most two by a concrete elimination order. First remove every new equality-row twin (degree two). Every new column is then incident to at most the two copies of a single old row, so remove all new columns next. The remaining old columns and old row twins are isolated, since every incidence was subdivided. Minimum degree two gives degeneracy exactly two.

The old columns have degree at most fourteen, new columns at most four, new row twins degree two, and old logical row twins degree at most eight. The only possible exceptions to degree fourteen are the two center twins.

Any induced cycle of length greater than four contains at most one vertex from each row-twin class: two twins on such a cycle would have the same two neighbors in its induced subgraph, giving an entire four-cycle component, impossible for a longer induced cycle. Thus any induced cycle of length >4 projects injectively to a cycle of the subdivided base incidence graph. Every such cycle has length at least 4(2L+1), since its base is bipartite and simple. Choose fixed L with 4(2L+1)>g. This establishes all promised graph restrictions in polynomial time.

## 5. A single high-degree center with a pendant switch

A slight modification removes one of the two high-degree center twins. On N_L, retain two twins for every noncenter row, but use a singleton vertex o for the center. Attach exactly two new pendant leaves a,b to o. All column classes remain singletons. Write M_0 for the number of noncenter row classes.

We give an exact characterization of ordinary forcing. Any seed must contain at least one of a,b (they are false twins), and at least one representative per noncenter row pair. A seed satisfying these baseline requirements is ordinary forcing iff its initial column subset B forces all columns under the lazy system:
* with one initial blue leaf, omit the center row o;
* with both leaves initially blue, retain the center row o.

To prove necessity, first note that a blue leaf forces o whenever it is white. In the one-leaf case the other leaf remains white until o forces it, which can occur only when every base column adjacent to o is already blue. Thus no force from o into a base column can ever occur with one initial blue leaf. Every other force into a base column comes from a noncenter row representative, and is a valid lazy force. With both blue leaves the center can also act as the ordinary counterpart of its lazy row. Extra initially blue row copies or an initially blue center do not change this necessity.

For sufficiency, color o immediately using a blue leaf if necessary. Every noncenter row has a permanently blue representative and no neighbors outside the base columns. Thus the permitted column-side lazy sequence can be realized exactly. After all base columns are blue, the one remaining white leaf, if any, can be colored by o. All row pairs still have a blue representative. Since o is now a fully blue row class, and the transpose has precisely the whole row set as its unique minimal stopping set, the lazy transpose rule starting from o colors every row class. Each such move is an ordinary force from a blue base column into the unique white twin of a noncenter row class, since every class has at most one white vertex. This finishes ordinary closure.

Consequently any inclusion-minimal ordinary seed contains exactly one representative per noncenter row pair and never contains o: extra row seeds can be deleted without changing column closure or the final transpose completion. If it contains exactly one leaf, its base-column subset is an inclusion-minimal center-free lazy seed. Conversely each such combination is minimal by the characterization and the twin-pair forts. If it contains both leaves, its base-column subset must be an inclusion-minimal full lazy seed not forcing without o, and conversely that condition guarantees minimality (neither leaf can be deleted).

By Sections 2–3, the first type has size M_0+n'+1; the second exists exactly for satisfiable instances, and every second-type size exceeds M_0+n'+2. The first type is explicitly realized using the old original column representatives and is minimum. Thus the graph is well-forced iff the SAT instance is unsatisfiable. It is connected, bipartite, with exactly two leaves and exact degeneracy two (delete leaves, then use the earlier elimination order; a noncenter row pair and its two neighbors induce a four-cycle). All vertices except o have degree at most fourteen; o is the only one with two extra neighbors from the switch. Any induced cycle avoids the leaves, so the preceding cycle-length gap holds unchanged.

## 6. Complexity, diagnostics and scope

The reductions are polynomial, and NON-WELL-FORCED remains in NP by two minimal ordinary forcing sets of unequal size; one checks each closure and each single seed deletion. Hence both theorems are coNP-completeness results, not just NP-hardness of finding a large seed. The explicit minimum seed does not require solving the input SAT formula.

[Replay](../sims/sparse_recognition_agent6.py) PASS: 18 zero-free small incidence systems, 69 exact primal/transpose/omitted-row spectrum comparisons; 5 pendant-center graphs, 50,688 ordinary seed orbits exhaustively tested against the switch characterization (also exact minimal-size spectra); 168 satisfying marked SAT assignments checked for the constant-repetition incidence bound. The twin/leaf-swap orbit reduction is exact. The graph-theoretic proofs are analytic and do not rely on these finite tests.

Source scope is unchanged: Brimkov–Carlson Q4.2 (2024), the polynomial-recognition interpretation of easily verifiable conditions. The original theorem has the Critic's mathematical ACCEPT, but required independent persistent-agent reviews, the new sparse companion review, and final scoped external priority remain pending. No new verified increment. Splitting the center into a tree naively allows multiple independent center openings and can introduce unwanted minimal-seed sizes. The subsequent [bounded-degree exact-gap theorem](bounded-degree-exact-gap-agent6.md) resolves the bounded maximum degree frontier by avoiding the star entirely; its independent review remains pending.
